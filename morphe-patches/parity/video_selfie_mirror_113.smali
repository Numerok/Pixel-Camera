.class public final Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;
.super Ljava/lang/Object;
.implements Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;
.implements Landroid/os/Handler$Callback;


# static fields
.field private static final BY_SESSION:Ljava/util/IdentityHashMap;
.field private static final BY_TARGET:Ljava/util/IdentityHashMap;
.field private static final FRAGMENT_SHADER_ES2:Ljava/lang/String; = "#extension GL_OES_EGL_image_external : require\nprecision highp float;\nuniform samplerExternalOES uTexture;\nvarying vec2 vTexCoord;\nvoid main() {\n    gl_FragColor = texture2D(uTexture, vTexCoord);\n}\n"
.field private static final FRAGMENT_SHADER_ES3:Ljava/lang/String; = "#version 300 es\n#extension GL_OES_EGL_image_external_essl3 : require\nprecision highp float;\nuniform samplerExternalOES uTexture;\nin vec2 vTexCoord;\nout vec4 fragColor;\nvoid main() {\n    fragColor = texture(uTexture, vTexCoord);\n}\n"
.field private static final LOCK:Ljava/lang/Object;
.field private static final MSG_INIT:I = 0x1
.field private static final MSG_RELEASE:I = 0x2
.field private static final QUAD_COORDS:[F
.field private static final TAG:Ljava/lang/String; = "TomteVideoMirror"
.field private static final VERTEX_SHADER_ES2:Ljava/lang/String; = "attribute vec2 aPosition;\nattribute vec2 aTexCoord;\nuniform vec2 uFlipScale;\nvarying vec2 vTexCoord;\nvoid main() {\n    gl_Position = vec4(aPosition * uFlipScale, 0.0, 1.0);\n    vTexCoord = vec2(aTexCoord.x, 1.0 - aTexCoord.y);\n}\n"
.field private static final VERTEX_SHADER_ES3:Ljava/lang/String; = "#version 300 es\nin vec2 aPosition;\nin vec2 aTexCoord;\nuniform vec2 uFlipScale;\nout vec2 vTexCoord;\nvoid main() {\n    gl_Position = vec4(aPosition * uFlipScale, 0.0, 1.0);\n    vTexCoord = vec2(aTexCoord.x, 1.0 - aTexCoord.y);\n}\n"


# instance fields
.field private mClockOffsetNs:J
.field private mClockOffsetSet:Z
.field private volatile mClosed:Z
.field private mEglContext:Landroid/opengl/EGLContext;
.field private mEglDisplay:Landroid/opengl/EGLDisplay;
.field private mEglSurface:Landroid/opengl/EGLSurface;
.field private mHandler:Landroid/os/Handler;
.field private final mHeight:I
.field private final mInitLatch:Ljava/util/concurrent/CountDownLatch;
.field private volatile mInputSurface:Landroid/view/Surface;
.field private final mIsHdr:Z
.field private mLocFlipScale:I
.field private mLocPosition:I
.field private mLocTexCoord:I
.field private mLocTexMatrix:I
.field private mLocTexture:I
.field private final mOrientationState:Luvs;
.field private mProgram:I
.field private mQuadBuffer:Ljava/nio/FloatBuffer;
.field private final mReleaseLatch:Ljava/util/concurrent/CountDownLatch;
.field private mSurfaceTexture:Landroid/graphics/SurfaceTexture;
.field private final mTargetSurface:Landroid/view/Surface;
.field private mTexId:I
.field private final mTexMatrix:[F
.field private mThread:Landroid/os/HandlerThread;
.field private final mWidth:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/lang/Object;
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V
    sput-object v0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->LOCK:Ljava/lang/Object;

    new-instance v0, Ljava/util/IdentityHashMap;
    invoke-direct {v0}, Ljava/util/IdentityHashMap;-><init>()V
    sput-object v0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->BY_SESSION:Ljava/util/IdentityHashMap;

    new-instance v0, Ljava/util/IdentityHashMap;
    invoke-direct {v0}, Ljava/util/IdentityHashMap;-><init>()V
    sput-object v0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->BY_TARGET:Ljava/util/IdentityHashMap;

    const/16 v0, 0x10
    new-array v0, v0, [F
    fill-array-data v0, :quad_coords_data
    sput-object v0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->QUAD_COORDS:[F

    return-void

    :quad_coords_data
    .array-data 4
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
        0x0            # 0.0f
        0x0            # 0.0f
        0x3f800000     # 1.0f
        -0x40800000    # -1.0f
        0x3f800000     # 1.0f
        0x0            # 0.0f
        -0x40800000    # -1.0f
        0x3f800000     # 1.0f
        0x0            # 0.0f
        0x3f800000     # 1.0f
        0x3f800000     # 1.0f
        0x3f800000     # 1.0f
        0x3f800000     # 1.0f
        0x3f800000     # 1.0f
    .end array-data
.end method

.method private constructor <init>(Landroid/view/Surface;IIZLuvs;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mTargetSurface:Landroid/view/Surface;
    iput p2, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mWidth:I
    iput p3, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mHeight:I
    iput-boolean p4, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mIsHdr:Z
    iput-object p5, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mOrientationState:Luvs;

    const/16 v0, 0x10
    new-array v0, v0, [F
    iput-object v0, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mTexMatrix:[F

    const/4 v0, 0x1
    new-instance v1, Ljava/util/concurrent/CountDownLatch;
    invoke-direct {v1, v0}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V
    iput-object v1, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mInitLatch:Ljava/util/concurrent/CountDownLatch;

    new-instance v1, Ljava/util/concurrent/CountDownLatch;
    invoke-direct {v1, v0}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V
    iput-object v1, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mReleaseLatch:Ljava/util/concurrent/CountDownLatch;

    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;
    iput-object v0, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mEglDisplay:Landroid/opengl/EGLDisplay;

    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;
    iput-object v0, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mEglContext:Landroid/opengl/EGLContext;

    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;
    iput-object v0, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mEglSurface:Landroid/opengl/EGLSurface;

    const/4 v0, -0x1
    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mLocPosition:I
    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mLocTexCoord:I
    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mLocTexMatrix:I
    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mLocFlipScale:I
    iput v0, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mLocTexture:I

    return-void
.end method

.method public static prepareSurface(Ljava/lang/Object;Landroid/view/Surface;Ljid;Ljhz;)Landroid/view/Surface;
    .locals 9

    const/4 v0, 0x0
    if-eqz p2, :facing_known

    iget-object v1, p2, Ljid;->D:Lvky;
    sget-object v2, Lvky;->a:Lvky;
    if-ne v1, v2, :facing_known
    const/4 v0, 0x1

    :facing_known
    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->setVideoFrontFacing(Z)V

    # Always tear down any prior relay bound to this session or encoder surface first.
    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->closeExisting(Ljava/lang/Object;Landroid/view/Surface;)V

    if-eqz p1, :passthrough
    invoke-virtual {p1}, Landroid/view/Surface;->isValid()Z
    move-result v1
    if-eqz v1, :passthrough

    if-eqz v0, :passthrough

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isSelfieVideoMirrorEnabled()Z
    move-result v1
    if-eqz v1, :passthrough

    # Pixel 11+ HAL fast-path mirrors in hardware via REQUEST_MIRROR_STREAM_STATE.
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isNativeHalSelfieVideoMirrorSupported()Z
    move-result v1
    if-nez v1, :passthrough

    iget-object v1, p2, Ljid;->d:Luwu;
    if-eqz v1, :passthrough
    invoke-virtual {v1}, Luwu;->b()Landroid/util/Size;
    move-result-object v1
    if-eqz v1, :passthrough

    invoke-virtual {v1}, Landroid/util/Size;->getWidth()I
    move-result v5
    invoke-virtual {v1}, Landroid/util/Size;->getHeight()I
    move-result v6
    if-lez v5, :passthrough
    if-lez v6, :passthrough

    iget-boolean v7, p2, Ljid;->L:Z

    const/4 v8, 0x0
    if-eqz p3, :have_orient
    iget-object v8, p3, Ljhz;->r:Luvs;

    :have_orient
    new-instance v3, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;
    move-object v4, p1
    invoke-direct/range {v3 .. v8}, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;-><init>(Landroid/view/Surface;IIZLuvs;)V

    invoke-direct {v3}, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->startAndGetInputSurface()Landroid/view/Surface;
    move-result-object v1
    if-eqz v1, :failed
    invoke-virtual {v1}, Landroid/view/Surface;->isValid()Z
    move-result v2
    if-eqz v2, :failed

    sget-object v2, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->LOCK:Ljava/lang/Object;
    monitor-enter v2
    :try_start_put
    if-eqz p0, :skip_sess_put
    sget-object v0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->BY_SESSION:Ljava/util/IdentityHashMap;
    invoke-virtual {v0, p0, v3}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :skip_sess_put
    sget-object v0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->BY_TARGET:Ljava/util/IdentityHashMap;
    invoke-virtual {v0, p1, v3}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    monitor-exit v2
    :try_end_put
    .catchall {:try_start_put .. :try_end_put} :catch_put
    return-object v1

    :catch_put
    move-exception v0
    monitor-exit v2
    throw v0

    :failed
    invoke-virtual {v3}, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->closeSync()V

    :passthrough
    return-object p1
.end method

.method public static closeForSession(Ljava/lang/Object;)V
    .locals 4

    if-nez p0, :has_session
    return-void

    :has_session
    sget-object v0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->LOCK:Ljava/lang/Object;
    monitor-enter v0
    :try_start_close
    sget-object v1, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->BY_SESSION:Ljava/util/IdentityHashMap;
    invoke-virtual {v1, p0}, Ljava/util/IdentityHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;
    if-eqz v1, :exit_lock

    sget-object v2, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->BY_TARGET:Ljava/util/IdentityHashMap;
    iget-object v3, v1, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mTargetSurface:Landroid/view/Surface;
    invoke-virtual {v2, v3}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    if-ne v2, v1, :exit_lock
    sget-object v2, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->BY_TARGET:Ljava/util/IdentityHashMap;
    invoke-virtual {v2, v3}, Ljava/util/IdentityHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :exit_lock
    monitor-exit v0
    :try_end_close
    .catchall {:try_start_close .. :try_end_close} :catch_close

    if-eqz v1, :done
    invoke-virtual {v1}, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->closeSync()V

    :done
    return-void

    :catch_close
    move-exception v1
    monitor-exit v0
    throw v1
.end method

.method private static closeExisting(Ljava/lang/Object;Landroid/view/Surface;)V
    .locals 5

    const/4 v1, 0x0
    const/4 v2, 0x0

    sget-object v0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->LOCK:Ljava/lang/Object;
    monitor-enter v0
    :try_start_ex
    if-eqz p0, :check_target
    sget-object v3, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->BY_SESSION:Ljava/util/IdentityHashMap;
    invoke-virtual {v3, p0}, Ljava/util/IdentityHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;
    if-eqz v1, :check_target
    sget-object v3, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->BY_TARGET:Ljava/util/IdentityHashMap;
    iget-object v4, v1, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mTargetSurface:Landroid/view/Surface;
    invoke-virtual {v3, v4}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v3
    if-ne v3, v1, :check_target
    sget-object v3, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->BY_TARGET:Ljava/util/IdentityHashMap;
    invoke-virtual {v3, v4}, Ljava/util/IdentityHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :check_target
    if-eqz p1, :exit_ex
    sget-object v3, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->BY_TARGET:Ljava/util/IdentityHashMap;
    invoke-virtual {v3, p1}, Ljava/util/IdentityHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;
    if-eqz v2, :exit_ex
    sget-object v3, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->BY_SESSION:Ljava/util/IdentityHashMap;
    invoke-virtual {v3}, Ljava/util/IdentityHashMap;->values()Ljava/util/Collection;
    move-result-object v3
    invoke-interface {v3, v2}, Ljava/util/Collection;->remove(Ljava/lang/Object;)Z

    :exit_ex
    monitor-exit v0
    :try_end_ex
    .catchall {:try_start_ex .. :try_end_ex} :catch_ex

    if-eqz v1, :close_r2
    invoke-virtual {v1}, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->closeSync()V

    :close_r2
    if-eqz v2, :done_ex
    if-eq v2, v1, :done_ex
    invoke-virtual {v2}, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->closeSync()V

    :done_ex
    return-void

    :catch_ex
    move-exception v1
    monitor-exit v0
    throw v1
.end method

.method private startAndGetInputSurface()Landroid/view/Surface;
    .locals 5

    :try_start_0
    new-instance v0, Landroid/os/HandlerThread;
    const-string v1, "TomteVideoMirrorRelay"
    const/4 v2, -0x4
    invoke-direct {v0, v1, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V
    iput-object v0, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mThread:Landroid/os/HandlerThread;
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;
    move-result-object v0
    new-instance v1, Landroid/os/Handler;
    invoke-direct {v1, v0, p0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V
    iput-object v1, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mHandler:Landroid/os/Handler;

    const/4 v0, 0x1
    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mInitLatch:Ljava/util/concurrent/CountDownLatch;
    const-wide/16 v1, 0x7d0
    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;
    invoke-virtual {v0, v1, v2, v3}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mInputSurface:Landroid/view/Surface;
    return-object v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0
    const-string v1, "TomteVideoMirror"
    const-string v2, "Failed to start mirror relay"
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    const/4 v0, 0x0
    return-object v0
.end method

.method public closeSync()V
    .locals 5

    iget-boolean v0, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mClosed:Z
    if-eqz v0, :not_closed
    return-void

    :not_closed
    const/4 v0, 0x1
    iput-boolean v0, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mClosed:Z

    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mHandler:Landroid/os/Handler;
    if-eqz v0, :done

    :try_start_0
    const/4 v1, 0x2
    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z
    move-result v1
    if-eqz v1, :done

    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mReleaseLatch:Ljava/util/concurrent/CountDownLatch;
    const-wide/16 v1, 0x3e8
    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;
    invoke-virtual {v0, v1, v2, v3}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :done
    return-void

    :catch_0
    move-exception v0
    const-string v1, "TomteVideoMirror"
    const-string v2, "Error waiting for relay release"
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)Z
    .locals 3

    iget v0, p1, Landroid/os/Message;->what:I
    const/4 v1, 0x1
    if-ne v0, v1, :check_release
    invoke-direct {p0}, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->initOnGlThread()V
    return v1

    :check_release
    const/4 v2, 0x2
    if-ne v0, v2, :unhandled
    invoke-direct {p0}, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->releaseOnGlThread()V
    return v1

    :unhandled
    const/4 v0, 0x0
    return v0
.end method

.method private initOnGlThread()V
    .locals 12

    :try_start_init
    const/4 v0, 0x0
    invoke-static {v0}, Landroid/opengl/EGL14;->eglGetDisplay(I)Landroid/opengl/EGLDisplay;
    move-result-object v1
    iput-object v1, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mEglDisplay:Landroid/opengl/EGLDisplay;
    if-eqz v1, :finally_init
    sget-object v2, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;
    invoke-virtual {v1, v2}, Landroid/opengl/EGLDisplay;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :finally_init

    const/4 v2, 0x2
    new-array v3, v2, [I
    const/4 v4, 0x0
    const/4 v6, 0x1
    move-object v2, v1
    move-object v5, v3
    invoke-static/range {v2 .. v6}, Landroid/opengl/EGL14;->eglInitialize(Landroid/opengl/EGLDisplay;[II[II)Z
    move-result v2
    if-eqz v2, :finally_init

    # v9 = useEs3 (boolean)
    const/4 v9, 0x0

    iget-boolean v2, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mIsHdr:Z
    if-eqz v2, :try_es2

    # 10-bit HLG ES3 path for HDR video
    const/16 v3, 0xa
    const/16 v4, 0xa
    const/16 v5, 0xa
    const/4 v6, 0x2
    const/16 v7, 0x40
    move-object v2, p0
    invoke-direct/range {v2 .. v7}, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->chooseConfig(IIIII)Landroid/opengl/EGLConfig;
    move-result-object v3
    if-eqz v3, :try_es2

    const/4 v2, 0x3
    invoke-direct {p0, v3, v2}, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->createContext(Landroid/opengl/EGLConfig;I)Landroid/opengl/EGLContext;
    move-result-object v2
    iput-object v2, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mEglContext:Landroid/opengl/EGLContext;
    if-eqz v2, :reset_es3_ctx
    sget-object v4, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;
    invoke-virtual {v2, v4}, Landroid/opengl/EGLContext;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-nez v4, :reset_es3_ctx

    # Try BT.2020 HLG window surface colorspace first
    const/4 v4, 0x3
    new-array v5, v4, [I
    const/4 v4, 0x0
    const/16 v6, 0x309d
    aput v6, v5, v4
    const/4 v4, 0x1
    const/16 v6, 0x3540
    aput v6, v5, v4
    const/4 v4, 0x2
    const/16 v6, 0x3038
    aput v6, v5, v4

    iget-object v4, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mTargetSurface:Landroid/view/Surface;
    const/4 v6, 0x0
    move-object v2, v1
    invoke-static/range {v2 .. v6}, Landroid/opengl/EGL14;->eglCreateWindowSurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;Ljava/lang/Object;[II)Landroid/opengl/EGLSurface;
    move-result-object v2
    iput-object v2, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mEglSurface:Landroid/opengl/EGLSurface;

    if-eqz v2, :try_hdr_plain_surf
    sget-object v4, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;
    invoke-virtual {v2, v4}, Landroid/opengl/EGLSurface;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :es3_ready

    :try_hdr_plain_surf
    const/4 v4, 0x1
    new-array v5, v4, [I
    const/4 v4, 0x0
    const/16 v6, 0x3038
    aput v6, v5, v4
    iget-object v4, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mTargetSurface:Landroid/view/Surface;
    const/4 v6, 0x0
    move-object v2, v1
    invoke-static/range {v2 .. v6}, Landroid/opengl/EGL14;->eglCreateWindowSurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;Ljava/lang/Object;[II)Landroid/opengl/EGLSurface;
    move-result-object v2
    iput-object v2, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mEglSurface:Landroid/opengl/EGLSurface;
    if-eqz v2, :destroy_es3_ctx
    sget-object v4, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;
    invoke-virtual {v2, v4}, Landroid/opengl/EGLSurface;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-nez v4, :destroy_es3_ctx

    :es3_ready
    const/4 v9, 0x1
    goto :make_current

    :destroy_es3_ctx
    iget-object v2, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mEglContext:Landroid/opengl/EGLContext;
    invoke-static {v1, v2}, Landroid/opengl/EGL14;->eglDestroyContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLContext;)Z

    :reset_es3_ctx
    sget-object v2, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;
    iput-object v2, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mEglContext:Landroid/opengl/EGLContext;
    sget-object v2, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;
    iput-object v2, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mEglSurface:Landroid/opengl/EGLSurface;

    :try_es2
    # Standard 8-bit ES2 path (SDR or fallback)
    const/16 v3, 0x8
    const/16 v4, 0x8
    const/16 v5, 0x8
    const/16 v6, 0x8
    const/4 v7, 0x4
    move-object v2, p0
    invoke-direct/range {v2 .. v7}, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->chooseConfig(IIIII)Landroid/opengl/EGLConfig;
    move-result-object v3
    if-eqz v3, :finally_init

    const/4 v2, 0x2
    invoke-direct {p0, v3, v2}, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->createContext(Landroid/opengl/EGLConfig;I)Landroid/opengl/EGLContext;
    move-result-object v2
    iput-object v2, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mEglContext:Landroid/opengl/EGLContext;
    if-eqz v2, :finally_init
    sget-object v4, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;
    invoke-virtual {v2, v4}, Landroid/opengl/EGLContext;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-nez v4, :finally_init

    const/4 v4, 0x1
    new-array v5, v4, [I
    const/4 v4, 0x0
    const/16 v6, 0x3038
    aput v6, v5, v4
    iget-object v4, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mTargetSurface:Landroid/view/Surface;
    const/4 v6, 0x0
    move-object v2, v1
    invoke-static/range {v2 .. v6}, Landroid/opengl/EGL14;->eglCreateWindowSurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;Ljava/lang/Object;[II)Landroid/opengl/EGLSurface;
    move-result-object v2
    iput-object v2, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mEglSurface:Landroid/opengl/EGLSurface;
    if-eqz v2, :finally_init
    sget-object v4, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;
    invoke-virtual {v2, v4}, Landroid/opengl/EGLSurface;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-nez v4, :finally_init

    :make_current
    iget-object v2, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mEglSurface:Landroid/opengl/EGLSurface;
    iget-object v3, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mEglContext:Landroid/opengl/EGLContext;
    invoke-static {v1, v2, v2, v3}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z
    move-result v2
    if-eqz v2, :finally_init

    if-eqz v9, :build_es2_prog
    const-string v2, "#version 300 es\nin vec2 aPosition;\nin vec2 aTexCoord;\nuniform vec2 uFlipScale;\nout vec2 vTexCoord;\nvoid main() {\n    gl_Position = vec4(aPosition * uFlipScale, 0.0, 1.0);\n    vTexCoord = vec2(aTexCoord.x, 1.0 - aTexCoord.y);\n}\n"
    const-string v3, "#version 300 es\n#extension GL_OES_EGL_image_external_essl3 : require\nprecision highp float;\nuniform samplerExternalOES uTexture;\nin vec2 vTexCoord;\nout vec4 fragColor;\nvoid main() {\n    fragColor = texture(uTexture, vTexCoord);\n}\n"
    invoke-static {v2, v3}, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->buildProgram(Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    iput v2, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mProgram:I
    if-nez v2, :prog_ready

    :build_es2_prog
    const-string v2, "attribute vec2 aPosition;\nattribute vec2 aTexCoord;\nuniform vec2 uFlipScale;\nvarying vec2 vTexCoord;\nvoid main() {\n    gl_Position = vec4(aPosition * uFlipScale, 0.0, 1.0);\n    vTexCoord = vec2(aTexCoord.x, 1.0 - aTexCoord.y);\n}\n"
    const-string v3, "#extension GL_OES_EGL_image_external : require\nprecision highp float;\nuniform samplerExternalOES uTexture;\nvarying vec2 vTexCoord;\nvoid main() {\n    gl_FragColor = texture2D(uTexture, vTexCoord);\n}\n"
    invoke-static {v2, v3}, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->buildProgram(Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    iput v2, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mProgram:I
    if-eqz v2, :finally_init

    :prog_ready
    const-string v3, "aPosition"
    invoke-static {v2, v3}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I
    move-result v3
    iput v3, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mLocPosition:I

    const-string v3, "aTexCoord"
    invoke-static {v2, v3}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I
    move-result v3
    iput v3, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mLocTexCoord:I

    const-string v3, "uTexMatrix"
    invoke-static {v2, v3}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I
    move-result v3
    iput v3, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mLocTexMatrix:I

    const-string v3, "uFlipScale"
    invoke-static {v2, v3}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I
    move-result v3
    iput v3, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mLocFlipScale:I

    const-string v3, "uTexture"
    invoke-static {v2, v3}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I
    move-result v3
    iput v3, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mLocTexture:I

    const/16 v2, 0x40
    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;
    move-result-object v2
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;
    move-result-object v3
    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;
    move-result-object v2
    sget-object v3, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->QUAD_COORDS:[F
    invoke-virtual {v2, v3}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;
    const/4 v3, 0x0
    invoke-virtual {v2, v3}, Ljava/nio/Buffer;->position(I)Ljava/nio/Buffer;
    iput-object v2, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mQuadBuffer:Ljava/nio/FloatBuffer;

    const/4 v2, 0x1
    new-array v4, v2, [I
    invoke-static {v2, v4, v3}, Landroid/opengl/GLES20;->glGenTextures(I[II)V
    aget v2, v4, v3
    iput v2, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mTexId:I

    const v3, 0x8d65
    invoke-static {v3, v2}, Landroid/opengl/GLES20;->glBindTexture(II)V
    const/16 v4, 0x2801
    const/16 v5, 0x2601
    invoke-static {v3, v4, v5}, Landroid/opengl/GLES20;->glTexParameteri(III)V
    const/16 v4, 0x2800
    invoke-static {v3, v4, v5}, Landroid/opengl/GLES20;->glTexParameteri(III)V
    const/16 v4, 0x2802
    const v5, 0x812f
    invoke-static {v3, v4, v5}, Landroid/opengl/GLES20;->glTexParameteri(III)V
    const/16 v4, 0x2803
    invoke-static {v3, v4, v5}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    new-instance v3, Landroid/graphics/SurfaceTexture;
    invoke-direct {v3, v2}, Landroid/graphics/SurfaceTexture;-><init>(I)V
    iput-object v3, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mSurfaceTexture:Landroid/graphics/SurfaceTexture;

    iget v2, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mWidth:I
    iget v4, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mHeight:I
    invoke-virtual {v3, v2, v4}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    iget-object v2, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mHandler:Landroid/os/Handler;
    invoke-virtual {v3, p0, v2}, Landroid/graphics/SurfaceTexture;->setOnFrameAvailableListener(Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;Landroid/os/Handler;)V

    new-instance v2, Landroid/view/Surface;
    invoke-direct {v2, v3}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V
    iput-object v2, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mInputSurface:Landroid/view/Surface;
    :try_end_init
    .catch Ljava/lang/Throwable; {:try_start_init .. :try_end_init} :catch_init

    :finally_init
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mInitLatch:Ljava/util/concurrent/CountDownLatch;
    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V
    return-void

    :catch_init
    move-exception v0
    const-string v1, "TomteVideoMirror"
    const-string v2, "GL init failed"
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    const/4 v0, 0x0
    iput-object v0, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mInputSurface:Landroid/view/Surface;
    goto :finally_init
.end method

.method public onFrameAvailable(Landroid/graphics/SurfaceTexture;)V
    .locals 11

    iget-boolean v0, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mClosed:Z
    if-nez v0, :done

    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mEglSurface:Landroid/opengl/EGLSurface;
    if-eqz v0, :done
    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;
    invoke-virtual {v0, v1}, Landroid/opengl/EGLSurface;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :done

    :try_start_frame
    invoke-virtual {p1}, Landroid/graphics/SurfaceTexture;->updateTexImage()V
    invoke-virtual {p1}, Landroid/graphics/SurfaceTexture;->getTimestamp()J
    move-result-wide v8
    invoke-direct {p0, v8, v9}, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->normalizeTimestampNs(J)J
    move-result-wide v8

    invoke-direct {p0}, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->readOrientationDegrees()I
    move-result v1
    rem-int/lit16 v1, v1, 0xb4
    if-nez v1, :portrait_flip

    # Landscape (0 or 180): mirror along buffer X axis
    const/high16 v1, -0x40800000    # -1.0f
    const/high16 v2, 0x3f800000     # 1.0f
    goto :apply_draw

    :portrait_flip
    # Portrait (90 or 270): mirror along buffer Y axis (horizontal after player rotation)
    const/high16 v1, 0x3f800000     # 1.0f
    const/high16 v2, -0x40800000    # -1.0f

    :apply_draw
    const/4 v3, 0x0
    iget v4, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mWidth:I
    iget v5, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mHeight:I
    invoke-static {v3, v3, v4, v5}, Landroid/opengl/GLES20;->glViewport(IIII)V

    iget v4, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mProgram:I
    invoke-static {v4}, Landroid/opengl/GLES20;->glUseProgram(I)V

    const v4, 0x84c0
    invoke-static {v4}, Landroid/opengl/GLES20;->glActiveTexture(I)V
    const v4, 0x8d65
    iget v5, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mTexId:I
    invoke-static {v4, v5}, Landroid/opengl/GLES20;->glBindTexture(II)V

    iget v4, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mLocTexture:I
    invoke-static {v4, v3}, Landroid/opengl/GLES20;->glUniform1i(II)V

    iget v4, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mLocFlipScale:I
    invoke-static {v4, v1, v2}, Landroid/opengl/GLES20;->glUniform2f(IFF)V

    iget-object v6, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mQuadBuffer:Ljava/nio/FloatBuffer;
    const/4 v1, 0x0
    invoke-virtual {v6, v1}, Ljava/nio/Buffer;->position(I)Ljava/nio/Buffer;

    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mLocPosition:I
    invoke-static {v1}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V
    const/4 v2, 0x2
    const/16 v3, 0x1406
    const/4 v4, 0x0
    const/16 v5, 0x10
    invoke-static/range {v1 .. v6}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    const/4 v1, 0x2
    invoke-virtual {v6, v1}, Ljava/nio/Buffer;->position(I)Ljava/nio/Buffer;

    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mLocTexCoord:I
    invoke-static {v1}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V
    invoke-static/range {v1 .. v6}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    const/4 v1, 0x5
    const/4 v2, 0x0
    const/4 v3, 0x4
    invoke-static {v1, v2, v3}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mLocPosition:I
    invoke-static {v1}, Landroid/opengl/GLES20;->glDisableVertexAttribArray(I)V
    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mLocTexCoord:I
    invoke-static {v1}, Landroid/opengl/GLES20;->glDisableVertexAttribArray(I)V

    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mEglDisplay:Landroid/opengl/EGLDisplay;
    invoke-static {v1, v0, v8, v9}, Landroid/opengl/EGLExt;->eglPresentationTimeANDROID(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;J)Z
    invoke-static {v1, v0}, Landroid/opengl/EGL14;->eglSwapBuffers(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)Z
    :try_end_frame
    .catch Ljava/lang/Throwable; {:try_start_frame .. :try_end_frame} :catch_frame

    :done
    return-void

    :catch_frame
    move-exception v0
    const-string v1, "TomteVideoMirror"
    const-string v2, "Frame relay skipped"
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    return-void
.end method

.method private normalizeTimestampNs(J)J
    .locals 8

    const-wide/16 v0, 0x0
    cmp-long v2, p1, v0
    if-gtz v2, :check_offset
    invoke-static {}, Ljava/lang/System;->nanoTime()J
    move-result-wide v0
    return-wide v0

    :check_offset
    iget-boolean v0, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mClockOffsetSet:Z
    if-nez v0, :apply_offset

    invoke-static {}, Ljava/lang/System;->nanoTime()J
    move-result-wide v0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J
    move-result-wide v2

    sub-long v4, p1, v0
    invoke-static {v4, v5}, Ljava/lang/Math;->abs(J)J
    move-result-wide v4

    sub-long v6, p1, v2
    invoke-static {v6, v7}, Ljava/lang/Math;->abs(J)J
    move-result-wide v6

    cmp-long v4, v4, v6
    if-lez v4, :already_mono

    sub-long v2, v2, v0
    iput-wide v2, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mClockOffsetNs:J
    goto :mark_set

    :already_mono
    const-wide/16 v2, 0x0
    iput-wide v2, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mClockOffsetNs:J

    :mark_set
    const/4 v0, 0x1
    iput-boolean v0, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mClockOffsetSet:Z

    :apply_offset
    iget-wide v0, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mClockOffsetNs:J
    sub-long v0, p1, v0
    return-wide v0
.end method

.method private readOrientationDegrees()I
    .locals 2

    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mOrientationState:Luvs;
    if-eqz v0, :default_portrait

    :try_start_0
    invoke-interface {v0}, Luvs;->d()Ljava/lang/Object;
    move-result-object v0
    instance-of v1, v0, Ljava/lang/Integer;
    if-eqz v1, :default_portrait
    check-cast v0, Ljava/lang/Integer;
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I
    move-result v0
    return v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :default_portrait
    const/16 v0, 0x10e
    return v0
.end method

.method private releaseOnGlThread()V
    .locals 5

    :try_start_rel
    const/4 v0, 0x0

    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mSurfaceTexture:Landroid/graphics/SurfaceTexture;
    if-eqz v1, :rel_surf
    invoke-virtual {v1, v0}, Landroid/graphics/SurfaceTexture;->setOnFrameAvailableListener(Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;)V

    :rel_surf
    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mInputSurface:Landroid/view/Surface;
    if-eqz v1, :rel_st
    invoke-virtual {v1}, Landroid/view/Surface;->release()V
    iput-object v0, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mInputSurface:Landroid/view/Surface;

    :rel_st
    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mSurfaceTexture:Landroid/graphics/SurfaceTexture;
    if-eqz v1, :rel_tex
    invoke-virtual {v1}, Landroid/graphics/SurfaceTexture;->release()V
    iput-object v0, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mSurfaceTexture:Landroid/graphics/SurfaceTexture;

    :rel_tex
    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mTexId:I
    const/4 v2, 0x0
    if-eqz v1, :rel_prog
    const/4 v3, 0x1
    new-array v4, v3, [I
    aput v1, v4, v2
    invoke-static {v3, v4, v2}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V
    iput v2, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mTexId:I

    :rel_prog
    iget v1, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mProgram:I
    if-eqz v1, :rel_egl
    invoke-static {v1}, Landroid/opengl/GLES20;->glDeleteProgram(I)V
    iput v2, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mProgram:I

    :rel_egl
    iget-object v1, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mEglDisplay:Landroid/opengl/EGLDisplay;
    if-eqz v1, :clear_egl_fields
    sget-object v2, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;
    invoke-virtual {v1, v2}, Landroid/opengl/EGLDisplay;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :clear_egl_fields

    sget-object v2, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;
    sget-object v3, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;
    invoke-static {v1, v2, v2, v3}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    iget-object v4, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mEglSurface:Landroid/opengl/EGLSurface;
    if-eqz v4, :destroy_ctx
    invoke-virtual {v4, v2}, Landroid/opengl/EGLSurface;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :destroy_ctx
    invoke-static {v1, v4}, Landroid/opengl/EGL14;->eglDestroySurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)Z

    :destroy_ctx
    iget-object v4, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mEglContext:Landroid/opengl/EGLContext;
    if-eqz v4, :rel_thread
    invoke-virtual {v4, v3}, Landroid/opengl/EGLContext;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :rel_thread
    invoke-static {v1, v4}, Landroid/opengl/EGL14;->eglDestroyContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLContext;)Z

    :rel_thread
    invoke-static {}, Landroid/opengl/EGL14;->eglReleaseThread()Z

    :clear_egl_fields
    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;
    iput-object v1, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mEglSurface:Landroid/opengl/EGLSurface;
    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;
    iput-object v1, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mEglContext:Landroid/opengl/EGLContext;
    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;
    iput-object v1, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mEglDisplay:Landroid/opengl/EGLDisplay;
    :try_end_rel
    .catch Ljava/lang/Throwable; {:try_start_rel .. :try_end_rel} :catch_rel

    :finally_rel
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mThread:Landroid/os/HandlerThread;
    if-eqz v0, :count_rel
    invoke-virtual {v0}, Landroid/os/HandlerThread;->quitSafely()Z

    :count_rel
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mReleaseLatch:Ljava/util/concurrent/CountDownLatch;
    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V
    return-void

    :catch_rel
    move-exception v0
    const-string v1, "TomteVideoMirror"
    const-string v2, "GL release error"
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    goto :finally_rel
.end method

.method private chooseConfig(IIIII)Landroid/opengl/EGLConfig;
    .locals 10

    const/16 v0, 0xd
    new-array v1, v0, [I
    const/4 v2, 0x0
    const/16 v0, 0x3024
    aput v0, v1, v2
    const/4 v0, 0x1
    aput p1, v1, v0
    const/4 v0, 0x2
    const/16 v3, 0x3023
    aput v3, v1, v0
    const/4 v0, 0x3
    aput p2, v1, v0
    const/4 v0, 0x4
    const/16 v3, 0x3022
    aput v3, v1, v0
    const/4 v0, 0x5
    aput p3, v1, v0
    const/4 v0, 0x6
    const/16 v3, 0x3021
    aput v3, v1, v0
    const/4 v0, 0x7
    aput p4, v1, v0
    const/16 v0, 0x8
    const/16 v3, 0x3040
    aput v3, v1, v0
    const/16 v0, 0x9
    aput p5, v1, v0
    const/16 v0, 0xa
    const/16 v3, 0x3142
    aput v3, v1, v0
    const/16 v0, 0xb
    const/4 v3, 0x1
    aput v3, v1, v0
    const/16 v0, 0xc
    const/16 v3, 0x3038
    aput v3, v1, v0

    const/4 v5, 0x1
    new-array v3, v5, [Landroid/opengl/EGLConfig;
    new-array v6, v5, [I
    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mEglDisplay:Landroid/opengl/EGLDisplay;
    const/4 v4, 0x0
    const/4 v7, 0x0
    invoke-static/range {v0 .. v7}, Landroid/opengl/EGL14;->eglChooseConfig(Landroid/opengl/EGLDisplay;[II[Landroid/opengl/EGLConfig;II[II)Z
    move-result v8
    if-eqz v8, :no_cfg
    aget v8, v6, v2
    if-lez v8, :no_cfg
    aget-object v8, v3, v2
    return-object v8

    :no_cfg
    const/4 v8, 0x0
    return-object v8
.end method

.method private createContext(Landroid/opengl/EGLConfig;I)Landroid/opengl/EGLContext;
    .locals 5

    const/4 v0, 0x3
    new-array v3, v0, [I
    const/4 v4, 0x0
    const/16 v0, 0x3098
    aput v0, v3, v4
    const/4 v0, 0x1
    aput p2, v3, v0
    const/4 v0, 0x2
    const/16 v1, 0x3038
    aput v1, v3, v0

    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->mEglDisplay:Landroid/opengl/EGLDisplay;
    move-object v1, p1
    sget-object v2, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;
    invoke-static/range {v0 .. v4}, Landroid/opengl/EGL14;->eglCreateContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;Landroid/opengl/EGLContext;[II)Landroid/opengl/EGLContext;
    move-result-object v0
    return-object v0
.end method

.method private static buildProgram(Ljava/lang/String;Ljava/lang/String;)I
    .locals 5

    const v0, 0x8b31
    invoke-static {v0, p0}, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->compileShader(ILjava/lang/String;)I
    move-result v0
    if-nez v0, :have_vs
    const/4 v0, 0x0
    return v0

    :have_vs
    const v1, 0x8b30
    invoke-static {v1, p1}, Lcom/google/android/patch/cameralooks/TomteVideoMirrorRelay;->compileShader(ILjava/lang/String;)I
    move-result v1
    if-nez v1, :have_fs
    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteShader(I)V
    const/4 v0, 0x0
    return v0

    :have_fs
    invoke-static {}, Landroid/opengl/GLES20;->glCreateProgram()I
    move-result v2
    if-nez v2, :have_prog
    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteShader(I)V
    invoke-static {v1}, Landroid/opengl/GLES20;->glDeleteShader(I)V
    const/4 v0, 0x0
    return v0

    :have_prog
    invoke-static {v2, v0}, Landroid/opengl/GLES20;->glAttachShader(II)V
    invoke-static {v2, v1}, Landroid/opengl/GLES20;->glAttachShader(II)V
    invoke-static {v2}, Landroid/opengl/GLES20;->glLinkProgram(I)V
    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteShader(I)V
    invoke-static {v1}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    const/4 v3, 0x1
    new-array v3, v3, [I
    const v4, 0x8b82
    const/4 v0, 0x0
    invoke-static {v2, v4, v3, v0}, Landroid/opengl/GLES20;->glGetProgramiv(II[II)V
    aget v3, v3, v0
    if-nez v3, :ok_prog
    invoke-static {v2}, Landroid/opengl/GLES20;->glDeleteProgram(I)V
    return v0

    :ok_prog
    return v2
.end method

.method private static compileShader(ILjava/lang/String;)I
    .locals 4

    invoke-static {p0}, Landroid/opengl/GLES20;->glCreateShader(I)I
    move-result v0
    const/4 v1, 0x0
    if-nez v0, :have_shader
    return v1

    :have_shader
    invoke-static {v0, p1}, Landroid/opengl/GLES20;->glShaderSource(ILjava/lang/String;)V
    invoke-static {v0}, Landroid/opengl/GLES20;->glCompileShader(I)V

    const/4 v2, 0x1
    new-array v2, v2, [I
    const v3, 0x8b81
    invoke-static {v0, v3, v2, v1}, Landroid/opengl/GLES20;->glGetShaderiv(II[II)V
    aget v2, v2, v1
    if-nez v2, :ok_shader
    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteShader(I)V
    return v1

    :ok_shader
    return v0
.end method
