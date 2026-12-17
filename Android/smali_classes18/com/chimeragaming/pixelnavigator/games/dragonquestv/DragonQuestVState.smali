.class public final Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState;
.super Ljava/lang/Object;
.source "DragonQuestVState.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Memory;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;
    }
.end annotation


# static fields
.field private static final CAMERA_VIEW:I = 0x72bbb0

.field private static final ENTRY:[B

.field private static final PATCH_ADDRESSES:[I

.field private static final PATCH_BYTES:[[B

.field private static final PLAYER_POINT:I = 0x7abd40

.field private static final SCENE_ROOT:I = 0x72b694


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 11
    const-string v0, "280c007028140070281c007028240070282c007028340070283c007028440070"

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState;->hex(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState;->ENTRY:[B

    .line 12
    const v0, 0x4a3bc0

    const v1, 0x4a3cc0

    const v2, 0x4a2960

    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState;->PATCH_ADDRESSES:[I

    .line 13
    const-string v0, "09004016000262300400928e0000938e000000001b7a1b086e00023cfaff4012"

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState;->hex(Ljava/lang/String;)[B

    move-result-object v0

    const-string v1, "faff40100800e7242d18e000ffffc624ffff02240800c2102d204000986a1b08"

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState;->hex(Ljava/lang/String;)[B

    move-result-object v1

    const-string v2, "0000e3fcfaff40100800e7242d18e000ffffc624ffff022440d71b0800000000"

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState;->hex(Ljava/lang/String;)[B

    move-result-object v2

    filled-new-array {v0, v1, v2}, [[B

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState;->PATCH_BYTES:[[B

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static block(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Memory;II)[B
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 44
    invoke-interface {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Memory;->read(II)[B

    move-result-object p0

    .line 45
    if-eqz p0, :cond_0

    array-length p1, p0

    if-ne p1, p2, :cond_0

    .line 46
    return-object p0

    .line 45
    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Incomplete PS2 memory read"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static hex(Ljava/lang/String;)[B
    .locals 5

    .line 34
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    new-array v1, v0, [B

    .line 35
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    mul-int/lit8 v3, v2, 0x2

    add-int/lit8 v4, v3, 0x2

    invoke-virtual {p0, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x10

    invoke-static {v3, v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v3

    int-to-byte v3, v3

    aput-byte v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 36
    :cond_0
    return-object v1
.end method

.method static identity([BI)Ljava/lang/String;
    .locals 9

    .line 41
    invoke-virtual {p0}, [B->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    const/16 v0, 0x5c

    const/4 v1, 0x4

    filled-new-array {v1, v0}, [I

    move-result-object v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/4 v4, 0x2

    if-ge v3, v4, :cond_1

    aget v4, v0, v3

    invoke-static {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState;->word([BI)I

    move-result v5

    const v6, 0x7fffffff

    and-int/2addr v5, v6

    move v6, v2

    :goto_1
    if-ge v6, v1, :cond_0

    add-int v7, v4, v6

    mul-int/lit8 v8, v6, 0x8

    ushr-int v8, v5, v8

    int-to-byte v8, v8

    aput-byte v8, p0, v7

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    const/16 v0, 0x54

    const/16 v3, 0x58

    const/16 v4, 0x28

    const/16 v5, 0x44

    const/16 v6, 0x4c

    filled-new-array {v4, v5, v6, v0, v3}, [I

    move-result-object v0

    move v3, v2

    :goto_2
    const/4 v4, 0x5

    if-ge v3, v4, :cond_4

    aget v4, v0, v3

    invoke-static {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState;->word([BI)I

    move-result v5

    if-eqz v5, :cond_2

    sub-int/2addr v5, p1

    :cond_2
    move v6, v2

    :goto_3
    if-ge v6, v1, :cond_3

    add-int v7, v4, v6

    mul-int/lit8 v8, v6, 0x8

    ushr-int v8, v5, v8

    int-to-byte v8, v8

    aput-byte v8, p0, v7

    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_4
    new-instance p1, Ljava/lang/StringBuilder;

    const/16 v0, 0xc0

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v0, "0123456789abcdef"

    invoke-virtual {v0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    array-length v1, p0

    :goto_4
    if-ge v2, v1, :cond_5

    aget-byte v3, p0, v2

    ushr-int/lit8 v4, v3, 0x4

    and-int/lit8 v4, v4, 0xf

    aget-char v4, v0, v4

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    and-int/lit8 v3, v3, 0xf

    aget-char v3, v0, v3

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_5
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static matchesExecutable(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Memory;)Z
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 49
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState;->ENTRY:[B

    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState;->ENTRY:[B

    array-length v1, v1

    const v2, 0x480008

    invoke-static {p0, v2, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState;->block(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Memory;II)[B

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 50
    :cond_0
    move v0, v1

    :goto_0
    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState;->PATCH_ADDRESSES:[I

    array-length v2, v2

    if-ge v0, v2, :cond_2

    .line 51
    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState;->PATCH_BYTES:[[B

    aget-object v2, v2, v0

    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState;->PATCH_ADDRESSES:[I

    aget v3, v3, v0

    sget-object v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState;->PATCH_BYTES:[[B

    aget-object v4, v4, v0

    array-length v4, v4

    invoke-static {p0, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState;->block(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Memory;II)[B

    move-result-object v3

    invoke-static {v2, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v2

    if-nez v2, :cond_1

    return v1

    .line 50
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 52
    :cond_2
    const/4 p0, 0x1

    return p0
.end method

.method private static number([BI)F
    .locals 0

    .line 42
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState;->word([BI)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p0

    return p0
.end method

.method public static readField(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Memory;)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 66
    move-object/from16 v0, p0

    const v1, 0x72b694

    const/4 v2, 0x4

    invoke-static {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState;->block(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Memory;II)[B

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState;->word([BI)I

    move-result v7

    .line 67
    const/high16 v3, 0x100000

    const/4 v5, 0x0

    if-lt v7, v3, :cond_14

    const v3, 0x1ffff90

    if-gt v7, v3, :cond_14

    and-int/lit8 v3, v7, 0xf

    if-eqz v3, :cond_0

    move-object v0, v5

    goto/16 :goto_9

    .line 68
    :cond_0
    const/16 v3, 0x60

    invoke-static {v0, v7, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState;->block(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Memory;II)[B

    move-result-object v3

    .line 69
    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState;->word([BI)I

    move-result v6

    const v8, 0x43534c46

    if-ne v6, v8, :cond_13

    invoke-static {v3, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState;->word([BI)I

    move-result v6

    const v8, -0x7ffdfffc

    if-eq v6, v8, :cond_1

    move-object v0, v5

    goto/16 :goto_8

    .line 70
    :cond_1
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 71
    const/16 v8, 0x8

    move v9, v8

    :goto_0
    const/16 v10, 0x24

    const/16 v11, 0x30

    if-ge v9, v10, :cond_6

    .line 72
    aget-byte v10, v3, v9

    and-int/lit16 v10, v10, 0xff

    .line 73
    if-nez v10, :cond_2

    goto :goto_1

    .line 74
    :cond_2
    const/16 v12, 0x61

    if-lt v10, v12, :cond_3

    const/16 v12, 0x7a

    if-le v10, v12, :cond_5

    :cond_3
    if-lt v10, v11, :cond_4

    const/16 v11, 0x39

    if-le v10, v11, :cond_5

    :cond_4
    const/16 v11, 0x5f

    if-eq v10, v11, :cond_5

    return-object v5

    .line 75
    :cond_5
    int-to-char v10, v10

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 71
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    .line 77
    :cond_6
    :goto_1
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->length()I

    move-result v9

    if-eqz v9, :cond_12

    const/16 v9, 0x23

    aget-byte v9, v3, v9

    if-eqz v9, :cond_7

    move-object v0, v5

    goto/16 :goto_7

    .line 78
    :cond_7
    const/16 v9, 0x40

    invoke-static {v3, v9}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState;->word([BI)I

    move-result v10

    const/16 v12, 0x48

    invoke-static {v3, v12}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState;->word([BI)I

    move-result v12

    .line 79
    const/4 v13, 0x1

    if-lt v10, v13, :cond_11

    const/16 v13, 0x1000

    if-gt v10, v13, :cond_11

    if-lt v12, v10, :cond_11

    if-le v12, v13, :cond_8

    move-object v0, v5

    goto/16 :goto_6

    .line 80
    :cond_8
    new-array v13, v2, [F

    .line 81
    move v10, v4

    :goto_2
    if-ge v10, v2, :cond_b

    .line 82
    mul-int/lit8 v14, v10, 0x4

    add-int/2addr v14, v11

    invoke-static {v3, v14}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState;->number([BI)F

    move-result v14

    aput v14, v13, v10

    .line 83
    aget v14, v13, v10

    invoke-static {v14}, Ljava/lang/Float;->isFinite(F)Z

    move-result v14

    if-eqz v14, :cond_a

    aget v14, v13, v10

    invoke-static {v14}, Ljava/lang/Math;->abs(F)F

    move-result v14

    const/high16 v15, 0x41800000    # 16.0f

    cmpl-float v14, v14, v15

    if-lez v14, :cond_9

    goto :goto_3

    .line 81
    :cond_9
    add-int/lit8 v10, v10, 0x1

    goto :goto_2

    .line 83
    :cond_a
    :goto_3
    return-object v5

    .line 85
    :cond_b
    const v10, 0x7abd40

    const/16 v11, 0x10

    invoke-static {v0, v10, v11}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState;->block(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Memory;II)[B

    move-result-object v10

    .line 86
    invoke-static {v10, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState;->number([BI)F

    move-result v14

    invoke-static {v10, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState;->number([BI)F

    move-result v15

    invoke-static {v10, v8}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState;->number([BI)F

    move-result v16

    const/16 v8, 0xc

    invoke-static {v10, v8}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState;->number([BI)F

    move-result v8

    .line 87
    invoke-static {v14}, Ljava/lang/Float;->isFinite(F)Z

    move-result v10

    if-eqz v10, :cond_10

    invoke-static {v15}, Ljava/lang/Float;->isFinite(F)Z

    move-result v10

    if-eqz v10, :cond_10

    invoke-static/range {v16 .. v16}, Ljava/lang/Float;->isFinite(F)Z

    move-result v10

    if-eqz v10, :cond_10

    invoke-static {v14}, Ljava/lang/Math;->abs(F)F

    move-result v10

    const v17, 0x49742400    # 1000000.0f

    cmpl-float v10, v10, v17

    if-gtz v10, :cond_10

    .line 88
    invoke-static {v15}, Ljava/lang/Math;->abs(F)F

    move-result v10

    cmpl-float v10, v10, v17

    if-gtz v10, :cond_10

    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->abs(F)F

    move-result v10

    cmpl-float v10, v10, v17

    if-gtz v10, :cond_10

    invoke-static {v8}, Ljava/lang/Float;->isFinite(F)Z

    move-result v10

    if-eqz v10, :cond_10

    const/high16 v10, 0x3f800000    # 1.0f

    sub-float/2addr v8, v10

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v8

    const v10, 0x38d1b717    # 1.0E-4f

    cmpl-float v8, v8, v10

    if-lez v8, :cond_c

    goto/16 :goto_5

    .line 89
    :cond_c
    const v8, 0x72bbb0

    invoke-static {v0, v8, v9}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState;->block(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Memory;II)[B

    move-result-object v8

    new-array v10, v11, [F

    .line 90
    move v9, v4

    :goto_4
    if-ge v9, v11, :cond_d

    mul-int/lit8 v11, v9, 0x4

    invoke-static {v8, v11}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState;->number([BI)F

    move-result v11

    aput v11, v10, v9

    add-int/lit8 v9, v9, 0x1

    const/16 v11, 0x10

    goto :goto_4

    .line 91
    :cond_d
    invoke-static {v10}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState;->validCamera([F)Z

    move-result v8

    if-nez v8, :cond_e

    return-object v5

    .line 92
    :cond_e
    const/16 v8, 0x500

    new-array v11, v8, [B

    const v8, 0x84ca80

    const/16 v9, 0x400

    invoke-static {v0, v8, v9}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState;->block(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Memory;II)[B

    move-result-object v8

    invoke-static {v8, v4, v11, v4, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const v8, 0x84ce80

    const/16 v5, 0x100

    invoke-static {v0, v8, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState;->block(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Memory;II)[B

    move-result-object v8

    invoke-static {v8, v4, v11, v9, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 93
    invoke-static {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState;->block(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Memory;II)[B

    move-result-object v0

    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState;->word([BI)I

    move-result v0

    if-eq v0, v7, :cond_f

    const/4 v0, 0x0

    return-object v0

    .line 94
    :cond_f
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState;->identity([BI)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    move-object v5, v0

    move v8, v12

    move v9, v14

    move-object v3, v10

    move v10, v15

    move-object v4, v11

    move/from16 v11, v16

    move-object v12, v13

    move-object v13, v3

    move-object v14, v4

    move-object v15, v1

    move-object/from16 v16, v2

    invoke-direct/range {v5 .. v16}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;-><init>(Ljava/lang/String;IIFFF[F[F[BLjava/lang/String;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$1;)V

    return-object v0

    .line 88
    :cond_10
    :goto_5
    const/4 v0, 0x0

    return-object v0

    .line 79
    :cond_11
    move-object v0, v5

    :goto_6
    return-object v0

    .line 77
    :cond_12
    move-object v0, v5

    :goto_7
    return-object v0

    .line 69
    :cond_13
    move-object v0, v5

    :goto_8
    return-object v0

    .line 67
    :cond_14
    move-object v0, v5

    :goto_9
    return-object v0
.end method

.method public static validCamera([F)Z
    .locals 12

    .line 55
    const/4 v0, 0x0

    if-eqz p0, :cond_b

    array-length v1, p0

    const/16 v2, 0x10

    if-eq v1, v2, :cond_0

    goto/16 :goto_6

    .line 56
    :cond_0
    array-length v1, p0

    move v2, v0

    :goto_0
    if-ge v2, v1, :cond_3

    aget v3, p0, v2

    invoke-static {v3}, Ljava/lang/Float;->isFinite(F)Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const v4, 0x4b189680    # 1.0E7f

    cmpl-float v3, v3, v4

    if-lez v3, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return v0

    .line 57
    :cond_3
    const/4 v1, 0x3

    aget v2, p0, v1

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/4 v3, 0x7

    aget v3, p0, v3

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    add-float/2addr v2, v3

    const/16 v3, 0xb

    aget v3, p0, v3

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    add-float/2addr v2, v3

    const/16 v3, 0xf

    aget v3, p0, v3

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    add-float/2addr v2, v3

    const v3, 0x3a83126f    # 0.001f

    cmpl-float v2, v2, v3

    if-lez v2, :cond_4

    return v0

    .line 58
    :cond_4
    move v2, v0

    :goto_2
    const v3, 0x3b03126f    # 0.002f

    const/4 v5, 0x1

    if-ge v2, v1, :cond_9

    move v6, v2

    :goto_3
    if-ge v6, v1, :cond_8

    .line 59
    const/4 v7, 0x0

    move v8, v0

    :goto_4
    if-ge v8, v1, :cond_5

    mul-int/lit8 v9, v2, 0x4

    add-int/2addr v9, v8

    aget v9, p0, v9

    mul-int/lit8 v10, v6, 0x4

    add-int/2addr v10, v8

    aget v10, p0, v10

    mul-float/2addr v9, v10

    add-float/2addr v7, v9

    add-int/lit8 v8, v8, 0x1

    goto :goto_4

    .line 60
    :cond_5
    if-ne v2, v6, :cond_6

    move v8, v5

    goto :goto_5

    :cond_6
    move v8, v0

    :goto_5
    int-to-float v8, v8

    sub-float/2addr v7, v8

    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    move-result v7

    cmpl-float v7, v7, v3

    if-lez v7, :cond_7

    return v0

    .line 58
    :cond_7
    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    :cond_8
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 62
    :cond_9
    aget v1, p0, v0

    const/4 v2, 0x5

    aget v6, p0, v2

    const/16 v7, 0xa

    aget v8, p0, v7

    mul-float/2addr v6, v8

    const/4 v8, 0x6

    aget v9, p0, v8

    const/16 v10, 0x9

    aget v11, p0, v10

    mul-float/2addr v9, v11

    sub-float/2addr v6, v9

    mul-float/2addr v1, v6

    const/4 v6, 0x4

    aget v6, p0, v6

    aget v9, p0, v5

    aget v7, p0, v7

    mul-float/2addr v9, v7

    const/4 v7, 0x2

    aget v11, p0, v7

    aget v10, p0, v10

    mul-float/2addr v11, v10

    sub-float/2addr v9, v11

    mul-float/2addr v6, v9

    sub-float/2addr v1, v6

    const/16 v6, 0x8

    aget v6, p0, v6

    aget v9, p0, v5

    aget v8, p0, v8

    mul-float/2addr v9, v8

    aget v7, p0, v7

    aget p0, p0, v2

    mul-float/2addr v7, p0

    sub-float/2addr v9, v7

    mul-float/2addr v6, v9

    add-float/2addr v1, v6

    .line 63
    sub-float/2addr v1, v4

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result p0

    cmpg-float p0, p0, v3

    if-gez p0, :cond_a

    move v0, v5

    :cond_a
    return v0

    .line 55
    :cond_b
    :goto_6
    return v0
.end method

.method private static word([BI)I
    .locals 2

    .line 39
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    add-int/lit8 v1, p1, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    shl-int/lit8 p0, p0, 0x18

    or-int/2addr p0, v0

    return p0
.end method
