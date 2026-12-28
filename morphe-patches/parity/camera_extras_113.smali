.class public final Lcom/google/android/patch/cameralooks/TomteCameraExtrasHelper;
.super Ljava/lang/Object;
.source "TomteCameraExtrasHelper.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "TomteExtras"

.field private static final PATCH_BRIGHTNESS_OFFSET:Ljava/lang/String; = "brightness_offset_mode"

.field private static final PATCH_DISABLE_FACE_BRIGHT:Ljava/lang/String; = "disable_face_brightening"

.field private static final PATCH_EXTRA_HDR_DENOISE:Ljava/lang/String; = "extra_hdr_denoise"

.field private static final PATCH_VIDEO_AUDIO_SOURCE:Ljava/lang/String; = "video_audio_source"

.field private static final PREF_BRIGHTNESS_OFFSET:Ljava/lang/String; = "pref_brightness_offset_mode_key"

.field private static final PREF_DISABLE_FACE_BRIGHT:Ljava/lang/String; = "pref_disable_face_brightening_key"

.field private static final PREF_EXTRA_HDR_CLEAN:Ljava/lang/String; = "pref_extra_hdr_raw_clean_key"

.field private static final PREF_VIDEO_AUDIO_SOURCE:Ljava/lang/String; = "pref_video_audio_source_key"

.field private static volatile sLastLoggedBrightnessOffset:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, -0x1

    sput v0, Lcom/google/android/patch/cameralooks/TomteCameraExtrasHelper;->sLastLoggedBrightnessOffset:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    return-void
.end method

