.class final Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures;
.super Ljava/lang/Object;
.source "Bof3RuntimeFeatures.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;,
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$SmokeEnvelope;
    }
.end annotation


# static fields
.field private static volatile trig:[S


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static append(Landroid/content/Context;ILcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 41
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures;->trig:[S

    if-nez v0, :cond_0

    const-string v0, "native_trig.bin"

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures;->read(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v0

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures;->setTrig([B)V

    .line 42
    :cond_0
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v1, "%03d.bin"

    invoke-static {v0, v1, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures;->read(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object p0

    invoke-static {p0, p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures;->append([BLcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;)V

    .line 43
    return-void
.end method

.method static append([BLcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;)V
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 65
    move-object/from16 v0, p1

    :try_start_0
    invoke-static/range {p0 .. p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    const v3, 0x31523342

    if-ne v2, v3, :cond_16

    .line 66
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v3

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v4

    if-ltz v2, :cond_15

    const/16 v5, 0x80

    if-gt v2, v5, :cond_15

    if-ltz v3, :cond_15

    const/16 v5, 0x2000

    if-gt v3, v5, :cond_15

    if-ltz v4, :cond_15

    if-gt v4, v5, :cond_15

    .line 67
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;->materials:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;->materials:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;

    array-length v6, v6

    add-int/2addr v6, v2

    invoke-static {v5, v6}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;

    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;->materials:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;

    array-length v7, v6

    const/4 v8, 0x0

    move v9, v8

    :goto_0
    if-ge v9, v7, :cond_0

    aget-object v10, v6, v9

    iget v10, v10, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;->key:I

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v5, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    .line 68
    :cond_0
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;->materials:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;

    array-length v6, v6

    :goto_1
    array-length v7, v2

    const/16 v9, 0x100

    const v10, 0xffff

    if-ge v6, v7, :cond_6

    .line 69
    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;

    invoke-direct {v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;-><init>()V

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v11

    and-int/2addr v11, v10

    iput v11, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;->key:I

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v11

    and-int/2addr v11, v10

    iput v11, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;->row:I

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v11

    and-int/2addr v11, v10

    iput v11, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;->col:I

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v11

    and-int/2addr v11, v10

    .line 70
    iget v12, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;->key:I

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v5, v12}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_5

    iget v12, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;->row:I

    const/16 v13, 0x200

    if-ge v12, v13, :cond_5

    iget v12, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;->col:I

    add-int/2addr v12, v11

    const/16 v13, 0x400

    if-gt v12, v13, :cond_5

    const/16 v12, 0x10

    if-eq v11, v12, :cond_1

    if-ne v11, v9, :cond_5

    .line 71
    :cond_1
    const/high16 v9, 0x10000

    new-array v9, v9, [B

    iput-object v9, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;->pixels:[B

    iget-object v9, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;->pixels:[B

    invoke-virtual {v1, v9}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    new-array v9, v11, [I

    iput-object v9, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;->palette:[I

    move v9, v8

    :goto_2
    if-ge v9, v11, :cond_2

    iget-object v12, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;->palette:[I

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v13

    and-int/2addr v13, v10

    aput v13, v12, v9

    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    :cond_2
    iget-object v9, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;->pixels:[B

    array-length v10, v9

    move v12, v8

    :goto_3
    if-ge v12, v10, :cond_4

    aget-byte v13, v9, v12

    and-int/lit16 v13, v13, 0xff

    if-ge v13, v11, :cond_3

    add-int/lit8 v12, v12, 0x1

    goto :goto_3

    :cond_3
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid original runtime texel"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4
    aput-object v7, v2, v6

    .line 68
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 70
    :cond_5
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid original runtime palette"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 73
    :cond_6
    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;->materials:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;

    new-instance v2, Ljava/util/ArrayList;

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;->quads:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;

    invoke-static {v5}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    invoke-direct {v2, v5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 74
    move v5, v8

    :goto_4
    const/4 v6, 0x3

    if-ge v5, v3, :cond_d

    .line 75
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v7

    and-int/2addr v7, v10

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v11

    and-int/2addr v11, v10

    invoke-static {v1, v0, v7, v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures;->quad(Ljava/nio/ByteBuffer;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;II)Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;

    move-result-object v7

    new-instance v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;

    invoke-direct {v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;-><init>()V

    const/16 v12, 0x22

    iput v12, v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->type:I

    invoke-static {v1, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures;->floats(Ljava/nio/ByteBuffer;I)[F

    move-result-object v12

    iput-object v12, v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->anchor:[F

    new-array v12, v6, [I

    iput-object v12, v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->velocity:[I

    new-array v12, v6, [I

    iput-object v12, v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->rotation:[I

    const/16 v12, 0xc

    new-array v13, v12, [I

    iput-object v13, v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->local:[I

    .line 76
    move v13, v8

    :goto_5
    const/16 v14, 0x3ff

    if-ge v13, v6, :cond_8

    iget-object v15, v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->velocity:[I

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v16

    and-int v16, v16, v10

    aput v16, v15, v13

    iget-object v15, v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->velocity:[I

    aget v15, v15, v13

    if-gt v15, v14, :cond_7

    add-int/lit8 v13, v13, 0x1

    goto :goto_5

    :cond_7
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid native angular velocity"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 77
    :cond_8
    move v13, v8

    :goto_6
    if-ge v13, v6, :cond_a

    iget-object v15, v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->rotation:[I

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v16

    and-int v16, v16, v10

    aput v16, v15, v13

    iget-object v15, v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->rotation:[I

    aget v15, v15, v13

    if-gt v15, v14, :cond_9

    add-int/lit8 v13, v13, 0x1

    goto :goto_6

    :cond_9
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid native rotation"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 78
    :cond_a
    move v6, v8

    :goto_7
    if-ge v6, v12, :cond_c

    iget-object v13, v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->local:[I

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v14

    aput v14, v13, v6

    iget-object v13, v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->local:[I

    aget v13, v13, v6

    const/16 v14, -0x200

    if-lt v13, v14, :cond_b

    iget-object v13, v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->local:[I

    aget v13, v13, v6

    const/16 v14, 0x1ff

    if-gt v13, v14, :cond_b

    add-int/lit8 v6, v6, 0x1

    goto :goto_7

    :cond_b
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid native local vertex"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 79
    :cond_c
    invoke-static {v1, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures;->uv(Ljava/nio/ByteBuffer;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;)V

    iput-object v11, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->runtime:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;

    invoke-interface {v2, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 74
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_4

    .line 81
    :cond_d
    move v3, v8

    :goto_8
    if-ge v3, v4, :cond_13

    .line 82
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v5

    and-int/2addr v5, v10

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v7

    and-int/2addr v7, v10

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v11

    and-int/2addr v11, v10

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v12

    and-int/2addr v12, v10

    if-eqz v11, :cond_12

    if-eqz v12, :cond_12

    if-gt v12, v9, :cond_12

    .line 83
    new-instance v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;

    invoke-direct {v13}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;-><init>()V

    const/16 v14, 0x27

    iput v14, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->type:I

    iput v11, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->period:I

    invoke-static {v1, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures;->floats(Ljava/nio/ByteBuffer;I)[F

    move-result-object v14

    iput-object v14, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->anchor:[F

    new-array v14, v12, [Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;

    iput-object v14, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->frames:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;

    new-array v14, v12, [I

    iput-object v14, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->ends:[I

    const/4 v14, 0x2

    new-array v14, v14, [I

    const/4 v15, 0x1

    const/16 v16, 0x4

    aput v16, v14, v15

    aput v12, v14, v8

    sget-object v15, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    invoke-static {v15, v14}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, [[B

    iput-object v14, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->offsets:[[B

    .line 84
    move v14, v8

    move v15, v14

    :goto_9
    if-ge v14, v12, :cond_10

    .line 85
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v16

    and-int v6, v16, v10

    if-le v6, v15, :cond_f

    if-gt v6, v11, :cond_f

    invoke-static {v1, v0, v5, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures;->quad(Ljava/nio/ByteBuffer;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;II)Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;

    move-result-object v15

    iget-object v9, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->offsets:[[B

    aget-object v9, v9, v14

    invoke-virtual {v1, v9}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v9

    if-nez v9, :cond_e

    invoke-static {v1, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures;->uv(Ljava/nio/ByteBuffer;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;)V

    iget-object v9, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->frames:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;

    aput-object v15, v9, v14

    iget-object v9, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->ends:[I

    aput v6, v9, v14

    .line 84
    add-int/lit8 v14, v14, 0x1

    move v15, v6

    const/4 v6, 0x3

    const/16 v9, 0x100

    goto :goto_9

    .line 85
    :cond_e
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid native object padding"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    :goto_a
    throw v0

    :cond_f
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid native object frame duration"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    goto :goto_a

    .line 87
    :cond_10
    if-ne v15, v11, :cond_11

    iget-object v5, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->frames:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;

    aget-object v5, v5, v8

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures;->copy(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;

    move-result-object v5

    iput-object v13, v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->runtime:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 81
    add-int/lit8 v3, v3, 0x1

    const/4 v6, 0x3

    const/16 v9, 0x100

    goto/16 :goto_8

    .line 87
    :cond_11
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Incomplete native object period"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 82
    :cond_12
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid native object timing"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 89
    :cond_13
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v1

    if-nez v1, :cond_14

    new-array v1, v8, [Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;

    invoke-interface {v2, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;->quads:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;

    .line 90
    nop

    .line 91
    return-void

    .line 89
    :cond_14
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Trailing native runtime data"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 66
    :cond_15
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid native runtime counts"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 65
    :cond_16
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid native runtime header"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catch Ljava/nio/BufferUnderflowException; {:try_start_0 .. :try_end_0} :catch_0

    .line 90
    :catch_0
    move-exception v0

    new-instance v1, Ljava/io/IOException;

    const-string v2, "Incomplete native runtime objects"

    invoke-direct {v1, v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method private static copy(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;
    .locals 2

    .line 102
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;-><init>()V

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->room:I

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->room:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->condition:I

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->condition:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->material:I

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->material:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->shade:I

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->shade:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->blend:I

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->blend:I

    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->vertices:[F

    invoke-virtual {p0}, [F->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [F

    iput-object p0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->vertices:[F

    return-object v0
.end method

.method private static floats(Ljava/nio/ByteBuffer;I)[F
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 50
    new-array v0, p1, [F

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_1

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v2

    aput v2, v0, v1

    aget v2, v0, v1

    invoke-static {v2}, Ljava/lang/Float;->isFinite(F)Z

    move-result v2

    if-eqz v2, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Invalid native coordinate"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    return-object v0
.end method

.method static material(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;I)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 53
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;->materials:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;

    array-length v1, v1

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;->materials:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;

    aget-object v1, v1, v0

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;->key:I

    if-ne v1, p1, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 54
    :cond_1
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Missing original runtime material"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static matrix(III)[I
    .locals 11

    .line 93
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures;->trig:[S

    if-eqz v0, :cond_0

    and-int/lit16 p0, p0, 0xfff

    mul-int/lit8 p0, p0, 0x2

    and-int/lit16 p1, p1, 0xfff

    mul-int/lit8 p1, p1, 0x2

    and-int/lit16 p2, p2, 0xfff

    mul-int/lit8 p2, p2, 0x2

    aget-short v1, v0, p0

    add-int/lit8 p0, p0, 0x1

    aget-short p0, v0, p0

    aget-short v4, v0, p1

    add-int/lit8 p1, p1, 0x1

    aget-short p1, v0, p1

    aget-short v2, v0, p2

    add-int/lit8 p2, p2, 0x1

    aget-short p2, v0, p2

    neg-int v0, v4

    mul-int v3, p2, v0

    shr-int/lit8 v3, v3, 0xc

    mul-int/2addr v0, v2

    shr-int/lit8 v0, v0, 0xc

    .line 94
    mul-int v5, p2, p1

    shr-int/lit8 v5, v5, 0xc

    neg-int v6, v2

    mul-int/2addr v6, p1

    shr-int/lit8 v6, v6, 0xc

    mul-int v7, v2, p0

    shr-int/lit8 v7, v7, 0xc

    mul-int v8, v3, v1

    shr-int/lit8 v8, v8, 0xc

    sub-int/2addr v7, v8

    mul-int v8, p2, p0

    shr-int/lit8 v8, v8, 0xc

    mul-int v9, v0, v1

    shr-int/lit8 v9, v9, 0xc

    add-int/2addr v8, v9

    neg-int v9, p1

    mul-int/2addr v9, v1

    shr-int/lit8 v9, v9, 0xc

    mul-int/2addr v2, v1

    shr-int/lit8 v2, v2, 0xc

    mul-int/2addr v3, p0

    shr-int/lit8 v3, v3, 0xc

    add-int v10, v2, v3

    mul-int/2addr p2, v1

    shr-int/lit8 p2, p2, 0xc

    mul-int/2addr v0, p0

    shr-int/lit8 v0, v0, 0xc

    sub-int/2addr p2, v0

    mul-int/2addr p1, p0

    shr-int/lit8 p0, p1, 0xc

    move v2, v5

    move v3, v6

    move v5, v7

    move v6, v8

    move v7, v9

    move v8, v10

    move v9, p2

    move v10, p0

    filled-new-array/range {v2 .. v10}, [I

    move-result-object p0

    return-object p0

    .line 93
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Original rotation table not loaded"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static phase(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;I)I
    .locals 4

    .line 96
    int-to-long v0, p1

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->period:I

    int-to-long v2, p1

    rem-long/2addr v0, v2

    const/4 p1, 0x0

    :goto_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->ends:[I

    array-length v2, v2

    if-ge p1, v2, :cond_1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->ends:[I

    aget v2, v2, p1

    int-to-long v2, v2

    cmp-long v2, v0, v2

    if-gez v2, :cond_0

    return p1

    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->ends:[I

    array-length p0, p0

    add-int/lit8 p0, p0, -0x1

    return p0
.end method

.method static phaseKey(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;)I
    .locals 4

    .line 98
    const/4 v0, 0x0

    if-nez p1, :cond_0

    move v1, v0

    goto :goto_0

    :cond_0
    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->clock:I

    :goto_0
    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->type:I

    const/16 v3, 0xf

    if-ne v2, v3, :cond_2

    and-int/lit16 p0, v1, 0x1fff

    if-eqz p1, :cond_1

    iget-boolean v1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->randomValid:Z

    if-eqz v1, :cond_1

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->randomSeed:I

    mul-int/lit8 v0, p1, 0x1f

    :cond_1
    xor-int/2addr p0, v0

    return p0

    :cond_2
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->type:I

    const/16 v2, 0x27

    if-ne p1, v2, :cond_3

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures;->phase(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;I)I

    move-result p0

    return p0

    .line 99
    :cond_3
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->velocity:[I

    aget p1, p1, v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->velocity:[I

    const/4 v3, 0x1

    aget v2, v2, v3

    or-int/2addr p1, v2

    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->velocity:[I

    const/4 v2, 0x2

    aget p0, p0, v2

    or-int/2addr p0, p1

    if-nez p0, :cond_4

    goto :goto_1

    :cond_4
    and-int/lit16 v0, v1, 0x3ff

    :goto_1
    return v0
.end method

.method private static quad(Ljava/nio/ByteBuffer;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;II)Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 57
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;-><init>()V

    iput p2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->room:I

    iput p3, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->condition:I

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result p2

    const p3, 0xffff

    and-int/2addr p2, p3

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures;->material(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;I)I

    move-result p1

    iput p1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->material:I

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result p1

    and-int/lit16 p1, p1, 0xff

    iput p1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->shade:I

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result p0

    and-int/lit16 p0, p0, 0xff

    iput p0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->blend:I

    .line 58
    iget p0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->blend:I

    and-int/lit8 p0, p0, -0x71

    if-nez p0, :cond_0

    const/16 p0, 0x14

    new-array p0, p0, [F

    iput-object p0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->vertices:[F

    return-object v0

    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Invalid original object blending"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static read(Landroid/content/Context;Ljava/lang/String;)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 36
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "games/breath_of_fire_iii/maps/rendering/runtime/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3MapPack;->open(Landroid/content/Context;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    :try_start_0
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 37
    const/16 v0, 0x2000

    :try_start_1
    new-array v0, v0, [B

    :goto_0
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 38
    :try_start_2
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 37
    :cond_1
    return-object v0

    .line 36
    :catchall_0
    move-exception v0

    :try_start_3
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p1

    if-eqz p0, :cond_2

    :try_start_5
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_2
    throw p1
.end method

.method static resolve(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;[FLcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;
    .locals 40

    .line 105
    move-object/from16 v0, p2

    move-object/from16 v1, p0

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->runtime:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;

    const/4 v3, 0x0

    if-nez v0, :cond_0

    move v4, v3

    goto :goto_0

    :cond_0
    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->clock:I

    .line 106
    :goto_0
    iget v5, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->type:I

    const/16 v6, 0xf

    const/16 v7, 0x8

    const/4 v8, 0x3

    const/4 v9, 0x1

    if-ne v5, v6, :cond_3

    .line 107
    and-int/lit8 v1, v4, 0x7

    and-int/lit16 v4, v4, 0x1fff

    ushr-int/2addr v4, v7

    rsub-int/lit8 v4, v4, 0x10

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    iget v5, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->smokeLayer:I

    .line 108
    if-eqz v0, :cond_2

    iget-boolean v6, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->randomValid:Z

    if-eqz v6, :cond_2

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->randomSeed:I

    :goto_1
    iget v6, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->smokeOrder:I

    mul-int/2addr v6, v7

    add-int/2addr v6, v5

    add-int/2addr v6, v9

    if-ge v3, v6, :cond_1

    const v6, 0x41c64e6d

    mul-int/2addr v0, v6

    add-int/lit16 v0, v0, 0x3039

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    ushr-int/lit8 v0, v0, 0x10

    and-int/lit8 v3, v0, 0x3

    .line 109
    :cond_2
    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->frames:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;

    aget-object v0, v0, v1

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures;->copy(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;

    move-result-object v0

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->vertices:[F

    invoke-static {v2, v1, v4, v3, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures;->smokeVertices(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;III[F)V

    .line 110
    goto/16 :goto_6

    :cond_3
    iget v0, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->type:I

    const/16 v5, 0x22

    const/4 v6, 0x6

    const/4 v10, 0x7

    const/4 v11, 0x5

    const/4 v12, 0x4

    const/4 v13, 0x2

    if-ne v0, v5, :cond_5

    .line 111
    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures;->copy(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;

    move-result-object v0

    and-int/lit16 v1, v4, 0x3ff

    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->velocity:[I

    aget v4, v4, v3

    mul-int/2addr v4, v1

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->rotation:[I

    aget v5, v5, v3

    add-int/2addr v4, v5

    mul-int/2addr v4, v12

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->velocity:[I

    aget v5, v5, v9

    mul-int/2addr v5, v1

    iget-object v14, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->rotation:[I

    aget v14, v14, v9

    add-int/2addr v5, v14

    mul-int/2addr v5, v12

    iget-object v14, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->velocity:[I

    aget v14, v14, v13

    mul-int/2addr v14, v1

    iget-object v1, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->rotation:[I

    aget v1, v1, v13

    add-int/2addr v14, v1

    mul-int/2addr v14, v12

    invoke-static {v4, v5, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures;->matrix(III)[I

    move-result-object v1

    .line 112
    move v4, v3

    :goto_2
    if-ge v4, v12, :cond_4

    mul-int/lit8 v5, v4, 0x3

    iget-object v14, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->local:[I

    aget v14, v14, v5

    iget-object v15, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->local:[I

    add-int/lit8 v16, v5, 0x1

    aget v15, v15, v16

    iget-object v7, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->local:[I

    add-int/2addr v5, v13

    aget v5, v7, v5

    aget v7, v1, v3

    mul-int/2addr v7, v14

    aget v17, v1, v9

    mul-int v17, v17, v15

    add-int v7, v7, v17

    aget v17, v1, v13

    mul-int v17, v17, v5

    add-int v7, v7, v17

    int-to-float v7, v7

    const/high16 v17, 0x47000000    # 32768.0f

    div-float v7, v7, v17

    aget v18, v1, v8

    mul-int v18, v18, v14

    aget v19, v1, v12

    mul-int v19, v19, v15

    add-int v18, v18, v19

    aget v19, v1, v11

    mul-int v19, v19, v5

    add-int v11, v18, v19

    int-to-float v11, v11

    div-float v11, v11, v17

    aget v18, v1, v6

    mul-int v18, v18, v14

    aget v14, v1, v10

    mul-int/2addr v14, v15

    add-int v18, v18, v14

    const/16 v14, 0x8

    aget v15, v1, v14

    mul-int/2addr v15, v5

    add-int v5, v18, v15

    int-to-float v5, v5

    div-float v5, v5, v17

    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->vertices:[F

    mul-int/lit8 v15, v4, 0x5

    iget-object v10, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->anchor:[F

    aget v10, v10, v3

    add-float/2addr v10, v7

    aput v10, v14, v15

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->vertices:[F

    add-int/lit8 v10, v15, 0x1

    iget-object v14, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->anchor:[F

    aget v14, v14, v9

    sub-float/2addr v14, v5

    aput v14, v7, v10

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->vertices:[F

    add-int/2addr v15, v13

    iget-object v7, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->anchor:[F

    aget v7, v7, v13

    add-float/2addr v7, v11

    aput v7, v5, v15

    add-int/lit8 v4, v4, 0x1

    const/16 v7, 0x8

    const/4 v10, 0x7

    const/4 v11, 0x5

    goto :goto_2

    .line 113
    :cond_4
    goto/16 :goto_6

    .line 114
    :cond_5
    invoke-static {v2, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures;->phase(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;I)I

    move-result v0

    iget-object v1, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->frames:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;

    aget-object v1, v1, v0

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures;->copy(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;

    move-result-object v1

    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->offsets:[[B

    aget-object v0, v4, v0

    aget v4, p1, v3

    float-to-double v4, v4

    aget v7, p1, v9

    float-to-double v10, v7

    aget v7, p1, v13

    float-to-double v14, v7

    aget v7, p1, v8

    float-to-double v8, v7

    aget v7, p1, v12

    float-to-double v12, v7

    const/4 v7, 0x5

    aget v7, p1, v7

    move-wide/from16 v20, v4

    float-to-double v3, v7

    aget v5, p1, v6

    float-to-double v5, v5

    const/4 v7, 0x7

    aget v7, p1, v7

    move-object/from16 p0, v1

    move-object/from16 v17, v2

    float-to-double v1, v7

    const/16 v7, 0x8

    aget v7, p1, v7

    move-wide/from16 v22, v14

    float-to-double v14, v7

    mul-double v24, v12, v14

    mul-double v26, v3, v1

    sub-double v24, v24, v26

    mul-double v26, v20, v24

    mul-double v28, v8, v14

    mul-double/2addr v3, v5

    sub-double v30, v28, v3

    mul-double v30, v30, v10

    sub-double v26, v26, v30

    mul-double/2addr v8, v1

    mul-double/2addr v12, v5

    sub-double/2addr v8, v12

    mul-double v12, v22, v8

    add-double v26, v26, v12

    .line 115
    invoke-static/range {v26 .. v27}, Ljava/lang/Math;->abs(D)D

    move-result-wide v12

    const-wide v30, 0x3eb0c6f7a0b5ed8dL    # 1.0E-6

    cmpg-double v7, v12, v30

    if-ltz v7, :cond_9

    .line 116
    const/4 v7, 0x0

    :goto_3
    const/4 v12, 0x4

    if-ge v7, v12, :cond_8

    const/4 v13, 0x0

    aget-byte v12, v0, v13

    neg-int v12, v12

    and-int/lit8 v13, v7, 0x1

    if-eqz v13, :cond_6

    const/4 v13, 0x1

    aget-byte v16, v0, v13

    move/from16 v13, v16

    goto :goto_4

    :cond_6
    const/4 v13, 0x0

    :goto_4
    add-int/2addr v12, v13

    int-to-double v12, v12

    const-wide/high16 v30, 0x3fe2000000000000L    # 0.5625

    mul-double v12, v12, v30

    const-wide v32, 0x3ff6a09e65dc27dfL    # 1.41421356

    mul-double v12, v12, v32

    move-wide/from16 p1, v8

    const/16 v16, 0x2

    aget-byte v8, v0, v16

    neg-int v8, v8

    and-int/lit8 v9, v7, 0x2

    if-eqz v9, :cond_7

    const/4 v9, 0x3

    aget-byte v16, v0, v9

    goto :goto_5

    :cond_7
    const/4 v9, 0x3

    const/16 v16, 0x0

    :goto_5
    add-int v8, v8, v16

    move-wide/from16 v34, v10

    int-to-double v9, v8

    mul-double v9, v9, v30

    mul-double v9, v9, v32

    mul-double v30, v24, v12

    mul-double v32, v22, v1

    mul-double v36, v34, v14

    sub-double v32, v32, v36

    mul-double v32, v32, v9

    add-double v30, v30, v32

    move v11, v7

    div-double v7, v30, v26

    sub-double v30, v3, v28

    mul-double v30, v30, v12

    mul-double v32, v20, v14

    mul-double v36, v22, v5

    sub-double v32, v32, v36

    mul-double v32, v32, v9

    add-double v30, v30, v32

    move-wide/from16 v32, v3

    div-double v3, v30, v26

    move-wide/from16 v30, p1

    mul-double v12, v12, v30

    mul-double v36, v34, v5

    mul-double v38, v20, v1

    sub-double v36, v36, v38

    mul-double v36, v36, v9

    add-double v12, v12, v36

    div-double v12, v12, v26

    move-object/from16 v9, p0

    iget-object v10, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->vertices:[F

    mul-int/lit8 v16, v11, 0x5

    move-object/from16 p0, v0

    move-wide/from16 v36, v1

    move-object/from16 v0, v17

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->anchor:[F

    const/4 v2, 0x0

    aget v1, v1, v2

    double-to-float v7, v7

    add-float/2addr v1, v7

    aput v1, v10, v16

    iget-object v1, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->vertices:[F

    add-int/lit8 v7, v16, 0x1

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->anchor:[F

    const/4 v10, 0x1

    aget v8, v8, v10

    double-to-float v12, v12

    sub-float/2addr v8, v12

    aput v8, v1, v7

    iget-object v1, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->vertices:[F

    const/4 v7, 0x2

    add-int/lit8 v16, v16, 0x2

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->anchor:[F

    aget v8, v8, v7

    double-to-float v3, v3

    add-float/2addr v8, v3

    aput v8, v1, v16

    add-int/lit8 v1, v11, 0x1

    move v7, v1

    move-wide/from16 v3, v32

    move-wide/from16 v10, v34

    move-wide/from16 v1, v36

    move-object/from16 v0, p0

    move-object/from16 p0, v9

    move-wide/from16 v8, v30

    goto/16 :goto_3

    :cond_8
    move-object/from16 v9, p0

    move-object v0, v9

    .line 118
    :goto_6
    return-object v0

    .line 115
    :cond_9
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Invalid native camera basis"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static declared-synchronized setTrig([B)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-class v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures;

    monitor-enter v0

    .line 45
    :try_start_0
    array-length v1, p0

    const/16 v2, 0x4000

    if-ne v1, v2, :cond_2

    .line 46
    const/16 v1, 0x2000

    new-array v2, v1, [S

    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    sget-object v3, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p0

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v1, :cond_0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v5

    aput-short v5, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 47
    :cond_0
    aget-short p0, v2, v3

    if-nez p0, :cond_1

    const/4 p0, 0x1

    aget-short p0, v2, p0

    const/16 v1, 0x1000

    if-ne p0, v1, :cond_1

    const/16 p0, 0x800

    aget-short p0, v2, p0

    if-ne p0, v1, :cond_1

    const/16 p0, 0x801

    aget-short p0, v2, p0

    if-nez p0, :cond_1

    sput-object v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures;->trig:[S
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 48
    monitor-exit v0

    return-void

    .line 47
    :cond_1
    :try_start_1
    new-instance p0, Ljava/io/IOException;

    const-string v1, "Invalid original rotation values"

    invoke-direct {p0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 45
    :cond_2
    new-instance p0, Ljava/io/IOException;

    const-string v1, "Invalid native rotation table"

    invoke-direct {p0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 44
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static smokeBounds(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;[F)[F
    .locals 19

    .line 24
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->smokeEnvelope:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$SmokeEnvelope;

    if-eqz v2, :cond_0

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$SmokeEnvelope;->camera:[F

    invoke-static {v3, v1}, Ljava/util/Arrays;->equals([F[F)Z

    move-result v3

    if-eqz v3, :cond_0

    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$SmokeEnvelope;->bounds:[F

    return-object v0

    .line 25
    :cond_0
    const/4 v2, 0x4

    new-array v3, v2, [F

    const/4 v4, 0x0

    const v5, 0x7f7fffff    # Float.MAX_VALUE

    aput v5, v3, v4

    const/4 v6, 0x1

    aput v5, v3, v6

    const/4 v5, 0x2

    const v7, -0x800001

    aput v7, v3, v5

    const/4 v8, 0x3

    aput v7, v3, v8

    const/16 v7, 0x14

    new-array v7, v7, [F

    .line 28
    move v9, v4

    :goto_0
    const/16 v10, 0x8

    if-ge v9, v10, :cond_4

    move v10, v4

    :goto_1
    const/16 v11, 0x10

    if-gt v10, v11, :cond_3

    move v11, v4

    :goto_2
    if-gt v11, v8, :cond_2

    .line 29
    invoke-static {v0, v9, v10, v11, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures;->smokeVertices(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;III[F)V

    .line 30
    move v12, v4

    :goto_3
    if-ge v12, v2, :cond_1

    mul-int/lit8 v13, v12, 0x5

    aget v14, v1, v4

    aget v15, v7, v13

    mul-float/2addr v14, v15

    aget v15, v1, v6

    add-int/lit8 v16, v13, 0x2

    aget v17, v7, v16

    mul-float v15, v15, v17

    add-float/2addr v14, v15

    aget v15, v1, v5

    add-int/lit8 v17, v13, 0x1

    aget v18, v7, v17

    mul-float v15, v15, v18

    sub-float/2addr v14, v15

    aget v15, v1, v8

    aget v13, v7, v13

    mul-float/2addr v15, v13

    aget v13, v1, v2

    aget v16, v7, v16

    mul-float v13, v13, v16

    add-float/2addr v15, v13

    const/4 v13, 0x5

    aget v13, v1, v13

    aget v16, v7, v17

    mul-float v13, v13, v16

    sub-float/2addr v15, v13

    aget v13, v3, v4

    invoke-static {v13, v14}, Ljava/lang/Math;->min(FF)F

    move-result v13

    aput v13, v3, v4

    aget v13, v3, v6

    invoke-static {v13, v15}, Ljava/lang/Math;->min(FF)F

    move-result v13

    aput v13, v3, v6

    aget v13, v3, v5

    invoke-static {v13, v14}, Ljava/lang/Math;->max(FF)F

    move-result v13

    aput v13, v3, v5

    aget v13, v3, v8

    invoke-static {v13, v15}, Ljava/lang/Math;->max(FF)F

    move-result v13

    aput v13, v3, v8

    add-int/lit8 v12, v12, 0x1

    goto :goto_3

    .line 28
    :cond_1
    add-int/lit8 v11, v11, 0x3

    goto :goto_2

    :cond_2
    add-int/lit8 v10, v10, 0x10

    goto :goto_1

    :cond_3
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    .line 32
    :cond_4
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$SmokeEnvelope;

    invoke-direct {v2, v1, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$SmokeEnvelope;-><init>([F[F)V

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->smokeEnvelope:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$SmokeEnvelope;

    return-object v3
.end method

.method private static smokeVertices(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;III[F)V
    .locals 7

    .line 19
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->smokeLayer:I

    add-int/lit8 v1, v0, 0x1

    mul-int/lit8 v1, v1, 0x20

    mul-int/lit8 v2, p1, 0x4

    add-int/2addr v1, v2

    add-int/2addr v1, p3

    mul-int/lit8 p3, v0, 0x8

    add-int/2addr p3, p1

    mul-int/2addr p3, p2

    div-int/lit8 p3, p3, 0xa

    .line 20
    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->smokeCol:I

    add-int/lit16 p2, p2, -0x81

    mul-int/lit16 p2, p2, 0x80

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->smokeRow:I

    add-int/lit8 v2, v2, -0x80

    mul-int/lit16 v2, v2, 0x80

    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->smokeHeight:I

    neg-int p0, p0

    div-int/lit8 p0, p0, 0x2

    mul-int/lit8 p1, p1, 0x8

    sub-int/2addr p0, p1

    mul-int/lit8 v0, v0, 0x40

    sub-int/2addr p0, v0

    .line 21
    const/4 p1, 0x0

    :goto_0
    const/4 v0, 0x4

    if-ge p1, v0, :cond_2

    and-int/lit8 v0, p1, 0x1

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_1

    :cond_0
    neg-int v0, v1

    :goto_1
    add-int/2addr v0, p2

    add-int/2addr v0, p3

    int-to-short v0, v0

    and-int/lit8 v3, p1, 0x2

    if-eqz v3, :cond_1

    move v3, v1

    goto :goto_2

    :cond_1
    neg-int v3, v1

    :goto_2
    add-int/2addr v3, v2

    sub-int/2addr v3, p3

    int-to-short v3, v3

    mul-int/lit8 v4, p1, 0x5

    add-int/lit16 v0, v0, 0x4040

    int-to-float v0, v0

    const/high16 v5, 0x41000000    # 8.0f

    div-float/2addr v0, v5

    aput v0, p4, v4

    add-int/lit8 v0, v4, 0x1

    int-to-short v6, p0

    neg-int v6, v6

    int-to-float v6, v6

    div-float/2addr v6, v5

    aput v6, p4, v0

    add-int/lit8 v4, v4, 0x2

    add-int/lit16 v3, v3, 0x4040

    int-to-float v0, v3

    div-float/2addr v0, v5

    aput v0, p4, v4

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 22
    :cond_2
    return-void
.end method

.method private static uv(Ljava/nio/ByteBuffer;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 61
    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x4

    if-ge v0, v1, :cond_2

    const/4 v1, 0x3

    :goto_1
    const/4 v2, 0x5

    if-ge v1, v2, :cond_1

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->isFinite(F)Z

    move-result v3

    if-eqz v3, :cond_0

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->vertices:[F

    mul-int/lit8 v4, v0, 0x5

    add-int/2addr v4, v1

    aput v2, v3, v4

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Invalid native object UV"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 62
    :cond_2
    return-void
.end method
