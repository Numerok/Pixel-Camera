.class public final Lcom/google/android/patch/cameralooks/TomteDngHelper;
.super Ljava/lang/Object;
.source "TomteDngHelper.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "TomteDNG"

.field private static final MAX_SUPPORTED_SIZE:I = 0x40000000

.field private static final PATCH_KEY:Ljava/lang/String; = "remove_raw_preview"

.field private static final PHOTOMETRIC_CFA:I = 0x8023

.field private static final PHOTOMETRIC_LINEAR_RAW:I = 0x884c

.field private static final TAG_NEW_SUBFILE_TYPE:I = 0xfe

.field private static final TAG_PHOTOMETRIC:I = 0x106

.field private static final TAG_STRIP_BYTE_COUNTS:I = 0x117

.field private static final TAG_STRIP_OFFSETS:I = 0x111

.field private static final TAG_SUB_IFDS:I = 0x14a

.field private static final TAG_TILE_BYTE_COUNTS:I = 0x145

.field private static final TAG_TILE_OFFSETS:I = 0x144

.field private static final TIFF_MAGIC:I = 0x2a


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    return-void
.end method

.method private static findScalarTag([BIIIZ)J
    .locals 6

    .line 353
    const/4 v0, 0x0

    :goto_0
    const-wide/16 v1, -0x1

    if-ge v0, p2, :cond_5

    .line 354
    add-int/lit8 v3, p1, 0x2

    mul-int/lit8 v4, v0, 0xc

    add-int/2addr v3, v4

    .line 355
    invoke-static {p0, v3, p4}, Lcom/google/android/patch/cameralooks/TomteDngHelper;->readU16([BIZ)I

    move-result v4

    if-eq v4, p3, :cond_0

    .line 356
    nop

    .line 353
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 358
    :cond_0
    add-int/lit8 p1, v3, 0x2

    invoke-static {p0, p1, p4}, Lcom/google/android/patch/cameralooks/TomteDngHelper;->readU16([BIZ)I

    move-result p1

    .line 359
    add-int/lit8 p2, v3, 0x4

    invoke-static {p0, p2, p4}, Lcom/google/android/patch/cameralooks/TomteDngHelper;->readU32([BIZ)J

    move-result-wide p2

    .line 360
    const-wide/16 v4, 0x1

    cmp-long p2, p2, v4

    if-eqz p2, :cond_1

    .line 361
    return-wide v1

    .line 363
    :cond_1
    const/4 p2, 0x3

    if-ne p1, p2, :cond_2

    .line 364
    add-int/lit8 v3, v3, 0x8

    invoke-static {p0, v3, p4}, Lcom/google/android/patch/cameralooks/TomteDngHelper;->readU16([BIZ)I

    move-result p0

    int-to-long p0, p0

    return-wide p0

    .line 366
    :cond_2
    const/4 p2, 0x4

    if-eq p1, p2, :cond_4

    const/16 p2, 0xd

    if-ne p1, p2, :cond_3

    goto :goto_1

    .line 369
    :cond_3
    return-wide v1

    .line 367
    :cond_4
    :goto_1
    add-int/lit8 v3, v3, 0x8

    invoke-static {p0, v3, p4}, Lcom/google/android/patch/cameralooks/TomteDngHelper;->readU32([BIZ)J

    move-result-wide p0

    return-wide p0

    .line 371
    :cond_5
    return-wide v1
.end method

.method private static findU32ArrayTag([BIIIZ)[J
    .locals 11

    .line 375
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/4 v2, 0x0

    if-ge v1, p2, :cond_b

    .line 376
    const/4 v3, 0x2

    add-int/lit8 v4, p1, 0x2

    mul-int/lit8 v5, v1, 0xc

    add-int/2addr v4, v5

    .line 377
    invoke-static {p0, v4, p4}, Lcom/google/android/patch/cameralooks/TomteDngHelper;->readU16([BIZ)I

    move-result v5

    if-eq v5, p3, :cond_0

    .line 378
    nop

    .line 375
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 380
    :cond_0
    add-int/lit8 p1, v4, 0x2

    invoke-static {p0, p1, p4}, Lcom/google/android/patch/cameralooks/TomteDngHelper;->readU16([BIZ)I

    move-result p1

    .line 382
    const/4 p2, 0x3

    if-ne p1, p2, :cond_1

    .line 383
    move p2, v3

    goto :goto_2

    .line 384
    :cond_1
    const/4 p2, 0x4

    if-eq p1, p2, :cond_3

    const/16 p3, 0xd

    if-ne p1, p3, :cond_2

    goto :goto_1

    .line 387
    :cond_2
    return-object v2

    .line 385
    :cond_3
    :goto_1
    nop

    .line 389
    :goto_2
    add-int/lit8 p1, v4, 0x4

    invoke-static {p0, p1, p4}, Lcom/google/android/patch/cameralooks/TomteDngHelper;->readU32([BIZ)J

    move-result-wide v5

    .line 390
    const-wide/16 v7, 0x0

    cmp-long p1, v5, v7

    if-lez p1, :cond_a

    const-wide/32 v7, 0x10000

    cmp-long p1, v5, v7

    if-lez p1, :cond_4

    goto :goto_7

    .line 393
    :cond_4
    long-to-int p1, v5

    .line 394
    int-to-long v7, p2

    mul-long/2addr v5, v7

    .line 396
    const-wide/16 v7, 0x4

    cmp-long p3, v5, v7

    if-gtz p3, :cond_5

    .line 397
    add-int/lit8 v4, v4, 0x8

    goto :goto_3

    .line 399
    :cond_5
    add-int/lit8 v4, v4, 0x8

    invoke-static {p0, v4, p4}, Lcom/google/android/patch/cameralooks/TomteDngHelper;->readU32([BIZ)J

    move-result-wide v7

    .line 400
    const-wide/16 v9, 0x8

    cmp-long p3, v7, v9

    if-ltz p3, :cond_9

    add-long/2addr v5, v7

    array-length p3, p0

    int-to-long v9, p3

    cmp-long p3, v5, v9

    if-lez p3, :cond_6

    goto :goto_6

    .line 403
    :cond_6
    long-to-int v4, v7

    .line 405
    :goto_3
    new-array p3, p1, [J

    .line 406
    nop

    :goto_4
    if-ge v0, p1, :cond_8

    .line 407
    mul-int v1, v0, p2

    add-int/2addr v1, v4

    .line 408
    if-ne p2, v3, :cond_7

    invoke-static {p0, v1, p4}, Lcom/google/android/patch/cameralooks/TomteDngHelper;->readU16([BIZ)I

    move-result v1

    int-to-long v1, v1

    goto :goto_5

    :cond_7
    invoke-static {p0, v1, p4}, Lcom/google/android/patch/cameralooks/TomteDngHelper;->readU32([BIZ)J

    move-result-wide v1

    :goto_5
    aput-wide v1, p3, v0

    .line 406
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 410
    :cond_8
    return-object p3

    .line 401
    :cond_9
    :goto_6
    return-object v2

    .line 391
    :cond_a
    :goto_7
    return-object v2

    .line 412
    :cond_b
    return-object v2
.end method

.method private static hasTag([BIIIZ)Z
    .locals 4

    .line 344
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v1, p2, :cond_1

    .line 345
    add-int/lit8 v2, p1, 0x2

    mul-int/lit8 v3, v1, 0xc

    add-int/2addr v2, v3

    invoke-static {p0, v2, p4}, Lcom/google/android/patch/cameralooks/TomteDngHelper;->readU16([BIZ)I

    move-result v2

    if-ne v2, p3, :cond_0

    .line 346
    const/4 p0, 0x1

    return p0

    .line 344
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 349
    :cond_1
    return v0
.end method

.method private static isPreviewLayoutTag(I)Z
    .locals 0

    .line 304
    sparse-switch p0, :sswitch_data_0

    .line 327
    const/4 p0, 0x0

    return p0

    .line 325
    :sswitch_0
    const/4 p0, 0x1

    return p0

    nop

    :sswitch_data_0
    .sparse-switch
        0xfe -> :sswitch_0
        0x100 -> :sswitch_0
        0x101 -> :sswitch_0
        0x102 -> :sswitch_0
        0x103 -> :sswitch_0
        0x106 -> :sswitch_0
        0x111 -> :sswitch_0
        0x115 -> :sswitch_0
        0x116 -> :sswitch_0
        0x117 -> :sswitch_0
        0x11c -> :sswitch_0
        0x142 -> :sswitch_0
        0x143 -> :sswitch_0
        0x144 -> :sswitch_0
        0x145 -> :sswitch_0
        0x14a -> :sswitch_0
        0x201 -> :sswitch_0
        0x202 -> :sswitch_0
        0x212 -> :sswitch_0
        0x213 -> :sswitch_0
    .end sparse-switch
.end method

.method private static isValidIfd([BJZ)Z
    .locals 6

    .line 332
    const-wide/16 v0, 0x8

    cmp-long v0, p1, v0

    const/4 v1, 0x0

    if-ltz v0, :cond_4

    const-wide/16 v2, 0x6

    add-long/2addr v2, p1

    array-length v0, p0

    int-to-long v4, v0

    cmp-long v0, v2, v4

    if-lez v0, :cond_0

    goto :goto_1

    .line 335
    :cond_0
    long-to-int p1, p1

    .line 336
    invoke-static {p0, p1, p3}, Lcom/google/android/patch/cameralooks/TomteDngHelper;->readU16([BIZ)I

    move-result p2

    .line 337
    if-lez p2, :cond_3

    const/16 p3, 0x800

    if-le p2, p3, :cond_1

    goto :goto_0

    .line 340
    :cond_1
    int-to-long v2, p1

    const-wide/16 v4, 0x2

    add-long/2addr v2, v4

    int-to-long p1, p2

    const-wide/16 v4, 0xc

    mul-long/2addr p1, v4

    add-long/2addr v2, p1

    const-wide/16 p1, 0x4

    add-long/2addr v2, p1

    array-length p0, p0

    int-to-long p0, p0

    cmp-long p0, v2, p0

    if-gtz p0, :cond_2

    const/4 v1, 0x1

    :cond_2
    return v1

    .line 338
    :cond_3
    :goto_0
    return v1

    .line 333
    :cond_4
    :goto_1
    return v1
.end method

.method private static overlapsOutOfLineValues([BJJ[IIZ)Z
    .locals 17

    .line 280
    move-object/from16 v0, p0

    move/from16 v1, p7

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    move/from16 v4, p6

    if-ge v3, v4, :cond_2

    .line 281
    aget v5, p5, v3

    .line 282
    add-int/lit8 v6, v5, 0x2

    invoke-static {v0, v6, v1}, Lcom/google/android/patch/cameralooks/TomteDngHelper;->readU16([BIZ)I

    move-result v6

    .line 283
    add-int/lit8 v7, v5, 0x4

    invoke-static {v0, v7, v1}, Lcom/google/android/patch/cameralooks/TomteDngHelper;->readU32([BIZ)J

    move-result-wide v7

    .line 284
    invoke-static {v6}, Lcom/google/android/patch/cameralooks/TomteDngHelper;->typeSize(I)I

    move-result v6

    .line 285
    if-lez v6, :cond_1

    const-wide/16 v9, 0x0

    cmp-long v9, v7, v9

    if-gtz v9, :cond_0

    .line 286
    goto :goto_1

    .line 288
    :cond_0
    int-to-long v9, v6

    mul-long/2addr v7, v9

    .line 289
    const-wide/16 v9, 0x4

    cmp-long v6, v7, v9

    if-lez v6, :cond_1

    .line 290
    add-int/lit8 v5, v5, 0x8

    invoke-static {v0, v5, v1}, Lcom/google/android/patch/cameralooks/TomteDngHelper;->readU32([BIZ)J

    move-result-wide v13

    .line 291
    add-long v15, v13, v7

    move-wide/from16 v9, p1

    move-wide/from16 v11, p3

    invoke-static/range {v9 .. v16}, Lcom/google/android/patch/cameralooks/TomteDngHelper;->rangesOverlap(JJJJ)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 292
    const/4 v0, 0x1

    return v0

    .line 280
    :cond_1
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 296
    :cond_2
    return v2
.end method

.method private static overlapsPairs(JJ[J[J)Z
    .locals 13

    .line 262
    move-object/from16 v0, p4

    move-object/from16 v1, p5

    const/4 v2, 0x0

    if-eqz v0, :cond_4

    if-eqz v1, :cond_4

    array-length v3, v0

    array-length v4, v1

    if-eq v3, v4, :cond_0

    goto :goto_2

    .line 265
    :cond_0
    move v3, v2

    :goto_0
    array-length v4, v0

    if-ge v3, v4, :cond_3

    .line 266
    aget-wide v9, v0, v3

    .line 267
    aget-wide v4, v1, v3

    .line 268
    const-wide/16 v6, 0x0

    cmp-long v6, v4, v6

    if-gtz v6, :cond_1

    .line 269
    goto :goto_1

    .line 271
    :cond_1
    add-long v11, v9, v4

    move-wide v5, p0

    move-wide v7, p2

    invoke-static/range {v5 .. v12}, Lcom/google/android/patch/cameralooks/TomteDngHelper;->rangesOverlap(JJJJ)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 272
    const/4 p0, 0x1

    return p0

    .line 265
    :cond_2
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 275
    :cond_3
    return v2

    .line 263
    :cond_4
    :goto_2
    return v2
.end method

.method private static rangesOverlap(JJJJ)Z
    .locals 0

    .line 300
    cmp-long p0, p0, p6

    if-gez p0, :cond_0

    cmp-long p0, p4, p2

    if-gez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static readU16([BIZ)I
    .locals 0

    .line 440
    if-eqz p2, :cond_0

    .line 441
    aget-byte p2, p0, p1

    and-int/lit16 p2, p2, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, p2

    return p0

    .line 443
    :cond_0
    aget-byte p2, p0, p1

    and-int/lit16 p2, p2, 0xff

    shl-int/lit8 p2, p2, 0x8

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    or-int/2addr p0, p2

    return p0
.end method

.method private static readU32([BIZ)J
    .locals 9

    .line 447
    const/16 v0, 0x8

    const/16 v1, 0x10

    const/16 v2, 0x18

    const-wide/16 v3, 0xff

    if-eqz p2, :cond_0

    .line 448
    aget-byte p2, p0, p1

    int-to-long v5, p2

    and-long/2addr v5, v3

    add-int/lit8 p2, p1, 0x1

    aget-byte p2, p0, p2

    int-to-long v7, p2

    and-long/2addr v7, v3

    shl-long/2addr v7, v0

    or-long/2addr v5, v7

    add-int/lit8 p2, p1, 0x2

    aget-byte p2, p0, p2

    int-to-long v7, p2

    and-long/2addr v7, v3

    shl-long v0, v7, v1

    or-long/2addr v0, v5

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    int-to-long p0, p0

    and-long/2addr p0, v3

    shl-long/2addr p0, v2

    or-long/2addr p0, v0

    return-wide p0

    .line 453
    :cond_0
    aget-byte p2, p0, p1

    int-to-long v5, p2

    and-long/2addr v5, v3

    shl-long/2addr v5, v2

    add-int/lit8 p2, p1, 0x1

    aget-byte p2, p0, p2

    int-to-long v7, p2

    and-long/2addr v7, v3

    shl-long v1, v7, v1

    or-long/2addr v1, v5

    add-int/lit8 p2, p1, 0x2

    aget-byte p2, p0, p2

    int-to-long v5, p2

    and-long/2addr v5, v3

    shl-long/2addr v5, v0

    or-long v0, v1, v5

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    int-to-long p0, p0

    and-long/2addr p0, v3

    or-long/2addr p0, v0

    return-wide p0
.end method

.method public static stripEmbeddedPreview(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;
    .locals 21

    .line 38
    const-string v1, "TomteDNG"

    if-nez p0, :cond_0

    .line 39
    const/4 v0, 0x0

    return-object v0

    .line 42
    :cond_0
    :try_start_0
    const-string v0, "remove_raw_preview"

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isPatchEnabled(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 43
    return-object p0

    .line 45
    :cond_1
    invoke-virtual/range {p0 .. p0}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 46
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v2

    .line 47
    const/16 v3, 0x10

    if-lt v2, v3, :cond_19

    const/high16 v3, 0x40000000    # 2.0f

    if-le v2, v3, :cond_2

    goto/16 :goto_c

    .line 50
    :cond_2
    new-array v4, v2, [B

    .line 51
    invoke-virtual {v0, v4}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 54
    const/4 v0, 0x0

    aget-byte v5, v4, v0

    const/16 v6, 0x49

    const/4 v7, 0x1

    if-ne v5, v6, :cond_3

    aget-byte v5, v4, v7

    if-ne v5, v6, :cond_3

    .line 55
    move v12, v7

    goto :goto_0

    .line 56
    :cond_3
    aget-byte v5, v4, v0

    const/16 v6, 0x4d

    if-ne v5, v6, :cond_18

    aget-byte v5, v4, v7

    if-ne v5, v6, :cond_18

    .line 57
    move v12, v0

    .line 62
    :goto_0
    const/4 v5, 0x2

    invoke-static {v4, v5, v12}, Lcom/google/android/patch/cameralooks/TomteDngHelper;->readU16([BIZ)I

    move-result v5

    const/16 v6, 0x2a

    if-eq v5, v6, :cond_4

    .line 63
    return-object p0

    .line 66
    :cond_4
    const/4 v5, 0x4

    invoke-static {v4, v5, v12}, Lcom/google/android/patch/cameralooks/TomteDngHelper;->readU32([BIZ)J

    move-result-wide v8

    .line 67
    invoke-static {v4, v8, v9, v12}, Lcom/google/android/patch/cameralooks/TomteDngHelper;->isValidIfd([BJZ)Z

    move-result v6

    if-nez v6, :cond_5

    .line 68
    return-object p0

    .line 70
    :cond_5
    long-to-int v6, v8

    .line 71
    move v8, v7

    invoke-static {v4, v6, v12}, Lcom/google/android/patch/cameralooks/TomteDngHelper;->readU16([BIZ)I

    move-result v7

    .line 74
    const/16 v9, 0xfe

    invoke-static {v4, v6, v7, v9, v12}, Lcom/google/android/patch/cameralooks/TomteDngHelper;->findScalarTag([BIIIZ)J

    move-result-wide v10

    .line 75
    const-wide/16 v13, 0x1

    cmp-long v10, v10, v13

    if-eqz v10, :cond_6

    .line 76
    return-object p0

    .line 80
    :cond_6
    const/16 v10, 0x14a

    invoke-static {v4, v6, v7, v10, v12}, Lcom/google/android/patch/cameralooks/TomteDngHelper;->findU32ArrayTag([BIIIZ)[J

    move-result-object v10

    .line 81
    if-eqz v10, :cond_17

    array-length v11, v10

    if-nez v11, :cond_7

    goto/16 :goto_b

    .line 84
    :cond_7
    nop

    .line 85
    nop

    .line 86
    move v11, v0

    :goto_1
    array-length v13, v10

    const-wide/16 v14, 0x0

    if-ge v11, v13, :cond_b

    .line 87
    move v13, v5

    move/from16 v16, v6

    aget-wide v5, v10, v11

    .line 88
    invoke-static {v4, v5, v6, v12}, Lcom/google/android/patch/cameralooks/TomteDngHelper;->isValidIfd([BJZ)Z

    move-result v17

    if-nez v17, :cond_8

    .line 89
    goto :goto_2

    .line 91
    :cond_8
    long-to-int v5, v5

    .line 92
    invoke-static {v4, v5, v12}, Lcom/google/android/patch/cameralooks/TomteDngHelper;->readU16([BIZ)I

    move-result v6

    .line 93
    invoke-static {v4, v5, v6, v9, v12}, Lcom/google/android/patch/cameralooks/TomteDngHelper;->findScalarTag([BIIIZ)J

    move-result-wide v17

    .line 94
    const/16 v8, 0x106

    invoke-static {v4, v5, v6, v8, v12}, Lcom/google/android/patch/cameralooks/TomteDngHelper;->findScalarTag([BIIIZ)J

    move-result-wide v19

    .line 95
    cmp-long v8, v17, v14

    if-nez v8, :cond_a

    const-wide/32 v17, 0x8023

    cmp-long v8, v19, v17

    if-eqz v8, :cond_9

    const-wide/32 v17, 0x884c

    cmp-long v8, v19, v17

    if-nez v8, :cond_a

    .line 96
    :cond_9
    nop

    .line 97
    nop

    .line 98
    move v9, v6

    move v8, v5

    goto :goto_3

    .line 86
    :cond_a
    :goto_2
    add-int/lit8 v11, v11, 0x1

    move v5, v13

    move/from16 v6, v16

    const/4 v8, 0x1

    goto :goto_1

    :cond_b
    move v13, v5

    move/from16 v16, v6

    const/4 v5, -0x1

    move v9, v0

    move v8, v5

    .line 101
    :goto_3
    if-gez v8, :cond_c

    .line 102
    return-object p0

    .line 106
    :cond_c
    add-int v5, v7, v9

    new-array v6, v5, [I

    .line 107
    new-array v10, v5, [I

    .line 108
    nop

    .line 110
    move v5, v0

    move v11, v5

    :goto_4
    if-ge v5, v7, :cond_f

    .line 111
    add-int/lit8 v17, v16, 0x2

    mul-int/lit8 v18, v5, 0xc

    move/from16 v19, v13

    add-int v13, v17, v18

    .line 112
    invoke-static {v4, v13, v12}, Lcom/google/android/patch/cameralooks/TomteDngHelper;->readU16([BIZ)I

    move-result v14

    .line 113
    invoke-static {v14}, Lcom/google/android/patch/cameralooks/TomteDngHelper;->isPreviewLayoutTag(I)Z

    move-result v15

    if-eqz v15, :cond_d

    .line 114
    goto :goto_5

    .line 116
    :cond_d
    invoke-static {v4, v8, v9, v14, v12}, Lcom/google/android/patch/cameralooks/TomteDngHelper;->hasTag([BIIIZ)Z

    move-result v15

    if-eqz v15, :cond_e

    .line 117
    goto :goto_5

    .line 119
    :cond_e
    aput v14, v6, v11

    .line 120
    aput v13, v10, v11

    .line 121
    add-int/lit8 v11, v11, 0x1

    .line 110
    :goto_5
    add-int/lit8 v5, v5, 0x1

    move/from16 v13, v19

    const-wide/16 v14, 0x0

    goto :goto_4

    .line 124
    :cond_f
    move/from16 v19, v13

    move v5, v0

    :goto_6
    if-ge v5, v9, :cond_10

    .line 125
    add-int/lit8 v13, v8, 0x2

    mul-int/lit8 v14, v5, 0xc

    add-int/2addr v13, v14

    .line 126
    invoke-static {v4, v13, v12}, Lcom/google/android/patch/cameralooks/TomteDngHelper;->readU16([BIZ)I

    move-result v14

    .line 127
    aput v14, v6, v11

    .line 128
    aput v13, v10, v11

    .line 129
    add-int/lit8 v11, v11, 0x1

    .line 124
    add-int/lit8 v5, v5, 0x1

    goto :goto_6

    .line 132
    :cond_10
    if-gtz v11, :cond_11

    .line 133
    return-object p0

    .line 137
    :cond_11
    const/4 v5, 0x1

    :goto_7
    if-ge v5, v11, :cond_13

    .line 138
    aget v13, v6, v5

    .line 139
    aget v14, v10, v5

    .line 140
    add-int/lit8 v15, v5, -0x1

    .line 141
    :goto_8
    if-ltz v15, :cond_12

    aget v0, v6, v15

    if-le v0, v13, :cond_12

    .line 142
    add-int/lit8 v0, v15, 0x1

    aget v20, v6, v15

    aput v20, v6, v0

    .line 143
    aget v20, v10, v15

    aput v20, v10, v0

    .line 144
    add-int/lit8 v15, v15, -0x1

    const/4 v0, 0x0

    goto :goto_8

    .line 146
    :cond_12
    add-int/lit8 v15, v15, 0x1

    aput v13, v6, v15

    .line 147
    aput v14, v10, v15

    .line 137
    add-int/lit8 v5, v5, 0x1

    const/4 v0, 0x0

    goto :goto_7

    .line 151
    :cond_13
    add-int/lit8 v0, v2, 0x1

    and-int/lit8 v0, v0, -0x2

    .line 152
    mul-int/lit8 v5, v11, 0xc

    add-int/lit8 v6, v5, 0x2

    add-int/lit8 v6, v6, 0x4

    .line 153
    add-int/2addr v6, v0

    .line 154
    if-le v6, v2, :cond_16

    if-le v6, v3, :cond_14

    goto :goto_a

    .line 158
    :cond_14
    new-array v3, v6, [B

    .line 159
    const/4 v6, 0x0

    invoke-static {v4, v6, v3, v6, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 161
    invoke-static {v3, v0, v11, v12}, Lcom/google/android/patch/cameralooks/TomteDngHelper;->writeU16([BIIZ)V

    .line 162
    nop

    :goto_9
    if-ge v6, v11, :cond_15

    .line 163
    aget v2, v10, v6

    add-int/lit8 v13, v0, 0x2

    mul-int/lit8 v14, v6, 0xc

    add-int/2addr v13, v14

    const/16 v14, 0xc

    invoke-static {v4, v2, v3, v13, v14}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 162
    add-int/lit8 v6, v6, 0x1

    goto :goto_9

    .line 165
    :cond_15
    add-int/lit8 v2, v0, 0x2

    add-int/2addr v2, v5

    const-wide/16 v5, 0x0

    invoke-static {v3, v2, v5, v6, v12}, Lcom/google/android/patch/cameralooks/TomteDngHelper;->writeU32([BIJZ)V

    .line 168
    int-to-long v5, v0

    const-wide v13, 0xffffffffL

    and-long/2addr v5, v13

    move/from16 v13, v19

    invoke-static {v3, v13, v5, v6, v12}, Lcom/google/android/patch/cameralooks/TomteDngHelper;->writeU32([BIJZ)V

    .line 171
    move-object v5, v3

    move/from16 v6, v16

    invoke-static/range {v4 .. v12}, Lcom/google/android/patch/cameralooks/TomteDngHelper;->zeroPreviewRanges([B[BIIII[IIZ)I

    move-result v0

    .line 174
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Stripped DNG preview: zeroed="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "B mergedTags="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 175
    invoke-static {v5}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 155
    :cond_16
    :goto_a
    return-object p0

    .line 82
    :cond_17
    :goto_b
    return-object p0

    .line 59
    :cond_18
    return-object p0

    .line 48
    :cond_19
    :goto_c
    return-object p0

    .line 176
    :catchall_0
    move-exception v0

    .line 177
    const-string v2, "stripEmbeddedPreview failed, keeping original DNG"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 178
    return-object p0
.end method

.method private static typeSize(I)I
    .locals 0

    .line 416
    packed-switch p0, :pswitch_data_0

    .line 435
    const/4 p0, 0x0

    return p0

    .line 433
    :pswitch_0
    const/16 p0, 0x8

    return p0

    .line 429
    :pswitch_1
    const/4 p0, 0x4

    return p0

    .line 424
    :pswitch_2
    const/4 p0, 0x2

    return p0

    .line 421
    :pswitch_3
    const/4 p0, 0x1

    return p0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method private static writeU16([BIIZ)V
    .locals 0

    .line 460
    if-eqz p3, :cond_0

    .line 461
    and-int/lit16 p3, p2, 0xff

    int-to-byte p3, p3

    aput-byte p3, p0, p1

    .line 462
    add-int/lit8 p1, p1, 0x1

    ushr-int/lit8 p2, p2, 0x8

    and-int/lit16 p2, p2, 0xff

    int-to-byte p2, p2

    aput-byte p2, p0, p1

    goto :goto_0

    .line 464
    :cond_0
    ushr-int/lit8 p3, p2, 0x8

    and-int/lit16 p3, p3, 0xff

    int-to-byte p3, p3

    aput-byte p3, p0, p1

    .line 465
    add-int/lit8 p1, p1, 0x1

    and-int/lit16 p2, p2, 0xff

    int-to-byte p2, p2

    aput-byte p2, p0, p1

    .line 467
    :goto_0
    return-void
.end method

.method private static writeU32([BIJZ)V
    .locals 7

    .line 470
    const/16 v0, 0x8

    const/16 v1, 0x10

    const/16 v2, 0x18

    const-wide/16 v3, 0xff

    if-eqz p4, :cond_0

    .line 471
    and-long v5, p2, v3

    long-to-int p4, v5

    int-to-byte p4, p4

    aput-byte p4, p0, p1

    .line 472
    add-int/lit8 p4, p1, 0x1

    ushr-long v5, p2, v0

    and-long/2addr v5, v3

    long-to-int v0, v5

    int-to-byte v0, v0

    aput-byte v0, p0, p4

    .line 473
    add-int/lit8 p4, p1, 0x2

    ushr-long v0, p2, v1

    and-long/2addr v0, v3

    long-to-int v0, v0

    int-to-byte v0, v0

    aput-byte v0, p0, p4

    .line 474
    add-int/lit8 p1, p1, 0x3

    ushr-long/2addr p2, v2

    and-long/2addr p2, v3

    long-to-int p2, p2

    int-to-byte p2, p2

    aput-byte p2, p0, p1

    goto :goto_0

    .line 476
    :cond_0
    ushr-long v5, p2, v2

    and-long/2addr v5, v3

    long-to-int p4, v5

    int-to-byte p4, p4

    aput-byte p4, p0, p1

    .line 477
    add-int/lit8 p4, p1, 0x1

    ushr-long v1, p2, v1

    and-long/2addr v1, v3

    long-to-int v1, v1

    int-to-byte v1, v1

    aput-byte v1, p0, p4

    .line 478
    add-int/lit8 p4, p1, 0x2

    ushr-long v0, p2, v0

    and-long/2addr v0, v3

    long-to-int v0, v0

    int-to-byte v0, v0

    aput-byte v0, p0, p4

    .line 479
    add-int/lit8 p1, p1, 0x3

    and-long/2addr p2, v3

    long-to-int p2, p2

    int-to-byte p2, p2

    aput-byte p2, p0, p1

    .line 481
    :goto_0
    return-void
.end method

.method private static zeroPairsIfSafe([B[B[J[JIIII[IIZ)I
    .locals 40

    .line 215
    move-object/from16 v0, p0

    move-object/from16 v8, p2

    move-object/from16 v9, p3

    move/from16 v1, p6

    move/from16 v2, p7

    move/from16 v7, p10

    const/4 v10, 0x0

    if-eqz v8, :cond_c

    if-eqz v9, :cond_c

    array-length v3, v8

    array-length v4, v9

    if-eq v3, v4, :cond_0

    goto/16 :goto_3

    .line 218
    :cond_0
    const/16 v3, 0x111

    invoke-static {v0, v1, v2, v3, v7}, Lcom/google/android/patch/cameralooks/TomteDngHelper;->findU32ArrayTag([BIIIZ)[J

    move-result-object v15

    .line 219
    const/16 v3, 0x117

    invoke-static {v0, v1, v2, v3, v7}, Lcom/google/android/patch/cameralooks/TomteDngHelper;->findU32ArrayTag([BIIIZ)[J

    move-result-object v16

    .line 220
    const/16 v3, 0x144

    invoke-static {v0, v1, v2, v3, v7}, Lcom/google/android/patch/cameralooks/TomteDngHelper;->findU32ArrayTag([BIIIZ)[J

    move-result-object v21

    .line 221
    const/16 v3, 0x145

    invoke-static {v0, v1, v2, v3, v7}, Lcom/google/android/patch/cameralooks/TomteDngHelper;->findU32ArrayTag([BIIIZ)[J

    move-result-object v22

    .line 222
    move/from16 v3, p4

    int-to-long v3, v3

    const-wide/16 v5, 0x2

    add-long v11, v3, v5

    move/from16 v13, p5

    int-to-long v13, v13

    const-wide/16 v17, 0xc

    mul-long v13, v13, v17

    add-long/2addr v11, v13

    const-wide/16 v13, 0x4

    add-long v29, v11, v13

    .line 223
    int-to-long v11, v1

    add-long/2addr v5, v11

    int-to-long v1, v2

    mul-long v1, v1, v17

    add-long/2addr v5, v1

    add-long v37, v5, v13

    .line 225
    nop

    .line 226
    move v1, v10

    move/from16 v39, v1

    :goto_0
    array-length v2, v8

    if-ge v1, v2, :cond_b

    .line 227
    aget-wide v23, v8, v1

    .line 228
    aget-wide v5, v9, v1

    .line 229
    const-wide/16 v13, 0x8

    cmp-long v2, v23, v13

    if-ltz v2, :cond_a

    const-wide/16 v13, 0x0

    cmp-long v2, v5, v13

    if-gtz v2, :cond_1

    .line 230
    move-wide/from16 v27, v3

    move-wide/from16 v35, v11

    move v11, v1

    goto/16 :goto_2

    .line 232
    :cond_1
    add-long v25, v23, v5

    .line 233
    array-length v2, v0

    int-to-long v5, v2

    cmp-long v2, v25, v5

    if-gtz v2, :cond_9

    cmp-long v2, v25, v23

    if-gez v2, :cond_2

    .line 234
    move-wide/from16 v27, v3

    move-wide/from16 v35, v11

    move v11, v1

    goto/16 :goto_2

    .line 236
    :cond_2
    move-wide/from16 v27, v3

    invoke-static/range {v23 .. v30}, Lcom/google/android/patch/cameralooks/TomteDngHelper;->rangesOverlap(JJJJ)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 237
    move-wide/from16 v35, v11

    move v11, v1

    goto/16 :goto_2

    .line 239
    :cond_3
    move-wide/from16 v35, v11

    move-wide/from16 v31, v23

    move-wide/from16 v33, v25

    invoke-static/range {v31 .. v38}, Lcom/google/android/patch/cameralooks/TomteDngHelper;->rangesOverlap(JJJJ)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 240
    move v11, v1

    goto :goto_2

    .line 242
    :cond_4
    move-wide/from16 v11, v23

    move-wide/from16 v13, v25

    invoke-static/range {v11 .. v16}, Lcom/google/android/patch/cameralooks/TomteDngHelper;->overlapsPairs(JJ[J[J)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 243
    move v11, v1

    goto :goto_2

    .line 245
    :cond_5
    move-wide/from16 v17, v23

    move-wide/from16 v19, v25

    invoke-static/range {v17 .. v22}, Lcom/google/android/patch/cameralooks/TomteDngHelper;->overlapsPairs(JJ[J[J)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 246
    move v11, v1

    goto :goto_2

    .line 248
    :cond_6
    move-object/from16 v5, p8

    move/from16 v6, p9

    move v11, v1

    move-wide/from16 v1, v23

    move-wide/from16 v3, v25

    invoke-static/range {v0 .. v7}, Lcom/google/android/patch/cameralooks/TomteDngHelper;->overlapsOutOfLineValues([BJJ[IIZ)Z

    move-result v12

    move-wide v13, v3

    if-eqz v12, :cond_7

    .line 249
    goto :goto_2

    .line 251
    :cond_7
    long-to-int v0, v1

    .line 252
    long-to-int v1, v13

    .line 253
    move v2, v0

    :goto_1
    if-ge v2, v1, :cond_8

    .line 254
    aput-byte v10, p1, v2

    .line 253
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 256
    :cond_8
    sub-int/2addr v1, v0

    add-int v39, v39, v1

    goto :goto_2

    .line 233
    :cond_9
    move-wide/from16 v27, v3

    move-wide/from16 v35, v11

    move v11, v1

    goto :goto_2

    .line 229
    :cond_a
    move-wide/from16 v27, v3

    move-wide/from16 v35, v11

    move v11, v1

    .line 226
    :goto_2
    add-int/lit8 v1, v11, 0x1

    move-object/from16 v0, p0

    move/from16 v7, p10

    move-wide/from16 v3, v27

    move-wide/from16 v11, v35

    goto/16 :goto_0

    .line 258
    :cond_b
    return v39

    .line 216
    :cond_c
    :goto_3
    return v10
.end method

.method private static zeroPreviewRanges([B[BIIII[IIZ)I
    .locals 12

    .line 192
    move/from16 v10, p8

    .line 193
    const/16 v0, 0x111

    invoke-static {p0, p2, p3, v0, v10}, Lcom/google/android/patch/cameralooks/TomteDngHelper;->findU32ArrayTag([BIIIZ)[J

    move-result-object v2

    .line 194
    const/16 v0, 0x117

    invoke-static {p0, p2, p3, v0, v10}, Lcom/google/android/patch/cameralooks/TomteDngHelper;->findU32ArrayTag([BIIIZ)[J

    move-result-object v3

    .line 195
    move-object v0, p0

    move-object v1, p1

    move v4, p2

    move v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move-object/from16 v8, p6

    move/from16 v9, p7

    invoke-static/range {v0 .. v10}, Lcom/google/android/patch/cameralooks/TomteDngHelper;->zeroPairsIfSafe([B[B[J[JIIII[IIZ)I

    move-result v2

    add-int/lit8 v11, v2, 0x0

    .line 197
    const/16 v1, 0x144

    invoke-static {p0, p2, p3, v1, v10}, Lcom/google/android/patch/cameralooks/TomteDngHelper;->findU32ArrayTag([BIIIZ)[J

    move-result-object v2

    .line 198
    const/16 v1, 0x145

    invoke-static {p0, p2, p3, v1, v10}, Lcom/google/android/patch/cameralooks/TomteDngHelper;->findU32ArrayTag([BIIIZ)[J

    move-result-object v3

    .line 199
    move-object v1, p1

    invoke-static/range {v0 .. v10}, Lcom/google/android/patch/cameralooks/TomteDngHelper;->zeroPairsIfSafe([B[B[J[JIIII[IIZ)I

    move-result p0

    add-int/2addr v11, p0

    .line 200
    return v11
.end method
