package com.google.android.patch.cameralooks;

import android.graphics.SurfaceTexture;
import android.opengl.EGL14;
import android.opengl.EGLConfig;
import android.opengl.EGLContext;
import android.opengl.EGLDisplay;
import android.opengl.EGLExt;
import android.opengl.EGLSurface;
import android.opengl.GLES11Ext;
import android.opengl.GLES20;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Message;
import android.os.Process;
import android.os.SystemClock;
import android.util.Log;
import android.util.Size;
import android.view.Surface;

import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.FloatBuffer;
import java.util.IdentityHashMap;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;

/**
 * EGL/OpenGL surface relay for front-camera ("selfie") video mirroring on
 * devices whose Camera HAL does not expose Pixel 11's experimental2026
 * REQUEST_MIRROR_STREAM_STATE vendor tag (e.g. Pixel 6-10 / Pixel 10 Pro).
 *
 * When active, Camera2 renders into this relay's SurfaceTexture-backed input
 * Surface; each frame is mirrored on a dedicated GL thread along the axis
 * corresponding to screen-horizontal for the active video orientation and
 * presented into the real MediaCodec/persistent encoder Surface with the
 * original Camera2 nanosecond timestamp preserved.
 */
public final class TomteVideoMirrorRelay
        implements SurfaceTexture.OnFrameAvailableListener, Handler.Callback {

    private static final String TAG = "TomteVideoMirror";

    private static final int MSG_INIT = 1;
    private static final int MSG_RELEASE = 2;

    private static final int EGL_RECORDABLE_ANDROID = 0x3142;
    private static final int EGL_OPENGL_ES3_BIT_KHR = 0x0040;
    private static final int EGL_GL_COLORSPACE_KHR = 0x309D;
    private static final int EGL_GL_COLORSPACE_BT2020_HLG_EXT = 0x3540;

    private static final String VERTEX_SHADER_ES2 =
            "attribute vec2 aPosition;\n"
                    + "attribute vec2 aTexCoord;\n"
                    + "uniform vec2 uFlipScale;\n"
                    + "varying vec2 vTexCoord;\n"
                    + "void main() {\n"
                    + "    gl_Position = vec4(aPosition * uFlipScale, 0.0, 1.0);\n"
                    + "    vTexCoord = vec2(aTexCoord.x, 1.0 - aTexCoord.y);\n"
                    + "}\n";

    private static final String FRAGMENT_SHADER_ES2 =
            "#extension GL_OES_EGL_image_external : require\n"
                    + "precision highp float;\n"
                    + "uniform samplerExternalOES uTexture;\n"
                    + "varying vec2 vTexCoord;\n"
                    + "void main() {\n"
                    + "    gl_FragColor = texture2D(uTexture, vTexCoord);\n"
                    + "}\n";

    private static final String VERTEX_SHADER_ES3 =
            "#version 300 es\n"
                    + "in vec2 aPosition;\n"
                    + "in vec2 aTexCoord;\n"
                    + "uniform vec2 uFlipScale;\n"
                    + "out vec2 vTexCoord;\n"
                    + "void main() {\n"
                    + "    gl_Position = vec4(aPosition * uFlipScale, 0.0, 1.0);\n"
                    + "    vTexCoord = vec2(aTexCoord.x, 1.0 - aTexCoord.y);\n"
                    + "}\n";

    private static final String FRAGMENT_SHADER_ES3 =
            "#version 300 es\n"
                    + "#extension GL_OES_EGL_image_external_essl3 : require\n"
                    + "precision highp float;\n"
                    + "uniform samplerExternalOES uTexture;\n"
                    + "in vec2 vTexCoord;\n"
                    + "out vec4 fragColor;\n"
                    + "void main() {\n"
                    + "    fragColor = texture(uTexture, vTexCoord);\n"
                    + "}\n";

    private static final float[] QUAD_COORDS = {
            -1.0f, -1.0f, 0.0f, 0.0f,
             1.0f, -1.0f, 1.0f, 0.0f,
            -1.0f,  1.0f, 0.0f, 1.0f,
             1.0f,  1.0f, 1.0f, 1.0f,
    };

    private static final Object LOCK = new Object();
    private static final IdentityHashMap<Object, TomteVideoMirrorRelay> BY_SESSION =
            new IdentityHashMap<>();
    private static final IdentityHashMap<Surface, TomteVideoMirrorRelay> BY_TARGET =
            new IdentityHashMap<>();

    private final Surface mTargetSurface;
    private final int mWidth;
    private final int mHeight;
    private final boolean mIsHdr;
    private final Object mOrientationObservable; // Luvs; in 11.3
    private boolean mClockOffsetSet = false;
    private long mClockOffsetNs = 0L;
    private final CountDownLatch mInitLatch = new CountDownLatch(1);
    private final CountDownLatch mReleaseLatch = new CountDownLatch(1);

    private HandlerThread mThread;
    private Handler mHandler;

    private EGLDisplay mEglDisplay = EGL14.EGL_NO_DISPLAY;
    private EGLContext mEglContext = EGL14.EGL_NO_CONTEXT;
    private EGLSurface mEglSurface = EGL14.EGL_NO_SURFACE;
    private int mProgram = 0;
    private int mTexId = 0;
    private int mLocPosition = -1;
    private int mLocTexCoord = -1;
    private int mLocFlipScale = -1;
    private int mLocTexture = -1;
    private FloatBuffer mQuadBuffer;

    private SurfaceTexture mSurfaceTexture;
    private volatile Surface mInputSurface;
    private volatile boolean mClosed = false;

    /**
     * Reference entry point (in 11.3 smali, config is Ljid; and state is Ljhz;).
     * Always detaches any stale relay bound to encoderSurface first so switching
     * front -> back camera on a reused persistent MediaCodec Surface never hits
     * a BufferQueue "already connected" error.
     */
    public static Surface prepareSurface(
            Object session,
            Surface encoderSurface,
            boolean isFrontCamera,
            Size size,
            boolean isHdr,
            Object orientationObservable) {
        TomteInitHelper.setVideoFrontFacing(isFrontCamera);

        // Detach any prior relay tied to this session or target encoder Surface.
        closeExisting(session, encoderSurface);

        if (encoderSurface == null || !encoderSurface.isValid()) {
            return encoderSurface;
        }
        if (!isFrontCamera) {
            return encoderSurface;
        }
        if (!TomteInitHelper.isSelfieVideoMirrorEnabled()) {
            return encoderSurface;
        }
        // Pixel 11+ HAL fast-path handles mirroring natively via REQUEST_MIRROR_STREAM_STATE.
        if (TomteInitHelper.isNativeHalSelfieVideoMirrorSupported()) {
            return encoderSurface;
        }
        if (size == null || size.getWidth() <= 0 || size.getHeight() <= 0) {
            return encoderSurface;
        }

        TomteVideoMirrorRelay relay = new TomteVideoMirrorRelay(
                encoderSurface, size.getWidth(), size.getHeight(), isHdr, orientationObservable);
        Surface input = relay.startAndGetInputSurface();
        if (input == null || !input.isValid()) {
            relay.closeSync();
            return encoderSurface;
        }

        synchronized (LOCK) {
            if (session != null) {
                BY_SESSION.put(session, relay);
            }
            BY_TARGET.put(encoderSurface, relay);
        }
        return input;
    }

    public static void closeForSession(Object session) {
        if (session == null) {
            return;
        }
        TomteVideoMirrorRelay relay;
        synchronized (LOCK) {
            relay = BY_SESSION.remove(session);
            if (relay != null) {
                if (BY_TARGET.get(relay.mTargetSurface) == relay) {
                    BY_TARGET.remove(relay.mTargetSurface);
                }
            }
        }
        if (relay != null) {
            relay.closeSync();
        }
    }

    private static void closeExisting(Object session, Surface targetSurface) {
        TomteVideoMirrorRelay r1 = null;
        TomteVideoMirrorRelay r2 = null;
        synchronized (LOCK) {
            if (session != null) {
                r1 = BY_SESSION.remove(session);
                if (r1 != null && BY_TARGET.get(r1.mTargetSurface) == r1) {
                    BY_TARGET.remove(r1.mTargetSurface);
                }
            }
            if (targetSurface != null) {
                r2 = BY_TARGET.remove(targetSurface);
                if (r2 != null) {
                    BY_SESSION.values().remove(r2);
                }
            }
        }
        if (r1 != null) {
            r1.closeSync();
        }
        if (r2 != null && r2 != r1) {
            r2.closeSync();
        }
    }

    private TomteVideoMirrorRelay(
            Surface targetSurface,
            int width,
            int height,
            boolean isHdr,
            Object orientationObservable) {
        mTargetSurface = targetSurface;
        mWidth = width;
        mHeight = height;
        mIsHdr = isHdr;
        mOrientationObservable = orientationObservable;
    }

    private Surface startAndGetInputSurface() {
        try {
            mThread = new HandlerThread("TomteVideoMirrorRelay", Process.THREAD_PRIORITY_DISPLAY);
            mThread.start();
            mHandler = new Handler(mThread.getLooper(), this);
            mHandler.sendEmptyMessage(MSG_INIT);
            mInitLatch.await(2000L, TimeUnit.MILLISECONDS);
            return mInputSurface;
        } catch (Throwable t) {
            Log.e(TAG, "Failed to start mirror relay", t);
            return null;
        }
    }

    public void closeSync() {
        if (mClosed) {
            return;
        }
        mClosed = true;
        Handler h = mHandler;
        if (h != null) {
            try {
                if (h.sendEmptyMessage(MSG_RELEASE)) {
                    mReleaseLatch.await(1000L, TimeUnit.MILLISECONDS);
                }
            } catch (Throwable t) {
                Log.w(TAG, "Error waiting for relay release", t);
            }
        }
    }

    @Override
    public boolean handleMessage(Message msg) {
        if (msg.what == MSG_INIT) {
            initOnGlThread();
            return true;
        }
        if (msg.what == MSG_RELEASE) {
            releaseOnGlThread();
            return true;
        }
        return false;
    }

    private void initOnGlThread() {
        try {
            mEglDisplay = EGL14.eglGetDisplay(EGL14.EGL_DEFAULT_DISPLAY);
            if (mEglDisplay == null || mEglDisplay.equals(EGL14.EGL_NO_DISPLAY)) {
                return;
            }
            int[] version = new int[2];
            if (!EGL14.eglInitialize(mEglDisplay, version, 0, version, 1)) {
                return;
            }

            boolean useEs3 = false;
            EGLConfig config = null;

            if (mIsHdr) {
                config = chooseConfig(10, 10, 10, 2, EGL_OPENGL_ES3_BIT_KHR);
                if (config != null) {
                    mEglContext = createContext(config, 3);
                    if (mEglContext != null && !mEglContext.equals(EGL14.EGL_NO_CONTEXT)) {
                        int[] hlgAttribs = {
                                EGL_GL_COLORSPACE_KHR, EGL_GL_COLORSPACE_BT2020_HLG_EXT,
                                EGL14.EGL_NONE
                        };
                        mEglSurface = EGL14.eglCreateWindowSurface(
                                mEglDisplay, config, mTargetSurface, hlgAttribs, 0);
                        if (mEglSurface == null || mEglSurface.equals(EGL14.EGL_NO_SURFACE)) {
                            int[] plain = { EGL14.EGL_NONE };
                            mEglSurface = EGL14.eglCreateWindowSurface(
                                    mEglDisplay, config, mTargetSurface, plain, 0);
                        }
                        if (mEglSurface != null && !mEglSurface.equals(EGL14.EGL_NO_SURFACE)) {
                            useEs3 = true;
                        } else {
                            EGL14.eglDestroyContext(mEglDisplay, mEglContext);
                            mEglContext = EGL14.EGL_NO_CONTEXT;
                        }
                    }
                }
            }

            if (!useEs3) {
                config = chooseConfig(8, 8, 8, 8, EGL14.EGL_OPENGL_ES2_BIT);
                if (config == null) {
                    return;
                }
                mEglContext = createContext(config, 2);
                if (mEglContext == null || mEglContext.equals(EGL14.EGL_NO_CONTEXT)) {
                    return;
                }
                int[] plain = { EGL14.EGL_NONE };
                mEglSurface = EGL14.eglCreateWindowSurface(
                        mEglDisplay, config, mTargetSurface, plain, 0);
                if (mEglSurface == null || mEglSurface.equals(EGL14.EGL_NO_SURFACE)) {
                    return;
                }
            }

            if (!EGL14.eglMakeCurrent(mEglDisplay, mEglSurface, mEglSurface, mEglContext)) {
                return;
            }

            mProgram = buildProgram(
                    useEs3 ? VERTEX_SHADER_ES3 : VERTEX_SHADER_ES2,
                    useEs3 ? FRAGMENT_SHADER_ES3 : FRAGMENT_SHADER_ES2);
            if (mProgram == 0 && useEs3) {
                mProgram = buildProgram(VERTEX_SHADER_ES2, FRAGMENT_SHADER_ES2);
            }
            if (mProgram == 0) {
                return;
            }

            mLocPosition = GLES20.glGetAttribLocation(mProgram, "aPosition");
            mLocTexCoord = GLES20.glGetAttribLocation(mProgram, "aTexCoord");
            mLocFlipScale = GLES20.glGetUniformLocation(mProgram, "uFlipScale");
            mLocTexture = GLES20.glGetUniformLocation(mProgram, "uTexture");

            ByteBuffer bb = ByteBuffer.allocateDirect(QUAD_COORDS.length * 4);
            bb.order(ByteOrder.nativeOrder());
            mQuadBuffer = bb.asFloatBuffer();
            mQuadBuffer.put(QUAD_COORDS);
            mQuadBuffer.position(0);

            int[] tex = new int[1];
            GLES20.glGenTextures(1, tex, 0);
            mTexId = tex[0];
            GLES20.glBindTexture(GLES11Ext.GL_TEXTURE_EXTERNAL_OES, mTexId);
            GLES20.glTexParameteri(GLES11Ext.GL_TEXTURE_EXTERNAL_OES, GLES20.GL_TEXTURE_MIN_FILTER, GLES20.GL_LINEAR);
            GLES20.glTexParameteri(GLES11Ext.GL_TEXTURE_EXTERNAL_OES, GLES20.GL_TEXTURE_MAG_FILTER, GLES20.GL_LINEAR);
            GLES20.glTexParameteri(GLES11Ext.GL_TEXTURE_EXTERNAL_OES, GLES20.GL_TEXTURE_WRAP_S, GLES20.GL_CLAMP_TO_EDGE);
            GLES20.glTexParameteri(GLES11Ext.GL_TEXTURE_EXTERNAL_OES, GLES20.GL_TEXTURE_WRAP_T, GLES20.GL_CLAMP_TO_EDGE);

            mSurfaceTexture = new SurfaceTexture(mTexId);
            mSurfaceTexture.setDefaultBufferSize(mWidth, mHeight);
            mSurfaceTexture.setOnFrameAvailableListener(this, mHandler);
            mInputSurface = new Surface(mSurfaceTexture);
        } catch (Throwable t) {
            Log.e(TAG, "GL init failed", t);
            mInputSurface = null;
        } finally {
            mInitLatch.countDown();
        }
    }

    @Override
    public void onFrameAvailable(SurfaceTexture st) {
        if (mClosed || mEglSurface == null || mEglSurface.equals(EGL14.EGL_NO_SURFACE)) {
            return;
        }
        try {
            st.updateTexImage();
            long timestampNs = normalizeTimestampNs(st.getTimestamp());

            int deg = readOrientationDegrees();
            float flipX = (deg % 180 == 0) ? -1.0f : 1.0f;
            float flipY = (deg % 180 == 0) ? 1.0f : -1.0f;

            GLES20.glViewport(0, 0, mWidth, mHeight);
            GLES20.glUseProgram(mProgram);
            GLES20.glActiveTexture(GLES20.GL_TEXTURE0);
            GLES20.glBindTexture(GLES11Ext.GL_TEXTURE_EXTERNAL_OES, mTexId);
            GLES20.glUniform1i(mLocTexture, 0);
            GLES20.glUniform2f(mLocFlipScale, flipX, flipY);

            mQuadBuffer.position(0);
            GLES20.glEnableVertexAttribArray(mLocPosition);
            GLES20.glVertexAttribPointer(mLocPosition, 2, GLES20.GL_FLOAT, false, 16, mQuadBuffer);

            mQuadBuffer.position(2);
            GLES20.glEnableVertexAttribArray(mLocTexCoord);
            GLES20.glVertexAttribPointer(mLocTexCoord, 2, GLES20.GL_FLOAT, false, 16, mQuadBuffer);

            GLES20.glDrawArrays(GLES20.GL_TRIANGLE_STRIP, 0, 4);

            GLES20.glDisableVertexAttribArray(mLocPosition);
            GLES20.glDisableVertexAttribArray(mLocTexCoord);

            EGLExt.eglPresentationTimeANDROID(mEglDisplay, mEglSurface, timestampNs);
            EGL14.eglSwapBuffers(mEglDisplay, mEglSurface);
        } catch (Throwable t) {
            Log.w(TAG, "Frame relay skipped", t);
        }
    }

    private long normalizeTimestampNs(long rawTs) {
        if (rawTs <= 0L) {
            return System.nanoTime();
        }
        if (!mClockOffsetSet) {
            long monoNow = System.nanoTime();
            long bootNow = SystemClock.elapsedRealtimeNanos();
            if (Math.abs(rawTs - monoNow) <= Math.abs(rawTs - bootNow)) {
                mClockOffsetNs = 0L;
            } else {
                mClockOffsetNs = bootNow - monoNow;
            }
            mClockOffsetSet = true;
        }
        return rawTs - mClockOffsetNs;
    }

    private int readOrientationDegrees() {
        // In 11.3 smali this invokes Luvs;->d()Ljava/lang/Object; directly.
        if (mOrientationObservable == null) {
            return 270;
        }
        try {
            Object val = mOrientationObservable.getClass().getMethod("d").invoke(mOrientationObservable);
            if (val instanceof Integer) {
                return ((Integer) val).intValue();
            }
        } catch (Throwable ignored) {
        }
        return 270;
    }

    private void releaseOnGlThread() {
        try {
            if (mSurfaceTexture != null) {
                mSurfaceTexture.setOnFrameAvailableListener(null);
            }
            if (mInputSurface != null) {
                mInputSurface.release();
                mInputSurface = null;
            }
            if (mSurfaceTexture != null) {
                mSurfaceTexture.release();
                mSurfaceTexture = null;
            }
            if (mTexId != 0) {
                int[] tex = { mTexId };
                GLES20.glDeleteTextures(1, tex, 0);
                mTexId = 0;
            }
            if (mProgram != 0) {
                GLES20.glDeleteProgram(mProgram);
                mProgram = 0;
            }
            if (mEglDisplay != null && !mEglDisplay.equals(EGL14.EGL_NO_DISPLAY)) {
                EGL14.eglMakeCurrent(
                        mEglDisplay, EGL14.EGL_NO_SURFACE, EGL14.EGL_NO_SURFACE, EGL14.EGL_NO_CONTEXT);
                if (mEglSurface != null && !mEglSurface.equals(EGL14.EGL_NO_SURFACE)) {
                    EGL14.eglDestroySurface(mEglDisplay, mEglSurface);
                }
                if (mEglContext != null && !mEglContext.equals(EGL14.EGL_NO_CONTEXT)) {
                    EGL14.eglDestroyContext(mEglDisplay, mEglContext);
                }
                EGL14.eglReleaseThread();
            }
            mEglSurface = EGL14.EGL_NO_SURFACE;
            mEglContext = EGL14.EGL_NO_CONTEXT;
            mEglDisplay = EGL14.EGL_NO_DISPLAY;
        } catch (Throwable t) {
            Log.w(TAG, "GL release error", t);
        } finally {
            if (mThread != null) {
                mThread.quitSafely();
            }
            mReleaseLatch.countDown();
        }
    }

    private EGLConfig chooseConfig(int r, int g, int b, int a, int renderableType) {
        int[] attribs = {
                EGL14.EGL_RED_SIZE, r,
                EGL14.EGL_GREEN_SIZE, g,
                EGL14.EGL_BLUE_SIZE, b,
                EGL14.EGL_ALPHA_SIZE, a,
                EGL14.EGL_RENDERABLE_TYPE, renderableType,
                EGL_RECORDABLE_ANDROID, 1,
                EGL14.EGL_NONE
        };
        EGLConfig[] configs = new EGLConfig[1];
        int[] num = new int[1];
        if (!EGL14.eglChooseConfig(mEglDisplay, attribs, 0, configs, 0, 1, num, 0) || num[0] <= 0) {
            return null;
        }
        return configs[0];
    }

    private EGLContext createContext(EGLConfig config, int clientVersion) {
        int[] attribs = { EGL14.EGL_CONTEXT_CLIENT_VERSION, clientVersion, EGL14.EGL_NONE };
        return EGL14.eglCreateContext(mEglDisplay, config, EGL14.EGL_NO_CONTEXT, attribs, 0);
    }

    private static int buildProgram(String vsSrc, String fsSrc) {
        int vs = compileShader(GLES20.GL_VERTEX_SHADER, vsSrc);
        if (vs == 0) {
            return 0;
        }
        int fs = compileShader(GLES20.GL_FRAGMENT_SHADER, fsSrc);
        if (fs == 0) {
            GLES20.glDeleteShader(vs);
            return 0;
        }
        int prog = GLES20.glCreateProgram();
        if (prog == 0) {
            GLES20.glDeleteShader(vs);
            GLES20.glDeleteShader(fs);
            return 0;
        }
        GLES20.glAttachShader(prog, vs);
        GLES20.glAttachShader(prog, fs);
        GLES20.glLinkProgram(prog);
        GLES20.glDeleteShader(vs);
        GLES20.glDeleteShader(fs);

        int[] status = new int[1];
        GLES20.glGetProgramiv(prog, GLES20.GL_LINK_STATUS, status, 0);
        if (status[0] == 0) {
            GLES20.glDeleteProgram(prog);
            return 0;
        }
        return prog;
    }

    private static int compileShader(int type, String src) {
        int shader = GLES20.glCreateShader(type);
        if (shader == 0) {
            return 0;
        }
        GLES20.glShaderSource(shader, src);
        GLES20.glCompileShader(shader);
        int[] status = new int[1];
        GLES20.glGetShaderiv(shader, GLES20.GL_COMPILE_STATUS, status, 0);
        if (status[0] == 0) {
            GLES20.glDeleteShader(shader);
            return 0;
        }
        return shader;
    }
}
