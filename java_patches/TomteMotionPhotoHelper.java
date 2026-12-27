package com.google.android.patch.cameralooks;

import android.hardware.Sensor;
import android.hardware.SensorEvent;
import android.hardware.camera2.CaptureRequest;
import android.util.Log;
import android.util.Size;
import java.lang.ref.WeakReference;
import java.util.UUID;
import java.util.WeakHashMap;

/**
 * Runtime helper for the modular Motion Photo Suite (Pixel Camera 11.3).
 * Reference Java implementation matching motion_photo_113.smali.
 * Zero inner classes. Pure ASCII.
 */
public final class TomteMotionPhotoHelper {
    private static final String LOG_TAG = "TomteMP";
    private static final String PATCH_AUDIO = "motion_photo_audio";
    private static final String PATCH_QUALITY = "motion_photo_quality";
    private static final String PATCH_LENGTH = "motion_photo_length";
    private static final String PATCH_STABILIZATION = "motion_photo_stabilization";
    private static final String PATCH_RAPID_SHOTS = "motion_photo_rapid_shots";
    private static final String PATCH_TILT_STOP = "motion_photo_tilt_stop";
    private static final String PATCH_CONTINUOUS_META = "motion_photo_continuous_metadata";

    private static final String PREF_AUDIO = "pref_motion_photo_audio_key";
    private static final String PREF_RES = "pref_motion_photo_res_key";
    private static final String PREF_BITRATE = "pref_motion_photo_bitrate_key";
    private static final String PREF_PRE = "pref_motion_photo_pre_key";
    private static final String PREF_POST = "pref_motion_photo_post_key";
    private static final String PREF_STAB = "pref_motion_photo_stab_key";
    private static final String PREF_RAPID = "pref_motion_photo_rapid_key";
    private static final String PREF_STOP_ON_TILT = "pref_motion_photo_stop_on_tilt_key";

    private static final String GCAMERA_NS = "http://ns.google.com/photos/1.0/camera/";

    private static final long DEFAULT_PRE_US = 1_500_000L;
    private static final long DEFAULT_POST_NS = 1_500_000_000L;
    private static final long DEFAULT_TOTAL_MAX_US = 3_000_000L;
    private static final long STOCK_AUDIO_GRACE_US = 66_666L;
    private static final long ACTIVE_AUDIO_GRACE_US = 66_666L;
    private static final long LONGSHOT_AUDIO_GRACE_US = 666_666L;
    private static final int DEFAULT_PRE_FRAMES = 45;
    private static final int MAX_PRE_FRAMES = 96;

    private static volatile String sSessionId;
    private static final WeakHashMap<Object, String> sShotSessionIds = new WeakHashMap<>();
    private static volatile WeakReference<Object> sActiveSamplerRef;
    private static volatile boolean sHasAccel;
    private static volatile float sCurrentGz;
    private static volatile boolean sHasShutterGz;
    private static volatile float sShutterGz;

    private TomteMotionPhotoHelper() {
    }

    private static boolean getBooleanPref(String key, boolean defaultValue) {
        try {
            Object val = TomteInitHelper.getPrefEntry(key);
            if (val == null) {
                return defaultValue;
            }
            if (val instanceof Boolean) {
                return ((Boolean) val).booleanValue();
            }
            if (val instanceof CharSequence) {
                String s = val.toString();
                if ("1".equals(s) || "true".equalsIgnoreCase(s)) {
                    return true;
                }
                if ("0".equals(s) || "false".equalsIgnoreCase(s)) {
                    return false;
                }
            } else if (val instanceof Number) {
                return ((Number) val).intValue() != 0;
            }
        } catch (Throwable ignored) {
        }
        return defaultValue;
    }

    private static String getStringPref(String key, String defaultValue) {
        try {
            Object val = TomteInitHelper.getPrefEntry(key);
            if (val instanceof CharSequence) {
                String s = val.toString().trim();
                if (!s.isEmpty()) {
                    return s;
                }
            }
        } catch (Throwable ignored) {
        }
        return defaultValue;
    }

