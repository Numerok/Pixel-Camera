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

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 110
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 111
    return-void
.end method

.method public static applyLocksToBuilder(Landroid/hardware/camera2/CaptureRequest$Builder;)V
    .locals 5

    .line 376
    if-nez p0, :cond_0

    .line 377
    return-void

    .line 380
    :cond_0
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->isPatchEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_b

    .line 381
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

    .line 383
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

    .line 384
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

    .line 385
    :goto_3
    sget-boolean v4, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfLocked:Z

    if-nez v4, :cond_7

    sget-boolean v4, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAfUnlock:Z

    if-eqz v4, :cond_6

    goto :goto_4

    :cond_6
    move v2, v1

    .line 386
    :cond_7
    :goto_4
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAeLocked:Z

    .line 387
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfLocked:Z

    .line 388
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sWbLocked:Z

    .line 389
    const/high16 v4, -0x40800000    # -1.0f

    sput v4, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLockedFocusDistance:F

    .line 390
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAeUnlock:Z

    .line 391
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAfUnlock:Z

    .line 392
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingWbUnlock:Z

    .line 393
    if-eqz v0, :cond_8

    .line 394
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_LOCK:Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p0, v0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 396
    :cond_8
    if-eqz v3, :cond_9

    .line 397
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AWB_LOCK:Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p0, v0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 399
    :cond_9
    if-eqz v2, :cond_a

    .line 400
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->getCafMode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 403
    :cond_a
    return-void

    .line 406
    :cond_b
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAeLocked:Z

    if-eqz v0, :cond_c

    .line 407
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_LOCK:Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, v0, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 408
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAeUnlock:Z

    goto :goto_5

    .line 409
    :cond_c
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAeUnlock:Z

    if-eqz v0, :cond_d

    .line 410
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_LOCK:Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p0, v0, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 411
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAeUnlock:Z

    .line 414
    :cond_d
    :goto_5
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sWbLocked:Z

    if-eqz v0, :cond_e

    .line 415
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AWB_LOCK:Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, v0, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 416
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingWbUnlock:Z

    goto :goto_6

    .line 417
    :cond_e
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingWbUnlock:Z

    if-eqz v0, :cond_f

    .line 418
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AWB_LOCK:Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p0, v0, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 419
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingWbUnlock:Z

    .line 422
    :cond_f
    :goto_6
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfLocked:Z

    if-eqz v0, :cond_11

    .line 423
    sget v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLockedFocusDistance:F

    .line 424
    const/4 v2, 0x0

    cmpl-float v2, v0, v2

    if-ltz v2, :cond_10

    .line 425
    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p0, v2, v3}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 426
    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->LENS_FOCUS_DISTANCE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {p0, v2, v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 428
    :cond_10
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAfUnlock:Z

    goto :goto_7

    .line 429
    :cond_11
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAfUnlock:Z

    if-eqz v0, :cond_12

    .line 430
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->getCafMode()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0, v0, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 431
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAfUnlock:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_8

    .line 429
    :cond_12
    :goto_7
    nop

    .line 435
    :goto_8
    goto :goto_9

    .line 433
    :catchall_0
    move-exception p0

    .line 434
    const-string v0, "Tomte3A"

    const-string v1, "applyLocksToBuilder failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 436
    :goto_9
    return-void
.end method

.method private static attachQacLayoutListener(Landroid/view/ViewGroup;)V
    .locals 1

    .line 681
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sQacViewRef:Ljava/lang/ref/WeakReference;

    .line 682
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 683
    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 684
    return-void

    .line 686
    :cond_1
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->findQuickAccessControls(Landroid/view/View;)Landroid/view/View;

    move-result-object p0

    .line 687
    if-eqz p0, :cond_2

    .line 688
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->INSTANCE:Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;

    invoke-virtual {p0, v0}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 689
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->INSTANCE:Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;

    invoke-virtual {p0, v0}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 690
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sQacViewRef:Ljava/lang/ref/WeakReference;

    .line 692
    :cond_2
    return-void
.end method

.method private static createPill(Landroid/app/Activity;ILjava/lang/String;I)Landroid/widget/TextView;
    .locals 2

    .line 634
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 635
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setId(I)V

    .line 636
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 637
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 638
    const/4 p1, 0x2

    const/high16 p2, 0x41180000    # 9.5f

    invoke-virtual {v0, p1, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 639
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 640
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 641
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 642
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 643
    sget-object p1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->INSTANCE:Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 645
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    .line 646
    const/16 p2, 0x24

    invoke-static {p0, p2}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result p2

    const/16 v1, 0x13

    invoke-static {p0, v1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result p0

    invoke-direct {p1, p2, p0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 647
    iput p3, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 648
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 649
    return-object v0
.end method

.method private static dispatchLiveKey(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/camera2/CaptureRequest$Key<",
            "*>;",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .line 212
    if-eqz p0, :cond_4

    if-nez p1, :cond_0

    goto :goto_3

    .line 215
    :cond_0
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLiveSessionRef:Ljava/lang/ref/WeakReference;

    .line 216
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 217
    :goto_0
    sget-object v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLiveSessionSetMethod:Ljava/lang/reflect/Method;

    .line 218
    sget-object v2, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sParamCtor:Ljava/lang/reflect/Constructor;

    .line 219
    if-eqz v0, :cond_3

    if-eqz v1, :cond_3

    if-nez v2, :cond_2

    goto :goto_2

    .line 223
    :cond_2
    :try_start_0
    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 224
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v1, v0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 227
    goto :goto_1

    .line 225
    :catchall_0
    move-exception p1

    .line 226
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

    const-string v0, "Tomte3A"

    invoke-static {v0, p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 228
    :goto_1
    return-void

    .line 220
    :cond_3
    :goto_2
    return-void

    .line 213
    :cond_4
    :goto_3
    return-void
.end method

.method private static dp(Landroid/content/Context;I)I
    .locals 0

    .line 797
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 798
    int-to-float p1, p1

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method public static findAssignedSlot(Landroid/content/Context;)I
    .locals 3

    .line 153
    const/4 v0, -0x1

    if-nez p0, :cond_0

    .line 154
    return v0

    .line 157
    :cond_0
    :try_start_0
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 158
    const-string v1, "pref_quick_access_slot_left_1_id"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    const/4 v2, 0x6

    if-ne v1, v2, :cond_1

    .line 159
    const/4 p0, 0x0

    return p0

    .line 161
    :cond_1
    const-string v1, "pref_quick_access_slot_left_2_id"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    if-ne v1, v2, :cond_2

    .line 162
    const/4 p0, 0x1

    return p0

    .line 164
    :cond_2
    const-string v1, "pref_quick_access_slot_right_1_id"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    if-ne v1, v2, :cond_3

    .line 165
    const/4 p0, 0x2

    return p0

    .line 167
    :cond_3
    const-string v1, "pref_quick_access_slot_right_2_id"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne p0, v2, :cond_4

    .line 168
    const/4 p0, 0x3

    return p0

    .line 171
    :cond_4
    goto :goto_0

    .line 170
    :catchall_0
    move-exception p0

    .line 172
    :goto_0
    return v0
.end method

.method private static findOrCreateContainer(Landroid/app/Activity;Landroid/view/ViewGroup;)Landroid/widget/LinearLayout;
    .locals 6

    .line 591
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sContainerRef:Ljava/lang/ref/WeakReference;

    .line 592
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 593
    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-ne v1, p1, :cond_1

    .line 594
    return-object v0

    .line 597
    :cond_1
    const-string v0, "tomte_3a_lock_rail"

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    .line 598
    instance-of v2, v1, Landroid/widget/LinearLayout;

    if-eqz v2, :cond_2

    .line 599
    check-cast v1, Landroid/widget/LinearLayout;

    .line 600
    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sContainerRef:Ljava/lang/ref/WeakReference;

    .line 601
    return-object v1

    .line 604
    :cond_2
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 605
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 606
    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 607
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 608
    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 609
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 611
    const/4 v2, 0x2

    invoke-static {p0, v2}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result v2

    .line 612
    const v3, 0x7f0a0791

    const-string v4, "AE"

    invoke-static {p0, v3, v4, v0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->createPill(Landroid/app/Activity;ILjava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 613
    const v3, 0x7f0a0792

    const-string v4, "AF"

    invoke-static {p0, v3, v4, v2}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->createPill(Landroid/app/Activity;ILjava/lang/String;I)Landroid/widget/TextView;

    move-result-object v3

    .line 614
    const v4, 0x7f0a0793

    const-string v5, "WB"

    invoke-static {p0, v4, v5, v2}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->createPill(Landroid/app/Activity;ILjava/lang/String;I)Landroid/widget/TextView;

    move-result-object p0

    .line 616
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 617
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 618
    invoke-virtual {v1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 620
    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v2, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAePillRef:Ljava/lang/ref/WeakReference;

    .line 621
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfPillRef:Ljava/lang/ref/WeakReference;

    .line 622
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sWbPillRef:Ljava/lang/ref/WeakReference;

    .line 623
    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sContainerRef:Ljava/lang/ref/WeakReference;

    .line 625
    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    const v0, 0x800033

    const/4 v2, -0x2

    invoke-direct {p0, v2, v2, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 629
    invoke-virtual {p1, v1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 630
    return-object v1
.end method

.method private static findQuickAccessControls(Landroid/view/View;)Landroid/view/View;
    .locals 4

    .line 695
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 696
    return-object v0

    .line 698
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, ".QuickAccessControls"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 699
    return-object p0

    .line 701
    :cond_1
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_3

    .line 702
    check-cast p0, Landroid/view/ViewGroup;

    .line 703
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    .line 704
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_3

    .line 705
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-static {v3}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->findQuickAccessControls(Landroid/view/View;)Landroid/view/View;

    move-result-object v3

    .line 706
    if-eqz v3, :cond_2

    .line 707
    return-object v3

    .line 704
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 711
    :cond_3
    return-object v0
.end method

.method private static getCafMode()I
    .locals 2

    .line 232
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

    .line 233
    :catchall_0
    move-exception v1

    .line 234
    return v0
.end method

.method public static getLockIconResId()I
    .locals 1

    .line 124
    const v0, 0x7f080394

    return v0
.end method

.method private static getVisualRowIndex(Landroid/content/Context;I)I
    .locals 3

    .line 715
    const/4 v0, 0x0

    if-eqz p1, :cond_3

    const/4 v1, 0x2

    if-ne p1, v1, :cond_0

    goto :goto_1

    .line 719
    :cond_0
    :try_start_0
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 720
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

    .line 721
    if-ltz p0, :cond_2

    move v0, v1

    :cond_2
    return v0

    .line 722
    :catchall_0
    move-exception p0

    .line 723
    return v0

    .line 716
    :cond_3
    :goto_1
    return v0
.end method

.method public static isAeLocked()Z
    .locals 1

    .line 176
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAeLocked:Z

    return v0
.end method

.method public static isAfLocked()Z
    .locals 1

    .line 180
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfLocked:Z

    return v0
.end method

.method public static isPatchEnabled()Z
    .locals 1

    .line 117
    :try_start_0
    const-string v0, "manual_3a_locks"

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isPatchEnabled(Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    .line 118
    :catchall_0
    move-exception v0

    .line 119
    const/4 v0, 0x0

    return v0
.end method

.method public static isSliderExpanded()Z
    .locals 1

    .line 188
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sSliderExpanded:Z

    return v0
.end method

.method public static isWbLocked()Z
    .locals 1

    .line 184
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sWbLocked:Z

    return v0
.end method

.method public static onActivityPaused(Landroid/app/Activity;)V
    .locals 1

    .line 504
    :try_start_0
    sget-object p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sContainerRef:Ljava/lang/ref/WeakReference;

    .line 505
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/widget/LinearLayout;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 506
    :goto_0
    if-eqz p0, :cond_1

    .line 507
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 510
    :cond_1
    goto :goto_1

    .line 509
    :catchall_0
    move-exception p0

    .line 511
    :goto_1
    return-void
.end method

.method public static onActivityResumed(Landroid/app/Activity;)V
    .locals 2

    .line 491
    if-nez p0, :cond_0

    .line 492
    return-void

    .line 495
    :cond_0
    :try_start_0
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sActivityRef:Ljava/lang/ref/WeakReference;

    .line 496
    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->scheduleUiRefresh()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 499
    goto :goto_0

    .line 497
    :catchall_0
    move-exception p0

    .line 498
    const-string v0, "Tomte3A"

    const-string v1, "onActivityResumed failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 500
    :goto_0
    return-void
.end method

.method public static onFrameResult(Ljava/lang/String;FF)V
    .locals 3

    .line 340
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

    .line 341
    sput p1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLastFocusDistance:F

    .line 344
    :cond_0
    nop

    .line 345
    const/4 p1, 0x1

    const/4 v1, 0x0

    if-eqz p0, :cond_2

    .line 346
    sget-object v2, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLastCameraId:Ljava/lang/String;

    .line 347
    if-eqz v2, :cond_1

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 348
    move v2, p1

    goto :goto_0

    .line 350
    :cond_1
    move v2, v1

    :goto_0
    sput-object p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLastCameraId:Ljava/lang/String;

    goto :goto_1

    .line 345
    :cond_2
    move v2, v1

    .line 352
    :goto_1
    cmpl-float p0, p2, v0

    if-lez p0, :cond_4

    invoke-static {p2}, Ljava/lang/Float;->isNaN(F)Z

    move-result p0

    if-nez p0, :cond_4

    .line 353
    sget p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLastFocalLength:F

    .line 354
    cmpl-float v0, p0, v0

    if-lez v0, :cond_3

    sub-float p0, p2, p0

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    const/high16 v0, 0x3e800000    # 0.25f

    cmpl-float p0, p0, v0

    if-lez p0, :cond_3

    .line 355
    move v2, p1

    .line 357
    :cond_3
    sput p2, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLastFocalLength:F

    .line 360
    :cond_4
    if-eqz v2, :cond_5

    sget-boolean p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfLocked:Z

    if-eqz p0, :cond_5

    .line 361
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfLocked:Z

    .line 362
    const/high16 p0, -0x40800000    # -1.0f

    sput p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLockedFocusDistance:F

    .line 363
    sput-boolean p1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAfUnlock:Z

    .line 364
    invoke-static {v1, p0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->pushAfState(ZF)V

    .line 365
    sget-boolean p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAeLocked:Z

    invoke-static {p0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->syncNativeIndicator(Z)V

    .line 366
    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->scheduleUiRefresh()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    .line 368
    :catchall_0
    move-exception p0

    .line 369
    const-string p1, "Tomte3A"

    const-string p2, "onFrameResult failed"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_3

    .line 370
    :cond_5
    :goto_2
    nop

    .line 371
    :goto_3
    return-void
.end method

.method public static onNativeFocusLockChanged(Z)V
    .locals 3

    .line 295
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sSyncingNativeIndicator:Z

    if-eqz v0, :cond_0

    .line 296
    return-void

    .line 299
    :cond_0
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->isPatchEnabled()Z

    move-result v0

    if-nez v0, :cond_1

    .line 300
    return-void

    .line 302
    :cond_1
    const/4 v0, 0x0

    if-eqz p0, :cond_3

    .line 303
    const/4 p0, 0x1

    sput-boolean p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAeLocked:Z

    .line 304
    sput-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAeUnlock:Z

    .line 305
    sget v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLastFocusDistance:F

    .line 306
    const/4 v2, 0x0

    cmpl-float v2, v1, v2

    if-ltz v2, :cond_2

    .line 307
    sput v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLockedFocusDistance:F

    .line 308
    sput-boolean p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfLocked:Z

    .line 309
    sput-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAfUnlock:Z

    .line 311
    :cond_2
    sput-boolean p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sWbLocked:Z

    .line 312
    sput-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingWbUnlock:Z

    .line 313
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->pushWbState(Z)V

    .line 314
    goto :goto_0

    .line 315
    :cond_3
    sput-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAeLocked:Z

    .line 316
    sput-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfLocked:Z

    .line 317
    const/high16 p0, -0x40800000    # -1.0f

    sput p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLockedFocusDistance:F

    .line 318
    sput-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAeUnlock:Z

    .line 319
    sput-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAfUnlock:Z

    .line 321
    :goto_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->scheduleUiRefresh()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 324
    goto :goto_1

    .line 322
    :catchall_0
    move-exception p0

    .line 323
    const-string v0, "Tomte3A"

    const-string v1, "onNativeFocusLockChanged failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 325
    :goto_1
    return-void
.end method

.method public static onNativeTapHoldLock()V
    .locals 1

    .line 291
    const/4 v0, 0x1

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->onNativeFocusLockChanged(Z)V

    .line 292
    return-void
.end method

.method public static onQuickAccessSliderExpanded(Z)V
    .locals 1

    .line 330
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sSliderExpanded:Z

    if-eq v0, p0, :cond_0

    .line 331
    sput-boolean p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sSliderExpanded:Z

    .line 332
    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->scheduleUiRefresh()V

    .line 334
    :cond_0
    return-void
.end method

.method private static pushAeState(Z)V
    .locals 1

    .line 239
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_LOCK:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dispatchLiveKey(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 240
    return-void
.end method

.method private static pushAfState(ZF)V
    .locals 1

    .line 247
    if-eqz p0, :cond_0

    .line 248
    const/4 p0, 0x0

    cmpl-float p0, p1, p0

    if-ltz p0, :cond_1

    .line 249
    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dispatchLiveKey(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 250
    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->LENS_FOCUS_DISTANCE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dispatchLiveKey(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    goto :goto_0

    .line 253
    :cond_0
    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->getCafMode()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dispatchLiveKey(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 255
    :cond_1
    :goto_0
    return-void
.end method

.method private static pushWbState(Z)V
    .locals 1

    .line 243
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AWB_LOCK:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dispatchLiveKey(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 244
    return-void
.end method

.method public static registerFocusIndicator(Ljava/lang/Object;)V
    .locals 4

    .line 260
    if-nez p0, :cond_0

    .line 261
    return-void

    .line 264
    :cond_0
    :try_start_0
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sFocusIndicatorRef:Ljava/lang/ref/WeakReference;

    .line 265
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sFocusSetLockedMethod:Ljava/lang/reflect/Method;

    if-nez v0, :cond_1

    .line 266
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

    .line 270
    :cond_1
    goto :goto_0

    .line 268
    :catchall_0
    move-exception p0

    .line 269
    const-string v0, "Tomte3A"

    const-string v1, "registerFocusIndicator failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 271
    :goto_0
    return-void
.end method

.method public static registerLiveSession(Ljava/lang/Object;)V
    .locals 5

    .line 194
    if-nez p0, :cond_0

    .line 195
    return-void

    .line 198
    :cond_0
    :try_start_0
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLiveSessionRef:Ljava/lang/ref/WeakReference;

    .line 199
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLiveSessionSetMethod:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sParamCtor:Ljava/lang/reflect/Constructor;

    if-nez v0, :cond_2

    .line 200
    :cond_1
    const-string v0, "vex"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 201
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

    .line 202
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-string v2, "r"

    new-array v4, v4, [Ljava/lang/Class;

    aput-object v0, v4, v3

    invoke-virtual {p0, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    .line 203
    sput-object v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sParamCtor:Ljava/lang/reflect/Constructor;

    .line 204
    sput-object p0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLiveSessionSetMethod:Ljava/lang/reflect/Method;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 208
    :cond_2
    goto :goto_0

    .line 206
    :catchall_0
    move-exception p0

    .line 207
    const-string v0, "Tomte3A"

    const-string v1, "registerLiveSession failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 209
    :goto_0
    return-void
.end method

.method public static resolveTitleResId()I
    .locals 4

    .line 128
    sget v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sCachedTitleResId:I

    .line 129
    if-eqz v0, :cond_0

    .line 130
    return v0

    .line 133
    :cond_0
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 134
    if-nez v0, :cond_2

    .line 135
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sActivityRef:Ljava/lang/ref/WeakReference;

    .line 136
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 138
    :cond_2
    :goto_0
    if-eqz v0, :cond_3

    .line 139
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 140
    const-string v2, "tomte_qa_3a_lock_title"

    const-string v3, "string"

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v3, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 141
    if-eqz v0, :cond_3

    .line 142
    sput v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sCachedTitleResId:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 143
    return v0

    .line 148
    :cond_3
    goto :goto_1

    .line 146
    :catchall_0
    move-exception v0

    .line 147
    const-string v1, "Tomte3A"

    const-string v2, "resolveTitleResId failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 149
    :goto_1
    const v0, 0x7f1304b1

    return v0
.end method

.method private static scheduleUiRefresh()V
    .locals 2

    .line 516
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_0

    .line 517
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->INSTANCE:Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;

    invoke-virtual {v0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->run()V

    goto :goto_0

    .line 519
    :cond_0
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->MAIN_HANDLER:Landroid/os/Handler;

    sget-object v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->INSTANCE:Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 520
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->MAIN_HANDLER:Landroid/os/Handler;

    sget-object v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->INSTANCE:Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 522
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

    .line 659
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 660
    :goto_0
    if-nez p1, :cond_1

    .line 661
    return-void

    .line 663
    :cond_1
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 664
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 665
    const/4 v1, 0x7

    invoke-static {p0, v1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 666
    const/4 v1, 0x1

    if-eqz p2, :cond_2

    .line 667
    const p2, -0x440dc

    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 668
    invoke-static {p0, v1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result p0

    const p2, -0x32cb3

    invoke-virtual {v0, p0, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 669
    const p0, -0xeee7d9

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 670
    const/high16 p0, 0x3f800000    # 1.0f

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setAlpha(F)V

    goto :goto_1

    .line 672
    :cond_2
    const/high16 p2, -0x80000000

    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 673
    invoke-static {p0, v1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result p0

    const p2, 0x66ffffff

    invoke-virtual {v0, p0, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 674
    const p0, -0x19000001

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 675
    const p0, 0x3f6b851f    # 0.92f

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setAlpha(F)V

    .line 677
    :goto_1
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 678
    return-void
.end method

.method private static syncNativeIndicator(Z)V
    .locals 3

    .line 274
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sFocusIndicatorRef:Ljava/lang/ref/WeakReference;

    .line 275
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 276
    :goto_0
    sget-object v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sFocusSetLockedMethod:Ljava/lang/reflect/Method;

    .line 277
    if-eqz v0, :cond_2

    if-nez v1, :cond_1

    goto :goto_3

    .line 280
    :cond_1
    const/4 v2, 0x1

    sput-boolean v2, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sSyncingNativeIndicator:Z

    .line 282
    const/4 v2, 0x0

    :try_start_0
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, v0, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 286
    :goto_1
    sput-boolean v2, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sSyncingNativeIndicator:Z

    .line 287
    goto :goto_2

    .line 283
    :catchall_0
    move-exception p0

    .line 284
    :try_start_1
    const-string v0, "Tomte3A"

    const-string v1, "syncNativeIndicator failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    .line 288
    :goto_2
    return-void

    .line 286
    :catchall_1
    move-exception p0

    sput-boolean v2, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sSyncingNativeIndicator:Z

    .line 287
    throw p0

    .line 278
    :cond_2
    :goto_3
    return-void
.end method

.method private static toggleAe()V
    .locals 4

    .line 441
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAeLocked:Z

    .line 442
    xor-int/lit8 v1, v0, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v0, :cond_0

    .line 443
    sput-boolean v3, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAeLocked:Z

    .line 444
    sput-boolean v2, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAeUnlock:Z

    goto :goto_0

    .line 446
    :cond_0
    sput-boolean v2, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAeLocked:Z

    .line 447
    sput-boolean v3, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAeUnlock:Z

    .line 449
    :goto_0
    invoke-static {v1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->pushAeState(Z)V

    .line 450
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAeLocked:Z

    if-nez v0, :cond_1

    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfLocked:Z

    if-eqz v0, :cond_2

    :cond_1
    move v2, v3

    :cond_2
    invoke-static {v2}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->syncNativeIndicator(Z)V

    .line 451
    return-void
.end method

.method private static toggleAf()V
    .locals 4

    .line 454
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfLocked:Z

    .line 455
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_1

    .line 456
    sget v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLastFocusDistance:F

    .line 457
    const/4 v3, 0x0

    cmpl-float v3, v0, v3

    if-ltz v3, :cond_0

    .line 458
    sput v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLockedFocusDistance:F

    .line 459
    sput-boolean v2, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfLocked:Z

    .line 460
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAfUnlock:Z

    .line 461
    invoke-static {v2, v0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->pushAfState(ZF)V

    .line 462
    invoke-static {v2}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->syncNativeIndicator(Z)V

    goto :goto_0

    .line 464
    :cond_0
    const-string v0, "Tomte3A"

    const-string v1, "AF lock requested before first focus distance result"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 466
    :goto_0
    goto :goto_1

    .line 467
    :cond_1
    sput-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfLocked:Z

    .line 468
    const/high16 v0, -0x40800000    # -1.0f

    sput v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sLockedFocusDistance:F

    .line 469
    sput-boolean v2, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingAfUnlock:Z

    .line 470
    invoke-static {v1, v0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->pushAfState(ZF)V

    .line 471
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAeLocked:Z

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->syncNativeIndicator(Z)V

    .line 473
    :goto_1
    return-void
.end method

.method private static toggleWb()V
    .locals 4

    .line 476
    sget-boolean v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sWbLocked:Z

    .line 477
    xor-int/lit8 v1, v0, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v0, :cond_0

    .line 478
    sput-boolean v3, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sWbLocked:Z

    .line 479
    sput-boolean v2, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingWbUnlock:Z

    goto :goto_0

    .line 481
    :cond_0
    sput-boolean v2, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sWbLocked:Z

    .line 482
    sput-boolean v3, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sPendingWbUnlock:Z

    .line 485
    :goto_0
    invoke-static {v1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->pushWbState(Z)V

    .line 486
    return-void
.end method

.method private static updateContainerPosition(Landroid/app/Activity;Landroid/view/ViewGroup;Landroid/widget/LinearLayout;I)V
    .locals 9

    .line 729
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

    .line 730
    :goto_1
    invoke-static {p0, p3}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->getVisualRowIndex(Landroid/content/Context;I)I

    move-result p3

    .line 732
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getHeight()I

    move-result v4

    .line 733
    if-gtz v4, :cond_2

    .line 734
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 737
    :cond_2
    div-int/lit8 v5, v4, 0x2

    const/16 v6, 0x38

    invoke-static {p0, v6}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result v6

    sub-int/2addr v5, v6

    .line 738
    const/16 v6, 0x78

    invoke-static {p0, v6}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result v6

    .line 739
    sget-object v7, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sQacViewRef:Ljava/lang/ref/WeakReference;

    .line 740
    if-eqz v7, :cond_3

    invoke-virtual {v7}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/view/View;

    goto :goto_2

    :cond_3
    const/4 v7, 0x0

    .line 741
    :goto_2
    if-eqz v7, :cond_4

    invoke-virtual {v7}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v8

    if-eqz v8, :cond_4

    invoke-virtual {v7}, Landroid/view/View;->getHeight()I

    move-result v8

    if-lez v8, :cond_4

    .line 742
    new-array v5, v2, [I

    .line 743
    new-array v6, v2, [I

    .line 744
    invoke-virtual {v7, v5}, Landroid/view/View;->getLocationInWindow([I)V

    .line 745
    invoke-virtual {p1, v6}, Landroid/view/ViewGroup;->getLocationInWindow([I)V

    .line 746
    aget p1, v5, v1

    aget v5, v6, v1

    sub-int v5, p1, v5

    .line 747
    invoke-virtual {v7}, Landroid/view/View;->getHeight()I

    move-result v6

    .line 751
    :cond_4
    const/16 p1, 0x3d

    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result p1

    .line 752
    const/16 v7, 0x3a

    invoke-static {p0, v7}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result v7

    .line 754
    const/16 v8, 0x5a

    invoke-static {p0, v8}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result v8

    if-le v6, v8, :cond_5

    .line 755
    const/16 v6, 0x22

    invoke-static {p0, v6}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result v6

    add-int/2addr v5, v6

    mul-int/2addr p3, v7

    add-int/2addr v5, p3

    goto :goto_3

    .line 757
    :cond_5
    div-int/2addr v6, v2

    add-int/2addr v5, v6

    .line 759
    :goto_3
    div-int/2addr p1, v2

    sub-int/2addr v5, p1

    .line 760
    const/16 p1, 0x58

    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result p1

    .line 761
    const/16 p3, 0xc8

    invoke-static {p0, p3}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result p3

    sub-int/2addr v4, p3

    invoke-static {p1, v4}, Ljava/lang/Math;->max(II)I

    move-result p3

    .line 762
    if-ge v5, p1, :cond_6

    .line 763
    move v5, p1

    goto :goto_4

    .line 764
    :cond_6
    if-le v5, p3, :cond_7

    .line 765
    move v5, p3

    .line 768
    :cond_7
    :goto_4
    const/16 p1, 0xe

    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->dp(Landroid/content/Context;I)I

    move-result p0

    .line 769
    if-eqz v3, :cond_8

    const p1, 0x800005

    goto :goto_5

    :cond_8
    const p1, 0x800003

    :goto_5
    or-int/lit8 p1, p1, 0x30

    .line 771
    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p3

    .line 773
    nop

    .line 774
    instance-of v2, p3, Landroid/widget/FrameLayout$LayoutParams;

    if-eqz v2, :cond_9

    .line 775
    check-cast p3, Landroid/widget/FrameLayout$LayoutParams;

    goto :goto_6

    .line 777
    :cond_9
    new-instance p3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v0, -0x2

    invoke-direct {p3, v0, v0, p1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 781
    move v0, v1

    .line 783
    :goto_6
    if-nez v0, :cond_a

    iget v0, p3, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    if-ne v0, p1, :cond_a

    iget v0, p3, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    if-ne v0, v5, :cond_a

    .line 786
    invoke-virtual {p3}, Landroid/widget/FrameLayout$LayoutParams;->getMarginStart()I

    move-result v0

    if-ne v0, p0, :cond_a

    .line 787
    invoke-virtual {p3}, Landroid/widget/FrameLayout$LayoutParams;->getMarginEnd()I

    move-result v0

    if-eq v0, p0, :cond_b

    .line 788
    :cond_a
    iput p1, p3, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 789
    iput v5, p3, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 790
    invoke-virtual {p3, p0}, Landroid/widget/FrameLayout$LayoutParams;->setMarginStart(I)V

    .line 791
    invoke-virtual {p3, p0}, Landroid/widget/FrameLayout$LayoutParams;->setMarginEnd(I)V

    .line 792
    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 794
    :cond_b
    return-void
.end method

.method private static updatePillStyles(Landroid/app/Activity;)V
    .locals 2

    .line 653
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAePillRef:Ljava/lang/ref/WeakReference;

    sget-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAeLocked:Z

    invoke-static {p0, v0, v1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->stylePill(Landroid/app/Activity;Ljava/lang/ref/WeakReference;Z)V

    .line 654
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfPillRef:Ljava/lang/ref/WeakReference;

    sget-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sAfLocked:Z

    invoke-static {p0, v0, v1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->stylePill(Landroid/app/Activity;Ljava/lang/ref/WeakReference;Z)V

    .line 655
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sWbPillRef:Ljava/lang/ref/WeakReference;

    sget-boolean v1, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sWbLocked:Z

    invoke-static {p0, v0, v1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->stylePill(Landroid/app/Activity;Ljava/lang/ref/WeakReference;Z)V

    .line 656
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 560
    if-nez p1, :cond_0

    .line 561
    return-void

    .line 564
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    .line 565
    const v1, 0x7f0a0791

    if-ne v0, v1, :cond_1

    .line 566
    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->toggleAe()V

    goto :goto_0

    .line 567
    :cond_1
    const v1, 0x7f0a0792

    if-ne v0, v1, :cond_2

    .line 568
    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->toggleAf()V

    goto :goto_0

    .line 569
    :cond_2
    const v1, 0x7f0a0793

    if-ne v0, v1, :cond_3

    .line 570
    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->toggleWb()V

    .line 574
    :goto_0
    const/4 v0, 0x3

    invoke-virtual {p1, v0}, Landroid/view/View;->performHapticFeedback(I)Z

    .line 575
    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->scheduleUiRefresh()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 578
    goto :goto_1

    .line 572
    :cond_3
    return-void

    .line 576
    :catchall_0
    move-exception p1

    .line 577
    const-string v0, "Tomte3A"

    const-string v1, "onClick failed"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 579
    :goto_1
    return-void
.end method

.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 0

    .line 585
    if-ne p2, p6, :cond_0

    if-ne p3, p7, :cond_0

    if-ne p4, p8, :cond_0

    if-eq p5, p9, :cond_1

    .line 586
    :cond_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->scheduleUiRefresh()V

    .line 588
    :cond_1
    return-void
.end method

.method public run()V
    .locals 5

    .line 527
    :try_start_0
    sget-object v0, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sActivityRef:Ljava/lang/ref/WeakReference;

    .line 528
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 529
    :goto_0
    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_7

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_2

    .line 532
    :cond_1
    const v1, 0x1020002

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    .line 533
    if-nez v1, :cond_2

    .line 534
    return-void

    .line 537
    :cond_2
    invoke-static {v0, v1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->findOrCreateContainer(Landroid/app/Activity;Landroid/view/ViewGroup;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 538
    invoke-static {v0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->findAssignedSlot(Landroid/content/Context;)I

    move-result v3

    .line 539
    invoke-static {}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->isPatchEnabled()Z

    move-result v4

    if-eqz v4, :cond_5

    if-ltz v3, :cond_5

    sget-boolean v4, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->sSliderExpanded:Z

    if-eqz v4, :cond_3

    goto :goto_1

    .line 546
    :cond_3
    invoke-static {v1}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->attachQacLayoutListener(Landroid/view/ViewGroup;)V

    .line 547
    invoke-static {v0, v1, v2, v3}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->updateContainerPosition(Landroid/app/Activity;Landroid/view/ViewGroup;Landroid/widget/LinearLayout;I)V

    .line 548
    invoke-static {v0}, Lcom/google/android/patch/cameralooks/Tomte3aLockHelper;->updatePillStyles(Landroid/app/Activity;)V

    .line 549
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_4

    .line 550
    const/4 v0, 0x0

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 551
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->bringToFront()V

    .line 555
    :cond_4
    goto :goto_3

    .line 540
    :cond_5
    :goto_1
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    const/16 v1, 0x8

    if-eq v0, v1, :cond_6

    .line 541
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 543
    :cond_6
    return-void

    .line 530
    :cond_7
    :goto_2
    return-void

    .line 553
    :catchall_0
    move-exception v0

    .line 554
    const-string v1, "Tomte3A"

    const-string v2, "UI refresh failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 556
    :goto_3
    return-void
.end method
