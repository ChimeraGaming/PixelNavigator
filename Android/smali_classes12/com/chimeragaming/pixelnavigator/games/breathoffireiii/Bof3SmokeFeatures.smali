.class final Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3SmokeFeatures;
.super Ljava/lang/Object;
.source "Bof3SmokeFeatures.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static append(Landroid/content/Context;ILcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 12
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v1, "games/breath_of_fire_iii/maps/rendering/smoke/%03d.bin"

    invoke-static {v0, v1, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3MapPack;->open(Landroid/content/Context;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    :try_start_0
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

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

    :try_start_2
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    :cond_1
    invoke-static {v0, p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3SmokeFeatures;->append([BLcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;)V

    .line 13
    return-void

    .line 12
    :catchall_0
    move-exception p2

    :try_start_3
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p2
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

.method static append([BLcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;)V
    .locals 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 16
    move-object/from16 v0, p1

    :try_start_0
    invoke-static/range {p0 .. p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    const v3, 0x31533342

    if-ne v2, v3, :cond_14

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v3

    if-ltz v2, :cond_13

    const/4 v4, 0x1

    if-gt v2, v4, :cond_13

    if-ltz v3, :cond_13

    const/16 v4, 0x100

    if-gt v3, v4, :cond_13

    .line 17
    new-instance v5, Ljava/util/ArrayList;

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;->materials:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;

    invoke-static {v6}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 18
    const/4 v6, 0x0

    move v7, v6

    :goto_0
    const/16 v8, 0xff

    const v9, 0xffff

    if-ge v7, v2, :cond_9

    .line 19
    new-instance v10, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;

    invoke-direct {v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;-><init>()V

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v11

    and-int/2addr v11, v9

    iput v11, v10, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;->key:I

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v11

    and-int/2addr v11, v9

    iput v11, v10, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;->row:I

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v11

    and-int/2addr v11, v9

    iput v11, v10, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;->col:I

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v11

    and-int/2addr v11, v9

    const/16 v12, 0x10

    if-eq v11, v12, :cond_0

    if-ne v11, v4, :cond_8

    :cond_0
    iget v12, v10, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;->row:I

    const/16 v13, 0x200

    if-ge v12, v13, :cond_8

    iget v12, v10, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;->col:I

    add-int/2addr v12, v11

    const/16 v13, 0x400

    if-gt v12, v13, :cond_8

    const/high16 v12, 0x10000

    new-array v12, v12, [B

    iput-object v12, v10, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;->pixels:[B

    iget-object v12, v10, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;->pixels:[B

    invoke-virtual {v1, v12}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    new-array v12, v11, [I

    iput-object v12, v10, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;->palette:[I

    move v12, v6

    :goto_1
    if-ge v12, v11, :cond_1

    iget-object v13, v10, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;->palette:[I

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v14

    and-int/2addr v14, v9

    aput v14, v13, v12

    add-int/lit8 v12, v12, 0x1

    goto :goto_1

    :cond_1
    iget-object v9, v10, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;->pixels:[B

    array-length v12, v9

    move v13, v6

    :goto_2
    if-ge v13, v12, :cond_3

    aget-byte v14, v9, v13

    and-int/2addr v14, v8

    if-ge v14, v11, :cond_2

    add-int/lit8 v13, v13, 0x1

    goto :goto_2

    :cond_2
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid smoke texel"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    :goto_3
    throw v0

    .line 20
    :cond_3
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    const/4 v9, 0x0

    :cond_4
    :goto_4
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_5

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;

    iget v12, v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;->key:I

    iget v13, v10, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;->key:I

    if-ne v12, v13, :cond_4

    move-object v9, v11

    goto :goto_4

    :cond_5
    if-nez v9, :cond_6

    invoke-interface {v5, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_6
    iget v8, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;->row:I

    iget v11, v10, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;->row:I

    if-ne v8, v11, :cond_7

    iget v8, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;->col:I

    iget v11, v10, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;->col:I

    if-ne v8, v11, :cond_7

    iget-object v8, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;->pixels:[B

    iget-object v11, v10, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;->pixels:[B

    invoke-static {v8, v11}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v8

    if-eqz v8, :cond_7

    iget-object v8, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;->palette:[I

    iget-object v9, v10, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;->palette:[I

    invoke-static {v8, v9}, Ljava/util/Arrays;->equals([I[I)Z

    move-result v8

    if-eqz v8, :cond_7

    .line 18
    :goto_5
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_0

    .line 20
    :cond_7
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Conflicting native smoke material"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 19
    :cond_8
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid smoke palette"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    goto :goto_3

    .line 22
    :cond_9
    new-array v2, v6, [Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;

    invoke-interface {v5, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;->materials:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;

    new-instance v2, Ljava/util/ArrayList;

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;->quads:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    invoke-direct {v2, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 23
    move v4, v6

    :goto_6
    if-ge v4, v3, :cond_11

    .line 24
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v5

    and-int/2addr v5, v9

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v7

    and-int/2addr v7, v9

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v10

    and-int/2addr v10, v9

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v11

    and-int/2addr v11, v9

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v12

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v13

    and-int/2addr v13, v9

    invoke-static {v0, v13}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures;->material(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;I)I

    move-result v13

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->get()B

    move-result v14

    and-int/2addr v14, v8

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->get()B

    move-result v15

    and-int/2addr v15, v8

    if-gt v10, v8, :cond_10

    if-gt v11, v8, :cond_10

    and-int/lit8 v16, v15, -0x71

    if-nez v16, :cond_10

    .line 25
    move v9, v6

    :goto_7
    const/16 v6, 0x8

    if-ge v9, v6, :cond_f

    .line 26
    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;

    invoke-direct {v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;-><init>()V

    const/16 v6, 0xf

    iput v6, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->type:I

    iput v10, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->smokeCol:I

    iput v11, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->smokeRow:I

    iput v12, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->smokeHeight:I

    iput v9, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->smokeLayer:I

    iput v4, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->smokeOrder:I

    move/from16 v17, v3

    const/16 v6, 0x8

    new-array v3, v6, [Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;

    iput-object v3, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->frames:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;

    .line 27
    const/4 v3, 0x0

    :goto_8
    if-ge v3, v6, :cond_e

    .line 28
    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;

    invoke-direct {v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;-><init>()V

    iput v5, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->room:I

    iput v7, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->condition:I

    iput v13, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->material:I

    move/from16 v18, v10

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->get()B

    move-result v10

    move/from16 v19, v11

    const/16 v11, 0xff

    and-int/2addr v10, v11

    iput v10, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->shade:I

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->get()B

    move-result v10

    and-int/2addr v10, v11

    iput v10, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->blend:I

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v10

    if-nez v10, :cond_d

    iget v10, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->blend:I

    and-int/lit8 v10, v10, -0x71

    if-nez v10, :cond_d

    const/16 v10, 0x14

    new-array v10, v10, [F

    iput-object v10, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->vertices:[F

    const/4 v10, 0x0

    :goto_9
    const/4 v11, 0x4

    if-ge v10, v11, :cond_c

    const/4 v11, 0x3

    :goto_a
    move/from16 v20, v12

    const/4 v12, 0x5

    if-ge v11, v12, :cond_b

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v12

    invoke-static {v12}, Ljava/lang/Float;->isFinite(F)Z

    move-result v21

    if-eqz v21, :cond_a

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->vertices:[F

    mul-int/lit8 v21, v10, 0x5

    add-int v21, v21, v11

    aput v12, v0, v21

    add-int/lit8 v11, v11, 0x1

    move-object/from16 v0, p1

    move/from16 v12, v20

    goto :goto_a

    :cond_a
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid smoke UV"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    :goto_b
    throw v0

    :cond_b
    add-int/lit8 v10, v10, 0x1

    move-object/from16 v0, p1

    move/from16 v12, v20

    const/16 v11, 0xff

    goto :goto_9

    :cond_c
    move/from16 v20, v12

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->frames:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;

    aput-object v6, v0, v3

    .line 27
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v0, p1

    move/from16 v10, v18

    move/from16 v11, v19

    move/from16 v12, v20

    const/16 v6, 0x8

    goto :goto_8

    .line 28
    :cond_d
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid native smoke frame"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    goto :goto_b

    .line 30
    :cond_e
    move/from16 v18, v10

    move/from16 v19, v11

    move/from16 v20, v12

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;-><init>()V

    iput v5, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->room:I

    iput v7, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->condition:I

    iput v13, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->material:I

    iput v14, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->shade:I

    iput v15, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->blend:I

    iget-object v3, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->frames:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;

    const/4 v6, 0x0

    aget-object v3, v3, v6

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->vertices:[F

    invoke-virtual {v3}, [F->clone()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [F

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->vertices:[F

    iput-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->runtime:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 25
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v0, p1

    move/from16 v3, v17

    move/from16 v10, v18

    move/from16 v11, v19

    move/from16 v12, v20

    const/4 v6, 0x0

    const/16 v8, 0xff

    goto/16 :goto_7

    .line 23
    :cond_f
    move/from16 v17, v3

    add-int/lit8 v4, v4, 0x1

    move-object/from16 v0, p1

    const/4 v6, 0x0

    const/16 v8, 0xff

    const v9, 0xffff

    goto/16 :goto_6

    .line 24
    :cond_10
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid native smoke source"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 33
    :cond_11
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v0

    if-nez v0, :cond_12

    const/4 v0, 0x0

    new-array v0, v0, [Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;

    invoke-interface {v2, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;

    move-object/from16 v1, p1

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;->quads:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;

    .line 34
    nop

    .line 35
    return-void

    .line 33
    :cond_12
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Trailing original smoke data"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 16
    :cond_13
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid original smoke counts"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    :goto_c
    throw v0

    :cond_14
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid original smoke header"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/nio/BufferUnderflowException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_c

    .line 34
    :catch_0
    move-exception v0

    new-instance v1, Ljava/io/IOException;

    const-string v2, "Incomplete original smoke"

    invoke-direct {v1, v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method
