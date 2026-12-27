.class public final Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;
.super Ljava/lang/Object;


# static fields
.field private static final ACTIVE_AUDIO_GRACE_US:J = 0x1046aL
.field private static final DEFAULT_POST_NS:J = 0x59682f00L
.field private static final DEFAULT_PRE_US:J = 0x16e360L
.field private static final DEFAULT_TOTAL_MAX_US:J = 0x2dc6c0L
.field private static final GCAMERA_NS:Ljava/lang/String; = "http://ns.google.com/photos/1.0/camera/"
.field private static final LOG_TAG:Ljava/lang/String; = "TomteMP"
.field private static final LONGSHOT_AUDIO_GRACE_US:J = 0xa2c2aL
.field private static final PATCH_AUDIO:Ljava/lang/String; = "motion_photo_audio"
.field private static final PATCH_CONTINUOUS_META:Ljava/lang/String; = "motion_photo_continuous_metadata"
.field private static final PATCH_LENGTH:Ljava/lang/String; = "motion_photo_length"
.field private static final PATCH_QUALITY:Ljava/lang/String; = "motion_photo_quality"
.field private static final PATCH_RAPID_SHOTS:Ljava/lang/String; = "motion_photo_rapid_shots"
.field private static final PATCH_STABILIZATION:Ljava/lang/String; = "motion_photo_stabilization"
.field private static final PREF_AUDIO:Ljava/lang/String; = "pref_motion_photo_audio_key"
.field private static final PREF_BITRATE:Ljava/lang/String; = "pref_motion_photo_bitrate_key"
.field private static final PREF_POST:Ljava/lang/String; = "pref_motion_photo_post_key"
.field private static final PREF_PRE:Ljava/lang/String; = "pref_motion_photo_pre_key"
.field private static final PREF_RAPID:Ljava/lang/String; = "pref_motion_photo_rapid_key"
.field private static final PREF_RES:Ljava/lang/String; = "pref_motion_photo_res_key"
.field private static final PREF_STAB:Ljava/lang/String; = "pref_motion_photo_stab_key"
.field private static final STOCK_AUDIO_GRACE_US:J = 0x1046aL

