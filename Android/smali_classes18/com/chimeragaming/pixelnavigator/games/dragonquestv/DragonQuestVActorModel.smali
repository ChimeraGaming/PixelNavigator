.class public final Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;
.super Ljava/lang/Object;
.source "DragonQuestVActorModel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel$Part;
    }
.end annotation


# instance fields
.field public final bones:I

.field public final name:Ljava/lang/String;

.field public final parts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel$Part;",
            ">;"
        }
    .end annotation
.end field

.field public final usedBones:[I


# direct methods
.method constructor <init>(Ljava/lang/String;ILjava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel$Part;",
            ">;)V"
        }
    .end annotation

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;->name:Ljava/lang/String;

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;->bones:I

    invoke-static {p3}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;->parts:Ljava/util/List;

    new-instance p1, Ljava/util/TreeSet;

    invoke-direct {p1}, Ljava/util/TreeSet;-><init>()V

    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    const/4 v0, 0x0

    if-eqz p3, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel$Part;

    iget-object p3, p3, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel$Part;->joints:[I

    array-length v1, p3

    :goto_0
    if-ge v0, v1, :cond_0

    aget v2, p3, v0

    if-ltz v2, :cond_1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    invoke-virtual {p1}, Ljava/util/TreeSet;->size()I

    move-result p2

    new-array p2, p2, [I

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;->usedBones:[I

    invoke-virtual {p1}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;->usedBones:[I

    add-int/lit8 v1, v0, 0x1

    aput p2, p3, v0

    move v0, v1

    goto :goto_1

    :cond_3
    return-void
.end method

.method static half(Ljava/io/DataInputStream;)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 22
    invoke-virtual {p0}, Ljava/io/DataInputStream;->readShort()S

    move-result p0

    invoke-static {p0}, Ljava/lang/Short;->reverseBytes(S)S

    move-result p0

    invoke-static {p0}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result p0

    return p0
.end method

.method static integer(Ljava/io/DataInputStream;)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 21
    invoke-virtual {p0}, Ljava/io/DataInputStream;->readInt()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->reverseBytes(I)I

    move-result p0

    return p0
.end method

.method static number(Ljava/io/DataInputStream;)F
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 23
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;->integer(Ljava/io/DataInputStream;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->isFinite(F)Z

    move-result v0

    if-eqz v0, :cond_0

    return p0

    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Native actor value"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static read(Ljava/io/InputStream;)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;
    .locals 25
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 26
    new-instance v0, Ljava/io/DataInputStream;

    new-instance v1, Ljava/io/BufferedInputStream;

    move-object/from16 v2, p0

    invoke-direct {v1, v2}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v0, v1}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;->integer(Ljava/io/DataInputStream;)I

    move-result v1

    const v2, 0x41355144

    if-ne v1, v2, :cond_13

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;->integer(Ljava/io/DataInputStream;)I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_13

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;->integer(Ljava/io/DataInputStream;)I

    move-result v1

    if-lt v1, v2, :cond_12

    const/16 v3, 0x100

    if-gt v1, v3, :cond_12

    const/16 v4, 0x40

    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;->text(Ljava/io/DataInputStream;I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;->integer(Ljava/io/DataInputStream;)I

    move-result v6

    if-lt v6, v2, :cond_11

    const/16 v7, 0x1000

    if-gt v6, v7, :cond_11

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 27
    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_0
    if-ge v9, v6, :cond_f

    .line 28
    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;->text(Ljava/io/DataInputStream;I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_1

    const-string v12, "[0-9a-f]{64}"

    invoke-virtual {v13, v12}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_0

    goto :goto_1

    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Native actor texture"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_1
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;->integer(Ljava/io/DataInputStream;)I

    move-result v14

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;->integer(Ljava/io/DataInputStream;)I

    move-result v12

    if-lt v14, v2, :cond_e

    if-gt v14, v3, :cond_e

    if-ltz v12, :cond_e

    add-int/lit8 v15, v14, -0x2

    const/4 v2, 0x3

    mul-int/2addr v15, v2

    if-gt v12, v15, :cond_e

    rem-int/lit8 v15, v12, 0x3

    if-nez v15, :cond_e

    const v15, 0x186a0

    sub-int/2addr v15, v14

    if-gt v10, v15, :cond_e

    add-int/2addr v10, v14

    .line 29
    mul-int/lit8 v15, v14, 0x3

    new-array v15, v15, [F

    mul-int/lit8 v3, v14, 0x2

    new-array v3, v3, [F

    mul-int/lit8 v4, v14, 0x4

    new-array v8, v4, [F

    new-array v11, v4, [F

    new-array v4, v4, [I

    .line 30
    const/4 v2, 0x0

    :goto_2
    if-ge v2, v14, :cond_b

    .line 31
    move/from16 v21, v6

    const/4 v6, 0x0

    :goto_3
    move/from16 v22, v10

    const/4 v10, 0x3

    if-ge v6, v10, :cond_2

    mul-int/lit8 v10, v2, 0x3

    add-int/2addr v10, v6

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;->number(Ljava/io/DataInputStream;)F

    move-result v18

    aput v18, v15, v10

    add-int/lit8 v6, v6, 0x1

    move/from16 v10, v22

    goto :goto_3

    :cond_2
    const/4 v6, 0x0

    :goto_4
    const/4 v10, 0x3

    if-ge v6, v10, :cond_3

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;->half(Ljava/io/DataInputStream;)I

    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    .line 32
    :cond_3
    const/4 v6, 0x0

    :goto_5
    const/4 v10, 0x4

    if-ge v6, v10, :cond_4

    mul-int/lit8 v10, v2, 0x4

    add-int/2addr v10, v6

    move-object/from16 v23, v5

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v5

    int-to-float v5, v5

    const/high16 v18, 0x41800000    # 16.0f

    div-float v5, v5, v18

    aput v5, v8, v10

    add-int/lit8 v6, v6, 0x1

    move-object/from16 v5, v23

    const/4 v10, 0x3

    goto :goto_5

    :cond_4
    move-object/from16 v23, v5

    const/4 v5, 0x0

    :goto_6
    const/4 v10, 0x2

    if-ge v5, v10, :cond_5

    mul-int/lit8 v10, v2, 0x2

    add-int/2addr v10, v5

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;->half(Ljava/io/DataInputStream;)I

    move-result v6

    int-to-short v6, v6

    int-to-float v6, v6

    const/high16 v19, 0x45800000    # 4096.0f

    div-float v6, v6, v19

    aput v6, v3, v10

    add-int/lit8 v5, v5, 0x1

    const/4 v10, 0x4

    goto :goto_6

    .line 33
    :cond_5
    const/4 v5, 0x0

    :goto_7
    const/4 v6, 0x4

    if-ge v5, v6, :cond_6

    mul-int/lit8 v6, v2, 0x4

    add-int/2addr v6, v5

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;->half(Ljava/io/DataInputStream;)I

    move-result v10

    int-to-short v10, v10

    int-to-float v10, v10

    const/high16 v19, 0x45800000    # 4096.0f

    div-float v10, v10, v19

    aput v10, v11, v6

    add-int/lit8 v5, v5, 0x1

    goto :goto_7

    .line 34
    :cond_6
    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_8
    const/4 v10, 0x4

    if-ge v6, v10, :cond_9

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;->half(Ljava/io/DataInputStream;)I

    move-result v10

    int-to-short v10, v10

    move/from16 v24, v9

    const/4 v9, -0x1

    if-lt v10, v9, :cond_8

    if-ge v10, v1, :cond_8

    mul-int/lit8 v9, v2, 0x4

    add-int/2addr v9, v6

    aput v10, v4, v9

    if-ltz v10, :cond_7

    aget v9, v11, v9

    add-float/2addr v5, v9

    :cond_7
    add-int/lit8 v6, v6, 0x1

    move/from16 v9, v24

    goto :goto_8

    :cond_8
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Native skin joint index"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_9
    move/from16 v24, v9

    const/high16 v6, 0x3f800000    # 1.0f

    sub-float/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    float-to-double v5, v5

    const-wide v9, 0x3f50624dd2f1a9fcL    # 0.001

    cmpl-double v5, v5, v9

    if-gtz v5, :cond_a

    .line 30
    add-int/lit8 v2, v2, 0x1

    move/from16 v6, v21

    move/from16 v10, v22

    move-object/from16 v5, v23

    move/from16 v9, v24

    goto/16 :goto_2

    .line 34
    :cond_a
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Native skin weight sum"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 36
    :cond_b
    move-object/from16 v23, v5

    move/from16 v21, v6

    move/from16 v24, v9

    move/from16 v22, v10

    mul-int/lit8 v2, v12, 0x2

    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->asShortBuffer()Ljava/nio/ShortBuffer;

    move-result-object v2

    const/4 v5, 0x0

    :goto_9
    if-ge v5, v12, :cond_d

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;->half(Ljava/io/DataInputStream;)I

    move-result v6

    if-ge v6, v14, :cond_c

    int-to-short v6, v6

    invoke-virtual {v2, v6}, Ljava/nio/ShortBuffer;->put(S)Ljava/nio/ShortBuffer;

    add-int/lit8 v5, v5, 0x1

    goto :goto_9

    :cond_c
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Native actor index"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_d
    const/4 v5, 0x0

    invoke-virtual {v2, v5}, Ljava/nio/ShortBuffer;->position(I)Ljava/nio/Buffer;

    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel$Part;

    move-object v12, v6

    move-object/from16 v16, v3

    move-object/from16 v17, v8

    move-object/from16 v18, v11

    move-object/from16 v19, v4

    move-object/from16 v20, v2

    invoke-direct/range {v12 .. v20}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel$Part;-><init>(Ljava/lang/String;I[F[F[F[F[ILjava/nio/ShortBuffer;)V

    invoke-interface {v7, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 27
    add-int/lit8 v9, v24, 0x1

    move/from16 v6, v21

    move/from16 v10, v22

    move-object/from16 v5, v23

    const/4 v2, 0x1

    const/16 v3, 0x100

    const/16 v4, 0x40

    goto/16 :goto_0

    .line 28
    :cond_e
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Native actor mesh bounds"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 38
    :cond_f
    move-object/from16 v23, v5

    invoke-virtual {v0}, Ljava/io/DataInputStream;->read()I

    move-result v0

    const/4 v2, -0x1

    if-ne v0, v2, :cond_10

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;

    move-object/from16 v2, v23

    invoke-direct {v0, v2, v1, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;-><init>(Ljava/lang/String;ILjava/util/List;)V

    return-object v0

    :cond_10
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Native actor trailing data"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 26
    :cond_11
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Native actor part count"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_12
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Native skeleton bounds"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_13
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Native actor format"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static text(Ljava/io/DataInputStream;I)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 24
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;->half(Ljava/io/DataInputStream;)I

    move-result v0

    if-gt v0, p1, :cond_2

    new-array p1, v0, [B

    invoke-virtual {p0, p1}, Ljava/io/DataInputStream;->readFully([B)V

    const/4 p0, 0x0

    :goto_0
    if-ge p0, v0, :cond_1

    aget-byte v1, p1, p0

    const/16 v2, 0x20

    if-lt v1, v2, :cond_0

    const/16 v2, 0x7e

    if-gt v1, v2, :cond_0

    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Native actor name"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    new-instance p0, Ljava/lang/String;

    sget-object v0, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {p0, p1, v0}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object p0

    :cond_2
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Native actor name length"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
