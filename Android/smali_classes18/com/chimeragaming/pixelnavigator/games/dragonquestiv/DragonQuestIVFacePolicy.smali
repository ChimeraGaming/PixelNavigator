.class final Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy;
.super Ljava/lang/Object;
.source "DragonQuestIVFacePolicy.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Plan;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Assets;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Chunk;
    }
.end annotation


# instance fields
.field final groups:[Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Plan;

.field hiddenFaces:I

.field initialized:Z

.field final rotation:[F

.field updates:I

.field visibleFaces:I


# direct methods
.method constructor <init>([Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Plan;)V
    .locals 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    const/16 v0, 0x9

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy;->rotation:[F

    .line 17
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy;->groups:[Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Plan;

    return-void
.end method

.method static front(Ljava/nio/FloatBuffer;I[F)Z
    .locals 18

    .line 40
    move-object/from16 v0, p0

    mul-int/lit8 v1, p1, 0xb

    add-int/lit8 v2, v1, 0xb

    add-int/lit8 v3, v2, 0xb

    .line 41
    invoke-virtual {v0, v1}, Ljava/nio/FloatBuffer;->get(I)F

    move-result v4

    float-to-double v4, v4

    add-int/lit8 v6, v1, 0x1

    invoke-virtual {v0, v6}, Ljava/nio/FloatBuffer;->get(I)F

    move-result v6

    float-to-double v6, v6

    const/4 v8, 0x2

    add-int/2addr v1, v8

    invoke-virtual {v0, v1}, Ljava/nio/FloatBuffer;->get(I)F

    move-result v1

    float-to-double v9, v1

    .line 42
    invoke-virtual {v0, v2}, Ljava/nio/FloatBuffer;->get(I)F

    move-result v1

    float-to-double v11, v1

    sub-double/2addr v11, v4

    add-int/lit8 v1, v2, 0x1

    invoke-virtual {v0, v1}, Ljava/nio/FloatBuffer;->get(I)F

    move-result v1

    float-to-double v13, v1

    sub-double/2addr v13, v6

    add-int/2addr v2, v8

    invoke-virtual {v0, v2}, Ljava/nio/FloatBuffer;->get(I)F

    move-result v1

    float-to-double v1, v1

    sub-double/2addr v1, v9

    .line 43
    invoke-virtual {v0, v3}, Ljava/nio/FloatBuffer;->get(I)F

    move-result v15

    move-wide/from16 v16, v9

    float-to-double v8, v15

    sub-double/2addr v8, v4

    add-int/lit8 v4, v3, 0x1

    invoke-virtual {v0, v4}, Ljava/nio/FloatBuffer;->get(I)F

    move-result v4

    float-to-double v4, v4

    sub-double/2addr v4, v6

    const/4 v6, 0x2

    add-int/2addr v3, v6

    invoke-virtual {v0, v3}, Ljava/nio/FloatBuffer;->get(I)F

    move-result v0

    float-to-double v6, v0

    sub-double v6, v6, v16

    .line 44
    const/4 v0, 0x0

    aget v3, p2, v0

    move-wide v15, v1

    float-to-double v0, v3

    mul-double/2addr v0, v11

    const/4 v2, 0x1

    aget v3, p2, v2

    float-to-double v2, v3

    mul-double/2addr v2, v13

    add-double/2addr v0, v2

    const/4 v2, 0x2

    aget v3, p2, v2

    float-to-double v2, v3

    mul-double/2addr v2, v15

    add-double/2addr v0, v2

    const/4 v2, 0x3

    aget v3, p2, v2

    float-to-double v2, v3

    mul-double/2addr v2, v11

    const/4 v11, 0x4

    aget v12, p2, v11

    float-to-double v10, v12

    mul-double/2addr v10, v13

    add-double/2addr v2, v10

    const/4 v10, 0x5

    aget v11, p2, v10

    float-to-double v11, v11

    mul-double/2addr v11, v15

    add-double/2addr v2, v11

    .line 45
    const/4 v11, 0x0

    aget v12, p2, v11

    float-to-double v12, v12

    mul-double/2addr v12, v8

    const/4 v14, 0x1

    aget v15, p2, v14

    float-to-double v14, v15

    mul-double/2addr v14, v4

    add-double/2addr v12, v14

    const/4 v14, 0x2

    aget v14, p2, v14

    float-to-double v14, v14

    mul-double/2addr v14, v6

    add-double/2addr v12, v14

    const/4 v14, 0x3

    aget v14, p2, v14

    float-to-double v14, v14

    mul-double/2addr v14, v8

    const/4 v8, 0x4

    aget v8, p2, v8

    float-to-double v8, v8

    mul-double/2addr v8, v4

    add-double/2addr v14, v8

    aget v4, p2, v10

    float-to-double v4, v4

    mul-double/2addr v4, v6

    add-double/2addr v14, v4

    .line 46
    mul-double/2addr v0, v14

    mul-double/2addr v2, v12

    sub-double/2addr v0, v2

    const-wide/16 v2, 0x0

    cmpl-double v0, v0, v2

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v11

    :goto_0
    return v0
.end method

.method static read(Ljava/io/DataInputStream;Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;)Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy;
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 19
    const/16 v0, 0x8

    new-array v1, v0, [B

    invoke-virtual {p0, v1}, Ljava/io/DataInputStream;->readFully([B)V

    .line 20
    new-array v0, v0, [B

    fill-array-data v0, :array_0

    invoke-static {v1, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 21
    invoke-virtual {p0}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->groups:[Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;

    array-length v1, v1

    if-ne v0, v1, :cond_7

    .line 22
    new-array v1, v0, [Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Plan;

    .line 23
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v0, :cond_5

    .line 24
    invoke-virtual {p0}, Ljava/io/DataInputStream;->readInt()I

    move-result v4

    invoke-virtual {p0}, Ljava/io/DataInputStream;->readInt()I

    move-result v5

    iget-object v6, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->groups:[Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;

    aget-object v6, v6, v3

    .line 25
    iget v7, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;->count:I

    if-ne v4, v7, :cond_4

    const/4 v7, 0x1

    if-lt v5, v7, :cond_4

    div-int/lit8 v7, v4, 0x3

    if-gt v5, v7, :cond_4

    .line 26
    new-array v7, v5, [B

    invoke-virtual {p0, v7}, Ljava/io/DataInputStream;->readFully([B)V

    .line 27
    move v8, v2

    move v9, v8

    :goto_1
    if-ge v8, v5, :cond_2

    aget-byte v10, v7, v8

    and-int/lit8 v10, v10, 0x7f

    const/4 v11, 0x3

    if-eq v10, v11, :cond_1

    const/4 v11, 0x6

    if-ne v10, v11, :cond_0

    goto :goto_2

    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Native primitive size"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    :goto_2
    add-int/2addr v9, v10

    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 28
    :cond_2
    if-ne v9, v4, :cond_3

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Plan;

    invoke-direct {v4, v6, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Plan;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;[B)V

    aput-object v4, v1, v3

    .line 23
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 28
    :cond_3
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Native primitive ownership"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 25
    :cond_4
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Native face counts"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 30
    :cond_5
    invoke-virtual {p0}, Ljava/io/DataInputStream;->read()I

    move-result p0

    const/4 p1, -0x1

    if-ne p0, p1, :cond_6

    new-instance p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy;

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy;-><init>([Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Plan;)V

    return-object p0

    :cond_6
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Unexpected native face data"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 21
    :cond_7
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Native face group count"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 20
    :cond_8
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Native face format"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    nop

    :array_0
    .array-data 1
        0x44t
        0x51t
        0x34t
        0x46t
        0x41t
        0x43t
        0x45t
        0x31t
    .end array-data
.end method


# virtual methods
.method update([F)Z
    .locals 7

    .line 33
    if-eqz p1, :cond_4

    array-length v0, p1

    const/16 v1, 0x9

    if-ne v0, v1, :cond_4

    .line 34
    array-length v0, p1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v0, :cond_1

    aget v4, p1, v3

    invoke-static {v4}, Ljava/lang/Float;->isFinite(F)Z

    move-result v4

    if-eqz v4, :cond_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Native camera value"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 35
    :cond_1
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy;->initialized:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy;->rotation:[F

    invoke-static {v0, p1}, Ljava/util/Arrays;->equals([F[F)Z

    move-result v0

    if-eqz v0, :cond_2

    return v2

    .line 36
    :cond_2
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy;->rotation:[F

    invoke-static {p1, v2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy;->initialized:Z

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy;->updates:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy;->updates:I

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy;->hiddenFaces:I

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy;->visibleFaces:I

    .line 37
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy;->groups:[Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Plan;

    array-length v3, v1

    :goto_1
    if-ge v2, v3, :cond_3

    aget-object v4, v1, v2

    invoke-virtual {v4, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Plan;->update([F)V

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy;->visibleFaces:I

    iget v6, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Plan;->visible:I

    add-int/2addr v5, v6

    iput v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy;->visibleFaces:I

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy;->hiddenFaces:I

    iget-object v6, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Plan;->sizes:[B

    array-length v6, v6

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Plan;->visible:I

    sub-int/2addr v6, v4

    add-int/2addr v5, v6

    iput v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy;->hiddenFaces:I

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_3
    return v0

    .line 33
    :cond_4
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Native camera rotation"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
