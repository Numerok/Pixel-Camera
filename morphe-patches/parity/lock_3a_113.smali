.class public final Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;
.super Ljava/lang/Object;
.source "Tomte3aLockHelper.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/view/View$OnLayoutChangeListener;
.implements Ljava/lang/Runnable;


# static fields
.field private static final COLOR_CARD_BG:I = -0x73e1e1e2

.field private static final COLOR_LOCKED_BG:I = -0x440dc

.field private static final COLOR_LOCKED_STROKE:I = -0x32cb3

.field private static final COLOR_LOCKED_TEXT:I = -0xeee7d9

.field private static final COLOR_UNLOCKED_BG:I = 0x2effffff

.field private static final COLOR_UNLOCKED_STROKE:I = 0x24ffffff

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

.field public static final PLACEHOLDER_LOCX_ID:I = 0x6

.field private static final QAC_CLASS_SUFFIX:Ljava/lang/String; = ".QuickAccessControls"

.field private static final SLOT_LEFT_1:Ljava/lang/String; = "pref_quick_access_slot_left_1_id"

.field private static final SLOT_LEFT_2:Ljava/lang/String; = "pref_quick_access_slot_left_2_id"

.field private static final SLOT_RIGHT_1:Ljava/lang/String; = "pref_quick_access_slot_right_1_id"

.field private static final SLOT_RIGHT_2:Ljava/lang/String; = "pref_quick_access_slot_right_2_id"

.field private static final STOCK_FALLBACK_TITLE_RES:I = 0x7f1304b1

.field public static final STOCK_LOCK_ICON_RES:I = 0x7f080394

.field private static final TITLE_RES_NAME:Ljava/lang/String; = "tomte_qa_3a_lock_title"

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

.field private static volatile sCachedQacHeight:I

.field private static volatile sCachedQacTop:I

.field private static volatile sCachedTitleResId:I

.field private static volatile sContainerRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/widget/LinearLayout;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sFocusIndicatorRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sFocusSetLockedMethod:Ljava/lang/reflect/Method;

.field private static volatile sHasReportedSlots:Z

.field private static volatile sLastCameraId:Ljava/lang/String;

.field private static volatile sLastFocalLength:F

.field private static volatile sLastFocusDistance:F

.field private static volatile sLastLoggedGeom:Ljava/lang/String;

.field private static volatile sLastLoggedSlot:I

.field private static volatile sLiveSessionRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sLiveSessionSetMethod:Ljava/lang/reflect/Method;

.field private static volatile sLock3AMethod:Ljava/lang/reflect/Method;

.field private static volatile sLockedFocusDistance:F

.field private static volatile sParamCtor:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "*>;"
        }
    .end annotation
.end field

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

.field private static volatile sReportedIsRight:Z

.field private static volatile sReportedRow:I

.field private static volatile sSliderExpanded:Z

.field private static volatile sSyncingNativeIndicator:Z