    // ---- Audio ----

    public static boolean isAudioEnabled() {
        try {
            if (!TomteInitHelper.isPatchEnabled(PATCH_AUDIO)) {
                return false;
            }
            return getBooleanPref(PREF_AUDIO, false);
        } catch (Throwable ignored) {
            return false;
        }
    }

    public static boolean shouldStartRegularShotAudio() {
        boolean enabled = isAudioEnabled();
        Log.i(LOG_TAG, enabled
                ? "Lohl.a regular MP audioEnabled=true"
                : "Lohl.a regular MP audioEnabled=false");
        return enabled;
    }

    public static boolean shouldKeepAudioForRegularShot() {
        boolean enabled = isAudioEnabled();
        Log.i(LOG_TAG, enabled
                ? "oin.c regular MP audioEnabled=true"
                : "oin.c regular MP audioEnabled=false");
        return enabled;
    }

    public static long getAudioTailGraceUs(boolean isLongShot) {
        if (isLongShot) {
            return LONGSHOT_AUDIO_GRACE_US;
        }
        return isAudioEnabled() ? ACTIVE_AUDIO_GRACE_US : STOCK_AUDIO_GRACE_US;
    }

    public static void onAudioSessionStart(Object samplerOptional) {
        try {
            // In 11.3 smali: samplerOptional is Lymt<Lmig;>.
            if (samplerOptional == null) {
                Log.i(LOG_TAG, "onAudioSessionStart: samplerOptional is null");
                return;
            }
            // smali checks ((Lymt) samplerOptional).h() then .c() -> Lmig.
            // Always cache WeakReference<Lmig> even when audio is currently off.
            sActiveSamplerRef = new WeakReference<>(samplerOptional);
            if (isAudioEnabled()) {
                Log.i(LOG_TAG, "onAudioSessionStart: cached sampler, starting mig.a()");
                // mig.a();
            } else {
                Log.i(LOG_TAG, "onAudioSessionStart: cached sampler (audio disabled)");
            }
        } catch (Throwable t) {
            Log.w(LOG_TAG, "onAudioSessionStart failed", t);
        }
    }

    public static void onAudioSessionClose(Object samplerOptional) {
        try {
            WeakReference<Object> ref = sActiveSamplerRef;
            Object active = ref != null ? ref.get() : null;
            if (active != null && (samplerOptional == null || active == samplerOptional)) {
                // ((Lmig) active).b();
                sActiveSamplerRef = null;
            } else if (samplerOptional != null) {
                // ((Lmig) samplerOptional).b();
            }
        } catch (Throwable t) {
            Log.w(LOG_TAG, "onAudioSessionClose failed", t);
        }
    }

    public static void onAudioBufferingEnabled() {
        try {
            if (!isAudioEnabled()) {
                Log.i(LOG_TAG, "onAudioBufferingEnabled: audio disabled");
                return;
            }
            WeakReference<Object> ref = sActiveSamplerRef;
            Object active = ref != null ? ref.get() : null;
            if (active != null) {
                Log.i(LOG_TAG, "onAudioBufferingEnabled: starting mig.a()");
                // ((Lmig) active).a();
            } else {
                Log.i(LOG_TAG, "onAudioBufferingEnabled: no active sampler");
            }
        } catch (Throwable t) {
            Log.w(LOG_TAG, "onAudioBufferingEnabled failed", t);
        }
    }

    public static void onAudioBufferingDisabled() {
        try {
            WeakReference<Object> ref = sActiveSamplerRef;
            Object active = ref != null ? ref.get() : null;
            if (active != null) {
                Log.i(LOG_TAG, "onAudioBufferingDisabled: stopping mig.b()");
                // ((Lmig) active).b();
            }
        } catch (Throwable t) {
            Log.w(LOG_TAG, "onAudioBufferingDisabled failed", t);
        }
    }

    // ---- Quality ----

