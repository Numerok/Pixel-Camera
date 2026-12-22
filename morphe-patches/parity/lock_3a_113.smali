.class public final Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;
.super Ljava/lang/Object;
.source "Tomte3aLockHelper.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/view/View$OnLayoutChangeListener;
.implements Ljava/lang/Runnable;


# static fields
.field private static final COLOR_LOCKED_BG:I = -0x440dc

.field private static final COLOR_LOCKED_STROKE:I = -0x32cb3

.field private static final COLOR_LOCKED_TEXT:I = -0xeee7d9

.field private static final COLOR_UNLOCKED_BG:I = 0x73000000

.field private static final COLOR_UNLOCKED_STROKE:I = 0x66ffffff

.field private static final COLOR_UNLOCKED_TEXT:I = -0x26000001

.field private static final FOCAL_CHANGE_EPSILON:F = 0.25f

.field private static final ID_AE:I = 0x7f0a0791

.field private static final ID_AF:I = 0x7f0a0792

.field private static final ID_WB:I = 0x7f0a0793

.field private static final INSTANCE:Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;

.field private static final LOG_TAG:Ljava/lang/String; = "Tomte3A"

.field private static final MAIN_HANDLER:Landroid/os/Handler;

.field private static final OVERLAY_TAG:Ljava/lang/String; = "tomte_3a_lock_rail"

.field private static final PATCH_KEY:Ljava/lang/String; = "manual_3a_locks"

.field private static final PREF_SIDE:Ljava/lang/String; = "pref_3a_lock_side_key"

.field private static final QAC_CLASS_SUFFIX:Ljava/lang/String; = ".QuickAccessControls"

.field private static final SLOT_LEFT_1:Ljava/lang/String; = "pref_quick_access_slot_left_1_id"

.field private static final SLOT_LEFT_2:Ljava/lang/String; = "pref_quick_access_slot_left_2_id"

.field private static final SLOT_RIGHT_1:Ljava/lang/String; = "pref_quick_access_slot_right_1_id"

.field private static final SLOT_RIGHT_2:Ljava/lang/String; = "pref_quick_access_slot_right_2_id"

.field private static volatile sActivityRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sAeLocked:Z

.field private static volatile sAePillRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sAfLocked:Z

.field private static volatile sAfPillRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sContainerRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/widget/LinearLayout;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sLastCameraId:Ljava/lang/String;

.field private static volatile sLastFocalLength:F

.field private static volatile sLastFocusDistance:F

.field private static volatile sLockedFocusDistance:F

.field private static volatile sPendingAeUnlock:Z

.field private static volatile sPendingAfUnlock:Z

.field private static volatile sPendingWbUnlock:Z

.field private static volatile sQacViewRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sWbLocked:Z

