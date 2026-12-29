.class public final Lcom/oneplus/camera/MirrorHelper;
.super Ljava/lang/Object;
.source "MirrorHelper.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "MirrorHelper"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static apply(Lcom/oneplus/camera/CaptureHandle;I[Lcom/oneplus/camera/media/ImagePlane;)V
    .locals 5

    .prologue
    .line 15
    if-eqz p0, :cond_0

    :try_start_0
    invoke-virtual {p0}, Lcom/oneplus/camera/CaptureHandle;->isMirrored()Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x100

    if-ne p1, v0, :cond_0

    if-eqz p2, :cond_0

    array-length v0, p2

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    .line 27
    :cond_0
    :goto_0
    return-void

    .line 19
    :cond_1
    const/4 v0, 0x0

    aget-object v0, p2, v0

    .line 20
    invoke-virtual {v0}, Lcom/oneplus/camera/media/ImagePlane;->getData()[B

    move-result-object v1

    invoke-static {v1}, Lcom/oneplus/camera/MirrorHelper;->mirror([B)[B

    move-result-object v1

    .line 21
    if-eqz v1, :cond_0

    .line 22
    const/4 v2, 0x0

    new-instance v3, Lcom/oneplus/camera/media/ImagePlane;

    invoke-virtual {v0}, Lcom/oneplus/camera/media/ImagePlane;->getPixelStride()I

    move-result v4

    invoke-virtual {v0}, Lcom/oneplus/camera/media/ImagePlane;->getRowStride()I

    move-result v0

    invoke-direct {v3, v1, v4, v0}, Lcom/oneplus/camera/media/ImagePlane;-><init>([BII)V

    aput-object v3, p2, v2
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 24
    :catch_0
    move-exception v0

    .line 25
    const-string v1, "MirrorHelper"

    const-string v2, "Cannot mirror photo, keeping the original"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0
.end method

.method static findExif([B)[B
    .locals 5

    .prologue
    .line 73
    const/4 v0, 0x2

    .line 74
    :goto_0
    add-int/lit8 v1, v0, 0x4

    array-length v2, p0

    if-gt v1, v2, :cond_0

    aget-byte v1, p0, v0

    and-int/lit16 v1, v1, 0xff

    const/16 v2, 0xff

    if-ne v1, v2, :cond_0

    .line 75
    add-int/lit8 v1, v0, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    .line 76
    const/16 v2, 0xda

    if-ne v1, v2, :cond_1

    .line 91
    :cond_0
    const/4 v0, 0x0

    :goto_1
    return-object v0

    .line 79
    :cond_1
    add-int/lit8 v2, v0, 0x2

    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x8

    add-int/lit8 v3, v0, 0x3

    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    or-int/2addr v2, v3

    add-int/lit8 v2, v2, 0x2

    .line 80
    add-int v3, v0, v2

    array-length v4, p0

    if-gt v3, v4, :cond_0

    .line 83
    const/16 v3, 0xe1

    if-ne v1, v3, :cond_2

    const/16 v1, 0x12

    if-le v2, v1, :cond_2

    add-int/lit8 v1, v0, 0x4

    aget-byte v1, p0, v1

    const/16 v3, 0x45

    if-ne v1, v3, :cond_2

    add-int/lit8 v1, v0, 0x5

    aget-byte v1, p0, v1

    const/16 v3, 0x78

    if-ne v1, v3, :cond_2

    add-int/lit8 v1, v0, 0x6

    aget-byte v1, p0, v1

    const/16 v3, 0x69

    if-ne v1, v3, :cond_2

    add-int/lit8 v1, v0, 0x7

    aget-byte v1, p0, v1

    const/16 v3, 0x66

    if-ne v1, v3, :cond_2

    .line 85
    new-array v1, v2, [B

    .line 86
    const/4 v3, 0x0

    invoke-static {p0, v0, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object v0, v1

    .line 87
    goto :goto_1

    .line 89
    :cond_2
    add-int/2addr v0, v2

    .line 90
    goto :goto_0
.end method

.method static insertExif([B[B)[B
    .locals 6

    .prologue
    const/4 v5, 0x1

    const/4 v1, 0x2

    const/4 v4, 0x0

    .line 132
    .line 134
    array-length v0, p0

    const/4 v2, 0x6

    if-le v0, v2, :cond_0

    aget-byte v0, p0, v1

    and-int/lit16 v0, v0, 0xff

    const/16 v2, 0xff

    if-ne v0, v2, :cond_0

    const/4 v0, 0x3

    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    const/16 v2, 0xe0

    if-ne v0, v2, :cond_0

    .line 135
    const/4 v0, 0x4

    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    const/4 v2, 0x5

    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xff

    or-int/2addr v0, v2

    add-int/lit8 v0, v0, 0x4

    .line 137
    :goto_0
    array-length v2, p1

    add-int/lit8 v2, v2, 0x2

    array-length v3, p0

    add-int/2addr v2, v3

    sub-int/2addr v2, v0

    new-array v2, v2, [B

    .line 138
    aget-byte v3, p0, v4

    aput-byte v3, v2, v4

    .line 139
    aget-byte v3, p0, v5

    aput-byte v3, v2, v5

    .line 140
    array-length v3, p1

    invoke-static {p1, v4, v2, v1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 141
    array-length v1, p1

    add-int/lit8 v1, v1, 0x2

    array-length v3, p0

    sub-int/2addr v3, v0

    invoke-static {p0, v0, v2, v1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 142
    return-object v2

    :cond_0
    move v0, v1

    goto :goto_0
.end method

.method private static mirror([B)[B
    .locals 18

    .prologue
    .line 30
    invoke-static/range {p0 .. p0}, Lcom/oneplus/camera/MirrorHelper;->findExif([B)[B

    move-result-object v15

    .line 31
    if-nez v15, :cond_1

    const/4 v1, 0x1

    move v3, v1

    .line 32
    :goto_0
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 33
    const/4 v2, 0x1

    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inMutable:Z

    .line 34
    const/4 v2, 0x0

    move-object/from16 v0, p0

    array-length v4, v0

    move-object/from16 v0, p0

    invoke-static {v0, v2, v4, v1}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 35
    if-nez v1, :cond_2

    .line 36
    const/4 v1, 0x0

    .line 68
    :cond_0
    :goto_1
    return-object v1

    .line 31
    :cond_1
    invoke-static {v15}, Lcom/oneplus/camera/MirrorHelper;->orientation([B)I

    move-result v1

    move v3, v1

    goto :goto_0

    .line 38
    :cond_2
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    .line 39
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v16

    .line 40
    new-array v2, v4, [I

    .line 41
    const/4 v5, 0x5

    if-lt v3, v5, :cond_3

    const/16 v5, 0x8

    if-gt v3, v5, :cond_3

    .line 43
    new-array v0, v4, [I

    move-object/from16 v17, v0

    .line 44
    const/4 v6, 0x0

    :goto_2
    div-int/lit8 v3, v16, 0x2

    if-ge v6, v3, :cond_5

    .line 45
    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v8, 0x1

    move v7, v4

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 46
    const/4 v9, 0x0

    const/4 v11, 0x0

    add-int/lit8 v3, v16, -0x1

    sub-int v12, v3, v6

    const/4 v14, 0x1

    move-object v7, v1

    move-object/from16 v8, v17

    move v10, v4

    move v13, v4

    invoke-virtual/range {v7 .. v14}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 47
    const/4 v9, 0x0

    const/4 v11, 0x0

    const/4 v14, 0x1

    move-object v7, v1

    move-object/from16 v8, v17

    move v10, v4

    move v12, v6

    move v13, v4

    invoke-virtual/range {v7 .. v14}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 48
    const/4 v9, 0x0

    const/4 v11, 0x0

    add-int/lit8 v3, v16, -0x1

    sub-int v12, v3, v6

    const/4 v14, 0x1

    move-object v7, v1

    move-object v8, v2

    move v10, v4

    move v13, v4

    invoke-virtual/range {v7 .. v14}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 44
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 51
    :cond_3
    const/4 v6, 0x0

    :goto_3
    move/from16 v0, v16

    if-ge v6, v0, :cond_5

    .line 52
    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v8, 0x1

    move v7, v4

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 53
    const/4 v5, 0x0

    add-int/lit8 v3, v4, -0x1

    :goto_4
    if-ge v5, v3, :cond_4

    .line 54
    aget v7, v2, v5

    .line 55
    aget v8, v2, v3

    aput v8, v2, v5

    .line 56
    aput v7, v2, v3

    .line 53
    add-int/lit8 v5, v5, 0x1

    add-int/lit8 v3, v3, -0x1

    goto :goto_4

    .line 58
    :cond_4
    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v8, 0x1

    move v7, v4

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 51
    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    .line 61
    :cond_5
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    move-object/from16 v0, p0

    array-length v3, v0

    invoke-direct {v2, v3}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 62
    sget-object v3, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v4, 0x64

    invoke-virtual {v1, v3, v4, v2}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    move-result v3

    .line 63
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 64
    if-nez v3, :cond_6

    .line 65
    const/4 v1, 0x0

    goto/16 :goto_1

    .line 67
    :cond_6
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    .line 68
    if-eqz v15, :cond_0

    invoke-static {v1, v15}, Lcom/oneplus/camera/MirrorHelper;->insertExif([B[B)[B

    move-result-object v1

    goto/16 :goto_1
.end method

.method static orientation([B)I
    .locals 10

    .prologue
    const/4 v1, 0x1

    const/4 v9, 0x2

    const/4 v2, 0x0

    .line 104
    .line 105
    const/16 v3, 0xa

    .line 106
    aget-byte v0, p0, v3

    const/16 v4, 0x49

    if-ne v0, v4, :cond_1

    move v0, v1

    .line 107
    :goto_0
    const/16 v4, 0xe

    const/4 v5, 0x4

    invoke-static {p0, v4, v5, v0}, Lcom/oneplus/camera/MirrorHelper;->read([BIIZ)I

    move-result v4

    add-int/2addr v4, v3

    .line 108
    if-lt v4, v3, :cond_0

    add-int/lit8 v3, v4, 0x2

    array-length v5, p0

    if-le v3, v5, :cond_2

    .line 128
    :cond_0
    :goto_1
    return v1

    :cond_1
    move v0, v2

    .line 106
    goto :goto_0

    .line 111
    :cond_2
    invoke-static {p0, v4, v9, v0}, Lcom/oneplus/camera/MirrorHelper;->read([BIIZ)I

    move-result v5

    move v3, v2

    .line 112
    :goto_2
    if-ge v3, v5, :cond_4

    .line 113
    add-int/lit8 v6, v4, 0x2

    mul-int/lit8 v7, v3, 0xc

    add-int/2addr v6, v7

    .line 114
    add-int/lit8 v7, v6, 0xc

    array-length v8, p0

    if-gt v7, v8, :cond_0

    .line 117
    invoke-static {p0, v6, v9, v0}, Lcom/oneplus/camera/MirrorHelper;->read([BIIZ)I

    move-result v7

    const/16 v8, 0x112

    if-ne v7, v8, :cond_3

    .line 118
    add-int/lit8 v1, v6, 0x8

    invoke-static {p0, v1, v9, v0}, Lcom/oneplus/camera/MirrorHelper;->read([BIIZ)I

    move-result v1

    .line 112
    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 121
    :cond_4
    add-int/lit8 v0, v4, 0x2

    mul-int/lit8 v3, v5, 0xc

    add-int/2addr v0, v3

    .line 122
    add-int/lit8 v3, v0, 0x4

    array-length v4, p0

    if-gt v3, v4, :cond_0

    .line 123
    aput-byte v2, p0, v0

    .line 124
    add-int/lit8 v3, v0, 0x1

    aput-byte v2, p0, v3

    .line 125
    add-int/lit8 v3, v0, 0x2

    aput-byte v2, p0, v3

    .line 126
    add-int/lit8 v0, v0, 0x3

    aput-byte v2, p0, v0

    goto :goto_1
.end method

.method private static read([BIIZ)I
    .locals 3

    .prologue
    const/4 v0, 0x0

    .line 95
    move v1, v0

    move v2, v0

    .line 96
    :goto_0
    if-ge v1, p2, :cond_1

    .line 97
    shl-int/lit8 v2, v2, 0x8

    if-eqz p3, :cond_0

    add-int/lit8 v0, p2, -0x1

    sub-int/2addr v0, v1

    :goto_1
    add-int/2addr v0, p1

    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    or-int/2addr v0, v2

    .line 96
    add-int/lit8 v1, v1, 0x1

    move v2, v0

    goto :goto_0

    :cond_0
    move v0, v1

    .line 97
    goto :goto_1

    .line 99
    :cond_1
    return v2
.end method
