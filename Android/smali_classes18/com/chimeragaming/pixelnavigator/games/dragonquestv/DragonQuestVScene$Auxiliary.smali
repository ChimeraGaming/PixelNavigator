.class final Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Auxiliary;
.super Ljava/lang/Object;
.source "DragonQuestVScene.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Auxiliary"
.end annotation


# instance fields
.field final channel:I

.field final indices:[I

.field final type:I

.field final values:[F


# direct methods
.method constructor <init>(II[I[F)V
    .locals 0

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Auxiliary;->channel:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Auxiliary;->type:I

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Auxiliary;->indices:[I

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Auxiliary;->values:[F

    return-void
.end method

.method static read(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Reader;I)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Auxiliary;
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 67
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Reader;->integer()I

    move-result v0

    const v1, 0xffff

    and-int v2, v0, v1

    ushr-int/lit8 v0, v0, 0x10

    const/16 v3, 0x400

    invoke-virtual {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Reader;->count(I)I

    move-result v3

    const/4 v4, 0x2

    if-gt v0, v4, :cond_f

    const/16 v5, 0x1000

    if-ge v2, v5, :cond_f

    const/4 v5, 0x3

    if-ne v3, v5, :cond_f

    .line 68
    new-array v3, v5, [[B

    new-array v6, v5, [I

    new-array v7, v5, [I

    .line 69
    const/4 v8, 0x0

    move v9, v8

    :goto_0
    if-ge v9, v5, :cond_1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Reader;->integer()I

    move-result v10

    aput v10, v6, v9

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Reader;->integer()I

    move-result v10

    aput v10, v7, v9

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Reader;->integer()I

    move-result v10

    const/high16 v11, 0x100000

    invoke-virtual {p0, v11}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Reader;->count(I)I

    move-result v11

    invoke-virtual {p0, v11}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Reader;->bytes(I)[B

    move-result-object v11

    aput-object v11, v3, v9

    and-int/lit16 v10, v10, 0x3ff

    add-int/lit8 v9, v9, 0x1

    if-ne v10, v9, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Native morph upload location"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 70
    :cond_1
    aget-object p0, v3, v8

    array-length p0, p0

    const/4 v9, 0x4

    if-ne p0, v9, :cond_e

    if-ne v0, v4, :cond_2

    move p0, v4

    goto :goto_1

    :cond_2
    move p0, v5

    :goto_1
    aget-object v10, v3, v8

    aget-byte v10, v10, v8

    and-int/lit16 v10, v10, 0xff

    .line 71
    aget v11, v6, v8

    const/16 v12, 0x66

    if-ne v11, v12, :cond_d

    const/4 v11, 0x1

    aget v12, v6, v11

    const/16 v13, 0x61

    if-ne v12, v13, :cond_d

    aget v6, v6, v4

    if-nez v0, :cond_3

    const/16 v12, 0x68

    goto :goto_2

    :cond_3
    if-ne v0, v11, :cond_4

    const/16 v12, 0x69

    goto :goto_2

    :cond_4
    const/16 v12, 0x65

    :goto_2
    if-ne v6, v12, :cond_d

    aget v6, v7, v8

    if-ne v6, v11, :cond_d

    aget v6, v7, v11

    if-ne v6, v10, :cond_d

    aget v6, v7, v4

    if-ne v6, v10, :cond_d

    aget-object v6, v3, v8

    aget-byte v6, v6, v11

    int-to-byte v7, v0

    if-ne v6, v7, :cond_d

    aget-object v6, v3, v11

    array-length v6, v6

    mul-int/lit8 v7, v10, 0x2

    add-int/2addr v7, v5

    and-int/lit8 v7, v7, -0x4

    if-ne v6, v7, :cond_d

    aget-object v6, v3, v4

    array-length v6, v6

    mul-int v7, v10, p0

    if-nez v0, :cond_5

    goto :goto_3

    :cond_5
    move v9, v4

    :goto_3
    mul-int/2addr v9, v7

    add-int/2addr v9, v5

    and-int/lit8 v9, v9, -0x4

    if-ne v6, v9, :cond_d

    .line 72
    new-array v6, v10, [I

    new-array v7, v7, [F

    aget-object v9, v3, v11

    invoke-static {v9}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v9

    sget-object v12, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v9, v12}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v9

    aget-object v3, v3, v4

    invoke-static {v3}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v3

    sget-object v12, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v3, v12}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v3

    .line 73
    if-nez v0, :cond_6

    goto :goto_4

    :cond_6
    if-ne v0, v11, :cond_7

    move v4, v5

    goto :goto_4

    :cond_7
    const/4 v4, 0x5

    .line 74
    :goto_4
    move v5, v8

    :goto_5
    if-ge v5, v10, :cond_c

    invoke-virtual {v9}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v11

    and-int/2addr v11, v1

    if-lt v11, v4, :cond_b

    sub-int/2addr v11, v4

    rem-int/lit8 v12, v11, 0x4

    if-nez v12, :cond_b

    div-int/lit8 v11, v11, 0x4

    if-ge v11, p1, :cond_b

    aput v11, v6, v5

    move v11, v8

    :goto_6
    if-ge v11, p0, :cond_a

    if-nez v0, :cond_8

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v12

    goto :goto_7

    :cond_8
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v12

    int-to-float v12, v12

    const/high16 v13, 0x45800000    # 4096.0f

    div-float/2addr v12, v13

    :goto_7
    invoke-static {v12}, Ljava/lang/Float;->isFinite(F)Z

    move-result v13

    if-eqz v13, :cond_9

    mul-int v13, v5, p0

    add-int/2addr v13, v11

    aput v12, v7, v13

    add-int/lit8 v11, v11, 0x1

    goto :goto_6

    :cond_9
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Native morph delta"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_a
    add-int/lit8 v5, v5, 0x1

    goto :goto_5

    :cond_b
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Native morph vertex index"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 75
    :cond_c
    new-instance p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Auxiliary;

    invoke-direct {p0, v2, v0, v6, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Auxiliary;-><init>(II[I[F)V

    return-object p0

    .line 71
    :cond_d
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Native morph upload bounds"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 70
    :cond_e
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Native morph header"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 67
    :cond_f
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Native morph layout"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