.field private static volatile sWbPillRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 63
    new-instance v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;

    invoke-direct {v0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;-><init>()V

    sput-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->INSTANCE:Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;

    .line 64
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->MAIN_HANDLER:Landroid/os/Handler;

    .line 74
    const/high16 v0, -0x40800000    # -1.0f

    sput v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLastFocusDistance:F

    .line 75
    sput v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLockedFocusDistance:F

    .line 76
    sput v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLastFocalLength:F

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 87
    return-void
.end method

.method public static applyLocksToBuilder(Landroid/hardware/camera2/CaptureRequest$Builder;)V
    .locals 7

    .line 172
    if-nez p0, :cond_0

    .line 173
    return-void

    .line 176
    :cond_0
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->isFeatureEnabled()Z

    move-result v0

    const/4 v1, 0x3

    const/4 v2, 0x4

    const/4 v3, 0x0

    if-nez v0, :cond_c

    .line 177
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAeLocked:Z

    if-nez v0, :cond_1

    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfLocked:Z

    if-nez v0, :cond_1

    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sWbLocked:Z

    if-nez v0, :cond_1

    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAeUnlock:Z

    if-nez v0, :cond_1

    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAfUnlock:Z

    if-nez v0, :cond_1

    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingWbUnlock:Z

    if-eqz v0, :cond_b

    .line 179
    :cond_1
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAeLocked:Z

    const/4 v4, 0x1

    if-nez v0, :cond_3

    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAeUnlock:Z

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    move v0, v3

    goto :goto_1

    :cond_3
    :goto_0
    move v0, v4

    .line 180
    :goto_1
    sget-boolean v5, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sWbLocked:Z

    if-nez v5, :cond_5

    sget-boolean v5, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingWbUnlock:Z

    if-eqz v5, :cond_4

    goto :goto_2

    :cond_4
    move v5, v3

    goto :goto_3

    :cond_5
    :goto_2
    move v5, v4

    .line 181
    :goto_3
    sget-boolean v6, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfLocked:Z

    if-nez v6, :cond_7

    sget-boolean v6, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAfUnlock:Z

    if-eqz v6, :cond_6

    goto :goto_4

    :cond_6
    move v4, v3

    .line 182
    :cond_7
    :goto_4
    sput-boolean v3, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAeLocked:Z

    .line 183
    sput-boolean v3, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfLocked:Z

    .line 184
    sput-boolean v3, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sWbLocked:Z

    .line 185
    const/high16 v6, -0x40800000    # -1.0f

    sput v6, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLockedFocusDistance:F

    .line 186
    sput-boolean v3, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAeUnlock:Z

    .line 187
    sput-boolean v3, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAfUnlock:Z

    .line 188
    sput-boolean v3, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingWbUnlock:Z

    .line 189
    if-eqz v0, :cond_8

    .line 190
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_LOCK:Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p0, v0, v3}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 192
    :cond_8
    if-eqz v5, :cond_9

    .line 193
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AWB_LOCK:Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p0, v0, v3}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 195
    :cond_9
    if-eqz v4, :cond_b

    .line 196
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isVideoMode()Z

    move-result v0

    if-eqz v0, :cond_a

    goto :goto_5

    :cond_a
    move v1, v2

    .line 197
    :goto_5
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 200
    :cond_b
    return-void

    .line 203
    :cond_c
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAeLocked:Z

    if-eqz v0, :cond_d

    .line 204
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_LOCK:Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, v0, v4}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 205
    sput-boolean v3, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAeUnlock:Z

    goto :goto_6

    .line 206
    :cond_d
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAeUnlock:Z

    if-eqz v0, :cond_e

    .line 207
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_LOCK:Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object v4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p0, v0, v4}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 208
    sput-boolean v3, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAeUnlock:Z

    .line 211
    :cond_e
    :goto_6
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sWbLocked:Z

    if-eqz v0, :cond_f

    .line 212
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AWB_LOCK:Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, v0, v4}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 213
    sput-boolean v3, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingWbUnlock:Z

    goto :goto_7

    .line 214
    :cond_f
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingWbUnlock:Z

    if-eqz v0, :cond_10

    .line 215
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AWB_LOCK:Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object v4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p0, v0, v4}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 216
    sput-boolean v3, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingWbUnlock:Z

    .line 219
    :cond_10
    :goto_7
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfLocked:Z

    if-eqz v0, :cond_12

    .line 220
    sget v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLockedFocusDistance:F

    .line 221
    const/4 v1, 0x0

    cmpl-float v1, v0, v1

    if-ltz v1, :cond_11

    .line 222
    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 223
    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->LENS_FOCUS_DISTANCE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 225
    :cond_11
    sput-boolean v3, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAfUnlock:Z

    goto :goto_9

    .line 226
    :cond_12
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAfUnlock:Z

    if-eqz v0, :cond_14

    .line 227
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isVideoMode()Z

    move-result v0

    if-eqz v0, :cond_13

    goto :goto_8

    :cond_13
    move v1, v2

    .line 228
    :goto_8
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 229
    sput-boolean v3, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAfUnlock:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_a

    .line 226
    :cond_14
    :goto_9
    nop

    .line 233
    :goto_a
    goto :goto_b

    .line 231
    :catchall_0
    move-exception p0

    .line 232
    const-string v0, "Tomte3A"

    const-string v1, "applyLocksToBuilder failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 234
    :goto_b
    return-void
.end method