.field private static volatile sUnlock3AMethod:Ljava/lang/reflect/Method;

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

    .line 77
    new-instance v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;

    invoke-direct {v0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;-><init>()V

    sput-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->INSTANCE:Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;

    .line 78
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->MAIN_HANDLER:Landroid/os/Handler;

    .line 91
    const/high16 v0, -0x40800000    # -1.0f

    sput v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLastFocusDistance:F

    .line 92
    sput v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLockedFocusDistance:F

    .line 93
    sput v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLastFocalLength:F

    .line 97
    const/4 v0, -0x1

    sput v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sCachedQacTop:I

    .line 98
    sput v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sCachedQacHeight:I

    .line 99
    const/4 v1, -0x2

    sput v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLastLoggedSlot:I

    .line 104
    sput v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sReportedRow:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 122
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 123
    return-void
.end method

.method private static applyContainerBackground(Landroid/app/Activity;Landroid/widget/LinearLayout;Z)V
    .locals 11

    .line 800
    const/16 v0, 0x10

    invoke-static {p0, v0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result p0

    int-to-float p0, p0

    .line 801
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 802
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 803
    const v2, -0x73e1e1e2

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 804
    const/4 v2, 0x7

    const/4 v3, 0x6

    const/4 v4, 0x5

    const/4 v5, 0x4

    const/4 v6, 0x3

    const/4 v7, 0x2

    const/4 v8, 0x1

    const/16 v9, 0x8

    const/4 v10, 0x0

    if-eqz p2, :cond_0

    .line 805
    new-array p2, v9, [F

    aput p0, p2, v1

    aput p0, p2, v8

    aput v10, p2, v7

    aput v10, p2, v6

    aput v10, p2, v5

    aput v10, p2, v4

    aput p0, p2, v3

    aput p0, p2, v2

    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    goto :goto_0

    .line 807
    :cond_0
    new-array p2, v9, [F

    aput v10, p2, v1

    aput v10, p2, v8

    aput p0, p2, v7

    aput p0, p2, v6

    aput p0, p2, v5

    aput p0, p2, v4

    aput v10, p2, v3

    aput v10, p2, v2

    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 809
    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 810
    return-void
.end method

.method public static applyLocksToBuilder(Landroid/hardware/camera2/CaptureRequest$Builder;)V
    .locals 5

    .line 495
    if-nez p0, :cond_0

    .line 496
    return-void

    .line 499
    :cond_0
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->isPatchEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_b

    .line 500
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

    if-eqz v0, :cond_a

    .line 502
    :cond_1
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAeLocked:Z

    const/4 v2, 0x1

    if-nez v0, :cond_3

    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAeUnlock:Z

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    move v0, v1

    goto :goto_1

    :cond_3
    :goto_0
    move v0, v2

    .line 503
    :goto_1
    sget-boolean v3, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sWbLocked:Z

    if-nez v3, :cond_5

    sget-boolean v3, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingWbUnlock:Z

    if-eqz v3, :cond_4

    goto :goto_2

    :cond_4
    move v3, v1

    goto :goto_3

    :cond_5
    :goto_2
    move v3, v2

    .line 504
    :goto_3
    sget-boolean v4, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfLocked:Z

    if-nez v4, :cond_7

    sget-boolean v4, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAfUnlock:Z

    if-eqz v4, :cond_6

    goto :goto_4

    :cond_6
    move v2, v1

    .line 505
    :cond_7
    :goto_4
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAeLocked:Z

    .line 506
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfLocked:Z

    .line 507
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sWbLocked:Z

    .line 508
    const/high16 v4, -0x40800000    # -1.0f

    sput v4, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLockedFocusDistance:F

    .line 509
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAeUnlock:Z

    .line 510
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAfUnlock:Z

    .line 511
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingWbUnlock:Z

    .line 512
    if-eqz v0, :cond_8

    .line 513
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_LOCK:Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p0, v0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 515
    :cond_8
    if-eqz v3, :cond_9

    .line 516
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AWB_LOCK:Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p0, v0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 518
    :cond_9
    if-eqz v2, :cond_a

    .line 519
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->getCafMode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 522
    :cond_a
    return-void

    .line 525
    :cond_b
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAeLocked:Z

    if-eqz v0, :cond_c

    .line 526
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_LOCK:Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, v0, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 527
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAeUnlock:Z

    goto :goto_5

    .line 528
    :cond_c
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAeUnlock:Z

    if-eqz v0, :cond_d

    .line 529
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_LOCK:Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p0, v0, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 530
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAeUnlock:Z

    .line 533
    :cond_d
    :goto_5
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sWbLocked:Z

    if-eqz v0, :cond_e

    .line 534
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AWB_LOCK:Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, v0, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 535
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingWbUnlock:Z

    goto :goto_6

    .line 536
    :cond_e
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingWbUnlock:Z

    if-eqz v0, :cond_f

    .line 537
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AWB_LOCK:Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p0, v0, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 538
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingWbUnlock:Z

    .line 541
    :cond_f
    :goto_6
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfLocked:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v0, :cond_12

    .line 544
    const/4 v0, 0x0

    :try_start_1
    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p0, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->get(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    .line 545
    sget-object v3, Landroid/hardware/camera2/CaptureRequest;->LENS_FOCUS_DISTANCE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p0, v3}, Landroid/hardware/camera2/CaptureRequest$Builder;->get(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Float;

    .line 546
    if-eqz v2, :cond_10

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-nez v2, :cond_10

    if-eqz v3, :cond_10

    .line 547
    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v2

    cmpl-float v2, v2, v0

    if-ltz v2, :cond_10

    .line 548
    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v2

    if-nez v2, :cond_10

    .line 549
    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v2

    if-nez v2, :cond_10

    .line 550
    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v2

    sget v4, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLockedFocusDistance:F

    sub-float/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const v4, 0x3a83126f    # 0.001f

    cmpl-float v2, v2, v4

    if-lez v2, :cond_10

    .line 551
    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v2

    sput v2, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLockedFocusDistance:F
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 554
    :cond_10
    goto :goto_7

    .line 553
    :catchall_0
    move-exception v2

    .line 555
    :goto_7
    :try_start_2
    sget v2, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLockedFocusDistance:F

    .line 556
    cmpl-float v0, v2, v0

    if-ltz v0, :cond_11

    .line 557
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p0, v0, v3}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 558
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->LENS_FOCUS_DISTANCE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-virtual {p0, v0, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 560
    :cond_11
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAfUnlock:Z

    goto :goto_8

    .line 561
    :cond_12
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAfUnlock:Z

    if-eqz v0, :cond_13

    .line 562
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->getCafMode()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0, v0, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 563
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAfUnlock:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_9

    .line 561
    :cond_13
    :goto_8
    nop

    .line 567
    :goto_9
    goto :goto_a

    .line 565
    :catchall_1
    move-exception p0

    .line 566
    const-string v0, "Tomte3A"

    const-string v1, "applyLocksToBuilder failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 568
    :goto_a
    return-void
.end method

.method private static attachQacLayoutListener(Landroid/view/ViewGroup;)V
    .locals 1

    .line 841
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sQacViewRef:Ljava/lang/ref/WeakReference;

    .line 842
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 843
    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 844
    return-void

    .line 846
    :cond_1
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->findQuickAccessControls(Landroid/view/View;)Landroid/view/View;

    move-result-object p0

    .line 847
    if-eqz p0, :cond_2

    .line 848
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->INSTANCE:Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;

    invoke-virtual {p0, v0}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 849
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->INSTANCE:Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;

    invoke-virtual {p0, v0}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 850
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sQacViewRef:Ljava/lang/ref/WeakReference;

    .line 852
    :cond_2
    return-void
.end method

.method private static createPill(Landroid/app/Activity;ILjava/lang/String;I)Landroid/widget/TextView;
    .locals 1

    .line 781
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 782
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setId(I)V

    .line 783
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 784
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 785
    const/4 p1, 0x2

    const/high16 p2, 0x41280000    # 10.5f

    invoke-virtual {v0, p1, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 786
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 787
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 788
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 789
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 790
    sget-object p1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->INSTANCE:Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 792
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    .line 793
    const/16 p2, 0x1e

    invoke-static {p0, p2}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result p0

    const/4 p2, -0x1

    invoke-direct {p1, p2, p0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 794
    iput p3, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 795
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 796
    return-object v0
.end method

.method private static dispatch3A(ZZZZ)V
    .locals 10

    .line 279
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLiveSessionRef:Ljava/lang/ref/WeakReference;

    .line 280
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 281
    :goto_0
    if-eqz p0, :cond_1

    sget-object v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLock3AMethod:Ljava/lang/reflect/Method;

    goto :goto_1

    :cond_1
    sget-object v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sUnlock3AMethod:Ljava/lang/reflect/Method;

    .line 282
    :goto_1
    if-eqz p0, :cond_2

    const-string p0, "w"

    goto :goto_2

    :cond_2
    const-string p0, "x"

    .line 283
    :goto_2
    const-string v2, ")"

    const-string v3, ",awb="

    const-string v4, ",ae="

    const-string v5, "(af="

    const-string v6, "Tomte3A"

    if-eqz v0, :cond_4

    if-nez v1, :cond_3

    goto :goto_4

    .line 289
    :cond_3
    :try_start_0
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    filled-new-array {v7, v8, v9}, [Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v1, v0, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 290
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Lvec."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v6, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 293
    goto :goto_3

    .line 291
    :catchall_0
    move-exception p1

    .line 292
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "dispatch3A failed for "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v6, p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 294
    :goto_3
    return-void

    .line 284
    :cond_4
    :goto_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "dispatch3A skipped (no live Lvec session): "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v6, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 286
    return-void
.end method

.method private static dispatchLiveKey(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/camera2/CaptureRequest$Key<",
            "*>;",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .line 297
    if-eqz p0, :cond_4

    if-nez p1, :cond_0

    goto/16 :goto_3

    .line 300
    :cond_0
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLiveSessionRef:Ljava/lang/ref/WeakReference;

    .line 301
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 302
    :goto_0
    sget-object v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLiveSessionSetMethod:Ljava/lang/reflect/Method;

    .line 303
    sget-object v2, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sParamCtor:Ljava/lang/reflect/Constructor;

    .line 304
    const-string v3, "Tomte3A"

    if-eqz v0, :cond_3

    if-eqz v1, :cond_3

    if-nez v2, :cond_2

    goto :goto_2

    .line 309
    :cond_2
    :try_start_0
    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 310
    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 311
    invoke-virtual {p0}, Landroid/hardware/camera2/CaptureRequest$Key;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Lvec.r("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ")"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 314
    goto :goto_1

    .line 312
    :catchall_0
    move-exception p1

    .line 313
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "dispatchLiveKey failed for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 315
    :goto_1
    return-void

    .line 305
    :cond_3
    :goto_2
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "dispatchLiveKey skipped (no live Lvec session): "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 306
    return-void

    .line 298
    :cond_4
    :goto_3
    return-void
.end method

.method private static dp(Landroid/content/Context;I)I
    .locals 0

    .line 981
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 982
    int-to-float p1, p1

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method public static findAssignedSlot(Landroid/content/Context;)I
    .locals 5

    .line 205
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sHasReportedSlots:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, -0x1

    if-eqz v0, :cond_3

    .line 206
    sget p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sReportedRow:I

    if-gez p0, :cond_0

    .line 207
    return v3

    .line 209
    :cond_0
    sget p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sReportedRow:I

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    move v1, v2

    .line 210
    :goto_0
    sget-boolean p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sReportedIsRight:Z

    if-eqz p0, :cond_2

    add-int/lit8 v1, v1, 0x2

    :cond_2
    return v1

    .line 212
    :cond_3
    if-nez p0, :cond_4

    .line 213
    return v3

    .line 216
    :cond_4
    :try_start_0
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 217
    const-string v0, "pref_quick_access_slot_left_1_id"

    invoke-static {p0, v0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->readIntPref(Landroid/content/SharedPreferences;Ljava/lang/String;)I

    move-result v0

    const/4 v4, 0x6

    if-ne v0, v4, :cond_5

    .line 218
    return v1

    .line 220
    :cond_5
    const-string v0, "pref_quick_access_slot_left_2_id"

    invoke-static {p0, v0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->readIntPref(Landroid/content/SharedPreferences;Ljava/lang/String;)I

    move-result v0

    if-ne v0, v4, :cond_6

    .line 221
    return v2

    .line 223
    :cond_6
    const-string v0, "pref_quick_access_slot_right_1_id"

    invoke-static {p0, v0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->readIntPref(Landroid/content/SharedPreferences;Ljava/lang/String;)I

    move-result v0

    if-ne v0, v4, :cond_7

    .line 224
    const/4 p0, 0x2

    return p0

    .line 226
    :cond_7
    const-string v0, "pref_quick_access_slot_right_2_id"

    invoke-static {p0, v0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->readIntPref(Landroid/content/SharedPreferences;Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne p0, v4, :cond_8

    .line 227
    const/4 p0, 0x3

    return p0

    .line 231
    :cond_8
    goto :goto_1

    .line 229
    :catchall_0
    move-exception p0

    .line 230
    const-string v0, "Tomte3A"

    const-string v1, "findAssignedSlot failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 232
    :goto_1
    return v3
.end method

.method private static findOrCreateContainer(Landroid/app/Activity;Landroid/view/ViewGroup;)Landroid/widget/LinearLayout;
    .locals 6

    .line 735
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sContainerRef:Ljava/lang/ref/WeakReference;

    .line 736
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 737
    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-ne v1, p1, :cond_1

    .line 738
    return-object v0

    .line 741
    :cond_1
    const-string v0, "tomte_3a_lock_rail"

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    .line 742
    instance-of v2, v1, Landroid/widget/LinearLayout;

    if-eqz v2, :cond_2

    .line 743
    check-cast v1, Landroid/widget/LinearLayout;

    .line 744
    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sContainerRef:Ljava/lang/ref/WeakReference;

    .line 745
    return-object v1

    .line 748
    :cond_2
    const/4 v1, 0x4

    invoke-static {p0, v1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result v2

    .line 749
    invoke-static {p0, v1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result v1

    .line 751
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 752
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 753
    const/4 v0, 0x1

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 754
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 755
    invoke-virtual {v3, v2, v2, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 756
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 757
    const/4 v0, 0x0

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 759
    const v2, 0x7f0a0791

    const-string v4, "AE"

    invoke-static {p0, v2, v4, v0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->createPill(Landroid/app/Activity;ILjava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 760
    const v2, 0x7f0a0792

    const-string v4, "AF"

    invoke-static {p0, v2, v4, v1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->createPill(Landroid/app/Activity;ILjava/lang/String;I)Landroid/widget/TextView;

    move-result-object v2

    .line 761
    const v4, 0x7f0a0793

    const-string v5, "WB"

    invoke-static {p0, v4, v5, v1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->createPill(Landroid/app/Activity;ILjava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    .line 763
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 764
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 765
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 767
    new-instance v4, Ljava/lang/ref/WeakReference;

    invoke-direct {v4, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v4, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAePillRef:Ljava/lang/ref/WeakReference;

    .line 768
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfPillRef:Ljava/lang/ref/WeakReference;

    .line 769
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sWbPillRef:Ljava/lang/ref/WeakReference;

    .line 770
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sContainerRef:Ljava/lang/ref/WeakReference;

    .line 772
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 773
    const/16 v1, 0x2c

    invoke-static {p0, v1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result p0

    const/4 v1, -0x2

    const v2, 0x800033

    invoke-direct {v0, p0, v1, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 776
    invoke-virtual {p1, v3, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 777
    return-object v3
.end method

.method private static findQuickAccessControls(Landroid/view/View;)Landroid/view/View;
    .locals 4

    .line 855
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 856
    return-object v0

    .line 858
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, ".QuickAccessControls"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 859
    return-object p0

    .line 861
    :cond_1
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_3

    .line 862
    check-cast p0, Landroid/view/ViewGroup;

    .line 863
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    .line 864
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_3

    .line 865
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-static {v3}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->findQuickAccessControls(Landroid/view/View;)Landroid/view/View;

    move-result-object v3

    .line 866
    if-eqz v3, :cond_2

    .line 867
    return-object v3

    .line 864
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 871
    :cond_3
    return-object v0
.end method

.method private static getCafMode()I
    .locals 2

    .line 319
    const/4 v0, 0x4

    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isVideoMode()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    const/4 v0, 0x3

    :cond_0
    return v0

    .line 320
    :catchall_0
    move-exception v1

    .line 321
    return v0
.end method

.method public static getLockIconResId()I
    .locals 1

    .line 136
    const v0, 0x7f080394

    return v0
.end method

.method private static getVisualRowIndex(Landroid/content/Context;I)I
    .locals 3

    .line 875
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sHasReportedSlots:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    sget v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sReportedRow:I

    if-ltz v0, :cond_1

    .line 876
    sget p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sReportedRow:I

    if-nez p0, :cond_0

    move v1, v2

    :cond_0
    return v1

    .line 878
    :cond_1
    if-eqz p1, :cond_5

    const/4 v0, 0x2

    if-ne p1, v0, :cond_2

    goto :goto_2

    .line 882
    :cond_2
    :try_start_0
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 883
    if-ne p1, v1, :cond_3

    const-string p1, "pref_quick_access_slot_left_1_id"

    goto :goto_0

    :cond_3
    const-string p1, "pref_quick_access_slot_right_1_id"

    :goto_0
    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->readIntPref(Landroid/content/SharedPreferences;Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 884
    if-ltz p0, :cond_4

    goto :goto_1

    :cond_4
    move v1, v2

    :goto_1
    return v1

    .line 885
    :catchall_0
    move-exception p0

    .line 886
    const-string p1, "Tomte3A"

    const-string v0, "getVisualRowIndex failed"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 887
    return v2

    .line 879
    :cond_5
    :goto_2
    return v2
.end method

.method public static isAeLocked()Z
    .locals 1

    .line 236
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAeLocked:Z

    return v0
.end method

.method public static isAfLocked()Z
    .locals 1

    .line 240
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfLocked:Z

    return v0
.end method

.method public static isPatchEnabled()Z
    .locals 1

    .line 129
    :try_start_0
    const-string v0, "manual_3a_locks"

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isPatchEnabled(Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    .line 130
    :catchall_0
    move-exception v0

    .line 131
    const/4 v0, 0x0

    return v0
.end method

.method public static isSliderExpanded()Z
    .locals 1

    .line 248
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sSliderExpanded:Z

    return v0
.end method

.method public static isWbLocked()Z
    .locals 1

    .line 244
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sWbLocked:Z

    return v0
.end method

.method private static needsUiAttach()Z
    .locals 3

    .line 433
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sQacViewRef:Ljava/lang/ref/WeakReference;

    .line 434
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    goto :goto_0

    :cond_0
    move-object v0, v1

    .line 435
    :goto_0
    const/4 v2, 0x1

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_2

    .line 438
    :cond_1
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sContainerRef:Ljava/lang/ref/WeakReference;

    .line 439
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/widget/LinearLayout;

    .line 440
    :cond_2
    if-eqz v1, :cond_4

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_1

    :cond_3
    const/4 v2, 0x0

    :cond_4
    :goto_1
    return v2

    .line 436
    :cond_5
    :goto_2
    return v2
.end method

.method public static onActivityPaused(Landroid/app/Activity;)V
    .locals 1

    .line 642
    :try_start_0
    sget-object p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sContainerRef:Ljava/lang/ref/WeakReference;

    .line 643
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/widget/LinearLayout;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 644
    :goto_0
    if-eqz p0, :cond_1

    .line 645
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 648
    :cond_1
    goto :goto_1

    .line 647
    :catchall_0
    move-exception p0

    .line 649
    :goto_1
    return-void
.end method

.method public static onActivityResumed(Landroid/app/Activity;)V
    .locals 4

    .line 627
    const-string v0, "Tomte3A"

    if-nez p0, :cond_0

    .line 628
    return-void

    .line 631
    :cond_0
    :try_start_0
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sActivityRef:Ljava/lang/ref/WeakReference;

    .line 632
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->findAssignedSlot(Landroid/content/Context;)I

    move-result p0

    .line 633
    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->isPatchEnabled()Z

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onActivityResumed slot="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, " enabled="

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 632
    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 634
    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->scheduleUiRefresh()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 637
    goto :goto_0

    .line 635
    :catchall_0
    move-exception p0

    .line 636
    const-string v1, "onActivityResumed failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 638
    :goto_0
    return-void
.end method

.method public static onFrameResult(Ljava/lang/String;FF)V
    .locals 3

    .line 459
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

    .line 460
    sput p1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLastFocusDistance:F

    .line 463
    :cond_0
    nop

    .line 464
    const/4 p1, 0x1

    const/4 v1, 0x0

    if-eqz p0, :cond_2

    .line 465
    sget-object v2, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLastCameraId:Ljava/lang/String;

    .line 466
    if-eqz v2, :cond_1

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 467
    move v2, p1

    goto :goto_0

    .line 469
    :cond_1
    move v2, v1

    :goto_0
    sput-object p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLastCameraId:Ljava/lang/String;

    goto :goto_1

    .line 464
    :cond_2
    move v2, v1

    .line 471
    :goto_1
    cmpl-float p0, p2, v0

    if-lez p0, :cond_4

    invoke-static {p2}, Ljava/lang/Float;->isNaN(F)Z

    move-result p0

    if-nez p0, :cond_4

    .line 472
    sget p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLastFocalLength:F

    .line 473
    cmpl-float v0, p0, v0

    if-lez v0, :cond_3

    sub-float p0, p2, p0

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    const/high16 v0, 0x3e800000    # 0.25f

    cmpl-float p0, p0, v0

    if-lez p0, :cond_3

    .line 474
    move v2, p1

    .line 476
    :cond_3
    sput p2, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLastFocalLength:F

    .line 479
    :cond_4
    if-eqz v2, :cond_5

    sget-boolean p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfLocked:Z

    if-eqz p0, :cond_5

    .line 480
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfLocked:Z

    .line 481
    const/high16 p0, -0x40800000    # -1.0f

    sput p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLockedFocusDistance:F

    .line 482
    sput-boolean p1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAfUnlock:Z

    .line 483
    invoke-static {v1, p0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->pushAfState(ZF)V

    .line 484
    sget-boolean p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAeLocked:Z

    invoke-static {p0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->syncNativeIndicator(Z)V

    .line 485
    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->scheduleUiRefresh()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    .line 487
    :catchall_0
    move-exception p0

    .line 488
    const-string p1, "Tomte3A"

    const-string p2, "onFrameResult failed"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_3

    .line 489
    :cond_5
    :goto_2
    nop

    .line 490
    :goto_3
    return-void
.end method

.method public static onManualFocusChanged(F)V
    .locals 2

    .line 446
    const/4 v0, 0x0

    cmpl-float v0, p0, v0

    if-ltz v0, :cond_0

    invoke-static {p0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v0

    if-nez v0, :cond_0

    .line 447
    sput p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLastFocusDistance:F

    .line 448
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfLocked:Z

    if-eqz v0, :cond_0

    .line 449
    sput p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLockedFocusDistance:F

    .line 450
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Manual focus updated while AF locked: dist="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "Tomte3A"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 453
    :cond_0
    return-void
.end method

.method public static onNativeFocusLockChanged(Z)V
    .locals 4

    .line 384
    const-string v0, "Tomte3A"

    sget-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sSyncingNativeIndicator:Z

    if-eqz v1, :cond_0

    .line 385
    return-void

    .line 388
    :cond_0
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->isPatchEnabled()Z

    move-result v1

    if-nez v1, :cond_1

    .line 389
    return-void

    .line 391
    :cond_1
    const/4 v1, 0x0

    if-eqz p0, :cond_3

    .line 392
    const/4 p0, 0x1

    sput-boolean p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAeLocked:Z

    .line 393
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAeUnlock:Z

    .line 394
    sget v2, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLastFocusDistance:F

    .line 395
    const/4 v3, 0x0

    cmpl-float v3, v2, v3

    if-ltz v3, :cond_2

    .line 396
    sput v2, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLockedFocusDistance:F

    .line 397
    sput-boolean p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfLocked:Z

    .line 398
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAfUnlock:Z

    .line 400
    :cond_2
    sput-boolean p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sWbLocked:Z

    .line 401
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingWbUnlock:Z

    .line 402
    const-string v1, "Native tap+hold lock -> locking WB too"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 403
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->pushWbState(Z)V

    .line 404
    goto :goto_0

    .line 405
    :cond_3
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAeLocked:Z

    .line 406
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfLocked:Z

    .line 407
    const/high16 p0, -0x40800000    # -1.0f

    sput p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLockedFocusDistance:F

    .line 408
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAeUnlock:Z

    .line 409
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAfUnlock:Z

    .line 410
    const-string p0, "Native focus unlock -> cleared AE/AF pills"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 412
    :goto_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->scheduleUiRefresh()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 415
    goto :goto_1

    .line 413
    :catchall_0
    move-exception p0

    .line 414
    const-string v1, "onNativeFocusLockChanged failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 416
    :goto_1
    return-void
.end method

.method public static onNativeTapHoldLock()V
    .locals 1

    .line 380
    const/4 v0, 0x1

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->onNativeFocusLockChanged(Z)V

    .line 381
    return-void
.end method

.method public static onQuickAccessSliderExpanded(Z)V
    .locals 1

    .line 421
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sSliderExpanded:Z

    if-eq v0, p0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 422
    :goto_0
    sput-boolean p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sSliderExpanded:Z

    .line 423
    if-nez v0, :cond_1

    if-nez p0, :cond_2

    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->needsUiAttach()Z

    move-result p0

    if-eqz p0, :cond_2

    .line 424
    :cond_1
    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->scheduleUiRefresh()V

    .line 426
    :cond_2
    return-void
.end method

.method public static onQuickAccessSlotsResolved(ZI)V
    .locals 2

    .line 190
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sHasReportedSlots:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sReportedIsRight:Z

    if-ne v0, p0, :cond_1

    sget v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sReportedRow:I

    if-eq v0, p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v1

    .line 193
    :goto_1
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sHasReportedSlots:Z

    .line 194
    sput-boolean p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sReportedIsRight:Z

    .line 195
    sput p1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sReportedRow:I

    .line 196
    if-eqz v0, :cond_2

    .line 197
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onQuickAccessSlotsResolved isRight="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " row="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "Tomte3A"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 198
    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->scheduleUiRefresh()V

    goto :goto_2

    .line 199
    :cond_2
    if-ltz p1, :cond_3

    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->needsUiAttach()Z

    move-result p0

    if-eqz p0, :cond_3

    .line 200
    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->scheduleUiRefresh()V

    .line 202
    :cond_3
    :goto_2
    return-void
.end method

.method public static onQuickAccessUpdated()V
    .locals 0

    .line 429
    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->scheduleUiRefresh()V

    .line 430
    return-void
.end method

.method public static parsePrefInt(Ljava/lang/Object;)I
    .locals 1

    .line 165
    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_0

    .line 166
    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0

    .line 168
    :cond_0
    instance-of v0, p0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_1

    .line 169
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 170
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1

    .line 172
    :try_start_0
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 173
    :catch_0
    move-exception p0

    .line 177
    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method private static pushAeState(Z)V
    .locals 2

    .line 327
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-static {p0, v0, v1, v0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dispatch3A(ZZZZ)V

    .line 328
    return-void
.end method

.method private static pushAfState(ZF)V
    .locals 1

    .line 336
    if-eqz p0, :cond_0

    .line 337
    const/4 p0, 0x0

    cmpl-float p0, p1, p0

    if-ltz p0, :cond_1

    .line 338
    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dispatchLiveKey(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 339
    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->LENS_FOCUS_DISTANCE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dispatchLiveKey(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    goto :goto_0

    .line 342
    :cond_0
    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->getCafMode()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dispatchLiveKey(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 344
    :cond_1
    :goto_0
    return-void
.end method

.method private static pushWbState(Z)V
    .locals 2

    .line 332
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-static {p0, v0, v0, v1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dispatch3A(ZZZZ)V

    .line 333
    return-void
.end method

.method private static readIntPref(Landroid/content/SharedPreferences;Ljava/lang/String;)I
    .locals 2

    .line 182
    :try_start_0
    invoke-interface {p0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->parsePrefInt(Ljava/lang/Object;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 183
    :catchall_0
    move-exception p0

    .line 184
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "readIntPref failed for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Tomte3A"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 185
    const/4 p0, -0x1

    return p0
.end method

.method public static registerFocusIndicator(Ljava/lang/Object;)V
    .locals 4

    .line 349
    if-nez p0, :cond_0

    .line 350
    return-void

    .line 353
    :cond_0
    :try_start_0
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sFocusIndicatorRef:Ljava/lang/ref/WeakReference;

    .line 354
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sFocusSetLockedMethod:Ljava/lang/reflect/Method;

    if-nez v0, :cond_1

    .line 355
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-string v0, "y"

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Class;

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-virtual {p0, v0, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    sput-object p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sFocusSetLockedMethod:Ljava/lang/reflect/Method;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 359
    :cond_1
    goto :goto_0

    .line 357
    :catchall_0
    move-exception p0

    .line 358
    const-string v0, "Tomte3A"

    const-string v1, "registerFocusIndicator failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 360
    :goto_0
    return-void
.end method

.method public static registerLiveSession(Ljava/lang/Object;)V
    .locals 7

    .line 254
    if-nez p0, :cond_0

    .line 255
    return-void

    .line 258
    :cond_0
    :try_start_0
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLiveSessionRef:Ljava/lang/ref/WeakReference;

    .line 259
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    .line 260
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLock3AMethod:Ljava/lang/reflect/Method;

    const/4 v1, 0x3

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez v0, :cond_1

    .line 261
    const-string v0, "w"

    new-array v5, v1, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v4

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v3

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v2

    invoke-virtual {p0, v0, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLock3AMethod:Ljava/lang/reflect/Method;

    .line 263
    :cond_1
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sUnlock3AMethod:Ljava/lang/reflect/Method;

    if-nez v0, :cond_2

    .line 264
    const-string v0, "x"

    new-array v1, v1, [Ljava/lang/Class;

    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v5, v1, v4

    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v5, v1, v3

    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v5, v1, v2

    invoke-virtual {p0, v0, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sUnlock3AMethod:Ljava/lang/reflect/Method;

    .line 266
    :cond_2
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLiveSessionSetMethod:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_3

    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sParamCtor:Ljava/lang/reflect/Constructor;

    if-nez v0, :cond_4

    .line 267
    :cond_3
    const-string v0, "vex"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 268
    new-array v1, v2, [Ljava/lang/Class;

    const-class v2, Landroid/hardware/camera2/CaptureRequest$Key;

    aput-object v2, v1, v4

    const-class v2, Ljava/lang/Object;

    aput-object v2, v1, v3

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    .line 269
    const-string v2, "r"

    new-array v3, v3, [Ljava/lang/Class;

    aput-object v0, v3, v4

    invoke-virtual {p0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    .line 270
    sput-object v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sParamCtor:Ljava/lang/reflect/Constructor;

    .line 271
    sput-object p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLiveSessionSetMethod:Ljava/lang/reflect/Method;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 275
    :cond_4
    goto :goto_0

    .line 273
    :catchall_0
    move-exception p0

    .line 274
    const-string v0, "Tomte3A"

    const-string v1, "registerLiveSession failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 276
    :goto_0
    return-void
.end method

.method public static resolveTitleResId()I
    .locals 4

    .line 140
    sget v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sCachedTitleResId:I

    .line 141
    if-eqz v0, :cond_0

    .line 142
    return v0

    .line 145
    :cond_0
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 146
    if-nez v0, :cond_2

    .line 147
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sActivityRef:Ljava/lang/ref/WeakReference;

    .line 148
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 150
    :cond_2
    :goto_0
    if-eqz v0, :cond_3

    .line 151
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 152
    const-string v2, "tomte_qa_3a_lock_title"

    const-string v3, "string"

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v3, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 153
    if-eqz v0, :cond_3

    .line 154
    sput v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sCachedTitleResId:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 155
    return v0

    .line 160
    :cond_3
    goto :goto_1

    .line 158
    :catchall_0
    move-exception v0

    .line 159
    const-string v1, "Tomte3A"

    const-string v2, "resolveTitleResId failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 161
    :goto_1
    const v0, 0x7f1304b1

    return v0
.end method

.method private static scheduleUiRefresh()V
    .locals 2

    .line 654
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_0

    .line 655
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->INSTANCE:Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;

    invoke-virtual {v0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->run()V

    goto :goto_0

    .line 657
    :cond_0
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->MAIN_HANDLER:Landroid/os/Handler;

    sget-object v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->INSTANCE:Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 658
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->MAIN_HANDLER:Landroid/os/Handler;

    sget-object v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->INSTANCE:Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 660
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

    .line 819
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 820
    :goto_0
    if-nez p1, :cond_1

    .line 821
    return-void

    .line 823
    :cond_1
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 824
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 825
    const/16 v1, 0xa

    invoke-static {p0, v1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 826
    const/4 v1, 0x1

    if-eqz p2, :cond_2

    .line 827
    const p2, -0x440dc

    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 828
    invoke-static {p0, v1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result p0

    const p2, -0x32cb3

    invoke-virtual {v0, p0, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 829
    const p0, -0xeee7d9

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 830
    const/high16 p0, 0x3f800000    # 1.0f

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setAlpha(F)V

    goto :goto_1

    .line 832
    :cond_2
    const p2, 0x2effffff

    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 833
    invoke-static {p0, v1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result p0

    const p2, 0x24ffffff

    invoke-virtual {v0, p0, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 834
    const p0, -0x26000001

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 835
    const p0, 0x3f59999a    # 0.85f

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setAlpha(F)V

    .line 837
    :goto_1
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 838
    return-void
.end method

.method private static syncNativeIndicator(Z)V
    .locals 3

    .line 363
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sFocusIndicatorRef:Ljava/lang/ref/WeakReference;

    .line 364
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 365
    :goto_0
    sget-object v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sFocusSetLockedMethod:Ljava/lang/reflect/Method;

    .line 366
    if-eqz v0, :cond_2

    if-nez v1, :cond_1

    goto :goto_3

    .line 369
    :cond_1
    const/4 v2, 0x1

    sput-boolean v2, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sSyncingNativeIndicator:Z

    .line 371
    const/4 v2, 0x0

    :try_start_0
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, v0, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 375
    :goto_1
    sput-boolean v2, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sSyncingNativeIndicator:Z

    .line 376
    goto :goto_2

    .line 372
    :catchall_0
    move-exception p0

    .line 373
    :try_start_1
    const-string v0, "Tomte3A"

    const-string v1, "syncNativeIndicator failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    .line 377
    :goto_2
    return-void

    .line 375
    :catchall_1
    move-exception p0

    sput-boolean v2, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sSyncingNativeIndicator:Z

    .line 376
    throw p0

    .line 367
    :cond_2
    :goto_3
    return-void
.end method

.method private static toggleAe()V
    .locals 4

    .line 573
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAeLocked:Z

    .line 574
    xor-int/lit8 v1, v0, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v0, :cond_0

    .line 575
    sput-boolean v3, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAeLocked:Z

    .line 576
    sput-boolean v2, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAeUnlock:Z

    goto :goto_0

    .line 578
    :cond_0
    sput-boolean v2, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAeLocked:Z

    .line 579
    sput-boolean v3, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAeUnlock:Z

    .line 581
    :goto_0
    invoke-static {v1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->pushAeState(Z)V

    .line 582
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAeLocked:Z

    if-nez v0, :cond_1

    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfLocked:Z

    if-eqz v0, :cond_2

    :cond_1
    move v2, v3

    :cond_2
    invoke-static {v2}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->syncNativeIndicator(Z)V

    .line 583
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Pill toggle AE -> "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Tomte3A"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 584
    return-void
.end method

.method private static toggleAf()V
    .locals 5

    .line 587
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfLocked:Z

    .line 588
    const-string v1, "Tomte3A"

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v0, :cond_1

    .line 589
    sget v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLastFocusDistance:F

    .line 590
    const/4 v4, 0x0

    cmpl-float v4, v0, v4

    if-ltz v4, :cond_0

    .line 591
    sput v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLockedFocusDistance:F

    .line 592
    sput-boolean v3, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfLocked:Z

    .line 593
    sput-boolean v2, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAfUnlock:Z

    .line 594
    invoke-static {v3, v0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->pushAfState(ZF)V

    .line 595
    invoke-static {v3}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->syncNativeIndicator(Z)V

    .line 596
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Pill toggle AF -> true (dist="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 598
    :cond_0
    const-string v0, "AF lock requested before first focus distance result"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 600
    :goto_0
    goto :goto_1

    .line 601
    :cond_1
    sput-boolean v2, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfLocked:Z

    .line 602
    const/high16 v0, -0x40800000    # -1.0f

    sput v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLockedFocusDistance:F

    .line 603
    sput-boolean v3, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAfUnlock:Z

    .line 604
    invoke-static {v2, v0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->pushAfState(ZF)V

    .line 605
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAeLocked:Z

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->syncNativeIndicator(Z)V

    .line 606
    const-string v0, "Pill toggle AF -> false"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 608
    :goto_1
    return-void
.end method

.method private static toggleWb()V
    .locals 4

    .line 611
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sWbLocked:Z

    .line 612
    xor-int/lit8 v1, v0, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v0, :cond_0

    .line 613
    sput-boolean v3, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sWbLocked:Z

    .line 614
    sput-boolean v2, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingWbUnlock:Z

    goto :goto_0

    .line 616
    :cond_0
    sput-boolean v2, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sWbLocked:Z

    .line 617
    sput-boolean v3, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingWbUnlock:Z

    .line 620
    :goto_0
    invoke-static {v1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->pushWbState(Z)V

    .line 621
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Pill toggle WB -> "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Tomte3A"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 622
    return-void
.end method

.method private static updateContainerPosition(Landroid/app/Activity;Landroid/view/ViewGroup;Landroid/widget/LinearLayout;I)V
    .locals 10

    .line 893
    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x2

    if-eq p3, v2, :cond_1

    const/4 v3, 0x3

    if-ne p3, v3, :cond_0

    goto :goto_0

    :cond_0
    move v3, v0

    goto :goto_1

    :cond_1
    :goto_0
    move v3, v1

    .line 894
    :goto_1
    invoke-static {p0, p3}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->getVisualRowIndex(Landroid/content/Context;I)I

    move-result v4

    .line 896
    invoke-static {p0, p2, v3}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->applyContainerBackground(Landroid/app/Activity;Landroid/widget/LinearLayout;Z)V

    .line 898
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getHeight()I

    move-result v5

    .line 899
    if-gtz v5, :cond_2

    .line 900
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v5, v5, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 903
    :cond_2
    sget v6, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sCachedQacTop:I

    .line 904
    sget v7, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sCachedQacHeight:I

    .line 905
    sget-object v8, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sQacViewRef:Ljava/lang/ref/WeakReference;

    .line 906
    if-eqz v8, :cond_3

    invoke-virtual {v8}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/view/View;

    goto :goto_2

    :cond_3
    const/4 v8, 0x0

    .line 907
    :goto_2
    if-eqz v8, :cond_4

    invoke-virtual {v8}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v9

    if-eqz v9, :cond_4

    invoke-virtual {v8}, Landroid/view/View;->getWidth()I

    move-result v9

    if-lez v9, :cond_4

    invoke-virtual {v8}, Landroid/view/View;->getHeight()I

    move-result v9

    if-lez v9, :cond_4

    .line 908
    new-array v6, v2, [I

    .line 909
    new-array v7, v2, [I

    .line 910
    invoke-virtual {v8, v6}, Landroid/view/View;->getLocationInWindow([I)V

    .line 911
    invoke-virtual {p1, v7}, Landroid/view/ViewGroup;->getLocationInWindow([I)V

    .line 912
    aget p1, v6, v1

    aget v6, v7, v1

    sub-int v6, p1, v6

    .line 913
    invoke-virtual {v8}, Landroid/view/View;->getHeight()I

    move-result v7

    .line 914
    sput v6, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sCachedQacTop:I

    .line 915
    sput v7, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sCachedQacHeight:I

    .line 919
    :cond_4
    const/16 p1, 0x6a

    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result p1

    .line 920
    const/16 v8, 0x72

    invoke-static {p0, v8}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result v8

    .line 922
    if-ltz v6, :cond_6

    if-lez v7, :cond_6

    .line 923
    const/16 v9, 0x8c

    invoke-static {p0, v9}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result v9

    if-le v7, v9, :cond_5

    .line 924
    div-int/lit8 v8, v7, 0x4

    add-int/2addr v8, v6

    div-int/lit8 v9, v7, 0x2

    mul-int/2addr v9, v4

    add-int/2addr v8, v9

    goto :goto_4

    .line 926
    :cond_5
    div-int/lit8 v9, v7, 0x2

    add-int/2addr v9, v6

    mul-int/2addr v8, v4

    add-int/2addr v8, v9

    goto :goto_4

    .line 930
    :cond_6
    if-nez v4, :cond_7

    const v8, 0x3eb851ec    # 0.36f

    goto :goto_3

    :cond_7
    const v8, 0x3f0a3d71    # 0.54f

    .line 931
    :goto_3
    int-to-float v9, v5

    mul-float/2addr v9, v8

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v8

    .line 933
    :goto_4
    div-int/2addr p1, v2

    sub-int/2addr v8, p1

    .line 934
    const/16 p1, 0x58

    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result p1

    .line 935
    const/16 v2, 0xd2

    invoke-static {p0, v2}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result v2

    sub-int/2addr v5, v2

    invoke-static {p1, v5}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 936
    if-ge v8, p1, :cond_8

    .line 937
    move v8, p1

    goto :goto_5

    .line 938
    :cond_8
    if-le v8, v2, :cond_9

    .line 939
    move v8, v2

    .line 942
    :cond_9
    :goto_5
    const/16 p1, 0x2c

    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result p0

    .line 943
    nop

    .line 944
    if-eqz v3, :cond_a

    const p1, 0x800005

    goto :goto_6

    :cond_a
    const p1, 0x800003

    :goto_6
    or-int/lit8 p1, p1, 0x30

    .line 946
    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    .line 948
    nop

    .line 949
    instance-of v5, v2, Landroid/widget/FrameLayout$LayoutParams;

    if-eqz v5, :cond_b

    .line 950
    check-cast v2, Landroid/widget/FrameLayout$LayoutParams;

    move v1, v0

    goto :goto_7

    .line 952
    :cond_b
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v2, p0, v5, p1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 956
    nop

    .line 958
    :goto_7
    if-nez v1, :cond_c

    iget v1, v2, Landroid/widget/FrameLayout$LayoutParams;->width:I

    if-ne v1, p0, :cond_c

    iget v1, v2, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    if-ne v1, p1, :cond_c

    iget v1, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    if-ne v1, v8, :cond_c

    .line 962
    invoke-virtual {v2}, Landroid/widget/FrameLayout$LayoutParams;->getMarginStart()I

    move-result v1

    if-nez v1, :cond_c

    .line 963
    invoke-virtual {v2}, Landroid/widget/FrameLayout$LayoutParams;->getMarginEnd()I

    move-result v1

    if-eqz v1, :cond_d

    .line 964
    :cond_c
    iput p0, v2, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 965
    iput p1, v2, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 966
    iput v8, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 967
    invoke-virtual {v2, v0}, Landroid/widget/FrameLayout$LayoutParams;->setMarginStart(I)V

    .line 968
    invoke-virtual {v2, v0}, Landroid/widget/FrameLayout$LayoutParams;->setMarginEnd(I)V

    .line 969
    invoke-virtual {p2, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 972
    :cond_d
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "slot="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " right="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " row="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " qac="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "/"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " top="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 974
    sget-object p1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLastLoggedGeom:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_e

    .line 975
    sput-object p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLastLoggedGeom:Ljava/lang/String;

    .line 976
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Positioned edge-dock card: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "Tomte3A"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 978
    :cond_e
    return-void
.end method

.method private static updatePillStyles(Landroid/app/Activity;)V
    .locals 2

    .line 813
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAePillRef:Ljava/lang/ref/WeakReference;

    sget-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAeLocked:Z

    invoke-static {p0, v0, v1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->stylePill(Landroid/app/Activity;Ljava/lang/ref/WeakReference;Z)V

    .line 814
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfPillRef:Ljava/lang/ref/WeakReference;

    sget-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfLocked:Z

    invoke-static {p0, v0, v1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->stylePill(Landroid/app/Activity;Ljava/lang/ref/WeakReference;Z)V

    .line 815
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sWbPillRef:Ljava/lang/ref/WeakReference;

    sget-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sWbLocked:Z

    invoke-static {p0, v0, v1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->stylePill(Landroid/app/Activity;Ljava/lang/ref/WeakReference;Z)V

    .line 816
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 704
    if-nez p1, :cond_0

    .line 705
    return-void

    .line 708
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    .line 709
    const v1, 0x7f0a0791

    if-ne v0, v1, :cond_1

    .line 710
    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->toggleAe()V

    goto :goto_0

    .line 711
    :cond_1
    const v1, 0x7f0a0792

    if-ne v0, v1, :cond_2

    .line 712
    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->toggleAf()V

    goto :goto_0

    .line 713
    :cond_2
    const v1, 0x7f0a0793

    if-ne v0, v1, :cond_3

    .line 714
    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->toggleWb()V

    .line 718
    :goto_0
    const/4 v0, 0x3

    invoke-virtual {p1, v0}, Landroid/view/View;->performHapticFeedback(I)Z

    .line 719
    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->scheduleUiRefresh()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 722
    goto :goto_1

    .line 716
    :cond_3
    return-void

    .line 720
    :catchall_0
    move-exception p1

    .line 721
    const-string v0, "Tomte3A"

    const-string v1, "onClick failed"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 723
    :goto_1
    return-void
.end method

.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 0

    .line 729
    if-ne p2, p6, :cond_0

    if-ne p3, p7, :cond_0

    if-ne p4, p8, :cond_0

    if-eq p5, p9, :cond_1

    .line 730
    :cond_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->scheduleUiRefresh()V

    .line 732
    :cond_1
    return-void
.end method

.method public run()V
    .locals 9

    .line 665
    const-string v0, "Tomte3A"

    :try_start_0
    sget-object v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sActivityRef:Ljava/lang/ref/WeakReference;

    .line 666
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 667
    :goto_0
    if-eqz v1, :cond_8

    invoke-virtual {v1}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-nez v2, :cond_8

    invoke-virtual {v1}, Landroid/app/Activity;->isDestroyed()Z

    move-result v2

    if-eqz v2, :cond_1

    goto/16 :goto_2

    .line 670
    :cond_1
    const v2, 0x1020002

    invoke-virtual {v1, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    .line 671
    if-nez v2, :cond_2

    .line 672
    return-void

    .line 675
    :cond_2
    invoke-static {v1, v2}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->findOrCreateContainer(Landroid/app/Activity;Landroid/view/ViewGroup;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 676
    invoke-static {v1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->findAssignedSlot(Landroid/content/Context;)I

    move-result v4

    .line 677
    sget v5, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLastLoggedSlot:I

    if-eq v4, v5, :cond_3

    .line 678
    sput v4, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLastLoggedSlot:I

    .line 679
    sget-boolean v5, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sSliderExpanded:Z

    .line 681
    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->isPatchEnabled()Z

    move-result v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Assigned Quick Access slot="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " sliderExpanded="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, " patchEnabled="

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 679
    invoke-static {v0, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 683
    :cond_3
    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->isPatchEnabled()Z

    move-result v5

    if-eqz v5, :cond_6

    if-ltz v4, :cond_6

    sget-boolean v5, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sSliderExpanded:Z

    if-eqz v5, :cond_4

    goto :goto_1

    .line 690
    :cond_4
    invoke-static {v2}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->attachQacLayoutListener(Landroid/view/ViewGroup;)V

    .line 691
    invoke-static {v1, v2, v3, v4}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->updateContainerPosition(Landroid/app/Activity;Landroid/view/ViewGroup;Landroid/widget/LinearLayout;I)V

    .line 692
    invoke-static {v1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->updatePillStyles(Landroid/app/Activity;)V

    .line 693
    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v1

    if-eqz v1, :cond_5

    .line 694
    const/4 v1, 0x0

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 695
    invoke-virtual {v3}, Landroid/widget/LinearLayout;->bringToFront()V

    .line 699
    :cond_5
    goto :goto_3

    .line 684
    :cond_6
    :goto_1
    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v1

    const/16 v2, 0x8

    if-eq v1, v2, :cond_7

    .line 685
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 687
    :cond_7
    return-void

    .line 668
    :cond_8
    :goto_2
    return-void

    .line 697
    :catchall_0
    move-exception v1

    .line 698
    const-string v2, "UI refresh failed"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 700
    :goto_3
    return-void
.end method
