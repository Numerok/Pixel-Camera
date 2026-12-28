package com.google.android.patch.cameralooks;

import android.util.Log;

/**
 * Pixel Camera 11.3 extra tuning helpers (v1.3.0):
 *  - Brightness exposure offset mode (skip AE lock on Brightness slider)
 *  - Disable automatic face brightening (HDR+ / Portrait)
 *  - Extra HDR+ denoise / artifact reduction flags & ShotParams gating
 *  - Video AudioRecord AudioSource selector
 *
 * Zero inner classes. Pure ASCII.
 */
public final class TomteCameraExtrasHelper {
    private static final String LOG_TAG = "TomteExtras";

    private static final String PATCH_BRIGHTNESS_OFFSET = "brightness_offset_mode";
    private static final String PREF_BRIGHTNESS_OFFSET = "pref_brightness_offset_mode_key";

    private static final String PATCH_DISABLE_FACE_BRIGHT = "disable_face_brightening";
    private static final String PREF_DISABLE_FACE_BRIGHT = "pref_disable_face_brightening_key";

    private static final String PATCH_EXTRA_HDR_DENOISE = "extra_hdr_denoise";
    private static final String PREF_EXTRA_HDR_CLEAN = "pref_extra_hdr_raw_clean_key";

    private static final String PATCH_VIDEO_AUDIO_SOURCE = "video_audio_source";
    private static final String PREF_VIDEO_AUDIO_SOURCE = "pref_video_audio_source_key";

    private static volatile int sLastLoggedBrightnessOffset = -1;

    private TomteCameraExtrasHelper() {
    }

    private static boolean getBoolPref(String key, boolean defaultValue) {
        try {
            Object val = TomteInitHelper.getPrefEntry(key);
            if (val instanceof Boolean) {
                return ((Boolean) val).booleanValue();
            }
            if (val instanceof Number) {
                return ((Number) val).intValue() != 0;
            }
            if (val instanceof CharSequence) {
                String s = val.toString().trim();
                if ("true".equalsIgnoreCase(s) || "1".equals(s)) {
                    return true;
                }
                if ("false".equalsIgnoreCase(s) || "0".equals(s)) {
                    return false;
                }
            }
        } catch (Throwable t) {
            Log.w(LOG_TAG, "getBoolPref failed for " + key, t);
        }
        return defaultValue;
    }

    private static String getStringPref(String key, String defaultValue) {
        try {
            Object val = TomteInitHelper.getPrefEntry(key);
            if (val instanceof CharSequence) {
                String s = val.toString().trim();
                if (s.length() > 0) {
                    return s;
                }
            }
        } catch (Throwable t) {
            Log.w(LOG_TAG, "getStringPref failed for " + key, t);
        }
        return defaultValue;
    }

    // ---- 1. Brightness exposure offset mode ----

    public static boolean isBrightnessOffsetModeEnabled() {
        boolean enabled = false;
        try {
            enabled = TomteInitHelper.isPatchEnabled(PATCH_BRIGHTNESS_OFFSET)
                    && getBoolPref(PREF_BRIGHTNESS_OFFSET, false);
        } catch (Throwable ignored) {
        }
        int state = enabled ? 1 : 0;
        if (state != sLastLoggedBrightnessOffset) {
            sLastLoggedBrightnessOffset = state;
            try {
                Log.i(LOG_TAG, "brightnessOffset=" + enabled);
            } catch (Throwable ignored) {
            }
        }
        return enabled;
    }

    // ---- 3. Disable automatic face brightening ----

    public static boolean isDisableFaceBrighteningEnabled() {
        try {
            return TomteInitHelper.isPatchEnabled(PATCH_DISABLE_FACE_BRIGHT)
                    && getBoolPref(PREF_DISABLE_FACE_BRIGHT, false);
        } catch (Throwable ignored) {
            return false;
        }
    }

    public static float overrideFaceBrighteningFloat(float stockValue) {
        return isDisableFaceBrighteningEnabled() ? 0.0f : stockValue;
    }

    public static boolean overrideFaceBrighteningBool(boolean stockValue) {
        return isDisableFaceBrighteningEnabled() ? false : stockValue;
    }

    public static int overrideFaceBrighteningInt(int stockValue) {
        return isDisableFaceBrighteningEnabled() ? 0 : stockValue;
    }

    // ---- 4. Extra HDR+ denoise & artifact reduction ----

    public static boolean isExtraHdrDenoiseOffEnabled() {
        try {
            return TomteInitHelper.isPatchEnabled(PATCH_EXTRA_HDR_DENOISE)
                    && getBoolPref(PREF_EXTRA_HDR_CLEAN, false);
        } catch (Throwable ignored) {
            return false;
        }
    }

    public static float overrideExtraHdrSharpness(float stockValue) {
        return isExtraHdrDenoiseOffEnabled() ? 0.0f : stockValue;
    }

    public static boolean isExtraHdrBlockedFlag(String flagName) {
        if (flagName == null || !isExtraHdrDenoiseOffEnabled()) {
            return false;
        }
        return "camera.pecan_v2_enabled".equals(flagName)
                || "camera.pecan_pie_enabled".equals(flagName)
                || "camera.pecan_light_mode_enabled".equals(flagName)
                || "camera.leopard_downsample_before_denoise".equals(flagName)
                || "camera.mts_reprocess_bilateral_denoise".equals(flagName)
                || "camera.face_deblur_mediapipe".equals(flagName);
    }

    // ---- 6. Video AudioSource selector ----

    public static String getVideoAudioSourceMode() {
        try {
            if (!TomteInitHelper.isPatchEnabled(PATCH_VIDEO_AUDIO_SOURCE)) {
                return "stock";
            }
            String mode = getStringPref(PREF_VIDEO_AUDIO_SOURCE, "stock");
            if ("unprocessed".equalsIgnoreCase(mode)) {
                return "unprocessed";
            }
            if ("camcorder".equalsIgnoreCase(mode)) {
                return "camcorder";
            }
            if ("mic".equalsIgnoreCase(mode)) {
                return "mic";
            }
            if ("voice".equalsIgnoreCase(mode)) {
                return "voice";
            }
        } catch (Throwable ignored) {
        }
        return "stock";
    }

    public static int overrideVideoAudioSource(int stockSource) {
        String mode = getVideoAudioSourceMode();
        if ("unprocessed".equals(mode)) {
            return 9; // MediaRecorder.AudioSource.UNPROCESSED
        }
        if ("camcorder".equals(mode)) {
            return 5; // MediaRecorder.AudioSource.CAMCORDER
        }
        if ("mic".equals(mode)) {
            return 1; // MediaRecorder.AudioSource.MIC
        }
        if ("voice".equals(mode)) {
            return 6; // MediaRecorder.AudioSource.VOICE_RECOGNITION
        }
        return stockSource;
    }
}