    public static Size overrideMotionPhotoSize(Size stockSize) {
        try {
            if (stockSize == null) {
                return null;
            }
            int w = stockSize.getWidth();
            int h = stockSize.getHeight();
            int longSide = Math.max(w, h);
            int shortSide = Math.min(w, h);
            boolean is16x9 = shortSide > 0 && (longSide * 10 > shortSide * 15);
            return overrideSize(stockSize, is16x9);
        } catch (Throwable t) {
            Log.w(LOG_TAG, "overrideMotionPhotoSize failed", t);
            return stockSize;
        }
    }

    public static Size overrideSize(Size stockSize, boolean is16x9) {
        try {
            if (!TomteInitHelper.isPatchEnabled(PATCH_QUALITY)) {
                return stockSize;
            }
            String res = getStringPref(PREF_RES, "stock");
            if ("hd".equals(res)) {
                // 11.3: Lmii.b (1280x720) / Lmii.a (1024x768)
                return is16x9 ? new Size(1280, 720) : new Size(1024, 768);
            }
            if ("fhd".equals(res)) {
                // 11.3: Lmii.d (1920x1080) / Lmii.c (2048x1536)
                return is16x9 ? new Size(1920, 1080) : new Size(2048, 1536);
            }
            if ("4k".equals(res)) {
                // 11.3: Lmii.h (3840x2160) / Lmii.g (2880x2160)
                return is16x9 ? new Size(3840, 2160) : new Size(2880, 2160);
            }
            if ("12mp".equals(res)) {
                // 11.3: Lmii.f (4032x2268) / Lmii.e (4032x3024)
                return is16x9 ? new Size(4032, 2268) : new Size(4032, 3024);
            }
        } catch (Throwable ignored) {
        }
        return stockSize;
    }

    public static int overrideBitrate(int stockBitrate) {
        try {
            if (!TomteInitHelper.isPatchEnabled(PATCH_QUALITY)) {
                return stockBitrate;
            }
            String bitrate = getStringPref(PREF_BITRATE, "stock");
            if ("12m".equals(bitrate)) {
                return 12_000_000;
            }
            if ("38m".equals(bitrate)) {
                return 38_000_000;
            }
            if ("60m".equals(bitrate)) {
                return 60_000_000;
            }
        } catch (Throwable ignored) {
        }
        return stockBitrate;
    }

    public static boolean is4kEnabled() {
        try {
            if (!TomteInitHelper.isPatchEnabled(PATCH_QUALITY)) {
                return false;
            }
            String res = getStringPref(PREF_RES, "stock");
            return "4k".equals(res) || "12mp".equals(res);
        } catch (Throwable ignored) {
            return false;
        }
    }

    // ---- Length ----

    public static long getPreShutterUs() {
        try {
            if (!TomteInitHelper.isPatchEnabled(PATCH_LENGTH)) {
                return DEFAULT_PRE_US;
            }
            String pre = getStringPref(PREF_PRE, "stock");
            if ("1.0".equals(pre)) {
                return 1_000_000L;
            }
            if ("2.0".equals(pre)) {
                return 2_000_000L;
            }
            if ("3.0".equals(pre)) {
                return 3_000_000L;
            }
        } catch (Throwable ignored) {
        }
        return DEFAULT_PRE_US;
    }

    public static long getNegPreShutterUs() {
        return -getPreShutterUs();
    }

    public static long getPreShutterNs() {
        return getPreShutterUs() * 1000L;
    }

    public static long getNegPreShutterNs() {
        return -getPreShutterNs();
    }

    public static long getPostShutterNs() {
        try {
            if (!TomteInitHelper.isPatchEnabled(PATCH_LENGTH)) {
                return DEFAULT_POST_NS;
            }
            String post = getStringPref(PREF_POST, "stock");
            if ("1.0".equals(post)) {
                return 1_000_000_000L;
            }
            if ("2.0".equals(post)) {
                return 2_000_000_000L;
            }
            if ("3.0".equals(post)) {
                return 3_000_000_000L;
            }
        } catch (Throwable ignored) {
        }
        return DEFAULT_POST_NS;
    }

