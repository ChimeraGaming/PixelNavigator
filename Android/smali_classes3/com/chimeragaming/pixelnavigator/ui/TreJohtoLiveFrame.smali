.class public final Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame;
.super Ljava/lang/Object;
.source "TreJohtoLiveFrame.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;,
        Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream;,
        Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$DetailedCallback;,
        Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Callback;
    }
.end annotation


# static fields
.field public static final HEIGHT:I = 0xa0

.field private static final IO:J = 0x4000000L

.field private static final OAM:J = 0x7000000L

.field private static final PAGE:I = 0x4000

.field private static final PAL:J = 0x5000000L

.field private static final PIXELS:I = 0x9600

.field private static final SHAPES:[[[I

.field private static final VRAM:J = 0x6000000L

.field private static final VRAM_BYTES:I = 0x18000

.field public static final WIDTH:I = 0xf0


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 33
    const/16 v0, 0x8

    filled-new-array {v0, v0}, [I

    move-result-object v1

    const/16 v2, 0x10

    filled-new-array {v2, v2}, [I

    move-result-object v3

    const/16 v4, 0x20

    filled-new-array {v4, v4}, [I

    move-result-object v5

    const/16 v6, 0x40

    filled-new-array {v6, v6}, [I

    move-result-object v7

    filled-new-array {v1, v3, v5, v7}, [[I

    move-result-object v1

    filled-new-array {v2, v0}, [I

    move-result-object v3

    filled-new-array {v4, v0}, [I

    move-result-object v5

    filled-new-array {v4, v2}, [I

    move-result-object v7

    filled-new-array {v6, v4}, [I

    move-result-object v8

    filled-new-array {v3, v5, v7, v8}, [[I

    move-result-object v3

    filled-new-array {v0, v2}, [I

    move-result-object v5

    filled-new-array {v0, v4}, [I

    move-result-object v0

    filled-new-array {v2, v4}, [I

    move-result-object v2

    filled-new-array {v4, v6}, [I

    move-result-object v4

    filled-new-array {v5, v0, v2, v4}, [[I

    move-result-object v0

    filled-new-array {v1, v3, v0}, [[[I

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame;->SHAPES:[[[I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000([BI)I
    .locals 0

    .line 23
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame;->half([BI)I

    move-result p0

    return p0
.end method

.method private static background([B[IIII)[I
    .locals 16

    .line 161
    move-object/from16 v0, p0

    move/from16 v1, p2

    const v2, 0x9600

    new-array v2, v2, [I

    .line 162
    and-int/lit16 v3, v1, 0x80

    const/4 v4, 0x0

    if-eqz v3, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    move v3, v4

    .line 163
    :goto_0
    shr-int/lit8 v5, v1, 0x2

    and-int/lit8 v5, v5, 0x3

    mul-int/lit16 v5, v5, 0x4000

    .line 164
    shr-int/lit8 v6, v1, 0x8

    and-int/lit8 v6, v6, 0x1f

    mul-int/lit16 v6, v6, 0x800

    .line 165
    shr-int/lit8 v1, v1, 0xe

    and-int/lit8 v1, v1, 0x3

    .line 166
    and-int/lit8 v7, v1, 0x1

    const/16 v8, 0x200

    const/16 v9, 0x100

    if-eqz v7, :cond_1

    move v7, v8

    goto :goto_1

    :cond_1
    move v7, v9

    .line 167
    :goto_1
    and-int/lit8 v1, v1, 0x2

    if-eqz v1, :cond_2

    goto :goto_2

    :cond_2
    move v8, v9

    .line 168
    :goto_2
    move v1, v4

    :goto_3
    const/16 v10, 0xa0

    if-ge v1, v10, :cond_c

    .line 169
    add-int v10, v1, p4

    rem-int/2addr v10, v8

    .line 170
    move v11, v4

    :goto_4
    const/16 v12, 0xf0

    if-ge v11, v12, :cond_b

    .line 171
    add-int v12, v11, p3

    rem-int/2addr v12, v7

    .line 172
    div-int/lit16 v13, v12, 0x100

    div-int/lit16 v14, v10, 0x100

    div-int/lit16 v15, v7, 0x100

    mul-int/2addr v14, v15

    add-int/2addr v13, v14

    .line 173
    mul-int/lit16 v13, v13, 0x800

    add-int/2addr v13, v6

    div-int/lit8 v14, v10, 0x8

    rem-int/lit8 v14, v14, 0x20

    mul-int/lit8 v14, v14, 0x20

    div-int/lit8 v15, v12, 0x8

    rem-int/lit8 v15, v15, 0x20

    add-int/2addr v14, v15

    mul-int/lit8 v14, v14, 0x2

    add-int/2addr v13, v14

    .line 174
    add-int/lit8 v14, v13, 0x1

    array-length v15, v0

    if-lt v14, v15, :cond_3

    goto :goto_9

    .line 175
    :cond_3
    invoke-static {v0, v13}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame;->half([BI)I

    move-result v13

    .line 176
    and-int/lit16 v14, v13, 0x3ff

    .line 177
    and-int/lit16 v15, v13, 0x400

    rem-int/lit8 v12, v12, 0x8

    if-eqz v15, :cond_4

    rsub-int/lit8 v12, v12, 0x7

    .line 178
    :cond_4
    and-int/lit16 v15, v13, 0x800

    if-eqz v15, :cond_5

    rem-int/lit8 v15, v10, 0x8

    rsub-int/lit8 v15, v15, 0x7

    goto :goto_5

    :cond_5
    rem-int/lit8 v15, v10, 0x8

    .line 179
    :goto_5
    if-eqz v3, :cond_6

    mul-int/lit8 v14, v14, 0x40

    add-int/2addr v14, v5

    mul-int/lit8 v15, v15, 0x8

    add-int/2addr v14, v15

    add-int/2addr v14, v12

    goto :goto_6

    .line 180
    :cond_6
    mul-int/lit8 v14, v14, 0x20

    add-int/2addr v14, v5

    mul-int/lit8 v15, v15, 0x4

    add-int/2addr v14, v15

    div-int/lit8 v15, v12, 0x2

    add-int/2addr v14, v15

    .line 181
    :goto_6
    array-length v15, v0

    if-lt v14, v15, :cond_7

    goto :goto_9

    .line 182
    :cond_7
    aget-byte v14, v0, v14

    and-int/lit16 v14, v14, 0xff

    .line 183
    if-eqz v3, :cond_8

    goto :goto_7

    :cond_8
    and-int/lit8 v12, v12, 0x1

    mul-int/lit8 v12, v12, 0x4

    shr-int v12, v14, v12

    and-int/lit8 v14, v12, 0xf

    .line 184
    :goto_7
    if-eqz v14, :cond_a

    .line 185
    mul-int/lit16 v12, v1, 0xf0

    add-int/2addr v12, v11

    if-eqz v3, :cond_9

    goto :goto_8

    :cond_9
    shr-int/lit8 v13, v13, 0xc

    mul-int/lit8 v13, v13, 0x10

    add-int/2addr v14, v13

    :goto_8
    aget v13, p1, v14

    aput v13, v2, v12

    .line 170
    :cond_a
    :goto_9
    add-int/lit8 v11, v11, 0x1

    goto :goto_4

    .line 168
    :cond_b
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_3

    .line 188
    :cond_c
    return-object v2
.end method

.method public static capture(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;
    .locals 16

    .line 67
    move-object/from16 v0, p0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 68
    :cond_0
    new-instance v2, Ljava/util/ArrayList;

    const/16 v3, 0x9

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 69
    const-wide/32 v3, 0x4000000

    const/16 v5, 0x60

    invoke-static {v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame;->pair(JI)Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 70
    const-wide/32 v6, 0x5000000

    const/16 v8, 0x400

    invoke-static {v6, v7, v8}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame;->pair(JI)Ljava/lang/Object;

    move-result-object v9

    invoke-interface {v2, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 71
    const/4 v10, 0x0

    :goto_0
    const-wide/32 v11, 0x6000000

    const v13, 0x18000

    const/16 v14, 0x4000

    if-ge v10, v13, :cond_1

    .line 72
    int-to-long v6, v10

    add-long/2addr v6, v11

    invoke-static {v6, v7, v14}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame;->pair(JI)Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 71
    add-int/lit16 v10, v10, 0x4000

    const-wide/32 v6, 0x5000000

    goto :goto_0

    .line 73
    :cond_1
    const-wide/32 v6, 0x7000000

    invoke-static {v6, v7, v8}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame;->pair(JI)Ljava/lang/Object;

    move-result-object v10

    invoke-interface {v2, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 76
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v10

    const-string v15, "readBatch"

    const-class v9, Ljava/util/List;

    sget-object v14, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v9, v14}, [Ljava/lang/Class;

    move-result-object v9

    invoke-virtual {v10, v15, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v9

    .line 78
    const-wide/16 v14, 0xfa

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    filled-new-array {v2, v10}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v9, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0

    .line 79
    nop

    .line 82
    nop

    .line 83
    if-nez v0, :cond_2

    return-object v1

    .line 84
    :cond_2
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    invoke-static {v2, v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame;->exact([BI)[B

    move-result-object v2

    .line 85
    const-wide/32 v3, 0x5000000

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    invoke-static {v3, v8}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame;->exact([BI)[B

    move-result-object v3

    .line 86
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    invoke-static {v4, v8}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame;->exact([BI)[B

    move-result-object v4

    .line 87
    if-eqz v2, :cond_6

    if-eqz v3, :cond_6

    if-nez v4, :cond_3

    goto :goto_2

    .line 88
    :cond_3
    new-array v5, v13, [B

    .line 89
    const/4 v6, 0x0

    :goto_1
    if-ge v6, v13, :cond_5

    .line 90
    int-to-long v7, v6

    add-long/2addr v7, v11

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-interface {v0, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [B

    const/16 v8, 0x4000

    invoke-static {v7, v8}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame;->exact([BI)[B

    move-result-object v7

    .line 91
    if-nez v7, :cond_4

    return-object v1

    .line 92
    :cond_4
    const/4 v9, 0x0

    invoke-static {v7, v9, v5, v6, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 89
    add-int/lit16 v6, v6, 0x4000

    goto :goto_1

    .line 94
    :cond_5
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;

    invoke-direct {v0, v2, v3, v5, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;-><init>([B[B[B[B)V

    return-object v0

    .line 87
    :cond_6
    :goto_2
    return-object v1

    .line 80
    :catch_0
    move-exception v0

    .line 81
    return-object v1
.end method

.method private static exact([BI)[B
    .locals 1

    .line 107
    if-eqz p0, :cond_0

    array-length v0, p0

    if-ne v0, p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private static half([BI)I
    .locals 1

    .line 253
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method private static objects([B[B[I)[[I
    .locals 29

    .line 192
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const v2, 0x9600

    new-array v3, v2, [I

    new-array v4, v2, [I

    new-array v5, v2, [I

    new-array v2, v2, [I

    filled-new-array {v3, v4, v5, v2}, [[I

    move-result-object v2

    .line 194
    const/16 v3, 0x7f

    :goto_0
    if-ltz v3, :cond_1a

    .line 195
    mul-int/lit8 v4, v3, 0x8

    .line 196
    invoke-static {v1, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame;->half([BI)I

    move-result v5

    add-int/lit8 v6, v4, 0x2

    invoke-static {v1, v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame;->half([BI)I

    move-result v6

    add-int/lit8 v4, v4, 0x4

    invoke-static {v1, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame;->half([BI)I

    move-result v4

    .line 197
    and-int/lit16 v7, v5, 0x300

    const/16 v8, 0x200

    if-ne v7, v8, :cond_0

    move-object/from16 v20, v2

    move/from16 v22, v3

    goto/16 :goto_e

    .line 198
    :cond_0
    shr-int/lit8 v7, v5, 0xe

    const/4 v8, 0x3

    and-int/2addr v7, v8

    shr-int/lit8 v9, v6, 0xe

    and-int/2addr v9, v8

    .line 199
    if-ne v7, v8, :cond_1

    move-object/from16 v20, v2

    move/from16 v22, v3

    goto/16 :goto_e

    .line 200
    :cond_1
    sget-object v10, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame;->SHAPES:[[[I

    aget-object v10, v10, v7

    aget-object v10, v10, v9

    const/4 v11, 0x0

    aget v10, v10, v11

    sget-object v12, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame;->SHAPES:[[[I

    aget-object v7, v12, v7

    aget-object v7, v7, v9

    const/4 v9, 0x1

    aget v7, v7, v9

    .line 201
    and-int/lit16 v12, v5, 0x100

    if-eqz v12, :cond_2

    move v12, v9

    goto :goto_1

    :cond_2
    move v12, v11

    .line 202
    :goto_1
    nop

    .line 203
    const/16 v13, 0x20

    const/16 v14, 0x100

    if-eqz v12, :cond_3

    .line 204
    shr-int/lit8 v15, v6, 0x9

    and-int/lit8 v15, v15, 0x1f

    mul-int/2addr v15, v13

    .line 205
    add-int/lit8 v9, v15, 0x6

    invoke-static {v1, v9}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame;->signedHalf([BI)I

    move-result v9

    .line 206
    add-int/lit8 v11, v15, 0xe

    invoke-static {v1, v11}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame;->signedHalf([BI)I

    move-result v11

    .line 207
    add-int/lit8 v8, v15, 0x16

    invoke-static {v1, v8}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame;->signedHalf([BI)I

    move-result v8

    .line 208
    add-int/lit8 v15, v15, 0x1e

    invoke-static {v1, v15}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame;->signedHalf([BI)I

    move-result v15

    goto :goto_2

    .line 203
    :cond_3
    move v9, v14

    move v15, v9

    const/4 v8, 0x0

    const/4 v11, 0x0

    .line 210
    :goto_2
    and-int/lit16 v13, v6, 0x1ff

    and-int/lit16 v1, v5, 0xff

    .line 211
    if-lt v13, v14, :cond_4

    add-int/lit16 v13, v13, -0x200

    .line 212
    :cond_4
    const/16 v14, 0xa0

    if-lt v1, v14, :cond_5

    add-int/lit16 v1, v1, -0x100

    .line 213
    :cond_5
    neg-int v14, v10

    if-le v13, v14, :cond_19

    const/16 v14, 0xf0

    if-ge v13, v14, :cond_19

    neg-int v14, v7

    if-le v1, v14, :cond_19

    const/16 v14, 0xa0

    if-lt v1, v14, :cond_6

    move-object/from16 v20, v2

    move/from16 v22, v3

    goto/16 :goto_e

    .line 214
    :cond_6
    and-int/lit16 v5, v5, 0x2000

    if-eqz v5, :cond_7

    const/16 v16, 0x1

    goto :goto_3

    :cond_7
    const/16 v16, 0x0

    .line 215
    :goto_3
    and-int/lit16 v5, v4, 0x3ff

    const/16 v14, 0x20

    mul-int/2addr v5, v14

    .line 216
    shr-int/lit8 v18, v4, 0xc

    and-int/lit8 v18, v18, 0xf

    .line 217
    shr-int/lit8 v4, v4, 0xa

    const/16 v17, 0x3

    and-int/lit8 v4, v4, 0x3

    aget-object v4, v2, v4

    .line 218
    const/4 v14, 0x0

    :goto_4
    if-ge v14, v7, :cond_18

    .line 219
    move-object/from16 v20, v2

    add-int v2, v1, v14

    .line 220
    if-ltz v2, :cond_17

    move/from16 v21, v1

    const/16 v1, 0xa0

    if-lt v2, v1, :cond_8

    move/from16 v22, v3

    move/from16 v19, v5

    move/from16 v24, v8

    move/from16 v23, v13

    goto/16 :goto_d

    .line 221
    :cond_8
    const/4 v1, 0x0

    :goto_5
    if-ge v1, v10, :cond_16

    .line 222
    move/from16 v22, v3

    add-int v3, v13, v1

    .line 223
    if-ltz v3, :cond_14

    move/from16 v23, v13

    const/16 v13, 0xf0

    if-lt v3, v13, :cond_9

    move/from16 v19, v5

    move/from16 v24, v8

    goto/16 :goto_c

    .line 225
    :cond_9
    if-eqz v12, :cond_b

    .line 226
    div-int/lit8 v19, v10, 0x2

    sub-int v24, v1, v19

    mul-int v25, v9, v24

    div-int/lit8 v26, v7, 0x2

    sub-int v27, v14, v26

    mul-int v28, v11, v27

    add-int v25, v25, v28

    shr-int/lit8 v25, v25, 0x8

    add-int v13, v25, v19

    .line 227
    mul-int v24, v24, v8

    mul-int v27, v27, v15

    add-int v24, v24, v27

    shr-int/lit8 v19, v24, 0x8

    move/from16 v24, v8

    add-int v8, v19, v26

    .line 228
    if-ltz v13, :cond_a

    if-ge v13, v10, :cond_a

    if-ltz v8, :cond_a

    if-lt v8, v7, :cond_e

    :cond_a
    move/from16 v19, v5

    goto/16 :goto_c

    .line 230
    :cond_b
    move/from16 v24, v8

    and-int/lit16 v8, v6, 0x1000

    if-eqz v8, :cond_c

    add-int/lit8 v8, v10, -0x1

    sub-int/2addr v8, v1

    move v13, v8

    goto :goto_6

    :cond_c
    move v13, v1

    .line 231
    :goto_6
    and-int/lit16 v8, v6, 0x2000

    if-eqz v8, :cond_d

    add-int/lit8 v8, v7, -0x1

    sub-int/2addr v8, v14

    goto :goto_7

    :cond_d
    move v8, v14

    .line 233
    :cond_e
    :goto_7
    div-int/lit8 v19, v8, 0x8

    div-int/lit8 v25, v10, 0x8

    mul-int v19, v19, v25

    div-int/lit8 v25, v13, 0x8

    add-int v19, v19, v25

    if-eqz v16, :cond_f

    const/16 v25, 0x40

    goto :goto_8

    :cond_f
    const/16 v25, 0x20

    :goto_8
    mul-int v19, v19, v25

    .line 234
    const/high16 v25, 0x10000

    add-int v25, v5, v25

    add-int v25, v25, v19

    .line 235
    rem-int/lit8 v8, v8, 0x8

    if-eqz v16, :cond_10

    mul-int/lit8 v8, v8, 0x8

    rem-int/lit8 v19, v13, 0x8

    goto :goto_9

    :cond_10
    mul-int/lit8 v8, v8, 0x4

    rem-int/lit8 v19, v13, 0x8

    div-int/lit8 v19, v19, 0x2

    :goto_9
    add-int v8, v8, v19

    add-int v8, v25, v8

    .line 236
    move/from16 v19, v5

    array-length v5, v0

    if-lt v8, v5, :cond_11

    goto :goto_c

    .line 237
    :cond_11
    aget-byte v5, v0, v8

    and-int/lit16 v5, v5, 0xff

    .line 238
    if-eqz v16, :cond_12

    goto :goto_a

    :cond_12
    and-int/lit8 v8, v13, 0x1

    mul-int/lit8 v8, v8, 0x4

    shr-int/2addr v5, v8

    and-int/lit8 v5, v5, 0xf

    .line 239
    :goto_a
    if-eqz v5, :cond_15

    .line 240
    mul-int/lit16 v8, v2, 0xf0

    add-int/2addr v8, v3

    if-eqz v16, :cond_13

    goto :goto_b

    :cond_13
    mul-int/lit8 v3, v18, 0x10

    add-int/2addr v5, v3

    :goto_b
    aget v3, p2, v5

    aput v3, v4, v8

    goto :goto_c

    .line 223
    :cond_14
    move/from16 v19, v5

    move/from16 v24, v8

    move/from16 v23, v13

    .line 221
    :cond_15
    :goto_c
    add-int/lit8 v1, v1, 0x1

    move/from16 v5, v19

    move/from16 v3, v22

    move/from16 v13, v23

    move/from16 v8, v24

    goto/16 :goto_5

    :cond_16
    move/from16 v22, v3

    move/from16 v19, v5

    move/from16 v24, v8

    move/from16 v23, v13

    goto :goto_d

    .line 220
    :cond_17
    move/from16 v21, v1

    move/from16 v22, v3

    move/from16 v19, v5

    move/from16 v24, v8

    move/from16 v23, v13

    .line 218
    :goto_d
    add-int/lit8 v14, v14, 0x1

    move/from16 v5, v19

    move-object/from16 v2, v20

    move/from16 v1, v21

    move/from16 v3, v22

    move/from16 v13, v23

    move/from16 v8, v24

    goto/16 :goto_4

    :cond_18
    move-object/from16 v20, v2

    move/from16 v22, v3

    goto :goto_e

    .line 213
    :cond_19
    move-object/from16 v20, v2

    move/from16 v22, v3

    .line 194
    :goto_e
    add-int/lit8 v3, v22, -0x1

    move-object/from16 v1, p1

    move-object/from16 v2, v20

    goto/16 :goto_0

    .line 244
    :cond_1a
    move-object/from16 v20, v2

    return-object v20
.end method

.method private static over([I[I)V
    .locals 2

    .line 248
    const/4 v0, 0x0

    :goto_0
    const v1, 0x9600

    if-ge v0, v1, :cond_1

    .line 249
    aget v1, p1, v0

    if-eqz v1, :cond_0

    aget v1, p1, v0

    aput v1, p0, v0

    .line 248
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 250
    :cond_1
    return-void
.end method

.method private static pair(JI)Ljava/lang/Object;
    .locals 3

    .line 99
    :try_start_0
    const-string v0, "kotlin.Pair"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/Object;

    const-class v2, Ljava/lang/Object;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    .line 100
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 101
    :catch_0
    move-exception p0

    .line 102
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Kotlin Pair unavailable"

    invoke-direct {p1, p2, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
.end method

.method private static palette([BI)[I
    .locals 7

    .line 149
    const/16 v0, 0x100

    new-array v1, v0, [I

    .line 150
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 151
    mul-int/lit8 v3, v2, 0x2

    add-int/2addr v3, p1

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame;->half([BI)I

    move-result v3

    .line 152
    and-int/lit8 v4, v3, 0x1f

    mul-int/lit16 v4, v4, 0xff

    div-int/lit8 v4, v4, 0x1f

    .line 153
    shr-int/lit8 v5, v3, 0x5

    and-int/lit8 v5, v5, 0x1f

    mul-int/lit16 v5, v5, 0xff

    div-int/lit8 v5, v5, 0x1f

    .line 154
    shr-int/lit8 v3, v3, 0xa

    and-int/lit8 v3, v3, 0x1f

    mul-int/lit16 v3, v3, 0xff

    div-int/lit8 v3, v3, 0x1f

    .line 155
    shl-int/lit8 v4, v4, 0x10

    const/high16 v6, -0x1000000

    or-int/2addr v4, v6

    shl-int/lit8 v5, v5, 0x8

    or-int/2addr v4, v5

    or-int/2addr v3, v4

    aput v3, v1, v2

    .line 150
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 157
    :cond_0
    return-object v1
.end method

.method public static render(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;)Landroid/graphics/Bitmap;
    .locals 3

    .line 112
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame;->renderArgb(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;)[I

    move-result-object p0

    .line 113
    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    const/16 v0, 0xa0

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v2, 0xf0

    invoke-static {p0, v2, v0, v1}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public static renderArgb(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;)[I
    .locals 14

    .line 118
    const/4 v0, 0x0

    if-eqz p0, :cond_9

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;->isMode0()Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_6

    .line 119
    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;->displayControl()I

    move-result v1

    .line 120
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;->palette:[B

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame;->palette([BI)[I

    move-result-object v2

    .line 121
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;->palette:[B

    const/16 v5, 0x200

    invoke-static {v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame;->palette([BI)[I

    move-result-object v4

    .line 122
    const v5, 0x9600

    new-array v6, v5, [I

    .line 123
    move v7, v3

    :goto_0
    if-ge v7, v5, :cond_1

    aget v8, v2, v3

    aput v8, v6, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 125
    :cond_1
    const/4 v5, 0x4

    new-array v7, v5, [[I

    .line 126
    new-array v8, v5, [I

    .line 127
    nop

    :goto_1
    if-ge v3, v5, :cond_3

    .line 128
    const/16 v9, 0x100

    shl-int/2addr v9, v3

    and-int/2addr v9, v1

    if-nez v9, :cond_2

    goto :goto_2

    .line 129
    :cond_2
    iget-object v9, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;->io:[B

    mul-int/lit8 v10, v3, 0x2

    add-int/lit8 v10, v10, 0x8

    invoke-static {v9, v10}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame;->half([BI)I

    move-result v9

    .line 130
    and-int/lit8 v10, v9, 0x3

    aput v10, v8, v3

    .line 131
    iget-object v10, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;->vram:[B

    iget-object v11, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;->io:[B

    mul-int/lit8 v12, v3, 0x4

    add-int/lit8 v13, v12, 0x10

    .line 132
    invoke-static {v11, v13}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame;->half([BI)I

    move-result v11

    iget-object v13, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;->io:[B

    add-int/lit8 v12, v12, 0x12

    invoke-static {v13, v12}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame;->half([BI)I

    move-result v12

    .line 131
    invoke-static {v10, v2, v9, v11, v12}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame;->background([B[IIII)[I

    move-result-object v9

    aput-object v9, v7, v3

    .line 127
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 134
    :cond_3
    and-int/lit16 v1, v1, 0x1000

    if-eqz v1, :cond_4

    .line 135
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;->vram:[B

    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;->oam:[B

    invoke-static {v0, p0, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame;->objects([B[B[I)[[I

    move-result-object v0

    goto :goto_3

    :cond_4
    nop

    .line 139
    :goto_3
    const/4 p0, 0x3

    move v1, p0

    :goto_4
    if-ltz v1, :cond_8

    .line 140
    move v2, p0

    :goto_5
    if-ltz v2, :cond_6

    .line 141
    aget-object v3, v7, v2

    if-eqz v3, :cond_5

    aget v3, v8, v2

    if-ne v3, v1, :cond_5

    .line 142
    aget-object v3, v7, v2

    invoke-static {v6, v3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame;->over([I[I)V

    .line 140
    :cond_5
    add-int/lit8 v2, v2, -0x1

    goto :goto_5

    .line 143
    :cond_6
    if-eqz v0, :cond_7

    aget-object v2, v0, v1

    invoke-static {v6, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame;->over([I[I)V

    .line 139
    :cond_7
    add-int/lit8 v1, v1, -0x1

    goto :goto_4

    .line 145
    :cond_8
    return-object v6

    .line 118
    :cond_9
    :goto_6
    return-object v0
.end method

.method private static signedHalf([BI)I
    .locals 0

    .line 256
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame;->half([BI)I

    move-result p0

    int-to-short p0, p0

    return p0
.end method