.field private static volatile sActiveSamplerRef:Ljava/lang/ref/WeakReference;
.field private static volatile sCurrentGz:F
.field private static volatile sHasAccel:Z
.field private static volatile sHasShutterGz:Z
.field private static volatile sSessionId:Ljava/lang/String;
.field private static final sShotSessionIds:Ljava/util/WeakHashMap;
.field private static volatile sShutterGz:F


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->sShotSessionIds:Ljava/util/WeakHashMap;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static getBooleanPref(Ljava/lang/String;Z)Z
    .locals 2

    :try_start_0
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getPrefEntry(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_not_null

    return p1

    :cond_not_null
    instance-of v1, v0, Ljava/lang/Boolean;

    if-eqz v1, :cond_check_str

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    :cond_check_str
    instance-of v1, v0, Ljava/lang/CharSequence;

    if-eqz v1, :cond_check_num

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_true

    const-string v1, "true"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_check_false

    :cond_true
    const/4 v0, 0x1

    return v0

    :cond_check_false
    const-string v1, "0"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_false

    const-string v1, "false"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_default

    :cond_false
    const/4 v0, 0x0

    return v0

    :cond_check_num
    instance-of v1, v0, Ljava/lang/Number;

    if-eqz v1, :cond_default

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    if-eqz v0, :cond_false

    const/4 v0, 0x1

    return v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_default
    return p1
.end method

.method private static getStringPref(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    :try_start_0
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getPrefEntry(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Ljava/lang/CharSequence;

    if-eqz v1, :cond_default

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_default

    return-object v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_default
    return-object p1
.end method

.method public static isAudioEnabled()Z
    .locals 2

    :try_start_0
    const-string v0, "motion_photo_audio"

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isPatchEnabled(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_patch_on

    const/4 v0, 0x0

    return v0

    :cond_patch_on
    const-string v0, "pref_motion_photo_audio_key"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->getBooleanPref(Ljava/lang/String;Z)Z

    move-result v0

    return v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v0, 0x0

    return v0
.end method

.method public static shouldStartRegularShotAudio()Z
    .locals 3

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->isAudioEnabled()Z

    move-result v0

    const-string v1, "TomteMP"

    if-eqz v0, :cond_off

    const-string v2, "Lohl.a regular MP audioEnabled=true"

    goto :goto_log

    :cond_off
    const-string v2, "Lohl.a regular MP audioEnabled=false"

    :goto_log
    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method

.method public static shouldKeepAudioForRegularShot()Z
    .locals 3

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->isAudioEnabled()Z

    move-result v0

    const-string v1, "TomteMP"

    if-eqz v0, :cond_off

    const-string v2, "oin.c regular MP audioEnabled=true"

    goto :goto_log

    :cond_off
    const-string v2, "oin.c regular MP audioEnabled=false"

    :goto_log
    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method

.method public static getAudioTailGraceUs(Z)J
    .locals 2

    if-eqz p0, :cond_normal

    const-wide/32 v0, 0xa2c2a

    return-wide v0

    :cond_normal
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->isAudioEnabled()Z

    move-result v0

    if-eqz v0, :cond_stock

    const-wide/32 v0, 0x1046a

    return-wide v0

    :cond_stock
    const-wide/32 v0, 0x1046a

    return-wide v0
.end method

.method public static onAudioSessionStart(Lymt;)V
    .locals 4

    const-string v2, "TomteMP"

    if-nez p0, :cond_have_opt

    const-string v3, "onAudioSessionStart: samplerOptional is null"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_have_opt
    :try_start_0
    invoke-virtual {p0}, Lymt;->h()Z

    move-result v0

    if-nez v0, :cond_present

    const-string v3, "onAudioSessionStart: samplerOptional absent"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_present
    invoke-virtual {p0}, Lymt;->c()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_not_null

    const-string v3, "onAudioSessionStart: sampler is null"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_not_null
    check-cast v0, Lmig;

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->sActiveSamplerRef:Ljava/lang/ref/WeakReference;

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->isAudioEnabled()Z

    move-result v1

    if-eqz v1, :cond_disabled

    const-string v3, "onAudioSessionStart: cached sampler, starting mig.a()"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v0}, Lmig;->a()V

    return-void

    :cond_disabled
    const-string v3, "onAudioSessionStart: cached sampler (audio disabled)"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_done

    :catch_0
    move-exception v0

    const-string v3, "onAudioSessionStart failed"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_done
    return-void
.end method

.method public static onAudioSessionClose(Lymt;)V
    .locals 3

    :try_start_0
    sget-object v0, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->sActiveSamplerRef:Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    if-eqz v0, :cond_no_ref

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmig;

    goto :goto_check_opt

    :cond_no_ref
    move-object v0, v1

    :goto_check_opt
    if-eqz p0, :cond_no_opt

    invoke-virtual {p0}, Lymt;->h()Z

    move-result v2

    if-eqz v2, :cond_no_opt

    invoke-virtual {p0}, Lymt;->c()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lmig;

    goto :goto_stop

    :cond_no_opt
    move-object v2, v1

    :goto_stop
    if-eqz v2, :cond_check_active

    invoke-virtual {v2}, Lmig;->b()V

    if-ne v2, v0, :cond_done

    sput-object v1, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->sActiveSamplerRef:Ljava/lang/ref/WeakReference;

    return-void

    :cond_check_active
    if-eqz v0, :cond_done

    invoke-virtual {v0}, Lmig;->b()V

    sput-object v1, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->sActiveSamplerRef:Ljava/lang/ref/WeakReference;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_done
    return-void
.end method

.method public static onAudioBufferingEnabled()V
    .locals 3

    const-string v1, "TomteMP"

    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->isAudioEnabled()Z

    move-result v0

    if-nez v0, :cond_enabled

    const-string v2, "onAudioBufferingEnabled: audio disabled"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_enabled
    sget-object v0, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->sActiveSamplerRef:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_has_ref

    const-string v2, "onAudioBufferingEnabled: no active sampler ref"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_has_ref
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmig;

    if-eqz v0, :cond_cleared

    const-string v2, "onAudioBufferingEnabled: starting mig.a()"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v0}, Lmig;->a()V

    return-void

    :cond_cleared
    const-string v2, "onAudioBufferingEnabled: active sampler cleared"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_done

    :catch_0
    move-exception v0

    const-string v2, "onAudioBufferingEnabled failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_done
    return-void
.end method

.method public static onAudioBufferingDisabled()V
    .locals 3

    const-string v1, "TomteMP"

    :try_start_0
    sget-object v0, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->sActiveSamplerRef:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_has_ref

    return-void

    :cond_has_ref
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmig;

    if-eqz v0, :cond_done

    const-string v2, "onAudioBufferingDisabled: stopping mig.b()"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v0}, Lmig;->b()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :cond_done

    :catch_0
    move-exception v0

    const-string v2, "onAudioBufferingDisabled failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_done
    return-void
.end method

.method public static overrideMotionPhotoSize(Landroid/util/Size;)Landroid/util/Size;
    .locals 4

    if-nez p0, :cond_have_size

    return-object p0

    :cond_have_size
    :try_start_0
    invoke-virtual {p0}, Landroid/util/Size;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/util/Size;->getHeight()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v3

    if-lez v3, :cond_4x3

    mul-int/lit8 v2, v2, 0xa

    mul-int/lit8 v3, v3, 0xf

    if-le v2, v3, :cond_4x3

    const/4 v0, 0x1

    goto :goto_call

    :cond_4x3
    const/4 v0, 0x0

    :goto_call
    invoke-static {p0, v0}, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->overrideSize(Landroid/util/Size;Z)Landroid/util/Size;

    move-result-object v0

    return-object v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0

    const-string v1, "TomteMP"

    const-string v2, "overrideMotionPhotoSize failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object p0
.end method

.method public static overrideSize(Landroid/util/Size;Z)Landroid/util/Size;
    .locals 2

    :try_start_0
    const-string v0, "motion_photo_quality"

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isPatchEnabled(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_patch_on

    return-object p0

    :cond_patch_on
    const-string v0, "pref_motion_photo_res_key"

    const-string v1, "stock"

    invoke-static {v0, v1}, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->getStringPref(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "hd"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_check_fhd

    if-eqz p1, :cond_hd_4x3

    sget-object v0, Lmii;->b:Landroid/util/Size;

    return-object v0

    :cond_hd_4x3
    sget-object v0, Lmii;->a:Landroid/util/Size;

    return-object v0

    :cond_check_fhd
    const-string v1, "fhd"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_check_4k

    if-eqz p1, :cond_fhd_4x3

    sget-object v0, Lmii;->d:Landroid/util/Size;

    return-object v0

    :cond_fhd_4x3
    sget-object v0, Lmii;->c:Landroid/util/Size;

    return-object v0

    :cond_check_4k
    const-string v1, "4k"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_check_12mp

    if-eqz p1, :cond_4k_4x3

    sget-object v0, Lmii;->h:Landroid/util/Size;

    return-object v0

    :cond_4k_4x3
    sget-object v0, Lmii;->g:Landroid/util/Size;

    return-object v0

    :cond_check_12mp
    const-string v1, "12mp"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_stock

    if-eqz p1, :cond_12mp_4x3

    sget-object v0, Lmii;->f:Landroid/util/Size;

    return-object v0

    :cond_12mp_4x3
    sget-object v0, Lmii;->e:Landroid/util/Size;

    return-object v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_stock
    return-object p0
.end method

.method public static overrideBitrate(I)I
    .locals 2

    :try_start_0
    const-string v0, "motion_photo_quality"

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isPatchEnabled(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_patch_on

    return p0

    :cond_patch_on
    const-string v0, "pref_motion_photo_bitrate_key"

    const-string v1, "stock"

    invoke-static {v0, v1}, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->getStringPref(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "12m"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_check_38m

    const v0, 0xb71b00

    return v0

    :cond_check_38m
    const-string v1, "38m"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_check_60m

    const v0, 0x243d580

    return v0

    :cond_check_60m
    const-string v1, "60m"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_stock

    const v0, 0x3938700

    return v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_stock
    return p0
.end method

.method public static is4kEnabled()Z
    .locals 2

    :try_start_0
    const-string v0, "motion_photo_quality"

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isPatchEnabled(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_patch_on

    const/4 v0, 0x0

    return v0

    :cond_patch_on
    const-string v0, "pref_motion_photo_res_key"

    const-string v1, "stock"

    invoke-static {v0, v1}, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->getStringPref(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "4k"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_true

    const-string v1, "12mp"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_false

    :cond_true
    const/4 v0, 0x1

    return v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_false
    const/4 v0, 0x0

    return v0
.end method

.method public static getPreShutterUs()J
    .locals 2

    :try_start_0
    const-string v0, "motion_photo_length"

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isPatchEnabled(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_patch_on

    const-wide/32 v0, 0x16e360

    return-wide v0

    :cond_patch_on
    const-string v0, "pref_motion_photo_pre_key"

    const-string v1, "stock"

    invoke-static {v0, v1}, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->getStringPref(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "1.0"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_check_2

    const-wide/32 v0, 0xf4240

    return-wide v0

    :cond_check_2
    const-string v1, "2.0"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_check_3

    const-wide/32 v0, 0x1e8480

    return-wide v0

    :cond_check_3
    const-string v1, "3.0"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_stock

    const-wide/32 v0, 0x2dc6c0

    return-wide v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_stock
    const-wide/32 v0, 0x16e360

    return-wide v0
.end method

.method public static getNegPreShutterUs()J
    .locals 2

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->getPreShutterUs()J

    move-result-wide v0

    neg-long v0, v0

    return-wide v0
.end method

.method public static getPreShutterNs()J
    .locals 4

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->getPreShutterUs()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    mul-long/2addr v0, v2

    return-wide v0
.end method

.method public static getNegPreShutterNs()J
    .locals 2

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->getPreShutterNs()J

    move-result-wide v0

    neg-long v0, v0

    return-wide v0
.end method

.method public static getPostShutterNs()J
    .locals 2

    :try_start_0
    const-string v0, "motion_photo_length"

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isPatchEnabled(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_patch_on

    const-wide/32 v0, 0x59682f00

    return-wide v0

    :cond_patch_on
    const-string v0, "pref_motion_photo_post_key"

    const-string v1, "stock"

    invoke-static {v0, v1}, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->getStringPref(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "1.0"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_check_2

    const-wide/32 v0, 0x3b9aca00

    return-wide v0

    :cond_check_2
    const-string v1, "2.0"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_check_3

    const-wide/32 v0, 0x77359400

    return-wide v0

    :cond_check_3
    const-string v1, "3.0"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_stock

    const-wide v0, 0xb2d05e00L

    return-wide v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_stock
    const-wide/32 v0, 0x59682f00

    return-wide v0
.end method

.method public static getTotalMaxUs()J
    .locals 6

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->getPreShutterUs()J

    move-result-wide v0

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->getPostShutterNs()J

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    add-long/2addr v0, v2

    const-wide/32 v2, 0x2dc6c0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    return-wide v0
.end method

.method public static getPreShutterFrames()I
    .locals 5

    const/16 v0, 0x2d

    :try_start_0
    const-string v1, "motion_photo_length"

    invoke-static {v1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isPatchEnabled(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_patch_on

    return v0

    :cond_patch_on
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->getPreShutterUs()J

    move-result-wide v1

    const-wide/32 v3, 0x16e360

    cmp-long v3, v1, v3

    if-gtz v3, :cond_calc

    return v0

    :cond_calc
    const-wide/16 v3, 0x1e

    mul-long/2addr v1, v3

    const-wide/32 v3, 0xf4240

    div-long/2addr v1, v3

    long-to-int v1, v1

    if-ge v1, v0, :cond_cap

    return v0

    :cond_cap
    const/16 v2, 0x60

    if-le v1, v2, :cond_ret

    return v2

    :cond_ret
    return v1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return v0
.end method

.method public static shouldDisableAutoTrim()Z
    .locals 3

    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->isRapidRetentionEnabled()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_check_len

    return v1

    :cond_check_len
    const-string v0, "motion_photo_length"

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isPatchEnabled(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_false

    const-string v0, "pref_motion_photo_pre_key"

    const-string v2, "stock"

    invoke-static {v0, v2}, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->getStringPref(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_check_post

    return v1

    :cond_check_post
    const-string v0, "pref_motion_photo_post_key"

    invoke-static {v0, v2}, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->getStringPref(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_false

    return v1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_false
    const/4 v0, 0x0

    return v0
.end method

.method public static getStabilizationMode()Ljava/lang/String;
    .locals 3

    :try_start_0
    const-string v0, "pref_motion_photo_stab_key"

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getPrefEntry(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_not_null

    const-string v0, "soft"

    return-object v0

    :cond_not_null
    instance-of v1, v0, Ljava/lang/Boolean;

    if-eqz v1, :cond_check_str

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_ret_off

    const-string v0, "soft"

    return-object v0

    :cond_ret_off
    const-string v0, "off"

    return-object v0

    :cond_check_str
    instance-of v1, v0, Ljava/lang/CharSequence;

    if-eqz v1, :cond_check_num

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, "off"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_ret_off

    const-string v1, "0"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_ret_off

    const-string v1, "false"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_check_optical

    const-string v0, "off"

    return-object v0

    :cond_check_optical
    const-string v1, "optical"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_check_soft

    const-string v0, "optical"

    return-object v0

    :cond_check_soft
    const-string v1, "soft"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_ret_soft

    const-string v1, "1"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_ret_soft

    const-string v1, "true"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_default

    :cond_ret_soft
    const-string v0, "soft"

    return-object v0

    :cond_check_num
    instance-of v1, v0, Ljava/lang/Number;

    if-eqz v1, :cond_default

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    if-nez v0, :cond_ret_soft

    const-string v0, "off"

    return-object v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0

    const-string v1, "TomteMP"

    const-string v2, "getStabilizationMode failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_default
    const-string v0, "soft"

    return-object v0
.end method

.method public static isStabilizationEnabled()Z
    .locals 2

    :try_start_0
    const-string v0, "motion_photo_stabilization"

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isPatchEnabled(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_patch_on

    const/4 v0, 0x1

    return v0

    :cond_patch_on
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->getStabilizationMode()Ljava/lang/String;

    move-result-object v0

    const-string v1, "soft"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v0, 0x1

    return v0
.end method

.method public static applyPhotoStabilization(Landroid/hardware/camera2/CaptureRequest$Builder;)V
    .locals 4

    if-nez p0, :cond_have_builder

    return-void

    :cond_have_builder
    :try_start_0
    const-string v0, "motion_photo_stabilization"

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isPatchEnabled(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_patch_on

    return-void

    :cond_patch_on
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->getStabilizationMode()Ljava/lang/String;

    move-result-object v0

    const-string v1, "soft"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_check_optical

    return-void

    :cond_check_optical
    const-string v1, "optical"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_check_off

    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->CONTROL_VIDEO_STABILIZATION_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->LENS_OPTICAL_STABILIZATION_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    return-void

    :cond_check_off
    const-string v1, "off"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_done

    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->CONTROL_VIDEO_STABILIZATION_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->LENS_OPTICAL_STABILIZATION_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p0, v1, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_done

    :catch_0
    move-exception v0

    const-string v1, "TomteMP"

    const-string v2, "applyPhotoStabilization failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_done
    :goto_done
    return-void
.end method

.method public static isRapidRetentionEnabled()Z
    .locals 2

    :try_start_0
    const-string v0, "motion_photo_rapid_shots"

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isPatchEnabled(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_patch_on

    const/4 v0, 0x0

    return v0

    :cond_patch_on
    const-string v0, "pref_motion_photo_rapid_key"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->getBooleanPref(Ljava/lang/String;Z)Z

    move-result v0

    return v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v0, 0x0

    return v0
.end method

.method public static shouldStopOnTilt()Z
    .locals 2

    :try_start_0
    const-string v0, "motion_photo_tilt_stop"

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isPatchEnabled(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_patch_on

    const/4 v0, 0x0

    return v0

    :cond_patch_on
    const-string v0, "pref_motion_photo_stop_on_tilt_key"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->getBooleanPref(Ljava/lang/String;Z)Z

    move-result v0

    return v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v0, 0x0

    return v0
.end method

.method public static isTiltStopReason(Ljava/lang/Object;)Z
    .locals 2

    instance-of v0, p0, Ljava/lang/Enum;

    const/4 v1, 0x0

    if-nez v0, :cond_enum

    return v1

    :cond_enum
    check-cast p0, Ljava/lang/Enum;

    invoke-virtual {p0}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object p0

    const-string v0, "ADAPTIVE_DISTANCE"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_yes

    const-string v0, "MOTION_BLUR"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_yes

    const-string v0, "ROTATION"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_no

    :cond_yes
    const/4 v0, 0x1

    return v0

    :cond_no
    return v1
.end method

.method public static onSensorEvent(Landroid/hardware/SensorEvent;)V
    .locals 3

    if-eqz p0, :cond_ret

    :try_start_0
    iget-object v0, p0, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    if-eqz v0, :cond_ret

    invoke-virtual {v0}, Landroid/hardware/Sensor;->getType()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_check_vals

    return-void

    :cond_check_vals
    iget-object v0, p0, Landroid/hardware/SensorEvent;->values:[F

    if-eqz v0, :cond_ret

    array-length v2, v0

    const/4 v1, 0x3

    if-lt v2, v1, :cond_ret

    const/4 v1, 0x2

    aget v0, v0, v1

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-nez v1, :cond_ret

    invoke-static {v0}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v1

    if-eqz v1, :cond_update

    return-void

    :cond_update
    sget-boolean v1, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->sHasAccel:Z

    if-eqz v1, :cond_first

    sget v1, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->sCurrentGz:F

    const v2, 0x3f333333    # 0.7f

    mul-float/2addr v1, v2

    const v2, 0x3e99999a    # 0.3f

    mul-float/2addr v0, v2

    add-float/2addr v0, v1

    :cond_first
    sput v0, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->sCurrentGz:F

    const/4 v0, 0x1

    sput-boolean v0, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->sHasAccel:Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_ret
    return-void
.end method

.method public static onShutterTiltBaseline()V
    .locals 1

    sget v0, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->sCurrentGz:F

    sput v0, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->sShutterGz:F

    sget-boolean v0, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->sHasAccel:Z

    sput-boolean v0, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->sHasShutterGz:Z

    return-void
.end method

.method public static isDownwardTiltDetected()Z
    .locals 3

    sget-boolean v0, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->sHasAccel:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_ret

    sget-boolean v0, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->sHasShutterGz:Z

    if-eqz v0, :cond_ret

    sget v0, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->sCurrentGz:F

    const/high16 v2, 0x40900000    # 4.5f

    cmpl-float v2, v0, v2

    if-lez v2, :cond_ret

    sget v2, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->sShutterGz:F

    sub-float/2addr v0, v2

    const/high16 v2, 0x40200000    # 2.5f

    cmpl-float v0, v0, v2

    if-lez v0, :cond_ret

    const/4 v1, 0x1

    :cond_ret
    return v1
.end method

.method public static declared-synchronized rotateSessionId()V
    .locals 2

    const-class v0, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;

    monitor-enter v0

    :try_start_0
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->sSessionId:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_done

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1

    :catch_0
    :goto_done
    monitor-exit v0

    return-void
.end method

.method public static declared-synchronized bindSessionId(Ljava/lang/Object;)V
    .locals 4

    const-class v0, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;

    monitor-enter v0

    if-nez p0, :cond_have_tok

    monitor-exit v0

    return-void

    :cond_have_tok
    :try_start_0
    sget-object v1, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->sSessionId:Ljava/lang/String;

    if-nez v1, :cond_have_sid

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->sSessionId:Ljava/lang/String;

    :cond_have_sid
    sget-object v2, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->sShotSessionIds:Ljava/util/WeakHashMap;

    invoke-virtual {v2, p0, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_done

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1

    :catch_0
    move-exception v1

    :try_start_1
    const-string v2, "TomteMP"

    const-string v3, "bindSessionId failed"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_done
    monitor-exit v0

    return-void
.end method

.method public static declared-synchronized getSessionIdFor(Ljava/lang/Object;)Ljava/lang/String;
    .locals 4

    const-class v0, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;

    monitor-enter v0

    if-eqz p0, :cond_fallback

    :try_start_0
    sget-object v1, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->sShotSessionIds:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_fallback

    monitor-exit v0

    return-object v1

    :cond_fallback
    :try_start_1
    sget-object v1, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->sSessionId:Ljava/lang/String;

    if-nez v1, :cond_have_sid

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->sSessionId:Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_have_sid
    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1

    :catch_0
    move-exception v1

    :try_start_2
    const-string v2, "TomteMP"

    const-string v3, "getSessionIdFor failed"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    sget-object v1, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->sSessionId:Ljava/lang/String;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit v0

    return-object v1
.end method

.method public static writeContinuousMetadata(Lhat;JJJLjava/lang/String;)V
    .locals 4

    if-nez p0, :cond_have_args

    return-void

    :cond_have_args
    :try_start_0
    const-string v0, "motion_photo_continuous_metadata"

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isPatchEnabled(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_patch_on

    return-void

    :cond_patch_on
    move-object v0, p7

    if-nez v0, :cond_have_sid

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->getSessionIdFor(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :cond_have_sid
    if-nez v0, :cond_sid_ready

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->sSessionId:Ljava/lang/String;

    :cond_sid_ready
    const-string v1, "http://ns.google.com/photos/1.0/camera/"

    const-string v2, "MotionPhotoSessionId"

    invoke-interface {p0, v1, v2, v0}, Lhat;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v2, "MotionPhotoClipStartUs"

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {p0, v1, v2, v3}, Lhat;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v2, "MotionPhotoClipEndUs"

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {p0, v1, v2, v3}, Lhat;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v2, "MotionPhotoShutterUs"

    invoke-static {p5, p6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {p0, v1, v2, v3}, Lhat;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_done

    :catch_0
    move-exception v0

    const-string v1, "TomteMP"

    const-string v2, "writeContinuousMetadata failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_done
    return-void
.end method