    public static long getTotalMaxUs() {
        long total = getPreShutterUs() + (getPostShutterNs() / 1000L);
        return Math.max(DEFAULT_TOTAL_MAX_US, total);
    }

    public static int getPreShutterFrames() {
        try {
            if (!TomteInitHelper.isPatchEnabled(PATCH_LENGTH)) {
                return DEFAULT_PRE_FRAMES;
            }
            long preUs = getPreShutterUs();
            if (preUs <= DEFAULT_PRE_US) {
                return DEFAULT_PRE_FRAMES;
            }
            int frames = (int) ((preUs * 30L) / 1_000_000L);
            if (frames < DEFAULT_PRE_FRAMES) {
                return DEFAULT_PRE_FRAMES;
            }
            return Math.min(frames, MAX_PRE_FRAMES);
        } catch (Throwable ignored) {
            return DEFAULT_PRE_FRAMES;
        }
    }

    public static boolean shouldDisableAutoTrim() {
        try {
            if (isRapidRetentionEnabled()) {
                return true;
            }
            if (TomteInitHelper.isPatchEnabled(PATCH_LENGTH)) {
                String pre = getStringPref(PREF_PRE, "stock");
                if (!"stock".equals(pre)) {
                    return true;
                }
                String post = getStringPref(PREF_POST, "stock");
                if (!"stock".equals(post)) {
                    return true;
                }
            }
        } catch (Throwable ignored) {
        }
        return false;
    }

    // ---- Stabilization ----

    public static String getStabilizationMode() {
        try {
            Object val = TomteInitHelper.getPrefEntry(PREF_STAB);
            if (val == null) {
                return "soft";
            }
            if (val instanceof Boolean) {
                return ((Boolean) val).booleanValue() ? "soft" : "off";
            }
            if (val instanceof CharSequence) {
                String s = val.toString().trim();
                if ("off".equalsIgnoreCase(s) || "0".equals(s) || "false".equalsIgnoreCase(s)) {
                    return "off";
                }
                if ("optical".equalsIgnoreCase(s)) {
                    return "optical";
                }
                if ("soft".equalsIgnoreCase(s) || "1".equals(s) || "true".equalsIgnoreCase(s)) {
                    return "soft";
                }
            } else if (val instanceof Number) {
                return ((Number) val).intValue() == 0 ? "off" : "soft";
            }
        } catch (Throwable t) {
            Log.w(LOG_TAG, "getStabilizationMode failed", t);
        }
        return "soft";
    }

    public static boolean isStabilizationEnabled() {
        try {
            if (!TomteInitHelper.isPatchEnabled(PATCH_STABILIZATION)) {
                return true;
            }
            return "soft".equals(getStabilizationMode());
        } catch (Throwable ignored) {
            return true;
        }
    }

    public static void applyPhotoStabilization(CaptureRequest.Builder builder) {
        if (builder == null) {
            return;
        }
        try {
            if (!TomteInitHelper.isPatchEnabled(PATCH_STABILIZATION)) {
                return;
            }
            String mode = getStabilizationMode();
            if ("soft".equals(mode)) {
                return;
            }
            if ("optical".equals(mode)) {
                builder.set(CaptureRequest.CONTROL_VIDEO_STABILIZATION_MODE, Integer.valueOf(0));
                builder.set(CaptureRequest.LENS_OPTICAL_STABILIZATION_MODE, Integer.valueOf(1));
                return;
            }
            if ("off".equals(mode)) {
                builder.set(CaptureRequest.CONTROL_VIDEO_STABILIZATION_MODE, Integer.valueOf(0));
                builder.set(CaptureRequest.LENS_OPTICAL_STABILIZATION_MODE, Integer.valueOf(0));
            }
        } catch (Throwable t) {
            Log.w(LOG_TAG, "applyPhotoStabilization failed", t);
        }
    }

    // ---- Rapid Shots ----

    public static boolean isRapidRetentionEnabled() {
        try {
            if (!TomteInitHelper.isPatchEnabled(PATCH_RAPID_SHOTS)) {
                return false;
            }
            return getBooleanPref(PREF_RAPID, true);
        } catch (Throwable ignored) {
            return false;
        }
    }