.method private static getBoolPref(Ljava/lang/String;Z)Z
    .locals 4

    .line 34
    :try_start_0
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getPrefEntry(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 35
    instance-of v1, v0, Ljava/lang/Boolean;

    if-eqz v1, :cond_0

    .line 36
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0

    .line 38
    :cond_0
    instance-of v1, v0, Ljava/lang/Number;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_2

    .line 39
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    move v2, v3

    :goto_0
    return v2

    .line 41
    :cond_2
    instance-of v1, v0, Ljava/lang/CharSequence;

    if-eqz v1, :cond_6

    .line 42
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 43
    const-string v1, "true"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "1"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_1

    .line 46
    :cond_3
    const-string v1, "false"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "0"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_6

    .line 47
    :cond_4
    return v3

    .line 44
    :cond_5
    :goto_1
    return v2

    .line 52
    :cond_6
    goto :goto_2

    .line 50
    :catchall_0
    move-exception v0

    .line 51
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getBoolPref failed for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "TomteExtras"

    invoke-static {v1, p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 53
    :goto_2
    return p1
.end method

.method private static getStringPref(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 58
    :try_start_0
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getPrefEntry(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 59
    instance-of v1, v0, Ljava/lang/CharSequence;

    if-eqz v1, :cond_0

    .line 60
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 61
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-lez p0, :cond_0

    .line 62
    return-object v0

    .line 67
    :cond_0
    goto :goto_0

    .line 65
    :catchall_0
    move-exception v0

    .line 66
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getStringPref failed for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "TomteExtras"

    invoke-static {v1, p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 68
    :goto_0
    return-object p1
.end method

.method public static getVideoAudioSourceMode()Ljava/lang/String;
    .locals 7

    .line 136
    const-string v0, "voice"

    const-string v1, "mic"

    const-string v2, "camcorder"

    const-string v3, "unprocessed"

    const-string v4, "stock"

    :try_start_0
    const-string v5, "video_audio_source"

    invoke-static {v5}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isPatchEnabled(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_0

    .line 137
    return-object v4

    .line 139
    :cond_0
    const-string v5, "pref_video_audio_source_key"

    invoke-static {v5, v4}, Lcom/google/android/patch/cameralooks/TomteCameraExtrasHelper;->getStringPref(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 140
    invoke-virtual {v3, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 141
    return-object v3

    .line 143
    :cond_1
    invoke-virtual {v2, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 144
    return-object v2

    .line 146
    :cond_2
    invoke-virtual {v1, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 147
    return-object v1

    .line 149
    :cond_3
    invoke-virtual {v0, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_4

    .line 150
    return-object v0

    .line 153
    :cond_4
    goto :goto_0

    .line 152
    :catchall_0
    move-exception v0

    .line 154
    :goto_0
    return-object v4
.end method

.method public static isBrightnessOffsetModeEnabled()Z
    .locals 3

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "brightness_offset_mode"

    invoke-static {v1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isPatchEnabled(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "pref_brightness_offset_mode_key"

    invoke-static {v1, v0}, Lcom/google/android/patch/cameralooks/TomteCameraExtrasHelper;->getBoolPref(Ljava/lang/String;Z)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    :catchall_0
    sget v1, Lcom/google/android/patch/cameralooks/TomteCameraExtrasHelper;->sLastLoggedBrightnessOffset:I

    if-eq v0, v1, :cond_ret

    sput v0, Lcom/google/android/patch/cameralooks/TomteCameraExtrasHelper;->sLastLoggedBrightnessOffset:I

    :try_start_1
    const-string v1, "TomteExtras"

    if-eqz v0, :cond_log_false

    const-string v2, "brightnessOffset=true"

    goto :goto_log

    :cond_log_false
    const-string v2, "brightnessOffset=false"

    :goto_log
    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :cond_ret
    return v0
.end method

.method public static isDisableFaceBrighteningEnabled()Z
    .locals 2

    .line 86
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "disable_face_brightening"

    invoke-static {v1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isPatchEnabled(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "pref_disable_face_brightening_key"

    .line 87
    invoke-static {v1, v0}, Lcom/google/android/patch/cameralooks/TomteCameraExtrasHelper;->getBoolPref(Ljava/lang/String;Z)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    nop

    .line 86
    :goto_0
    return v0

    .line 88
    :catchall_0
    move-exception v1

    .line 89
    return v0
.end method

.method public static isExtraHdrBlockedFlag(Ljava/lang/String;)Z
    .locals 2

    .line 121
    const/4 v0, 0x0

    if-eqz p0, :cond_3

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteCameraExtrasHelper;->isExtraHdrDenoiseOffEnabled()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 124
    :cond_0
    const-string v1, "camera.pecan_v2_enabled"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 125
    const-string v1, "camera.pecan_pie_enabled"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 126
    const-string v1, "camera.pecan_light_mode_enabled"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 127
    const-string v1, "camera.leopard_downsample_before_denoise"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 128
    const-string v1, "camera.mts_reprocess_bilateral_denoise"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 129
    const-string v1, "camera.face_deblur_mediapipe"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 v0, 0x1

    .line 124
    :cond_2
    return v0

    .line 122
    :cond_3
    :goto_0
    return v0
.end method

.method public static isExtraHdrDenoiseOffEnabled()Z
    .locals 2

    .line 109
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "extra_hdr_denoise"

    invoke-static {v1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isPatchEnabled(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "pref_extra_hdr_raw_clean_key"

    .line 110
    invoke-static {v1, v0}, Lcom/google/android/patch/cameralooks/TomteCameraExtrasHelper;->getBoolPref(Ljava/lang/String;Z)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    nop

    .line 109
    :goto_0
    return v0

    .line 111
    :catchall_0
    move-exception v1

    .line 112
    return v0
.end method

.method public static overrideExtraHdrSharpness(F)F
    .locals 1

    .line 117
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteCameraExtrasHelper;->isExtraHdrDenoiseOffEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    :cond_0
    return p0
.end method

.method public static overrideFaceBrighteningBool(Z)Z
    .locals 1

    .line 98
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteCameraExtrasHelper;->isDisableFaceBrighteningEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    :cond_0
    return p0
.end method

.method public static overrideFaceBrighteningFloat(F)F
    .locals 1

    .line 94
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteCameraExtrasHelper;->isDisableFaceBrighteningEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    :cond_0
    return p0
.end method

.method public static overrideFaceBrighteningInt(I)I
    .locals 1

    .line 102
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteCameraExtrasHelper;->isDisableFaceBrighteningEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    :cond_0
    return p0
.end method

.method public static overrideVideoAudioSource(I)I
    .locals 2

    .line 158
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteCameraExtrasHelper;->getVideoAudioSourceMode()Ljava/lang/String;

    move-result-object v0

    .line 159
    const-string v1, "unprocessed"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 160
    const/16 p0, 0x9

    return p0

    .line 162
    :cond_0
    const-string v1, "camcorder"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 163
    const/4 p0, 0x5

    return p0

    .line 165
    :cond_1
    const-string v1, "mic"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 166
    const/4 p0, 0x1

    return p0

    .line 168
    :cond_2
    const-string v1, "voice"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 169
    const/4 p0, 0x6

    return p0

    .line 171
    :cond_3
    return p0
.end method