.method private static attachQacLayoutListener(Landroid/view/ViewGroup;)V
    .locals 1

    .line 507
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sQacViewRef:Ljava/lang/ref/WeakReference;

    .line 508
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 509
    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 510
    return-void

    .line 512
    :cond_1
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->findQuickAccessControls(Landroid/view/View;)Landroid/view/View;

    move-result-object p0

    .line 513
    if-eqz p0, :cond_2

    .line 514
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->INSTANCE:Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;

    invoke-virtual {p0, v0}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 515
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->INSTANCE:Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;

    invoke-virtual {p0, v0}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 516
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sQacViewRef:Ljava/lang/ref/WeakReference;

    .line 518
    :cond_2
    return-void
.end method

.method private static countActiveSlotsForSide(Landroid/content/Context;Z)I
    .locals 3

    .line 612
    const/4 v0, 0x0

    :try_start_0
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 613
    if-eqz p1, :cond_0

    const-string v1, "pref_quick_access_slot_right_1_id"

    goto :goto_0

    :cond_0
    const-string v1, "pref_quick_access_slot_left_1_id"

    :goto_0
    const/4 v2, -0x1

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 614
    if-eqz p1, :cond_1

    const-string p1, "pref_quick_access_slot_right_2_id"

    goto :goto_1

    :cond_1
    const-string p1, "pref_quick_access_slot_left_2_id"

    :goto_1
    invoke-interface {p0, p1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 615
    nop

    .line 616
    if-ltz v1, :cond_2

    .line 617
    const/4 v0, 0x1

    .line 619
    :cond_2
    if-ltz p0, :cond_3

    .line 620
    add-int/lit8 v0, v0, 0x1

    .line 622
    :cond_3
    return v0

    .line 623
    :catchall_0
    move-exception p0

    .line 624
    return v0
.end method

.method private static createPill(Landroid/app/Activity;ILjava/lang/String;I)Landroid/widget/TextView;
    .locals 2

    .line 460
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 461
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setId(I)V

    .line 462
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 463
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 464
    const/4 p1, 0x2

    const/high16 p2, 0x41380000    # 11.5f

    invoke-virtual {v0, p1, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 465
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 466
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 467
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 468
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 469
    sget-object p1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->INSTANCE:Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 471
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    .line 472
    const/16 p2, 0x28

    invoke-static {p0, p2}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result p2

    const/16 v1, 0x20

    invoke-static {p0, v1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result p0

    invoke-direct {p1, p2, p0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 473
    iput p3, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 474
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 475
    return-object v0
.end method

.method private static dp(Landroid/content/Context;I)I
    .locals 0

    .line 629
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 630
    int-to-float p1, p1

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static findOrCreateContainer(Landroid/app/Activity;Landroid/view/ViewGroup;)Landroid/widget/LinearLayout;
    .locals 6

    .line 417
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sContainerRef:Ljava/lang/ref/WeakReference;

    .line 418
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 419
    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-ne v1, p1, :cond_1

    .line 420
    return-object v0

    .line 423
    :cond_1
    const-string v0, "tomte_3a_lock_rail"

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    .line 424
    instance-of v2, v1, Landroid/widget/LinearLayout;

    if-eqz v2, :cond_2

    .line 425
    check-cast v1, Landroid/widget/LinearLayout;

    .line 426
    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sContainerRef:Ljava/lang/ref/WeakReference;

    .line 427
    return-object v1

    .line 430
    :cond_2
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 431
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 432
    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 433
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 434
    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 435
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 437
    const/16 v2, 0x8

    invoke-static {p0, v2}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result v2

    .line 438
    const v3, 0x7f0a0791

    const-string v4, "AE"

    invoke-static {p0, v3, v4, v0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->createPill(Landroid/app/Activity;ILjava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 439
    const v3, 0x7f0a0792

    const-string v4, "AF"

    invoke-static {p0, v3, v4, v2}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->createPill(Landroid/app/Activity;ILjava/lang/String;I)Landroid/widget/TextView;

    move-result-object v3

    .line 440
    const v4, 0x7f0a0793

    const-string v5, "WB"

    invoke-static {p0, v4, v5, v2}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->createPill(Landroid/app/Activity;ILjava/lang/String;I)Landroid/widget/TextView;

    move-result-object p0

    .line 442
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 443
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 444
    invoke-virtual {v1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 446
    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v2, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAePillRef:Ljava/lang/ref/WeakReference;

    .line 447
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfPillRef:Ljava/lang/ref/WeakReference;

    .line 448
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sWbPillRef:Ljava/lang/ref/WeakReference;

    .line 449
    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sContainerRef:Ljava/lang/ref/WeakReference;

    .line 451
    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    const v0, 0x800033

    const/4 v2, -0x2

    invoke-direct {p0, v2, v2, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 455
    invoke-virtual {p1, v1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 456
    return-object v1
.end method

.method private static findQuickAccessControls(Landroid/view/View;)Landroid/view/View;
    .locals 4

    .line 521
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 522
    return-object v0

    .line 524
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, ".QuickAccessControls"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 525
    return-object p0

    .line 527
    :cond_1
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_3

    .line 528
    check-cast p0, Landroid/view/ViewGroup;

    .line 529
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    .line 530
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_3

    .line 531
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-static {v3}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->findQuickAccessControls(Landroid/view/View;)Landroid/view/View;

    move-result-object v3

    .line 532
    if-eqz v3, :cond_2

    .line 533
    return-object v3

    .line 530
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 537
    :cond_3
    return-object v0
.end method

.method public static getSideMode()Ljava/lang/String;
    .locals 5

    .line 93
    const-string v0, "off"

    const-string v1, "right"

    const-string v2, "left"

    :try_start_0
    const-string v3, "pref_3a_lock_side_key"

    invoke-static {v3}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getPrefEntry(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 94
    instance-of v4, v3, Ljava/lang/CharSequence;

    if-eqz v4, :cond_2

    .line 95
    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 96
    invoke-virtual {v1, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 97
    return-object v1

    .line 99
    :cond_0
    invoke-virtual {v0, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 100
    return-object v0

    .line 102
    :cond_1
    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_2

    .line 103
    return-object v2

    .line 107
    :cond_2
    goto :goto_0

    .line 106
    :catchall_0
    move-exception v0

    .line 108
    :goto_0
    return-object v2
.end method

.method public static isAeLocked()Z
    .locals 1

    .line 123
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAeLocked:Z

    return v0
.end method

.method public static isAfLocked()Z
    .locals 1

    .line 127
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfLocked:Z

    return v0
.end method

.method public static isFeatureEnabled()Z
    .locals 3

    .line 113
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "manual_3a_locks"

    invoke-static {v1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isPatchEnabled(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 114
    return v0

    .line 116
    :cond_0
    const-string v1, "off"

    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->getSideMode()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    xor-int/lit8 v0, v0, 0x1

    return v0

    .line 117
    :catchall_0
    move-exception v1

    .line 118
    return v0
.end method

.method public static isWbLocked()Z
    .locals 1

    .line 131
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sWbLocked:Z

    return v0
.end method

.method public static onActivityPaused(Landroid/app/Activity;)V
    .locals 1

    .line 333
    :try_start_0
    sget-object p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sContainerRef:Ljava/lang/ref/WeakReference;

    .line 334
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/widget/LinearLayout;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 335
    :goto_0
    if-eqz p0, :cond_1

    .line 336
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 339
    :cond_1
    goto :goto_1

    .line 338
    :catchall_0
    move-exception p0

    .line 340
    :goto_1
    return-void
.end method

.method public static onActivityResumed(Landroid/app/Activity;)V
    .locals 2

    .line 320
    if-nez p0, :cond_0

    .line 321
    return-void

    .line 324
    :cond_0
    :try_start_0
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sActivityRef:Ljava/lang/ref/WeakReference;

    .line 325
    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->scheduleUiRefresh()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 328
    goto :goto_0

    .line 326
    :catchall_0
    move-exception p0

    .line 327
    const-string v0, "Tomte3A"

    const-string v1, "onActivityResumed failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 329
    :goto_0
    return-void
.end method

.method public static onFrameResult(Ljava/lang/String;FF)V
    .locals 3

    .line 138
    const/4 v0, 0x0

    cmpl-float v1, p1, v0

    if-ltz v1, :cond_0

    :try_start_0
    invoke-static {p1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {p1}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v1

    if-nez v1, :cond_0

    .line 139
    sput p1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLastFocusDistance:F

    .line 142
    :cond_0
    nop

    .line 143
    const/4 p1, 0x0

    const/4 v1, 0x1

    if-eqz p0, :cond_2

    .line 144
    sget-object v2, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLastCameraId:Ljava/lang/String;

    .line 145
    if-eqz v2, :cond_1

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 146
    move v2, v1

    goto :goto_0

    .line 148
    :cond_1
    move v2, p1

    :goto_0
    sput-object p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLastCameraId:Ljava/lang/String;

    goto :goto_1

    .line 143
    :cond_2
    move v2, p1

    .line 150
    :goto_1
    cmpl-float p0, p2, v0

    if-lez p0, :cond_4

    invoke-static {p2}, Ljava/lang/Float;->isNaN(F)Z

    move-result p0

    if-nez p0, :cond_4

    .line 151
    sget p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLastFocalLength:F

    .line 152
    cmpl-float v0, p0, v0

    if-lez v0, :cond_3

    sub-float p0, p2, p0

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    const/high16 v0, 0x3e800000    # 0.25f

    cmpl-float p0, p0, v0

    if-lez p0, :cond_3

    .line 153
    move v2, v1

    .line 155
    :cond_3
    sput p2, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLastFocalLength:F

    .line 158
    :cond_4
    if-eqz v2, :cond_5

    sget-boolean p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfLocked:Z

    if-eqz p0, :cond_5

    .line 159
    sput-boolean p1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfLocked:Z

    .line 160
    const/high16 p0, -0x40800000    # -1.0f

    sput p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLockedFocusDistance:F

    .line 161
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAfUnlock:Z

    .line 162
    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->scheduleUiRefresh()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    .line 164
    :catchall_0
    move-exception p0

    .line 165
    const-string p1, "Tomte3A"

    const-string p2, "onFrameResult failed"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_3

    .line 166
    :cond_5
    :goto_2
    nop

    .line 167
    :goto_3
    return-void
.end method

.method public static onViewfinderLongPress()Z
    .locals 4

    .line 240
    const-string v0, "Tomte3A"

    const/4 v1, 0x0

    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->isFeatureEnabled()Z

    move-result v2

    if-nez v2, :cond_0

    .line 241
    return v1

    .line 243
    :cond_0
    sget-boolean v2, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAeLocked:Z

    const/4 v3, 0x1

    if-nez v2, :cond_2

    sget-boolean v2, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfLocked:Z

    if-nez v2, :cond_2

    sget-boolean v2, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sWbLocked:Z

    if-eqz v2, :cond_1

    goto :goto_0

    :cond_1
    move v2, v1

    goto :goto_1

    :cond_2
    :goto_0
    move v2, v3

    .line 244
    :goto_1
    if-eqz v2, :cond_3

    .line 245
    invoke-static {v1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->setAeLockedInternal(Z)V

    .line 246
    invoke-static {v1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->setAfLockedInternal(Z)V

    .line 247
    invoke-static {v1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->setWbLockedInternal(Z)V

    goto :goto_2

    .line 249
    :cond_3
    invoke-static {v3}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->setAeLockedInternal(Z)V

    .line 250
    invoke-static {v3}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->setAfLockedInternal(Z)V

    .line 251
    invoke-static {v3}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->setWbLockedInternal(Z)V

    .line 253
    :goto_2
    invoke-static {v1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->performHaptic(I)V

    .line 254
    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->scheduleUiRefresh()V

    .line 255
    if-eqz v2, :cond_4

    const-string v2, "Long-press unlocked all 3A"

    goto :goto_3

    :cond_4
    const-string v2, "Long-press locked all 3A"

    :goto_3
    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 256
    return v3

    .line 257
    :catchall_0
    move-exception v2

    .line 258
    const-string v3, "onViewfinderLongPress failed"

    invoke-static {v0, v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 259
    return v1
.end method

.method private static performHaptic(I)V
    .locals 1

    .line 308
    :try_start_0
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sContainerRef:Ljava/lang/ref/WeakReference;

    .line 309
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 310
    :goto_0
    if-eqz v0, :cond_1

    .line 311
    invoke-virtual {v0, p0}, Landroid/view/View;->performHapticFeedback(I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 314
    :cond_1
    goto :goto_1

    .line 313
    :catchall_0
    move-exception p0

    .line 315
    :goto_1
    return-void
.end method

.method private static scheduleUiRefresh()V
    .locals 2

    .line 345
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_0

    .line 346
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->INSTANCE:Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;

    invoke-virtual {v0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->run()V

    goto :goto_0

    .line 348
    :cond_0
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->MAIN_HANDLER:Landroid/os/Handler;

    sget-object v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->INSTANCE:Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 349
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->MAIN_HANDLER:Landroid/os/Handler;

    sget-object v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->INSTANCE:Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 351
    :goto_0
    return-void
.end method

.method private static setAeLockedInternal(Z)V
    .locals 2

    .line 264
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p0, :cond_0

    .line 265
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAeLocked:Z

    .line 266
    sput-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAeUnlock:Z

    goto :goto_0

    .line 268
    :cond_0
    sget-boolean p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAeLocked:Z

    if-eqz p0, :cond_1

    .line 269
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAeUnlock:Z

    .line 271
    :cond_1
    sput-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAeLocked:Z

    .line 273
    :goto_0
    return-void
.end method

.method private static setAfLockedInternal(Z)V
    .locals 3

    .line 276
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p0, :cond_1

    .line 277
    sget p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLastFocusDistance:F

    .line 278
    const/4 v2, 0x0

    cmpl-float v2, p0, v2

    if-ltz v2, :cond_0

    .line 279
    sput p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLockedFocusDistance:F

    .line 280
    sput-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfLocked:Z

    .line 281
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAfUnlock:Z

    goto :goto_0

    .line 283
    :cond_0
    const-string p0, "Tomte3A"

    const-string v0, "AF lock requested before first focus distance result"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 285
    :goto_0
    goto :goto_1

    .line 286
    :cond_1
    sget-boolean p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfLocked:Z

    if-eqz p0, :cond_2

    .line 287
    sput-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAfUnlock:Z

    .line 289
    :cond_2
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfLocked:Z

    .line 290
    const/high16 p0, -0x40800000    # -1.0f

    sput p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLockedFocusDistance:F

    .line 292
    :goto_1
    return-void
.end method

.method private static setWbLockedInternal(Z)V
    .locals 2

    .line 295
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p0, :cond_0

    .line 296
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sWbLocked:Z

    .line 297
    sput-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingWbUnlock:Z

    goto :goto_0

    .line 299
    :cond_0
    sget-boolean p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sWbLocked:Z

    if-eqz p0, :cond_1

    .line 300
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingWbUnlock:Z

    .line 302
    :cond_1
    sput-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sWbLocked:Z

    .line 304
    :goto_0
    return-void
.end method

.method private static stylePill(Landroid/app/Activity;Ljava/lang/ref/WeakReference;Z)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/widget/TextView;",
            ">;Z)V"
        }
    .end annotation

    .line 485
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 486
    :goto_0
    if-nez p1, :cond_1

    .line 487
    return-void

    .line 489
    :cond_1
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 490
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 491
    const/16 v1, 0xa

    invoke-static {p0, v1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 492
    const/4 v1, 0x1

    if-eqz p2, :cond_2

    .line 493
    const p2, -0x440dc

    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 494
    invoke-static {p0, v1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result p0

    const p2, -0x32cb3

    invoke-virtual {v0, p0, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 495
    const p0, -0xeee7d9

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 496
    const/high16 p0, 0x3f800000    # 1.0f

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setAlpha(F)V

    goto :goto_1

    .line 498
    :cond_2
    const/high16 p2, 0x73000000

    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 499
    invoke-static {p0, v1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result p0

    const p2, 0x66ffffff

    invoke-virtual {v0, p0, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 500
    const p0, -0x26000001

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 501
    const p0, 0x3f6147ae    # 0.88f

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setAlpha(F)V

    .line 503
    :goto_1
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 504
    return-void
.end method

.method private static updateContainerPosition(Landroid/app/Activity;Landroid/view/ViewGroup;Landroid/widget/LinearLayout;)V
    .locals 9

    .line 541
    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->getSideMode()Ljava/lang/String;

    move-result-object v0

    .line 542
    const-string v1, "right"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 544
    invoke-static {p0, v0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->countActiveSlotsForSide(Landroid/content/Context;Z)I

    move-result v1

    .line 545
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getHeight()I

    move-result v2

    .line 546
    if-gtz v2, :cond_0

    .line 547
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 550
    :cond_0
    const/16 v3, 0x8c

    invoke-static {p0, v3}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result v3

    .line 551
    sget-object v4, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sQacViewRef:Ljava/lang/ref/WeakReference;

    .line 552
    if-eqz v4, :cond_1

    invoke-virtual {v4}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    goto :goto_0

    :cond_1
    const/4 v4, 0x0

    .line 553
    :goto_0
    const/4 v5, 0x1

    const/4 v6, 0x2

    if-eqz v4, :cond_2

    invoke-virtual {v4}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-virtual {v4}, Landroid/view/View;->getHeight()I

    move-result v7

    if-lez v7, :cond_2

    .line 554
    new-array v7, v6, [I

    .line 555
    new-array v8, v6, [I

    .line 556
    invoke-virtual {v4, v7}, Landroid/view/View;->getLocationInWindow([I)V

    .line 557
    invoke-virtual {p1, v8}, Landroid/view/ViewGroup;->getLocationInWindow([I)V

    .line 558
    aget p1, v7, v5

    aget v4, v8, v5

    sub-int/2addr p1, v4

    .line 559
    const/16 v4, 0x50

    invoke-static {p0, v4}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result v4

    if-le p1, v4, :cond_2

    div-int/lit8 v4, v2, 0x2

    if-ge p1, v4, :cond_2

    .line 560
    move v3, p1

    .line 565
    :cond_2
    if-lt v1, v6, :cond_3

    .line 566
    const/16 p1, 0x98

    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result p1

    goto :goto_1

    .line 567
    :cond_3
    if-ne v1, v5, :cond_4

    .line 568
    const/16 p1, 0x5c

    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result p1

    goto :goto_1

    .line 570
    :cond_4
    const/16 p1, 0x20

    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result p1

    .line 573
    :goto_1
    const/16 v1, 0x84

    invoke-static {p0, v1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result v1

    .line 574
    const/16 v4, 0x136

    invoke-static {p0, v4}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result v4

    sub-int/2addr v2, v4

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 575
    add-int/2addr v3, p1

    .line 576
    if-ge v3, v1, :cond_5

    .line 577
    goto :goto_2

    .line 578
    :cond_5
    if-le v3, v2, :cond_6

    .line 579
    move v1, v2

    goto :goto_2

    .line 578
    :cond_6
    move v1, v3

    .line 582
    :goto_2
    const/16 p1, 0xc

    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result p0

    .line 583
    if-eqz v0, :cond_7

    const p1, 0x800005

    goto :goto_3

    :cond_7
    const p1, 0x800003

    :goto_3
    or-int/lit8 p1, p1, 0x30

    .line 585
    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 587
    nop

    .line 588
    instance-of v2, v0, Landroid/widget/FrameLayout$LayoutParams;

    if-eqz v2, :cond_8

    .line 589
    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, 0x0

    goto :goto_4

    .line 591
    :cond_8
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v0, v2, v2, p1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 595
    nop

    .line 597
    :goto_4
    if-nez v5, :cond_9

    iget v2, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    if-ne v2, p1, :cond_9

    iget v2, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    if-ne v2, v1, :cond_9

    .line 600
    invoke-virtual {v0}, Landroid/widget/FrameLayout$LayoutParams;->getMarginStart()I

    move-result v2

    if-ne v2, p0, :cond_9

    .line 601
    invoke-virtual {v0}, Landroid/widget/FrameLayout$LayoutParams;->getMarginEnd()I

    move-result v2

    if-eq v2, p0, :cond_a

    .line 602
    :cond_9
    iput p1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 603
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 604
    invoke-virtual {v0, p0}, Landroid/widget/FrameLayout$LayoutParams;->setMarginStart(I)V

    .line 605
    invoke-virtual {v0, p0}, Landroid/widget/FrameLayout$LayoutParams;->setMarginEnd(I)V

    .line 606
    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 608
    :cond_a
    return-void
.end method

.method private static updatePillStyles(Landroid/app/Activity;)V
    .locals 2

    .line 479
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAePillRef:Ljava/lang/ref/WeakReference;

    sget-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAeLocked:Z

    invoke-static {p0, v0, v1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->stylePill(Landroid/app/Activity;Ljava/lang/ref/WeakReference;Z)V

    .line 480
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfPillRef:Ljava/lang/ref/WeakReference;

    sget-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfLocked:Z

    invoke-static {p0, v0, v1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->stylePill(Landroid/app/Activity;Ljava/lang/ref/WeakReference;Z)V

    .line 481
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sWbPillRef:Ljava/lang/ref/WeakReference;

    sget-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sWbLocked:Z

    invoke-static {p0, v0, v1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->stylePill(Landroid/app/Activity;Ljava/lang/ref/WeakReference;Z)V

    .line 482
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 386
    if-nez p1, :cond_0

    .line 387
    return-void

    .line 390
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    .line 391
    const v1, 0x7f0a0791

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_2

    .line 392
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAeLocked:Z

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    move v2, v3

    :goto_0
    invoke-static {v2}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->setAeLockedInternal(Z)V

    goto :goto_3

    .line 393
    :cond_2
    const v1, 0x7f0a0792

    if-ne v0, v1, :cond_4

    .line 394
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfLocked:Z

    if-nez v0, :cond_3

    goto :goto_1

    :cond_3
    move v2, v3

    :goto_1
    invoke-static {v2}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->setAfLockedInternal(Z)V

    goto :goto_3

    .line 395
    :cond_4
    const v1, 0x7f0a0793

    if-ne v0, v1, :cond_6

    .line 396
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sWbLocked:Z

    if-nez v0, :cond_5

    goto :goto_2

    :cond_5
    move v2, v3

    :goto_2
    invoke-static {v2}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->setWbLockedInternal(Z)V

    .line 400
    :goto_3
    const/4 v0, 0x3

    invoke-virtual {p1, v0}, Landroid/view/View;->performHapticFeedback(I)Z

    .line 401
    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->scheduleUiRefresh()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 404
    goto :goto_4

    .line 398
    :cond_6
    return-void

    .line 402
    :catchall_0
    move-exception p1

    .line 403
    const-string v0, "Tomte3A"

    const-string v1, "onClick failed"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 405
    :goto_4
    return-void
.end method

.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 0

    .line 411
    if-ne p2, p6, :cond_0

    if-ne p3, p7, :cond_0

    if-ne p4, p8, :cond_0

    if-eq p5, p9, :cond_1

    .line 412
    :cond_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->scheduleUiRefresh()V

    .line 414
    :cond_1
    return-void
.end method

.method public run()V
    .locals 4

    .line 356
    :try_start_0
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sActivityRef:Ljava/lang/ref/WeakReference;

    .line 357
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 358
    :goto_0
    if-eqz v0, :cond_5

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_5

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    .line 361
    :cond_1
    const v1, 0x1020002

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    .line 362
    if-nez v1, :cond_2

    .line 363
    return-void

    .line 366
    :cond_2
    invoke-static {v0, v1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->findOrCreateContainer(Landroid/app/Activity;Landroid/view/ViewGroup;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 367
    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->isFeatureEnabled()Z

    move-result v3

    if-nez v3, :cond_3

    .line 368
    const/16 v0, 0x8

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 369
    return-void

    .line 372
    :cond_3
    invoke-static {v1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->attachQacLayoutListener(Landroid/view/ViewGroup;)V

    .line 373
    invoke-static {v0, v1, v2}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->updateContainerPosition(Landroid/app/Activity;Landroid/view/ViewGroup;Landroid/widget/LinearLayout;)V

    .line 374
    invoke-static {v0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->updatePillStyles(Landroid/app/Activity;)V

    .line 375
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_4

    .line 376
    const/4 v0, 0x0

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 377
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->bringToFront()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 381
    :cond_4
    goto :goto_2

    .line 359
    :cond_5
    :goto_1
    return-void

    .line 379
    :catchall_0
    move-exception v0

    .line 380
    const-string v1, "Tomte3A"

    const-string v2, "UI refresh failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 382
    :goto_2
    return-void
.end method
