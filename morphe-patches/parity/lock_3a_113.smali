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

.field private static final COLOR_UNLOCKED_BG:I = -0x80000000

.field private static final COLOR_UNLOCKED_STROKE:I = 0x66ffffff

.field private static final COLOR_UNLOCKED_TEXT:I = -0x19000001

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

.field private static volatile sLastCameraId:Ljava/lang/String;

.field private static volatile sLastFocalLength:F

.field private static volatile sLastFocusDistance:F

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

.field private static volatile sSliderExpanded:Z

.field private static volatile sSyncingNativeIndicator:Z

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

    .line 75
    new-instance v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;

    invoke-direct {v0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;-><init>()V

    sput-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->INSTANCE:Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;

    .line 76
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->MAIN_HANDLER:Landroid/os/Handler;

    .line 89
    const/high16 v0, -0x40800000    # -1.0f

    sput v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLastFocusDistance:F

    .line 90
    sput v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLockedFocusDistance:F

    .line 91
    sput v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLastFocalLength:F

    .line 95
    const/4 v0, -0x1

    sput v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sCachedQacTop:I

    .line 96
    sput v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sCachedQacHeight:I

    .line 97
    const/4 v0, -0x2

    sput v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLastLoggedSlot:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 113
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 114
    return-void
.end method

.method public static applyLocksToBuilder(Landroid/hardware/camera2/CaptureRequest$Builder;)V
    .locals 5

    .line 399
    if-nez p0, :cond_0

    .line 400
    return-void

    .line 403
    :cond_0
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->isPatchEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_b

    .line 404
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

    .line 406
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

    .line 407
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

    .line 408
    :goto_3
    sget-boolean v4, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfLocked:Z

    if-nez v4, :cond_7

    sget-boolean v4, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAfUnlock:Z

    if-eqz v4, :cond_6

    goto :goto_4

    :cond_6
    move v2, v1

    .line 409
    :cond_7
    :goto_4
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAeLocked:Z

    .line 410
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfLocked:Z

    .line 411
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sWbLocked:Z

    .line 412
    const/high16 v4, -0x40800000    # -1.0f

    sput v4, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLockedFocusDistance:F

    .line 413
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAeUnlock:Z

    .line 414
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAfUnlock:Z

    .line 415
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingWbUnlock:Z

    .line 416
    if-eqz v0, :cond_8

    .line 417
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_LOCK:Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p0, v0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 419
    :cond_8
    if-eqz v3, :cond_9

    .line 420
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AWB_LOCK:Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p0, v0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 422
    :cond_9
    if-eqz v2, :cond_a

    .line 423
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->getCafMode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 426
    :cond_a
    return-void

    .line 429
    :cond_b
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAeLocked:Z

    if-eqz v0, :cond_c

    .line 430
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_LOCK:Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, v0, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 431
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAeUnlock:Z

    goto :goto_5

    .line 432
    :cond_c
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAeUnlock:Z

    if-eqz v0, :cond_d

    .line 433
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_LOCK:Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p0, v0, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 434
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAeUnlock:Z

    .line 437
    :cond_d
    :goto_5
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sWbLocked:Z

    if-eqz v0, :cond_e

    .line 438
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AWB_LOCK:Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, v0, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 439
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingWbUnlock:Z

    goto :goto_6

    .line 440
    :cond_e
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingWbUnlock:Z

    if-eqz v0, :cond_f

    .line 441
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AWB_LOCK:Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p0, v0, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 442
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingWbUnlock:Z

    .line 445
    :cond_f
    :goto_6
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfLocked:Z

    if-eqz v0, :cond_11

    .line 446
    sget v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLockedFocusDistance:F

    .line 447
    const/4 v2, 0x0

    cmpl-float v2, v0, v2

    if-ltz v2, :cond_10

    .line 448
    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p0, v2, v3}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 449
    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->LENS_FOCUS_DISTANCE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {p0, v2, v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 451
    :cond_10
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAfUnlock:Z

    goto :goto_7

    .line 452
    :cond_11
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAfUnlock:Z

    if-eqz v0, :cond_12

    .line 453
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->getCafMode()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0, v0, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 454
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAfUnlock:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_8

    .line 452
    :cond_12
    :goto_7
    nop

    .line 458
    :goto_8
    goto :goto_9

    .line 456
    :catchall_0
    move-exception p0

    .line 457
    const-string v0, "Tomte3A"

    const-string v1, "applyLocksToBuilder failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 459
    :goto_9
    return-void
.end method

.method private static attachQacLayoutListener(Landroid/view/ViewGroup;)V
    .locals 1

    .line 716
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sQacViewRef:Ljava/lang/ref/WeakReference;

    .line 717
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 718
    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 719
    return-void

    .line 721
    :cond_1
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->findQuickAccessControls(Landroid/view/View;)Landroid/view/View;

    move-result-object p0

    .line 722
    if-eqz p0, :cond_2

    .line 723
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->INSTANCE:Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;

    invoke-virtual {p0, v0}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 724
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->INSTANCE:Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;

    invoke-virtual {p0, v0}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 725
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sQacViewRef:Ljava/lang/ref/WeakReference;

    .line 727
    :cond_2
    return-void
.end method

.method private static createPill(Landroid/app/Activity;ILjava/lang/String;I)Landroid/widget/TextView;
    .locals 2

    .line 669
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 670
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setId(I)V

    .line 671
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 672
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 673
    const/4 p1, 0x2

    const/high16 p2, 0x41180000    # 9.5f

    invoke-virtual {v0, p1, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 674
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 675
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 676
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 677
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 678
    sget-object p1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->INSTANCE:Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 680
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    .line 681
    const/16 p2, 0x24

    invoke-static {p0, p2}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result p2

    const/16 v1, 0x13

    invoke-static {p0, v1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result p0

    invoke-direct {p1, p2, p0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 682
    iput p3, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 683
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 684
    return-object v0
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

    .line 215
    if-eqz p0, :cond_4

    if-nez p1, :cond_0

    goto/16 :goto_3

    .line 218
    :cond_0
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLiveSessionRef:Ljava/lang/ref/WeakReference;

    .line 219
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 220
    :goto_0
    sget-object v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLiveSessionSetMethod:Ljava/lang/reflect/Method;

    .line 221
    sget-object v2, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sParamCtor:Ljava/lang/reflect/Constructor;

    .line 222
    const-string v3, "Tomte3A"

    if-eqz v0, :cond_3

    if-eqz v1, :cond_3

    if-nez v2, :cond_2

    goto :goto_2

    .line 227
    :cond_2
    :try_start_0
    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 228
    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 229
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

    .line 232
    goto :goto_1

    .line 230
    :catchall_0
    move-exception p1

    .line 231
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

    .line 233
    :goto_1
    return-void

    .line 223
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

    .line 224
    return-void

    .line 216
    :cond_4
    :goto_3
    return-void
.end method

.method private static dp(Landroid/content/Context;I)I
    .locals 0

    .line 840
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 841
    int-to-float p1, p1

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method public static findAssignedSlot(Landroid/content/Context;)I
    .locals 3

    .line 156
    const/4 v0, -0x1

    if-nez p0, :cond_0

    .line 157
    return v0

    .line 160
    :cond_0
    :try_start_0
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 161
    const-string v1, "pref_quick_access_slot_left_1_id"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    const/4 v2, 0x6

    if-ne v1, v2, :cond_1

    .line 162
    const/4 p0, 0x0

    return p0

    .line 164
    :cond_1
    const-string v1, "pref_quick_access_slot_left_2_id"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    if-ne v1, v2, :cond_2

    .line 165
    const/4 p0, 0x1

    return p0

    .line 167
    :cond_2
    const-string v1, "pref_quick_access_slot_right_1_id"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    if-ne v1, v2, :cond_3

    .line 168
    const/4 p0, 0x2

    return p0

    .line 170
    :cond_3
    const-string v1, "pref_quick_access_slot_right_2_id"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne p0, v2, :cond_4

    .line 171
    const/4 p0, 0x3

    return p0

    .line 174
    :cond_4
    goto :goto_0

    .line 173
    :catchall_0
    move-exception p0

    .line 175
    :goto_0
    return v0
.end method

.method private static findOrCreateContainer(Landroid/app/Activity;Landroid/view/ViewGroup;)Landroid/widget/LinearLayout;
    .locals 6

    .line 626
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sContainerRef:Ljava/lang/ref/WeakReference;

    .line 627
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 628
    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-ne v1, p1, :cond_1

    .line 629
    return-object v0

    .line 632
    :cond_1
    const-string v0, "tomte_3a_lock_rail"

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    .line 633
    instance-of v2, v1, Landroid/widget/LinearLayout;

    if-eqz v2, :cond_2

    .line 634
    check-cast v1, Landroid/widget/LinearLayout;

    .line 635
    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sContainerRef:Ljava/lang/ref/WeakReference;

    .line 636
    return-object v1

    .line 639
    :cond_2
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 640
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 641
    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 642
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 643
    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 644
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 646
    const/4 v2, 0x2

    invoke-static {p0, v2}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result v2

    .line 647
    const v3, 0x7f0a0791

    const-string v4, "AE"

    invoke-static {p0, v3, v4, v0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->createPill(Landroid/app/Activity;ILjava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 648
    const v3, 0x7f0a0792

    const-string v4, "AF"

    invoke-static {p0, v3, v4, v2}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->createPill(Landroid/app/Activity;ILjava/lang/String;I)Landroid/widget/TextView;

    move-result-object v3

    .line 649
    const v4, 0x7f0a0793

    const-string v5, "WB"

    invoke-static {p0, v4, v5, v2}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->createPill(Landroid/app/Activity;ILjava/lang/String;I)Landroid/widget/TextView;

    move-result-object p0

    .line 651
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 652
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 653
    invoke-virtual {v1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 655
    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v2, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAePillRef:Ljava/lang/ref/WeakReference;

    .line 656
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfPillRef:Ljava/lang/ref/WeakReference;

    .line 657
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sWbPillRef:Ljava/lang/ref/WeakReference;

    .line 658
    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sContainerRef:Ljava/lang/ref/WeakReference;

    .line 660
    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    const v0, 0x800033

    const/4 v2, -0x2

    invoke-direct {p0, v2, v2, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 664
    invoke-virtual {p1, v1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 665
    return-object v1
.end method

.method private static findQuickAccessControls(Landroid/view/View;)Landroid/view/View;
    .locals 4

    .line 730
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 731
    return-object v0

    .line 733
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, ".QuickAccessControls"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 734
    return-object p0

    .line 736
    :cond_1
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_3

    .line 737
    check-cast p0, Landroid/view/ViewGroup;

    .line 738
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    .line 739
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_3

    .line 740
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-static {v3}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->findQuickAccessControls(Landroid/view/View;)Landroid/view/View;

    move-result-object v3

    .line 741
    if-eqz v3, :cond_2

    .line 742
    return-object v3

    .line 739
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 746
    :cond_3
    return-object v0
.end method

.method private static getCafMode()I
    .locals 2

    .line 237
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

    .line 238
    :catchall_0
    move-exception v1

    .line 239
    return v0
.end method

.method public static getLockIconResId()I
    .locals 1

    .line 127
    const v0, 0x7f080394

    return v0
.end method

.method private static getVisualRowIndex(Landroid/content/Context;I)I
    .locals 3

    .line 750
    const/4 v0, 0x0

    if-eqz p1, :cond_3

    const/4 v1, 0x2

    if-ne p1, v1, :cond_0

    goto :goto_1

    .line 754
    :cond_0
    :try_start_0
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 755
    const/4 v1, 0x1

    if-ne p1, v1, :cond_1

    const-string p1, "pref_quick_access_slot_left_1_id"

    goto :goto_0

    :cond_1
    const-string p1, "pref_quick_access_slot_right_1_id"

    :goto_0
    const/4 v2, -0x1

    invoke-interface {p0, p1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 756
    if-ltz p0, :cond_2

    move v0, v1

    :cond_2
    return v0

    .line 757
    :catchall_0
    move-exception p0

    .line 758
    return v0

    .line 751
    :cond_3
    :goto_1
    return v0
.end method

.method public static isAeLocked()Z
    .locals 1

    .line 179
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAeLocked:Z

    return v0
.end method

.method public static isAfLocked()Z
    .locals 1

    .line 183
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfLocked:Z

    return v0
.end method

.method public static isPatchEnabled()Z
    .locals 1

    .line 120
    :try_start_0
    const-string v0, "manual_3a_locks"

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isPatchEnabled(Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    .line 121
    :catchall_0
    move-exception v0

    .line 122
    const/4 v0, 0x0

    return v0
.end method

.method public static isSliderExpanded()Z
    .locals 1

    .line 191
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sSliderExpanded:Z

    return v0
.end method

.method public static isWbLocked()Z
    .locals 1

    .line 187
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sWbLocked:Z

    return v0
.end method

.method private static needsUiAttach()Z
    .locals 3

    .line 349
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sQacViewRef:Ljava/lang/ref/WeakReference;

    .line 350
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    goto :goto_0

    :cond_0
    move-object v0, v1

    .line 351
    :goto_0
    const/4 v2, 0x1

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_2

    .line 354
    :cond_1
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sContainerRef:Ljava/lang/ref/WeakReference;

    .line 355
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/widget/LinearLayout;

    .line 356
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

    .line 352
    :cond_5
    :goto_2
    return v2
.end method

.method public static onActivityPaused(Landroid/app/Activity;)V
    .locals 1

    .line 533
    :try_start_0
    sget-object p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sContainerRef:Ljava/lang/ref/WeakReference;

    .line 534
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/widget/LinearLayout;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 535
    :goto_0
    if-eqz p0, :cond_1

    .line 536
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 539
    :cond_1
    goto :goto_1

    .line 538
    :catchall_0
    move-exception p0

    .line 540
    :goto_1
    return-void
.end method

.method public static onActivityResumed(Landroid/app/Activity;)V
    .locals 4

    .line 518
    const-string v0, "Tomte3A"

    if-nez p0, :cond_0

    .line 519
    return-void

    .line 522
    :cond_0
    :try_start_0
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sActivityRef:Ljava/lang/ref/WeakReference;

    .line 523
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->findAssignedSlot(Landroid/content/Context;)I

    move-result p0

    .line 524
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

    .line 523
    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 525
    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->scheduleUiRefresh()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 528
    goto :goto_0

    .line 526
    :catchall_0
    move-exception p0

    .line 527
    const-string v1, "onActivityResumed failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 529
    :goto_0
    return-void
.end method

.method public static onFrameResult(Ljava/lang/String;FF)V
    .locals 3

    .line 363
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

    .line 364
    sput p1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLastFocusDistance:F

    .line 367
    :cond_0
    nop

    .line 368
    const/4 p1, 0x1

    const/4 v1, 0x0

    if-eqz p0, :cond_2

    .line 369
    sget-object v2, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLastCameraId:Ljava/lang/String;

    .line 370
    if-eqz v2, :cond_1

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 371
    move v2, p1

    goto :goto_0

    .line 373
    :cond_1
    move v2, v1

    :goto_0
    sput-object p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLastCameraId:Ljava/lang/String;

    goto :goto_1

    .line 368
    :cond_2
    move v2, v1

    .line 375
    :goto_1
    cmpl-float p0, p2, v0

    if-lez p0, :cond_4

    invoke-static {p2}, Ljava/lang/Float;->isNaN(F)Z

    move-result p0

    if-nez p0, :cond_4

    .line 376
    sget p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLastFocalLength:F

    .line 377
    cmpl-float v0, p0, v0

    if-lez v0, :cond_3

    sub-float p0, p2, p0

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    const/high16 v0, 0x3e800000    # 0.25f

    cmpl-float p0, p0, v0

    if-lez p0, :cond_3

    .line 378
    move v2, p1

    .line 380
    :cond_3
    sput p2, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLastFocalLength:F

    .line 383
    :cond_4
    if-eqz v2, :cond_5

    sget-boolean p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfLocked:Z

    if-eqz p0, :cond_5

    .line 384
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfLocked:Z

    .line 385
    const/high16 p0, -0x40800000    # -1.0f

    sput p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLockedFocusDistance:F

    .line 386
    sput-boolean p1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAfUnlock:Z

    .line 387
    invoke-static {v1, p0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->pushAfState(ZF)V

    .line 388
    sget-boolean p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAeLocked:Z

    invoke-static {p0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->syncNativeIndicator(Z)V

    .line 389
    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->scheduleUiRefresh()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    .line 391
    :catchall_0
    move-exception p0

    .line 392
    const-string p1, "Tomte3A"

    const-string p2, "onFrameResult failed"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_3

    .line 393
    :cond_5
    :goto_2
    nop

    .line 394
    :goto_3
    return-void
.end method

.method public static onNativeFocusLockChanged(Z)V
    .locals 4

    .line 300
    const-string v0, "Tomte3A"

    sget-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sSyncingNativeIndicator:Z

    if-eqz v1, :cond_0

    .line 301
    return-void

    .line 304
    :cond_0
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->isPatchEnabled()Z

    move-result v1

    if-nez v1, :cond_1

    .line 305
    return-void

    .line 307
    :cond_1
    const/4 v1, 0x0

    if-eqz p0, :cond_3

    .line 308
    const/4 p0, 0x1

    sput-boolean p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAeLocked:Z

    .line 309
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAeUnlock:Z

    .line 310
    sget v2, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLastFocusDistance:F

    .line 311
    const/4 v3, 0x0

    cmpl-float v3, v2, v3

    if-ltz v3, :cond_2

    .line 312
    sput v2, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLockedFocusDistance:F

    .line 313
    sput-boolean p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfLocked:Z

    .line 314
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAfUnlock:Z

    .line 316
    :cond_2
    sput-boolean p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sWbLocked:Z

    .line 317
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingWbUnlock:Z

    .line 318
    const-string v1, "Native tap+hold lock -> locking WB too"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 319
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->pushWbState(Z)V

    .line 320
    goto :goto_0

    .line 321
    :cond_3
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAeLocked:Z

    .line 322
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfLocked:Z

    .line 323
    const/high16 p0, -0x40800000    # -1.0f

    sput p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLockedFocusDistance:F

    .line 324
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAeUnlock:Z

    .line 325
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAfUnlock:Z

    .line 326
    const-string p0, "Native focus unlock -> cleared AE/AF pills"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 328
    :goto_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->scheduleUiRefresh()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 331
    goto :goto_1

    .line 329
    :catchall_0
    move-exception p0

    .line 330
    const-string v1, "onNativeFocusLockChanged failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 332
    :goto_1
    return-void
.end method

.method public static onNativeTapHoldLock()V
    .locals 1

    .line 296
    const/4 v0, 0x1

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->onNativeFocusLockChanged(Z)V

    .line 297
    return-void
.end method

.method public static onQuickAccessSliderExpanded(Z)V
    .locals 1

    .line 337
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sSliderExpanded:Z

    if-eq v0, p0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 338
    :goto_0
    sput-boolean p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sSliderExpanded:Z

    .line 339
    if-nez v0, :cond_1

    if-nez p0, :cond_2

    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->needsUiAttach()Z

    move-result p0

    if-eqz p0, :cond_2

    .line 340
    :cond_1
    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->scheduleUiRefresh()V

    .line 342
    :cond_2
    return-void
.end method

.method public static onQuickAccessUpdated()V
    .locals 0

    .line 345
    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->scheduleUiRefresh()V

    .line 346
    return-void
.end method

.method private static pushAeState(Z)V
    .locals 1

    .line 244
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_LOCK:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dispatchLiveKey(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 245
    return-void
.end method

.method private static pushAfState(ZF)V
    .locals 1

    .line 252
    if-eqz p0, :cond_0

    .line 253
    const/4 p0, 0x0

    cmpl-float p0, p1, p0

    if-ltz p0, :cond_1

    .line 254
    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dispatchLiveKey(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 255
    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->LENS_FOCUS_DISTANCE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dispatchLiveKey(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    goto :goto_0

    .line 258
    :cond_0
    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->getCafMode()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dispatchLiveKey(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 260
    :cond_1
    :goto_0
    return-void
.end method

.method private static pushWbState(Z)V
    .locals 1

    .line 248
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AWB_LOCK:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dispatchLiveKey(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 249
    return-void
.end method

.method public static registerFocusIndicator(Ljava/lang/Object;)V
    .locals 4

    .line 265
    if-nez p0, :cond_0

    .line 266
    return-void

    .line 269
    :cond_0
    :try_start_0
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sFocusIndicatorRef:Ljava/lang/ref/WeakReference;

    .line 270
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sFocusSetLockedMethod:Ljava/lang/reflect/Method;

    if-nez v0, :cond_1

    .line 271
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

    .line 275
    :cond_1
    goto :goto_0

    .line 273
    :catchall_0
    move-exception p0

    .line 274
    const-string v0, "Tomte3A"

    const-string v1, "registerFocusIndicator failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 276
    :goto_0
    return-void
.end method

.method public static registerLiveSession(Ljava/lang/Object;)V
    .locals 5

    .line 197
    if-nez p0, :cond_0

    .line 198
    return-void

    .line 201
    :cond_0
    :try_start_0
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLiveSessionRef:Ljava/lang/ref/WeakReference;

    .line 202
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLiveSessionSetMethod:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sParamCtor:Ljava/lang/reflect/Constructor;

    if-nez v0, :cond_2

    .line 203
    :cond_1
    const-string v0, "vex"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 204
    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Class;

    const-class v2, Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-class v2, Ljava/lang/Object;

    const/4 v4, 0x1

    aput-object v2, v1, v4

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    .line 205
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-string v2, "r"

    new-array v4, v4, [Ljava/lang/Class;

    aput-object v0, v4, v3

    invoke-virtual {p0, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    .line 206
    sput-object v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sParamCtor:Ljava/lang/reflect/Constructor;

    .line 207
    sput-object p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLiveSessionSetMethod:Ljava/lang/reflect/Method;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 211
    :cond_2
    goto :goto_0

    .line 209
    :catchall_0
    move-exception p0

    .line 210
    const-string v0, "Tomte3A"

    const-string v1, "registerLiveSession failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 212
    :goto_0
    return-void
.end method

.method public static resolveTitleResId()I
    .locals 4

    .line 131
    sget v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sCachedTitleResId:I

    .line 132
    if-eqz v0, :cond_0

    .line 133
    return v0

    .line 136
    :cond_0
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 137
    if-nez v0, :cond_2

    .line 138
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sActivityRef:Ljava/lang/ref/WeakReference;

    .line 139
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 141
    :cond_2
    :goto_0
    if-eqz v0, :cond_3

    .line 142
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 143
    const-string v2, "tomte_qa_3a_lock_title"

    const-string v3, "string"

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v3, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 144
    if-eqz v0, :cond_3

    .line 145
    sput v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sCachedTitleResId:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 146
    return v0

    .line 151
    :cond_3
    goto :goto_1

    .line 149
    :catchall_0
    move-exception v0

    .line 150
    const-string v1, "Tomte3A"

    const-string v2, "resolveTitleResId failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 152
    :goto_1
    const v0, 0x7f1304b1

    return v0
.end method

.method private static scheduleUiRefresh()V
    .locals 2

    .line 545
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_0

    .line 546
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->INSTANCE:Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;

    invoke-virtual {v0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->run()V

    goto :goto_0

    .line 548
    :cond_0
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->MAIN_HANDLER:Landroid/os/Handler;

    sget-object v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->INSTANCE:Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 549
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->MAIN_HANDLER:Landroid/os/Handler;

    sget-object v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->INSTANCE:Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 551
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

    .line 694
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 695
    :goto_0
    if-nez p1, :cond_1

    .line 696
    return-void

    .line 698
    :cond_1
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 699
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 700
    const/4 v1, 0x7

    invoke-static {p0, v1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 701
    const/4 v1, 0x1

    if-eqz p2, :cond_2

    .line 702
    const p2, -0x440dc

    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 703
    invoke-static {p0, v1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result p0

    const p2, -0x32cb3

    invoke-virtual {v0, p0, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 704
    const p0, -0xeee7d9

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 705
    const/high16 p0, 0x3f800000    # 1.0f

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setAlpha(F)V

    goto :goto_1

    .line 707
    :cond_2
    const/high16 p2, -0x80000000

    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 708
    invoke-static {p0, v1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result p0

    const p2, 0x66ffffff

    invoke-virtual {v0, p0, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 709
    const p0, -0x19000001

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 710
    const p0, 0x3f6b851f    # 0.92f

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setAlpha(F)V

    .line 712
    :goto_1
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 713
    return-void
.end method

.method private static syncNativeIndicator(Z)V
    .locals 3

    .line 279
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sFocusIndicatorRef:Ljava/lang/ref/WeakReference;

    .line 280
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 281
    :goto_0
    sget-object v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sFocusSetLockedMethod:Ljava/lang/reflect/Method;

    .line 282
    if-eqz v0, :cond_2

    if-nez v1, :cond_1

    goto :goto_3

    .line 285
    :cond_1
    const/4 v2, 0x1

    sput-boolean v2, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sSyncingNativeIndicator:Z

    .line 287
    const/4 v2, 0x0

    :try_start_0
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, v0, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 291
    :goto_1
    sput-boolean v2, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sSyncingNativeIndicator:Z

    .line 292
    goto :goto_2

    .line 288
    :catchall_0
    move-exception p0

    .line 289
    :try_start_1
    const-string v0, "Tomte3A"

    const-string v1, "syncNativeIndicator failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    .line 293
    :goto_2
    return-void

    .line 291
    :catchall_1
    move-exception p0

    sput-boolean v2, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sSyncingNativeIndicator:Z

    .line 292
    throw p0

    .line 283
    :cond_2
    :goto_3
    return-void
.end method

.method private static toggleAe()V
    .locals 4

    .line 464
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAeLocked:Z

    .line 465
    xor-int/lit8 v1, v0, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v0, :cond_0

    .line 466
    sput-boolean v3, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAeLocked:Z

    .line 467
    sput-boolean v2, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAeUnlock:Z

    goto :goto_0

    .line 469
    :cond_0
    sput-boolean v2, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAeLocked:Z

    .line 470
    sput-boolean v3, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAeUnlock:Z

    .line 472
    :goto_0
    invoke-static {v1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->pushAeState(Z)V

    .line 473
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAeLocked:Z

    if-nez v0, :cond_1

    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfLocked:Z

    if-eqz v0, :cond_2

    :cond_1
    move v2, v3

    :cond_2
    invoke-static {v2}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->syncNativeIndicator(Z)V

    .line 474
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

    .line 475
    return-void
.end method

.method private static toggleAf()V
    .locals 5

    .line 478
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfLocked:Z

    .line 479
    const-string v1, "Tomte3A"

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v0, :cond_1

    .line 480
    sget v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLastFocusDistance:F

    .line 481
    const/4 v4, 0x0

    cmpl-float v4, v0, v4

    if-ltz v4, :cond_0

    .line 482
    sput v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLockedFocusDistance:F

    .line 483
    sput-boolean v3, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfLocked:Z

    .line 484
    sput-boolean v2, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAfUnlock:Z

    .line 485
    invoke-static {v3, v0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->pushAfState(ZF)V

    .line 486
    invoke-static {v3}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->syncNativeIndicator(Z)V

    .line 487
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

    .line 489
    :cond_0
    const-string v0, "AF lock requested before first focus distance result"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 491
    :goto_0
    goto :goto_1

    .line 492
    :cond_1
    sput-boolean v2, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfLocked:Z

    .line 493
    const/high16 v0, -0x40800000    # -1.0f

    sput v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLockedFocusDistance:F

    .line 494
    sput-boolean v3, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAfUnlock:Z

    .line 495
    invoke-static {v2, v0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->pushAfState(ZF)V

    .line 496
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAeLocked:Z

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->syncNativeIndicator(Z)V

    .line 497
    const-string v0, "Pill toggle AF -> false"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 499
    :goto_1
    return-void
.end method

.method private static toggleWb()V
    .locals 4

    .line 502
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sWbLocked:Z

    .line 503
    xor-int/lit8 v1, v0, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v0, :cond_0

    .line 504
    sput-boolean v3, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sWbLocked:Z

    .line 505
    sput-boolean v2, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingWbUnlock:Z

    goto :goto_0

    .line 507
    :cond_0
    sput-boolean v2, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sWbLocked:Z

    .line 508
    sput-boolean v3, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingWbUnlock:Z

    .line 511
    :goto_0
    invoke-static {v1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->pushWbState(Z)V

    .line 512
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

    .line 513
    return-void
.end method

.method private static updateContainerPosition(Landroid/app/Activity;Landroid/view/ViewGroup;Landroid/widget/LinearLayout;I)V
    .locals 9

    .line 764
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

    .line 765
    :goto_1
    invoke-static {p0, p3}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->getVisualRowIndex(Landroid/content/Context;I)I

    move-result p3

    .line 767
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getHeight()I

    move-result v4

    .line 768
    if-gtz v4, :cond_2

    .line 769
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 772
    :cond_2
    sget v5, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sCachedQacTop:I

    .line 773
    sget v6, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sCachedQacHeight:I

    .line 774
    sget-object v7, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sQacViewRef:Ljava/lang/ref/WeakReference;

    .line 775
    if-eqz v7, :cond_3

    invoke-virtual {v7}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/view/View;

    goto :goto_2

    :cond_3
    const/4 v7, 0x0

    .line 776
    :goto_2
    if-eqz v7, :cond_4

    invoke-virtual {v7}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v8

    if-eqz v8, :cond_4

    invoke-virtual {v7}, Landroid/view/View;->getWidth()I

    move-result v8

    if-lez v8, :cond_4

    invoke-virtual {v7}, Landroid/view/View;->getHeight()I

    move-result v8

    if-lez v8, :cond_4

    .line 777
    new-array v5, v2, [I

    .line 778
    new-array v6, v2, [I

    .line 779
    invoke-virtual {v7, v5}, Landroid/view/View;->getLocationInWindow([I)V

    .line 780
    invoke-virtual {p1, v6}, Landroid/view/ViewGroup;->getLocationInWindow([I)V

    .line 781
    aget p1, v5, v1

    aget v5, v6, v1

    sub-int v5, p1, v5

    .line 782
    invoke-virtual {v7}, Landroid/view/View;->getHeight()I

    move-result v6

    .line 783
    sput v5, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sCachedQacTop:I

    .line 784
    sput v6, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sCachedQacHeight:I

    .line 788
    :cond_4
    const/16 p1, 0x3d

    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result p1

    .line 789
    const/16 v7, 0x3a

    invoke-static {p0, v7}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result v7

    .line 791
    if-ltz v5, :cond_6

    if-lez v6, :cond_6

    .line 792
    const/16 v8, 0x5a

    invoke-static {p0, v8}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result v8

    if-le v6, v8, :cond_5

    .line 793
    const/16 v6, 0x22

    invoke-static {p0, v6}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result v6

    add-int/2addr v5, v6

    mul-int/2addr p3, v7

    add-int/2addr v5, p3

    goto :goto_4

    .line 795
    :cond_5
    div-int/2addr v6, v2

    add-int/2addr v5, v6

    goto :goto_4

    .line 799
    :cond_6
    if-nez p3, :cond_7

    const p3, 0x3eb851ec    # 0.36f

    goto :goto_3

    :cond_7
    const p3, 0x3f051eb8    # 0.52f

    .line 800
    :goto_3
    int-to-float v5, v4

    mul-float/2addr v5, p3

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    .line 802
    :goto_4
    div-int/2addr p1, v2

    sub-int/2addr v5, p1

    .line 803
    const/16 p1, 0x58

    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result p1

    .line 804
    const/16 p3, 0xc8

    invoke-static {p0, p3}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result p3

    sub-int/2addr v4, p3

    invoke-static {p1, v4}, Ljava/lang/Math;->max(II)I

    move-result p3

    .line 805
    if-ge v5, p1, :cond_8

    .line 806
    move v5, p1

    goto :goto_5

    .line 807
    :cond_8
    if-le v5, p3, :cond_9

    .line 808
    move v5, p3

    .line 811
    :cond_9
    :goto_5
    const/16 p1, 0xc

    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result p0

    .line 812
    if-eqz v3, :cond_a

    const p1, 0x800005

    goto :goto_6

    :cond_a
    const p1, 0x800003

    :goto_6
    or-int/lit8 p1, p1, 0x30

    .line 814
    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p3

    .line 816
    nop

    .line 817
    instance-of v2, p3, Landroid/widget/FrameLayout$LayoutParams;

    if-eqz v2, :cond_b

    .line 818
    check-cast p3, Landroid/widget/FrameLayout$LayoutParams;

    goto :goto_7

    .line 820
    :cond_b
    new-instance p3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v0, -0x2

    invoke-direct {p3, v0, v0, p1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 824
    move v0, v1

    .line 826
    :goto_7
    if-nez v0, :cond_c

    iget v0, p3, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    if-ne v0, p1, :cond_c

    iget v0, p3, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    if-ne v0, v5, :cond_c

    .line 829
    invoke-virtual {p3}, Landroid/widget/FrameLayout$LayoutParams;->getMarginStart()I

    move-result v0

    if-ne v0, p0, :cond_c

    .line 830
    invoke-virtual {p3}, Landroid/widget/FrameLayout$LayoutParams;->getMarginEnd()I

    move-result v0

    if-eq v0, p0, :cond_d

    .line 831
    :cond_c
    iput p1, p3, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 832
    iput v5, p3, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 833
    invoke-virtual {p3, p0}, Landroid/widget/FrameLayout$LayoutParams;->setMarginStart(I)V

    .line 834
    invoke-virtual {p3, p0}, Landroid/widget/FrameLayout$LayoutParams;->setMarginEnd(I)V

    .line 835
    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 837
    :cond_d
    return-void
.end method

.method private static updatePillStyles(Landroid/app/Activity;)V
    .locals 2

    .line 688
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAePillRef:Ljava/lang/ref/WeakReference;

    sget-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAeLocked:Z

    invoke-static {p0, v0, v1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->stylePill(Landroid/app/Activity;Ljava/lang/ref/WeakReference;Z)V

    .line 689
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfPillRef:Ljava/lang/ref/WeakReference;

    sget-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfLocked:Z

    invoke-static {p0, v0, v1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->stylePill(Landroid/app/Activity;Ljava/lang/ref/WeakReference;Z)V

    .line 690
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sWbPillRef:Ljava/lang/ref/WeakReference;

    sget-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sWbLocked:Z

    invoke-static {p0, v0, v1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->stylePill(Landroid/app/Activity;Ljava/lang/ref/WeakReference;Z)V

    .line 691
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 595
    if-nez p1, :cond_0

    .line 596
    return-void

    .line 599
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    .line 600
    const v1, 0x7f0a0791

    if-ne v0, v1, :cond_1

    .line 601
    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->toggleAe()V

    goto :goto_0

    .line 602
    :cond_1
    const v1, 0x7f0a0792

    if-ne v0, v1, :cond_2

    .line 603
    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->toggleAf()V

    goto :goto_0

    .line 604
    :cond_2
    const v1, 0x7f0a0793

    if-ne v0, v1, :cond_3

    .line 605
    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->toggleWb()V

    .line 609
    :goto_0
    const/4 v0, 0x3

    invoke-virtual {p1, v0}, Landroid/view/View;->performHapticFeedback(I)Z

    .line 610
    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->scheduleUiRefresh()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 613
    goto :goto_1

    .line 607
    :cond_3
    return-void

    .line 611
    :catchall_0
    move-exception p1

    .line 612
    const-string v0, "Tomte3A"

    const-string v1, "onClick failed"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 614
    :goto_1
    return-void
.end method

.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 0

    .line 620
    if-ne p2, p6, :cond_0

    if-ne p3, p7, :cond_0

    if-ne p4, p8, :cond_0

    if-eq p5, p9, :cond_1

    .line 621
    :cond_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->scheduleUiRefresh()V

    .line 623
    :cond_1
    return-void
.end method

.method public run()V
    .locals 9

    .line 556
    const-string v0, "Tomte3A"

    :try_start_0
    sget-object v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sActivityRef:Ljava/lang/ref/WeakReference;

    .line 557
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 558
    :goto_0
    if-eqz v1, :cond_8

    invoke-virtual {v1}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-nez v2, :cond_8

    invoke-virtual {v1}, Landroid/app/Activity;->isDestroyed()Z

    move-result v2

    if-eqz v2, :cond_1

    goto/16 :goto_2

    .line 561
    :cond_1
    const v2, 0x1020002

    invoke-virtual {v1, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    .line 562
    if-nez v2, :cond_2

    .line 563
    return-void

    .line 566
    :cond_2
    invoke-static {v1, v2}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->findOrCreateContainer(Landroid/app/Activity;Landroid/view/ViewGroup;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 567
    invoke-static {v1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->findAssignedSlot(Landroid/content/Context;)I

    move-result v4

    .line 568
    sget v5, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLastLoggedSlot:I

    if-eq v4, v5, :cond_3

    .line 569
    sput v4, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLastLoggedSlot:I

    .line 570
    sget-boolean v5, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sSliderExpanded:Z

    .line 572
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

    .line 570
    invoke-static {v0, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 574
    :cond_3
    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->isPatchEnabled()Z

    move-result v5

    if-eqz v5, :cond_6

    if-ltz v4, :cond_6

    sget-boolean v5, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sSliderExpanded:Z

    if-eqz v5, :cond_4

    goto :goto_1

    .line 581
    :cond_4
    invoke-static {v2}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->attachQacLayoutListener(Landroid/view/ViewGroup;)V

    .line 582
    invoke-static {v1, v2, v3, v4}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->updateContainerPosition(Landroid/app/Activity;Landroid/view/ViewGroup;Landroid/widget/LinearLayout;I)V

    .line 583
    invoke-static {v1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->updatePillStyles(Landroid/app/Activity;)V

    .line 584
    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v1

    if-eqz v1, :cond_5

    .line 585
    const/4 v1, 0x0

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 586
    invoke-virtual {v3}, Landroid/widget/LinearLayout;->bringToFront()V

    .line 590
    :cond_5
    goto :goto_3

    .line 575
    :cond_6
    :goto_1
    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v1

    const/16 v2, 0x8

    if-eq v1, v2, :cond_7

    .line 576
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 578
    :cond_7
    return-void

    .line 559
    :cond_8
    :goto_2
    return-void

    .line 588
    :catchall_0
    move-exception v1

    .line 589
    const-string v2, "UI refresh failed"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 591
    :goto_3
    return-void
.end method