    public static boolean shouldStopOnTilt() {
        try {
            if (!TomteInitHelper.isPatchEnabled(PATCH_TILT_STOP)) {
                return false;
            }
            return getBooleanPref(PREF_STOP_ON_TILT, true);
        } catch (Throwable ignored) {
            return false;
        }
    }

    public static boolean isTiltStopReason(Object reason) {
        if (!(reason instanceof Enum)) {
            return false;
        }
        String name = ((Enum<?>) reason).name();
        return "ADAPTIVE_DISTANCE".equals(name)
                || "MOTION_BLUR".equals(name)
                || "ROTATION".equals(name);
    }

    public static void onSensorEvent(SensorEvent event) {
        if (event == null || event.sensor == null || event.values == null || event.values.length < 3) {
            return;
        }
        try {
            if (event.sensor.getType() != Sensor.TYPE_ACCELEROMETER) {
                return;
            }
            float gz = event.values[2];
            if (Float.isNaN(gz) || Float.isInfinite(gz)) {
                return;
            }
            sCurrentGz = sHasAccel ? (sCurrentGz * 0.4f + gz * 0.6f) : gz;
            sHasAccel = true;
        } catch (Throwable ignored) {
        }
    }

    public static void onShutterTiltBaseline() {
        sShutterGz = sCurrentGz;
        sHasShutterGz = sHasAccel;
    }

    public static boolean isDownwardTiltDetected() {
        return sHasAccel && sHasShutterGz
                && sCurrentGz > 3.5f
                && (sCurrentGz - sShutterGz) > 1.8f;
    }

    // ---- Continuous Playback XMP Metadata ----

    public static synchronized void rotateSessionId() {
        try {
            sSessionId = UUID.randomUUID().toString();
        } catch (Throwable ignored) {
        }
    }

    public static synchronized void bindSessionId(Object token) {
        if (token == null) {
            return;
        }
        try {
            String sid = sSessionId;
            if (sid == null) {
                sid = UUID.randomUUID().toString();
                sSessionId = sid;
            }
            sShotSessionIds.put(token, sid);
        } catch (Throwable t) {
            Log.w(LOG_TAG, "bindSessionId failed", t);
        }
    }

    public static synchronized String getSessionIdFor(Object token) {
        try {
            if (token != null) {
                String bound = sShotSessionIds.get(token);
                if (bound != null) {
                    return bound;
                }
            }
            String sid = sSessionId;
            if (sid == null) {
                sid = UUID.randomUUID().toString();
                sSessionId = sid;
            }
            return sid;
        } catch (Throwable t) {
            Log.w(LOG_TAG, "getSessionIdFor failed", t);
            return sSessionId;
        }
    }

    public static void writeContinuousMetadata(
            Object xmp,
            long clipStartUs,
            long clipEndUs,
            long shutterUs,
            String sessionId) {
        try {
            if (xmp == null) {
                return;
            }
            if (!TomteInitHelper.isPatchEnabled(PATCH_CONTINUOUS_META)) {
                return;
            }
            String sid = sessionId;
            if (sid == null) {
                sid = getSessionIdFor(null);
            }
            if (sid == null) {
                sid = UUID.randomUUID().toString();
                sSessionId = sid;
            }
            // In 11.3 smali (called from default-package Lohi helper after reading Lohk.d/e):
            // ((Lhat) xmp).b(GCAMERA_NS, "MotionPhotoSessionId", sid);
            // ((Lhat) xmp).b(GCAMERA_NS, "MotionPhotoClipStartUs", Long.valueOf(clipStartUs));
            // ((Lhat) xmp).b(GCAMERA_NS, "MotionPhotoClipEndUs", Long.valueOf(clipEndUs));
            // ((Lhat) xmp).b(GCAMERA_NS, "MotionPhotoShutterUs", Long.valueOf(shutterUs));
        } catch (Throwable t) {
            Log.w(LOG_TAG, "writeContinuousMetadata failed", t);
        }
    }
}
