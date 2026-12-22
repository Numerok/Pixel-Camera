.class public final Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;
.super Ljava/lang/Object;


# static fields
.field private static final ACTIVE_AUDIO_GRACE_US:J = 0x30d40L
.field private static final DEFAULT_POST_NS:J = 0x59682f00L
.field private static final DEFAULT_PRE_US:J = 0x16e360L
.field private static final DEFAULT_TOTAL_MAX_US:J = 0x2dc6c0L
.field private static final GCAMERA_NS:Ljava/lang/String; = "http://ns.google.com/photos/1.0/camera/"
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
.field private static volatile sSessionId:Ljava/lang/String;


# direct methods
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

.method public static getAudioTailGraceUs(Z)J
    .locals 2

    if-eqz p0, :cond_normal

    const-wide/32 v0, 0xa2c2a

    return-wide v0

    :cond_normal
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->isAudioEnabled()Z

    move-result v0

    if-eqz v0, :cond_stock

    const-wide/32 v0, 0x30d40

    return-wide v0

    :cond_stock
    const-wide/32 v0, 0x1046a

    return-wide v0
.end method

.method public static onAudioSessionStart(Lymt;)V
    .locals 2

    if-nez p0, :cond_have_opt

    return-void

    :cond_have_opt
    :try_start_0
    invoke-virtual {p0}, Lymt;->h()Z

    move-result v0

    if-nez v0, :cond_present

    return-void

    :cond_present
    invoke-virtual {p0}, Lymt;->c()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_not_null

    return-void

    :cond_not_null
    check-cast v0, Lmig;

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->sActiveSamplerRef:Ljava/lang/ref/WeakReference;

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->isAudioEnabled()Z

    move-result v1

    if-eqz v1, :cond_done

    invoke-virtual {v0}, Lmig;->a()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_done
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
    .locals 1

    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->isAudioEnabled()Z

    move-result v0

    if-nez v0, :cond_enabled

    return-void

    :cond_enabled
    sget-object v0, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->sActiveSamplerRef:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_has_ref

    return-void

    :cond_has_ref
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmig;

    if-eqz v0, :cond_done

    invoke-virtual {v0}, Lmig;->a()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_done
    return-void
.end method

.method public static onAudioBufferingDisabled()V
    .locals 1

    :try_start_0
    sget-object v0, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->sActiveSamplerRef:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_has_ref

    return-void

    :cond_has_ref
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmig;

    if-eqz v0, :cond_done

    invoke-virtual {v0}, Lmig;->b()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_done
    return-void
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
    const-string v0, "pref_motion_photo_stab_key"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->getBooleanPref(Ljava/lang/String;Z)Z

    move-result v0

    return v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v0, 0x1

    return v0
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

.method public static rotateSessionId()V
    .locals 1

    :try_start_0
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->sSessionId:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public static writeContinuousMetadata(Lhat;Lohk;J)V
    .locals 5

    if-eqz p0, :cond_done

    if-nez p1, :cond_have_args

    return-void

    :cond_have_args
    :try_start_0
    const-string v0, "motion_photo_continuous_metadata"

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isPatchEnabled(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_patch_on

    return-void

    :cond_patch_on
    sget-object v0, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->sSessionId:Ljava/lang/String;

    if-nez v0, :cond_have_sid

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/google/android/patch/cameralooks/TomteMotionPhotoHelper;->sSessionId:Ljava/lang/String;

    :cond_have_sid
    const-string v1, "http://ns.google.com/photos/1.0/camera/"

    const-string v2, "MotionPhotoSessionId"

    invoke-interface {p0, v1, v2, v0}, Lhat;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v0, p1, Lohk;->d:Lojj;

    if-eqz v0, :cond_write_shutter

    invoke-virtual {v0}, Lojj;->a()Lojj;

    move-result-object v0

    if-eqz v0, :cond_write_shutter

    const-string v2, "MotionPhotoClipStartUs"

    iget-wide v3, v0, Lojj;->c:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {p0, v1, v2, v3}, Lhat;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v2, "MotionPhotoClipEndUs"

    iget-wide v3, v0, Lojj;->d:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {p0, v1, v2, v3}, Lhat;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_write_shutter
    const-string v2, "MotionPhotoShutterUs"

    iget-wide v3, p1, Lohk;->e:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {p0, v1, v2, v3}, Lhat;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_done
    return-void
.end method
