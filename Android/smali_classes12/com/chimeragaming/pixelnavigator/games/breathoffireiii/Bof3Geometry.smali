.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry;
.super Ljava/lang/Object;
.source "Bof3Geometry.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;,
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;,
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;,
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Cycle;,
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Step;,
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Rendered;
    }
.end annotation


# static fields
.field private static final DEFAULT:[S


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 104
    const/16 v0, 0x9

    new-array v0, v0, [S

    fill-array-data v0, :array_0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry;->DEFAULT:[S

    return-void

    :array_0
    .array-data 2
        0xb4cs
        -0xb50s
        0x0s
        0x5a6s
        0x5a4s
        0xdd9s
        -0x9cbs
        -0x9c7s
        0x7fes
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000([FFFF)F
    .locals 0

    .line 11
    invoke-static {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry;->projectX([FFFF)F

    move-result p0

    return p0
.end method

.method static synthetic access$100([FFFF)F
    .locals 0

    .line 11
    invoke-static {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry;->projectY([FFFF)F

    move-result p0

    return p0
.end method

.method static synthetic access$200([FFFF)F
    .locals 0

    .line 11
    invoke-static {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry;->projectDepth([FFFF)F

    move-result p0

    return p0
.end method

.method private static appendFeatures(Landroid/content/Context;ILcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 62
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v1, "games/breath_of_fire_iii/maps/rendering/features/%03d.bin"

    invoke-static {v0, v1, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3MapPack;->open(Landroid/content/Context;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    :try_start_0
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 63
    const/16 v0, 0x1000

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

    .line 64
    :try_start_2
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 65
    :cond_1
    invoke-static {v0, p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry;->appendFeatures([BLcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;)V

    .line 66
    return-void

    .line 62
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

.method static appendFeatures([BLcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;)V
    .locals 26
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 69
    move-object/from16 v0, p1

    :try_start_0
    invoke-static/range {p0 .. p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 70
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    const v3, 0x32463342

    if-ne v2, v3, :cond_19

    .line 71
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v3

    if-ltz v2, :cond_18

    const/16 v4, 0x2000

    if-gt v2, v4, :cond_18

    if-ltz v3, :cond_18

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;->quads:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;

    array-length v4, v4

    if-gt v3, v4, :cond_18

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v4

    mul-int/lit8 v5, v2, 0x48

    if-lt v4, v5, :cond_18

    .line 72
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;->quads:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;->quads:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;

    array-length v5, v5

    add-int/2addr v5, v2

    invoke-static {v4, v5}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;

    .line 73
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;->quads:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;

    array-length v4, v4

    :goto_0
    array-length v5, v2

    const/4 v6, -0x1

    const/4 v7, 0x3

    const/4 v8, 0x4

    const v9, 0xffff

    if-ge v4, v5, :cond_6

    .line 74
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;

    invoke-direct {v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;-><init>()V

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v11

    and-int/2addr v11, v9

    iput v11, v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->room:I

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v11

    and-int/2addr v9, v11

    iput v9, v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->condition:I

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v9

    iput v9, v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->blend:I

    iput v6, v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->material:I

    const/16 v6, 0x80

    iput v6, v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->shade:I

    .line 75
    iget v6, v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->blend:I

    and-int/lit8 v6, v6, -0x71

    if-nez v6, :cond_5

    .line 76
    const/16 v6, 0x14

    new-array v6, v6, [F

    iput-object v6, v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->vertices:[F

    const/4 v6, 0x0

    :goto_1
    if-ge v6, v8, :cond_2

    const/4 v9, 0x0

    :goto_2
    if-ge v9, v7, :cond_1

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v11

    invoke-static {v11}, Ljava/lang/Float;->isFinite(F)Z

    move-result v12

    if-eqz v12, :cond_0

    iget-object v12, v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->vertices:[F

    mul-int/lit8 v13, v6, 0x5

    add-int/2addr v13, v9

    aput v11, v12, v13

    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid native vertex"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 77
    :cond_2
    new-array v6, v8, [I

    iput-object v6, v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->colors:[I

    const/4 v10, 0x0

    :goto_3
    if-ge v10, v8, :cond_4

    iget-object v6, v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->colors:[I

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v7

    aput v7, v6, v10

    iget-object v6, v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->colors:[I

    aget v6, v6, v10

    const/high16 v7, -0x1000000

    and-int/2addr v6, v7

    if-nez v6, :cond_3

    add-int/lit8 v10, v10, 0x1

    goto :goto_3

    :cond_3
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid native color"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 78
    :cond_4
    aput-object v5, v2, v4

    .line 73
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    .line 75
    :cond_5
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid native blend mode"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 80
    :cond_6
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 81
    const/4 v5, 0x0

    :goto_4
    if-ge v5, v3, :cond_16

    .line 82
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v11

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v12

    and-int/2addr v12, v9

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v13

    and-int/2addr v13, v9

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v14

    and-int/2addr v14, v9

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v15

    and-int/2addr v15, v9

    .line 83
    if-ltz v11, :cond_15

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;->quads:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;

    array-length v6, v6

    if-ge v11, v6, :cond_15

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_15

    if-eqz v12, :cond_15

    if-eqz v13, :cond_15

    const/16 v6, 0x100

    if-gt v13, v6, :cond_15

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v6

    mul-int/lit8 v16, v13, 0x28

    add-int/lit8 v10, v16, 0x30

    if-lt v6, v10, :cond_15

    .line 84
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;->quads:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;

    aget-object v6, v6, v11

    iget-object v10, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->colors:[I

    if-nez v10, :cond_14

    iget v10, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->room:I

    if-ne v10, v14, :cond_14

    iget v10, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->condition:I

    if-ne v10, v15, :cond_14

    .line 85
    const/4 v10, 0x0

    :goto_5
    if-ge v10, v8, :cond_9

    const/4 v11, 0x0

    :goto_6
    if-ge v11, v7, :cond_8

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v7

    iget-object v8, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->vertices:[F

    mul-int/lit8 v17, v10, 0x5

    add-int v17, v17, v11

    aget v8, v8, v17

    invoke-static {v7, v8}, Ljava/lang/Float;->compare(FF)I

    move-result v7

    if-nez v7, :cond_7

    add-int/lit8 v11, v11, 0x1

    const/4 v7, 0x3

    const/4 v8, 0x4

    goto :goto_6

    :cond_7
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Native animation geometry mismatch"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_8
    add-int/lit8 v10, v10, 0x1

    const/4 v7, 0x3

    const/4 v8, 0x4

    goto :goto_5

    .line 86
    :cond_9
    new-array v7, v13, [Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;

    new-array v8, v13, [I

    .line 87
    const/4 v10, 0x0

    const/4 v11, 0x0

    :goto_7
    if-ge v10, v13, :cond_12

    .line 88
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v17

    move/from16 v18, v3

    and-int v3, v17, v9

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v17

    move-object/from16 v19, v4

    and-int v4, v17, v9

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->get()B

    move-result v9

    and-int/lit16 v9, v9, 0xff

    move/from16 v20, v13

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->get()B

    move-result v13

    and-int/lit16 v13, v13, 0xff

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v21

    const v17, 0xffff

    and-int v21, v21, v17

    .line 89
    move-object/from16 v22, v2

    const/4 v2, 0x0

    :goto_8
    move/from16 v23, v5

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;->materials:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;

    array-length v5, v5

    if-ge v2, v5, :cond_b

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;->materials:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;

    aget-object v5, v5, v2

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;->key:I

    if-ne v5, v4, :cond_a

    goto :goto_9

    :cond_a
    add-int/lit8 v2, v2, 0x1

    move/from16 v5, v23

    goto :goto_8

    :cond_b
    const/4 v2, -0x1

    .line 90
    :goto_9
    if-le v3, v11, :cond_11

    if-gt v3, v12, :cond_11

    if-ltz v2, :cond_11

    and-int/lit8 v4, v13, -0x71

    if-nez v4, :cond_11

    if-nez v21, :cond_11

    .line 91
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;

    invoke-direct {v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;-><init>()V

    iput v14, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->room:I

    iput v15, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->condition:I

    iput v2, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->material:I

    iput v9, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->shade:I

    iput v13, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->blend:I

    iget-object v5, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->vertices:[F

    invoke-virtual {v5}, [F->clone()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [F

    iput-object v5, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->vertices:[F

    .line 92
    const/4 v5, 0x0

    :goto_a
    const/4 v11, 0x4

    if-ge v5, v11, :cond_e

    const/4 v11, 0x3

    :goto_b
    move/from16 v21, v14

    const/4 v14, 0x5

    if-ge v11, v14, :cond_d

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v14

    invoke-static {v14}, Ljava/lang/Float;->isFinite(F)Z

    move-result v24

    if-eqz v24, :cond_c

    move/from16 v24, v15

    iget-object v15, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->vertices:[F

    mul-int/lit8 v25, v5, 0x5

    add-int v25, v25, v11

    aput v14, v15, v25

    add-int/lit8 v11, v11, 0x1

    move/from16 v14, v21

    move/from16 v15, v24

    goto :goto_b

    :cond_c
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid native animation UV"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_d
    move/from16 v24, v15

    add-int/lit8 v5, v5, 0x1

    move/from16 v14, v21

    goto :goto_a

    .line 93
    :cond_e
    move/from16 v21, v14

    move/from16 v24, v15

    if-nez v10, :cond_10

    iget v5, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->material:I

    if-ne v5, v2, :cond_f

    iget v2, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->shade:I

    if-ne v2, v9, :cond_f

    iget v2, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->blend:I

    if-ne v2, v13, :cond_f

    iget-object v2, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->vertices:[F

    iget-object v5, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->vertices:[F

    invoke-static {v2, v5}, Ljava/util/Arrays;->equals([F[F)Z

    move-result v2

    if-eqz v2, :cond_f

    goto :goto_c

    :cond_f
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Native animation first frame mismatch"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 94
    :cond_10
    :goto_c
    aput-object v4, v7, v10

    aput v3, v8, v10

    .line 87
    add-int/lit8 v10, v10, 0x1

    move v11, v3

    move/from16 v9, v17

    move/from16 v3, v18

    move-object/from16 v4, v19

    move/from16 v13, v20

    move/from16 v14, v21

    move-object/from16 v2, v22

    move/from16 v5, v23

    move/from16 v15, v24

    goto/16 :goto_7

    .line 90
    :cond_11
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid native animation frame"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 96
    :cond_12
    move-object/from16 v22, v2

    move/from16 v18, v3

    move-object/from16 v19, v4

    move/from16 v23, v5

    move/from16 v17, v9

    const/4 v2, 0x4

    if-ne v11, v12, :cond_13

    .line 97
    iput-object v7, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->frames:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;

    iput v12, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->period:I

    iput-object v8, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->ends:[I

    .line 81
    add-int/lit8 v5, v23, 0x1

    move v8, v2

    move/from16 v9, v17

    move/from16 v3, v18

    move-object/from16 v4, v19

    move-object/from16 v2, v22

    const/4 v6, -0x1

    const/4 v7, 0x3

    goto/16 :goto_4

    .line 96
    :cond_13
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Incomplete native animation period"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 84
    :cond_14
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Native animation source mismatch"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 83
    :cond_15
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid native animation binding"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 99
    :cond_16
    move-object/from16 v22, v2

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v1

    if-nez v1, :cond_17

    .line 100
    move-object/from16 v2, v22

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;->quads:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;

    .line 101
    nop

    .line 102
    return-void

    .line 99
    :cond_17
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Trailing native feature data"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 71
    :cond_18
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid native feature length"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 70
    :cond_19
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid native feature header"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catch Ljava/nio/BufferUnderflowException; {:try_start_0 .. :try_end_0} :catch_0

    .line 101
    :catch_0
    move-exception v0

    new-instance v1, Ljava/io/IOException;

    const-string v2, "Incomplete native features"

    invoke-direct {v1, v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method static camera(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;)[F
    .locals 13

    .line 106
    const/16 v0, 0x9

    new-array v1, v0, [F

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz p0, :cond_0

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->camera:[B

    if-eqz v4, :cond_0

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->camera:[B

    array-length v4, v4

    const/16 v5, 0x12

    if-ne v4, v5, :cond_0

    move v4, v2

    goto :goto_0

    :cond_0
    move v4, v3

    .line 107
    :goto_0
    move v5, v3

    :goto_1
    const/high16 v6, 0x45800000    # 4096.0f

    if-ge v5, v0, :cond_2

    if-eqz v4, :cond_1

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->camera:[B

    mul-int/lit8 v8, v5, 0x2

    invoke-static {v7, v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState;->half([BI)I

    move-result v7

    int-to-short v7, v7

    goto :goto_2

    :cond_1
    sget-object v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry;->DEFAULT:[S

    aget-short v7, v7, v5

    :goto_2
    int-to-float v7, v7

    div-float/2addr v7, v6

    aput v7, v1, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 108
    :cond_2
    move p0, v3

    :goto_3
    const/4 v5, 0x3

    if-ge p0, v5, :cond_5

    if-eqz v4, :cond_5

    .line 109
    const/4 v4, 0x0

    move v7, v3

    :goto_4
    if-ge v7, v5, :cond_3

    mul-int/lit8 v8, p0, 0x3

    add-int/2addr v8, v7

    aget v9, v1, v8

    aget v8, v1, v8

    mul-float/2addr v9, v8

    add-float/2addr v4, v9

    add-int/lit8 v7, v7, 0x1

    goto :goto_4

    :cond_3
    const v5, 0x3f4ccccd    # 0.8f

    cmpl-float v5, v4, v5

    if-lez v5, :cond_4

    const v5, 0x3f99999a    # 1.2f

    cmpg-float v4, v4, v5

    if-gez v4, :cond_4

    move v4, v2

    goto :goto_5

    :cond_4
    move v4, v3

    .line 108
    :goto_5
    add-int/lit8 p0, p0, 0x1

    goto :goto_3

    .line 111
    :cond_5
    if-eqz v4, :cond_7

    .line 112
    aget p0, v1, v3

    const/4 v4, 0x4

    aget v7, v1, v4

    const/16 v8, 0x8

    aget v9, v1, v8

    mul-float/2addr v7, v9

    const/4 v9, 0x5

    aget v10, v1, v9

    const/4 v11, 0x7

    aget v12, v1, v11

    mul-float/2addr v10, v12

    sub-float/2addr v7, v10

    mul-float/2addr p0, v7

    aget v7, v1, v2

    aget v10, v1, v5

    aget v8, v1, v8

    mul-float/2addr v10, v8

    aget v8, v1, v9

    const/4 v9, 0x6

    aget v12, v1, v9

    mul-float/2addr v8, v12

    sub-float/2addr v10, v8

    mul-float/2addr v7, v10

    sub-float/2addr p0, v7

    const/4 v7, 0x2

    aget v7, v1, v7

    aget v5, v1, v5

    aget v8, v1, v11

    mul-float/2addr v5, v8

    aget v4, v1, v4

    aget v8, v1, v9

    mul-float/2addr v4, v8

    sub-float/2addr v5, v4

    mul-float/2addr v7, v5

    add-float/2addr p0, v7

    .line 113
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const/high16 v5, 0x3f000000    # 0.5f

    cmpl-float v4, v4, v5

    if-lez v4, :cond_6

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    const/high16 v4, 0x3fc00000    # 1.5f

    cmpg-float p0, p0, v4

    if-gez p0, :cond_6

    goto :goto_6

    :cond_6
    move v2, v3

    :goto_6
    move v4, v2

    .line 115
    :cond_7
    if-nez v4, :cond_8

    move p0, v3

    :goto_7
    if-ge p0, v0, :cond_8

    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry;->DEFAULT:[S

    aget-short v2, v2, p0

    int-to-float v2, v2

    div-float/2addr v2, v6

    aput v2, v1, p0

    add-int/lit8 p0, p0, 0x1

    goto :goto_7

    .line 116
    :cond_8
    nop

    :goto_8
    if-ge v3, v0, :cond_9

    aget p0, v1, v3

    const v2, 0x3fb504f3

    mul-float/2addr p0, v2

    aput p0, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    :cond_9
    return-object v1
.end method

.method private static color([IIIIIFFF)I
    .locals 1

    .line 215
    aget p1, p0, p1

    shr-int/2addr p1, p4

    const/16 v0, 0xff

    and-int/2addr p1, v0

    int-to-float p1, p1

    mul-float/2addr p5, p1

    aget p1, p0, p2

    shr-int/2addr p1, p4

    and-int/2addr p1, v0

    int-to-float p1, p1

    mul-float/2addr p6, p1

    add-float/2addr p5, p6

    aget p0, p0, p3

    shr-int/2addr p0, p4

    and-int/2addr p0, v0

    int-to-float p0, p0

    mul-float/2addr p7, p0

    add-float/2addr p5, p7

    const p0, 0x38d1b717    # 1.0E-4f

    add-float/2addr p5, p0

    float-to-int p0, p5

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 p1, 0x0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$render$0([FLcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;)D
    .locals 6

    .line 165
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x14

    if-ge v1, v2, :cond_0

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->vertices:[F

    aget v2, v2, v1

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->vertices:[F

    add-int/lit8 v4, v1, 0x2

    aget v3, v3, v4

    iget-object v4, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->vertices:[F

    add-int/lit8 v5, v1, 0x1

    aget v4, v4, v5

    invoke-static {p0, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry;->projectDepth([FFFF)F

    move-result v2

    add-float/2addr v0, v2

    add-int/lit8 v1, v1, 0x5

    goto :goto_0

    :cond_0
    const/high16 p0, 0x3e800000    # 0.25f

    mul-float/2addr v0, p0

    float-to-double p0, v0

    return-wide p0
.end method

.method static load(Landroid/content/Context;I)Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 28
    move-object/from16 v0, p0

    move/from16 v1, p1

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "games/breath_of_fire_iii/maps/rendering/geometry/%03d.bin"

    invoke-static {v2, v4, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3MapPack;->open(Landroid/content/Context;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2

    .line 29
    :try_start_0
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 30
    const/16 v4, 0x2000

    :try_start_1
    new-array v4, v4, [B

    :goto_0
    invoke-virtual {v2, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    const/4 v6, 0x0

    if-ltz v5, :cond_0

    invoke-virtual {v3, v4, v6, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    :cond_0
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 31
    :try_start_2
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 33
    :cond_1
    :try_start_3
    invoke-static {v4}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    sget-object v3, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 34
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v3

    const v4, 0x31473342

    if-ne v3, v4, :cond_e

    .line 35
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v3

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v4

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v5

    .line 36
    if-ltz v3, :cond_d

    const/16 v7, 0x80

    if-gt v3, v7, :cond_d

    if-ltz v4, :cond_d

    const v7, 0x186a0

    if-gt v4, v7, :cond_d

    if-ltz v5, :cond_d

    const/16 v7, 0x1000

    if-gt v5, v7, :cond_d

    .line 37
    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;

    invoke-direct {v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;-><init>()V

    new-array v8, v3, [Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;

    iput-object v8, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;->materials:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;

    new-array v8, v4, [Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;

    iput-object v8, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;->quads:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;

    new-array v8, v5, [Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Cycle;

    iput-object v8, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;->cycles:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Cycle;

    .line 38
    move v8, v6

    :goto_1
    const/16 v9, 0x100

    const/16 v10, 0x10

    const v11, 0xffff

    if-ge v8, v3, :cond_4

    .line 39
    new-instance v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;

    invoke-direct {v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;-><init>()V

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v13

    and-int/2addr v13, v11

    iput v13, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;->key:I

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v13

    and-int/2addr v13, v11

    iput v13, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;->row:I

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v13

    and-int/2addr v13, v11

    iput v13, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;->col:I

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v13

    and-int/2addr v11, v13

    .line 40
    if-eq v11, v10, :cond_3

    if-ne v11, v9, :cond_2

    goto :goto_2

    :cond_2
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid palette size"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 41
    :cond_3
    :goto_2
    const/high16 v9, 0x10000

    new-array v9, v9, [B

    iput-object v9, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;->pixels:[B

    iget-object v9, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;->pixels:[B

    invoke-virtual {v2, v9}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    invoke-static {v2, v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry;->palette(Ljava/nio/ByteBuffer;I)[I

    move-result-object v9

    iput-object v9, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;->palette:[I

    iget-object v9, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;->materials:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;

    aput-object v12, v9, v8

    .line 38
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 43
    :cond_4
    move v8, v6

    :goto_3
    if-ge v8, v4, :cond_7

    .line 44
    new-instance v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;

    invoke-direct {v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;-><init>()V

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v13

    and-int/2addr v13, v11

    iput v13, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->room:I

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v13

    and-int/2addr v13, v11

    iput v13, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->condition:I

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v13

    and-int/2addr v13, v11

    iput v13, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->material:I

    .line 45
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->get()B

    move-result v13

    and-int/lit16 v13, v13, 0xff

    iput v13, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->shade:I

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->get()B

    move-result v13

    and-int/lit16 v13, v13, 0xff

    iput v13, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->blend:I

    iget v13, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->material:I

    if-ge v13, v3, :cond_6

    .line 46
    const/16 v13, 0x14

    new-array v14, v13, [F

    iput-object v14, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->vertices:[F

    move v14, v6

    :goto_4
    if-ge v14, v13, :cond_5

    iget-object v15, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->vertices:[F

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v16

    aput v16, v15, v14

    add-int/lit8 v14, v14, 0x1

    goto :goto_4

    :cond_5
    iget-object v13, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;->quads:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;

    aput-object v12, v13, v8

    .line 43
    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    .line 45
    :cond_6
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid texture reference"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 48
    :cond_7
    move v3, v6

    :goto_5
    if-ge v3, v5, :cond_b

    .line 49
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Cycle;

    invoke-direct {v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Cycle;-><init>()V

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v8

    and-int/2addr v8, v11

    iput v8, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Cycle;->period:I

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v8

    and-int/2addr v8, v11

    iput v8, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Cycle;->condition:I

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v8

    .line 50
    iget v12, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Cycle;->period:I

    if-eqz v12, :cond_a

    const/4 v12, 0x1

    if-lt v8, v12, :cond_a

    if-gt v8, v9, :cond_a

    new-array v12, v8, [Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Step;

    iput-object v12, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Cycle;->steps:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Step;

    .line 51
    move v12, v6

    :goto_6
    if-ge v12, v8, :cond_9

    .line 52
    new-instance v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Step;

    invoke-direct {v13}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Step;-><init>()V

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v14

    and-int/2addr v14, v11

    iput v14, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Step;->tick:I

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v14

    and-int/2addr v14, v11

    iput v14, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Step;->row:I

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v14

    and-int/2addr v14, v11

    iput v14, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Step;->col:I

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v14

    and-int/2addr v14, v11

    .line 53
    if-ne v14, v10, :cond_8

    invoke-static {v2, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry;->palette(Ljava/nio/ByteBuffer;I)[I

    move-result-object v14

    iput-object v14, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Step;->palette:[I

    iget-object v14, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Cycle;->steps:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Step;

    aput-object v13, v14, v12

    .line 51
    add-int/lit8 v12, v12, 0x1

    goto :goto_6

    .line 53
    :cond_8
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid palette copy"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 55
    :cond_9
    iget-object v8, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;->cycles:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Cycle;

    aput-object v4, v8, v3

    .line 48
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    .line 50
    :cond_a
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid palette cycle"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 57
    :cond_b
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v2

    if-nez v2, :cond_c

    invoke-static {v0, v1, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry;->appendFeatures(Landroid/content/Context;ILcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;)V

    invoke-static {v0, v1, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures;->append(Landroid/content/Context;ILcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;)V

    invoke-static {v0, v1, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3SmokeFeatures;->append(Landroid/content/Context;ILcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;)V

    return-object v7

    :cond_c
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Trailing original geometry data"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 36
    :cond_d
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid geometry counts"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 34
    :cond_e
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid original geometry header"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_3
    .catch Ljava/nio/BufferUnderflowException; {:try_start_3 .. :try_end_3} :catch_0

    .line 58
    :catch_0
    move-exception v0

    new-instance v1, Ljava/io/IOException;

    const-string v2, "Incomplete original geometry"

    invoke-direct {v1, v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 28
    :catchall_0
    move-exception v0

    move-object v1, v0

    :try_start_4
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_7

    :catchall_1
    move-exception v0

    move-object v3, v0

    :try_start_5
    invoke-virtual {v1, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_7
    throw v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :catchall_2
    move-exception v0

    move-object v1, v0

    if-eqz v2, :cond_f

    :try_start_6
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    goto :goto_8

    :catchall_3
    move-exception v0

    move-object v2, v0

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_f
    :goto_8
    throw v1
.end method

.method private static palette(Ljava/nio/ByteBuffer;I)[I
    .locals 4

    .line 103
    new-array v0, p1, [I

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v2

    const v3, 0xffff

    and-int/2addr v2, v3

    aput v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private static phase(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Cycle;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;)I
    .locals 5

    .line 119
    const/4 v0, 0x0

    if-nez p1, :cond_0

    move p1, v0

    goto :goto_0

    :cond_0
    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->clock:I

    int-to-long v1, p1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Cycle;->period:I

    int-to-long v3, p1

    rem-long/2addr v1, v3

    long-to-int p1, v1

    :goto_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Cycle;->steps:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Step;

    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    .line 120
    const/4 v2, -0x1

    :goto_1
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Cycle;->steps:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Step;

    array-length v3, v3

    if-ge v0, v3, :cond_2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Cycle;->steps:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Step;

    aget-object v3, v3, v0

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Step;->tick:I

    if-gt v3, p1, :cond_1

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Cycle;->steps:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Step;

    aget-object v3, v3, v0

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Step;->tick:I

    if-le v3, v2, :cond_1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Cycle;->steps:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Step;

    aget-object v1, v1, v0

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Step;->tick:I

    move v2, v1

    move v1, v0

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 121
    :cond_2
    return v1
.end method

.method private static phase(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;)I
    .locals 4

    .line 130
    if-nez p1, :cond_0

    const-wide/16 v0, 0x0

    goto :goto_0

    :cond_0
    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->clock:I

    int-to-long v0, p1

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->period:I

    int-to-long v2, p1

    rem-long/2addr v0, v2

    .line 131
    :goto_0
    const/4 p1, 0x0

    :goto_1
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->ends:[I

    array-length v2, v2

    if-ge p1, v2, :cond_2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->ends:[I

    aget v2, v2, p1

    int-to-long v2, v2

    cmp-long v2, v0, v2

    if-gez v2, :cond_1

    return p1

    :cond_1
    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    .line 132
    :cond_2
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->ends:[I

    array-length p0, p0

    add-int/lit8 p0, p0, -0x1

    return p0
.end method

.method private static projectDepth([FFFF)F
    .locals 1

    .line 136
    const/4 v0, 0x6

    aget v0, p0, v0

    mul-float/2addr v0, p1

    const/4 p1, 0x7

    aget p1, p0, p1

    mul-float/2addr p1, p2

    add-float/2addr v0, p1

    const/16 p1, 0x8

    aget p0, p0, p1

    mul-float/2addr p0, p3

    sub-float/2addr v0, p0

    neg-float p0, v0

    return p0
.end method

.method private static projectX([FFFF)F
    .locals 1

    .line 134
    const/4 v0, 0x0

    aget v0, p0, v0

    mul-float/2addr v0, p1

    const/4 p1, 0x1

    aget p1, p0, p1

    mul-float/2addr p1, p2

    add-float/2addr v0, p1

    const/4 p1, 0x2

    aget p0, p0, p1

    mul-float/2addr p0, p3

    sub-float/2addr v0, p0

    return v0
.end method

.method private static projectY([FFFF)F
    .locals 1

    .line 135
    const/4 v0, 0x3

    aget v0, p0, v0

    mul-float/2addr v0, p1

    const/4 p1, 0x4

    aget p1, p0, p1

    mul-float/2addr p1, p2

    add-float/2addr v0, p1

    const/4 p1, 0x5

    aget p0, p0, p1

    mul-float/2addr p0, p3

    sub-float/2addr v0, p0

    return v0
.end method

.method static render(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;ILcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Rendered;
    .locals 37
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 138
    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Rendered;

    invoke-direct {v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Rendered;-><init>()V

    invoke-static/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry;->camera(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;)[F

    move-result-object v4

    iput-object v4, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Rendered;->camera:[F

    iget-object v4, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Rendered;->camera:[F

    .line 139
    nop

    .line 140
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 141
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;->quads:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;

    array-length v7, v6

    const v9, -0x800001

    move v11, v9

    const/4 v12, 0x0

    const v13, 0x7f7fffff    # Float.MAX_VALUE

    const v14, 0x7f7fffff    # Float.MAX_VALUE

    :goto_0
    if-ge v12, v7, :cond_7

    aget-object v15, v6, v12

    .line 142
    iget-object v8, v15, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->runtime:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;

    if-eqz v8, :cond_0

    invoke-static {v15, v4, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures;->resolve(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;[FLcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;

    move-result-object v8

    goto :goto_1

    :cond_0
    iget-object v8, v15, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->frames:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;

    if-nez v8, :cond_1

    move-object v8, v15

    goto :goto_1

    :cond_1
    iget-object v8, v15, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->frames:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;

    invoke-static {v15, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry;->phase(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;)I

    move-result v19

    aget-object v8, v8, v19

    :goto_1
    iget v10, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->room:I

    if-eq v10, v1, :cond_2

    move-object/from16 v20, v6

    move/from16 v21, v7

    goto/16 :goto_4

    .line 143
    :cond_2
    iget-object v10, v15, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->runtime:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;

    if-eqz v10, :cond_3

    iget-object v10, v15, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->runtime:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;

    iget v10, v10, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;->type:I

    move-object/from16 v20, v6

    const/16 v6, 0xf

    if-ne v10, v6, :cond_4

    .line 144
    iget-object v6, v15, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->runtime:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;

    invoke-static {v6, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures;->smokeBounds(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;[F)[F

    move-result-object v6

    const/4 v10, 0x0

    aget v15, v6, v10

    invoke-static {v13, v15}, Ljava/lang/Math;->min(FF)F

    move-result v13

    const/4 v15, 0x1

    aget v15, v6, v15

    invoke-static {v14, v15}, Ljava/lang/Math;->min(FF)F

    move-result v14

    const/4 v15, 0x2

    aget v15, v6, v15

    invoke-static {v9, v15}, Ljava/lang/Math;->max(FF)F

    move-result v9

    const/4 v15, 0x3

    aget v6, v6, v15

    invoke-static {v11, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    .line 145
    move/from16 v21, v7

    goto :goto_3

    .line 143
    :cond_3
    move-object/from16 v20, v6

    :cond_4
    const/4 v10, 0x0

    .line 145
    move v6, v10

    :goto_2
    const/16 v15, 0x14

    if-ge v6, v15, :cond_5

    .line 146
    iget-object v15, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->vertices:[F

    aget v15, v15, v6

    iget-object v10, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->vertices:[F

    add-int/lit8 v17, v6, 0x2

    aget v10, v10, v17

    move/from16 v21, v7

    iget-object v7, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->vertices:[F

    add-int/lit8 v18, v6, 0x1

    aget v7, v7, v18

    invoke-static {v4, v15, v10, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry;->projectX([FFFF)F

    move-result v7

    iget-object v10, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->vertices:[F

    aget v10, v10, v6

    iget-object v15, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->vertices:[F

    aget v15, v15, v17

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->vertices:[F

    aget v1, v1, v18

    invoke-static {v4, v10, v15, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry;->projectY([FFFF)F

    move-result v1

    .line 147
    invoke-static {v13, v7}, Ljava/lang/Math;->min(FF)F

    move-result v13

    invoke-static {v9, v7}, Ljava/lang/Math;->max(FF)F

    move-result v9

    invoke-static {v14, v1}, Ljava/lang/Math;->min(FF)F

    move-result v14

    invoke-static {v11, v1}, Ljava/lang/Math;->max(FF)F

    move-result v11

    .line 145
    add-int/lit8 v6, v6, 0x5

    move/from16 v1, p1

    move/from16 v7, v21

    const/4 v10, 0x0

    goto :goto_2

    :cond_5
    move/from16 v21, v7

    move v6, v11

    .line 149
    :goto_3
    iget v1, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->condition:I

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState;->visible(ILcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;)Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {v5, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 141
    :cond_6
    move v11, v6

    :goto_4
    add-int/lit8 v12, v12, 0x1

    move/from16 v1, p1

    move-object/from16 v6, v20

    move/from16 v7, v21

    goto/16 :goto_0

    .line 151
    :cond_7
    const v1, 0x7f7fffff    # Float.MAX_VALUE

    cmpl-float v1, v13, v1

    if-eqz v1, :cond_16

    .line 152
    iput v13, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Rendered;->minX:F

    iput v14, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Rendered;->minY:F

    sub-float/2addr v9, v13

    sub-float/2addr v11, v14

    invoke-static {v9, v11}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v6, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const/high16 v6, 0x44920000    # 1168.0f

    div-float/2addr v6, v1

    const/high16 v1, 0x40400000    # 3.0f

    invoke-static {v1, v6}, Ljava/lang/Math;->min(FF)F

    move-result v1

    iput v1, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Rendered;->scale:F

    .line 153
    iget v1, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Rendered;->scale:F

    mul-float/2addr v9, v1

    const/high16 v1, 0x42000000    # 32.0f

    add-float/2addr v9, v1

    float-to-double v6, v9

    invoke-static {v6, v7}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v6

    double-to-int v6, v6

    iget v7, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Rendered;->scale:F

    mul-float/2addr v11, v7

    add-float/2addr v11, v1

    float-to-double v7, v11

    invoke-static {v7, v8}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v7

    double-to-int v1, v7

    .line 154
    mul-int v7, v6, v1

    new-array v8, v7, [I

    new-array v7, v7, [F

    const/high16 v9, -0x800000    # Float.NEGATIVE_INFINITY

    invoke-static {v7, v9}, Ljava/util/Arrays;->fill([FF)V

    .line 155
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;->materials:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;

    array-length v9, v9

    new-array v10, v9, [[I

    .line 156
    const/4 v11, 0x0

    :goto_5
    if-ge v11, v9, :cond_8

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;->materials:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;

    aget-object v12, v12, v11

    iget-object v12, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;->palette:[I

    invoke-virtual {v12}, [I->clone()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, [I

    aput-object v12, v10, v11

    add-int/lit8 v11, v11, 0x1

    goto :goto_5

    .line 157
    :cond_8
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;->cycles:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Cycle;

    array-length v11, v9

    const/4 v12, 0x0

    :goto_6
    if-ge v12, v11, :cond_d

    aget-object v15, v9, v12

    move-object/from16 v16, v9

    iget v9, v15, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Cycle;->condition:I

    invoke-static {v9, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState;->visible(ILcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;)Z

    move-result v9

    if-eqz v9, :cond_c

    .line 158
    iget-object v9, v15, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Cycle;->steps:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Step;

    invoke-static {v15, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry;->phase(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Cycle;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;)I

    move-result v15

    aget-object v9, v9, v15

    .line 159
    const/4 v15, 0x0

    :goto_7
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;->materials:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;

    array-length v2, v2

    if-ge v15, v2, :cond_b

    .line 160
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;->materials:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;

    aget-object v2, v2, v15

    move/from16 v20, v11

    iget v11, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;->row:I

    move/from16 p1, v1

    iget v1, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Step;->row:I

    if-eq v11, v1, :cond_9

    move/from16 v34, v6

    move-object/from16 v35, v7

    goto :goto_9

    .line 161
    :cond_9
    iget v1, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Step;->col:I

    iget v11, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;->col:I

    invoke-static {v1, v11}, Ljava/lang/Math;->max(II)I

    move-result v1

    iget v11, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Step;->col:I

    add-int/lit8 v11, v11, 0x10

    move/from16 v21, v1

    iget v1, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;->col:I

    move/from16 v34, v6

    aget-object v6, v10, v15

    array-length v6, v6

    add-int/2addr v1, v6

    invoke-static {v11, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 162
    move/from16 v6, v21

    :goto_8
    if-ge v6, v1, :cond_a

    aget-object v11, v10, v15

    move/from16 v21, v1

    iget v1, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;->col:I

    sub-int v1, v6, v1

    move-object/from16 v22, v2

    iget-object v2, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Step;->palette:[I

    move-object/from16 v35, v7

    iget v7, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Step;->col:I

    sub-int v7, v6, v7

    aget v2, v2, v7

    aput v2, v11, v1

    add-int/lit8 v6, v6, 0x1

    move/from16 v1, v21

    move-object/from16 v2, v22

    move-object/from16 v7, v35

    goto :goto_8

    :cond_a
    move-object/from16 v35, v7

    .line 159
    :goto_9
    add-int/lit8 v15, v15, 0x1

    move/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v11, v20

    move/from16 v6, v34

    move-object/from16 v7, v35

    goto :goto_7

    :cond_b
    move/from16 p1, v1

    move/from16 v34, v6

    move-object/from16 v35, v7

    move/from16 v20, v11

    goto :goto_a

    .line 157
    :cond_c
    move/from16 p1, v1

    move/from16 v34, v6

    move-object/from16 v35, v7

    move/from16 v20, v11

    :goto_a
    add-int/lit8 v12, v12, 0x1

    move/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v9, v16

    move/from16 v11, v20

    move/from16 v6, v34

    move-object/from16 v7, v35

    goto/16 :goto_6

    .line 165
    :cond_d
    move/from16 p1, v1

    move/from16 v34, v6

    move-object/from16 v35, v7

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$$ExternalSyntheticLambda0;

    invoke-direct {v1, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$$ExternalSyntheticLambda0;-><init>([F)V

    invoke-static {v1}, Ljava/util/Comparator;->comparingDouble(Ljava/util/function/ToDoubleFunction;)Ljava/util/Comparator;

    move-result-object v1

    invoke-interface {v5, v1}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 166
    const/16 v1, 0x8

    new-array v1, v1, [F

    const/4 v2, 0x4

    new-array v6, v2, [F

    .line 168
    const/4 v7, 0x0

    :goto_b
    const/4 v9, 0x2

    if-ge v7, v9, :cond_15

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_c
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_14

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;

    .line 169
    const/4 v15, 0x1

    if-ne v7, v15, :cond_e

    iget v15, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->blend:I

    and-int/lit8 v15, v15, 0x10

    if-nez v15, :cond_e

    goto :goto_c

    .line 170
    :cond_e
    const/4 v15, 0x0

    :goto_d
    if-ge v15, v2, :cond_f

    mul-int/lit8 v16, v15, 0x5

    mul-int/lit8 v17, v15, 0x2

    iget-object v2, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->vertices:[F

    aget v2, v2, v16

    iget-object v9, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->vertices:[F

    add-int/lit8 v20, v16, 0x2

    aget v9, v9, v20

    move-object/from16 v36, v5

    iget-object v5, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->vertices:[F

    add-int/lit8 v21, v16, 0x1

    aget v5, v5, v21

    invoke-static {v4, v2, v9, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry;->projectX([FFFF)F

    move-result v2

    sub-float/2addr v2, v13

    iget v5, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Rendered;->scale:F

    mul-float/2addr v2, v5

    const/high16 v5, 0x41800000    # 16.0f

    add-float/2addr v2, v5

    aput v2, v1, v17

    .line 171
    const/4 v2, 0x1

    add-int/lit8 v17, v17, 0x1

    iget-object v2, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->vertices:[F

    aget v2, v2, v16

    iget-object v9, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->vertices:[F

    aget v9, v9, v20

    iget-object v5, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->vertices:[F

    aget v5, v5, v21

    invoke-static {v4, v2, v9, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry;->projectY([FFFF)F

    move-result v2

    sub-float/2addr v2, v14

    iget v5, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Rendered;->scale:F

    mul-float/2addr v2, v5

    const/high16 v5, 0x41800000    # 16.0f

    add-float/2addr v2, v5

    aput v2, v1, v17

    .line 172
    iget-object v2, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->vertices:[F

    aget v2, v2, v16

    iget-object v5, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->vertices:[F

    aget v5, v5, v20

    iget-object v9, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->vertices:[F

    aget v9, v9, v21

    invoke-static {v4, v2, v5, v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry;->projectDepth([FFFF)F

    move-result v2

    aput v2, v6, v15

    .line 170
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v5, v36

    const/4 v2, 0x4

    const/4 v9, 0x2

    goto :goto_d

    .line 173
    :cond_f
    move-object/from16 v36, v5

    iget-object v2, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->colors:[I

    const/4 v5, 0x0

    if-nez v2, :cond_10

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;->materials:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;

    iget v9, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->material:I

    aget-object v2, v2, v9

    goto :goto_e

    :cond_10
    move-object v2, v5

    :goto_e
    iget-object v9, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->colors:[I

    if-nez v9, :cond_11

    iget v5, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->material:I

    aget-object v5, v10, v5

    .line 174
    :cond_11
    const/4 v9, 0x1

    if-ne v7, v9, :cond_12

    const/16 v33, 0x1

    goto :goto_f

    :cond_12
    const/16 v33, 0x0

    :goto_f
    const/16 v29, 0x0

    const/16 v30, 0x1

    const/16 v31, 0x2

    const/16 v32, 0x1

    move-object/from16 v20, v8

    move-object/from16 v21, v35

    move/from16 v22, v34

    move/from16 v23, p1

    move-object/from16 v24, v1

    move-object/from16 v25, v6

    move-object/from16 v26, v12

    move-object/from16 v27, v2

    move-object/from16 v28, v5

    invoke-static/range {v20 .. v33}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry;->triangle([I[FII[F[FLcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;[IIIIZZ)V

    .line 175
    const/4 v15, 0x1

    if-ne v7, v15, :cond_13

    move/from16 v33, v15

    goto :goto_10

    :cond_13
    const/16 v33, 0x0

    :goto_10
    const/16 v29, 0x1

    const/16 v30, 0x2

    const/16 v31, 0x3

    const/16 v32, 0x0

    move-object/from16 v20, v8

    move-object/from16 v21, v35

    move/from16 v22, v34

    move/from16 v23, p1

    move-object/from16 v24, v1

    move-object/from16 v25, v6

    move-object/from16 v26, v12

    move-object/from16 v27, v2

    move-object/from16 v28, v5

    invoke-static/range {v20 .. v33}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry;->triangle([I[FII[F[FLcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;[IIIIZZ)V

    .line 176
    move-object/from16 v5, v36

    const/4 v2, 0x4

    const/4 v9, 0x2

    goto/16 :goto_c

    .line 168
    :cond_14
    move-object/from16 v36, v5

    const/4 v15, 0x1

    add-int/lit8 v7, v7, 0x1

    const/4 v2, 0x4

    goto/16 :goto_b

    .line 177
    :cond_15
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    move/from16 v2, p1

    move/from16 v1, v34

    invoke-static {v8, v1, v2, v0}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Rendered;->image:Landroid/graphics/Bitmap;

    return-object v3

    .line 151
    :cond_16
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "No original geometry for room "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v2, p1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static signature(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;ILcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;)Ljava/lang/String;
    .locals 9

    .line 124
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x3a

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry;->camera(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;)[F

    move-result-object v2

    invoke-static {v2}, Ljava/util/Arrays;->toString([F)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 125
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;->cycles:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Cycle;

    array-length v3, v2

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v3, :cond_1

    aget-object v6, v2, v5

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    iget v8, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Cycle;->condition:I

    invoke-static {v8, p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState;->visible(ILcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;)Z

    move-result v8

    if-eqz v8, :cond_0

    invoke-static {v6, p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry;->phase(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Cycle;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;)I

    move-result v6

    goto :goto_1

    :cond_0
    const/4 v6, -0x1

    :goto_1
    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 126
    :cond_1
    new-instance v2, Ljava/util/TreeSet;

    invoke-direct {v2}, Ljava/util/TreeSet;-><init>()V

    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;->quads:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;

    array-length v3, p0

    :goto_2
    if-ge v4, v3, :cond_5

    aget-object v5, p0, v4

    iget v6, v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->room:I

    if-ne v6, p1, :cond_4

    iget-object v6, v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->frames:[Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;

    if-eqz v6, :cond_2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-static {v5, p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry;->phase(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;)I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :cond_2
    iget-object v6, v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->runtime:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;

    if-eqz v6, :cond_3

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->runtime:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;

    invoke-static {v7, p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures;->phaseKey(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$Feature;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;)I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :cond_3
    iget v6, v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->condition:I

    const/16 v7, 0x4001

    if-eq v6, v7, :cond_4

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->condition:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 127
    :cond_5
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_7

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState;->visible(ILcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;)Z

    move-result p1

    if-eqz p1, :cond_6

    const/16 p1, 0x31

    goto :goto_4

    :cond_6
    const/16 p1, 0x30

    :goto_4
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_3

    :cond_7
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static triangle([I[FII[F[FLcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;[IIIIZZ)V
    .locals 37

    .line 180
    move-object/from16 v0, p6

    mul-int/lit8 v1, p9, 0x2

    aget v2, p4, v1

    const/4 v9, 0x1

    add-int/2addr v1, v9

    aget v10, p4, v1

    mul-int/lit8 v1, p10, 0x2

    aget v3, p4, v1

    add-int/2addr v1, v9

    aget v1, p4, v1

    mul-int/lit8 v4, p11, 0x2

    aget v11, p4, v4

    add-int/2addr v4, v9

    aget v12, p4, v4

    .line 181
    sub-float v13, v1, v12

    sub-float v14, v2, v11

    mul-float v4, v13, v14

    sub-float v15, v11, v3

    sub-float v5, v10, v12

    mul-float/2addr v5, v15

    add-float v16, v4, v5

    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const v17, 0x38d1b717    # 1.0E-4f

    cmpg-float v4, v4, v17

    if-gez v4, :cond_0

    return-void

    .line 182
    :cond_0
    invoke-static {v3, v11}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->floor(D)D

    move-result-wide v4

    double-to-int v4, v4

    const/4 v8, 0x0

    invoke-static {v8, v4}, Ljava/lang/Math;->max(II)I

    move-result v18

    add-int/lit8 v4, p2, -0x1

    invoke-static {v3, v11}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-int v2, v2

    invoke-static {v4, v2}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 183
    invoke-static {v1, v12}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v10, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    double-to-int v2, v2

    invoke-static {v8, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    add-int/lit8 v3, p3, -0x1

    invoke-static {v1, v12}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-static {v10, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    float-to-double v4, v1

    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-int v1, v4

    invoke-static {v3, v1}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 184
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->vertices:[F

    mul-int/lit8 v3, p9, 0x5

    add-int/lit8 v4, v3, 0x3

    aget v19, v1, v4

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->vertices:[F

    add-int/lit8 v3, v3, 0x4

    aget v20, v1, v3

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->vertices:[F

    mul-int/lit8 v3, p10, 0x5

    add-int/lit8 v4, v3, 0x3

    aget v21, v1, v4

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->vertices:[F

    add-int/lit8 v3, v3, 0x4

    aget v22, v1, v3

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->vertices:[F

    mul-int/lit8 v3, p11, 0x5

    add-int/lit8 v4, v3, 0x3

    aget v23, v1, v4

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->vertices:[F

    add-int/lit8 v3, v3, 0x4

    aget v24, v1, v3

    .line 185
    move v5, v2

    :goto_0
    if-gt v5, v6, :cond_d

    move/from16 v4, v18

    :goto_1
    if-gt v4, v7, :cond_c

    .line 186
    int-to-float v1, v4

    const/high16 v2, 0x3f000000    # 0.5f

    add-float/2addr v1, v2

    sub-float/2addr v1, v11

    mul-float v3, v13, v1

    int-to-float v8, v5

    add-float/2addr v8, v2

    sub-float/2addr v8, v12

    mul-float v2, v15, v8

    add-float/2addr v3, v2

    div-float v25, v3, v16

    .line 187
    sub-float v2, v12, v10

    mul-float/2addr v2, v1

    mul-float/2addr v8, v14

    add-float/2addr v2, v8

    div-float v26, v2, v16

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float v1, v1, v25

    sub-float v27, v1, v26

    .line 188
    const/4 v1, 0x0

    cmpg-float v2, v25, v1

    if-ltz v2, :cond_a

    cmpg-float v2, v26, v1

    if-ltz v2, :cond_a

    cmpg-float v2, v27, v1

    if-ltz v2, :cond_a

    if-eqz p12, :cond_1

    cmpl-float v1, v25, v1

    if-nez v1, :cond_1

    move/from16 v32, v4

    move/from16 v30, v5

    move/from16 v31, v6

    move/from16 v33, v7

    move/from16 v34, v10

    const/4 v6, 0x0

    goto/16 :goto_6

    .line 189
    :cond_1
    mul-int v1, v5, p2

    add-int v28, v1, v4

    aget v1, p5, p9

    mul-float v1, v1, v25

    aget v2, p5, p10

    mul-float v2, v2, v26

    add-float/2addr v1, v2

    aget v2, p5, p11

    mul-float v2, v2, v27

    add-float v29, v1, v2

    .line 192
    aget v1, p1, v28

    const v2, 0x3a83126f    # 0.001f

    sub-float/2addr v1, v2

    cmpg-float v1, v29, v1

    if-gez v1, :cond_2

    move/from16 v32, v4

    move/from16 v30, v5

    move/from16 v31, v6

    move/from16 v33, v7

    move/from16 v34, v10

    const/4 v6, 0x0

    goto/16 :goto_6

    .line 193
    :cond_2
    mul-float v1, v25, v19

    mul-float v2, v26, v21

    add-float/2addr v1, v2

    mul-float v2, v27, v23

    add-float/2addr v1, v2

    add-float v1, v1, v17

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->floor(D)D

    move-result-wide v1

    double-to-int v1, v1

    const/16 v8, 0xff

    and-int/2addr v1, v8

    mul-float v2, v25, v20

    mul-float v3, v26, v22

    add-float/2addr v2, v3

    mul-float v3, v27, v24

    add-float/2addr v2, v3

    add-float v2, v2, v17

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    double-to-int v2, v2

    and-int/2addr v2, v8

    .line 194
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->colors:[I

    if-nez v3, :cond_3

    move-object/from16 v3, p7

    iget-object v9, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Material;->pixels:[B

    mul-int/lit16 v2, v2, 0x100

    add-int/2addr v2, v1

    aget-byte v1, v9, v2

    and-int/2addr v1, v8

    aget v1, p8, v1

    goto :goto_2

    :cond_3
    move-object/from16 v3, p7

    const/4 v1, 0x0

    .line 195
    :goto_2
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->colors:[I

    if-nez v2, :cond_4

    if-nez v1, :cond_4

    move/from16 v32, v4

    move/from16 v30, v5

    move/from16 v31, v6

    move/from16 v33, v7

    move/from16 v34, v10

    const/4 v6, 0x0

    goto/16 :goto_6

    .line 196
    :cond_4
    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->blend:I

    and-int/lit8 v2, v2, 0x10

    if-eqz v2, :cond_6

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->colors:[I

    if-nez v2, :cond_5

    const v2, 0x8000

    and-int/2addr v2, v1

    if-eqz v2, :cond_6

    :cond_5
    const/4 v9, 0x1

    goto :goto_3

    :cond_6
    const/4 v9, 0x0

    .line 197
    :goto_3
    move/from16 v2, p13

    if-eq v9, v2, :cond_7

    move/from16 v32, v4

    move/from16 v30, v5

    move/from16 v31, v6

    move/from16 v33, v7

    move/from16 v34, v10

    const/4 v6, 0x0

    goto/16 :goto_6

    .line 198
    :cond_7
    and-int/lit8 v30, v1, 0x1f

    shl-int/lit8 v30, v30, 0x3

    iget v8, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->shade:I

    mul-int v8, v8, v30

    div-int/lit16 v8, v8, 0x80

    move/from16 v30, v5

    const/16 v5, 0xff

    invoke-static {v5, v8}, Ljava/lang/Math;->min(II)I

    move-result v8

    shr-int/lit8 v31, v1, 0x5

    and-int/lit8 v31, v31, 0x1f

    shl-int/lit8 v31, v31, 0x3

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->shade:I

    mul-int v5, v5, v31

    div-int/lit16 v5, v5, 0x80

    move/from16 v31, v6

    const/16 v6, 0xff

    invoke-static {v6, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    shr-int/lit8 v1, v1, 0xa

    and-int/lit8 v1, v1, 0x1f

    shl-int/lit8 v1, v1, 0x3

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->shade:I

    mul-int/2addr v1, v6

    div-int/lit16 v1, v1, 0x80

    const/16 v6, 0xff

    invoke-static {v6, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 199
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->colors:[I

    if-eqz v6, :cond_8

    .line 200
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->colors:[I

    const/16 v5, 0x10

    move/from16 v2, p9

    move/from16 v3, p10

    move/from16 v32, v4

    move/from16 v4, p11

    const/16 v8, 0xff

    move/from16 v6, v25

    move/from16 v33, v7

    move/from16 v7, v26

    move/from16 v34, v10

    move v10, v8

    move/from16 v8, v27

    invoke-static/range {v1 .. v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry;->color([IIIIIFFF)I

    move-result v35

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->colors:[I

    const/16 v5, 0x8

    invoke-static/range {v1 .. v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry;->color([IIIIIFFF)I

    move-result v36

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->colors:[I

    const/4 v5, 0x0

    invoke-static/range {v1 .. v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry;->color([IIIIIFFF)I

    move-result v1

    move/from16 v8, v35

    move/from16 v5, v36

    goto :goto_4

    .line 199
    :cond_8
    move/from16 v32, v4

    move/from16 v33, v7

    move/from16 v34, v10

    const/16 v10, 0xff

    .line 202
    :goto_4
    if-eqz v9, :cond_9

    .line 203
    aget v2, p0, v28

    shr-int/lit8 v3, v2, 0x10

    and-int/2addr v3, v10

    shr-int/lit8 v4, v2, 0x8

    and-int/2addr v4, v10

    and-int/2addr v2, v10

    .line 204
    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Quad;->blend:I

    shr-int/lit8 v6, v6, 0x5

    and-int/lit8 v6, v6, 0x3

    packed-switch v6, :pswitch_data_0

    const/4 v6, 0x0

    goto :goto_5

    .line 208
    :pswitch_0
    div-int/lit8 v8, v8, 0x4

    add-int/2addr v3, v8

    invoke-static {v10, v3}, Ljava/lang/Math;->min(II)I

    move-result v8

    div-int/lit8 v5, v5, 0x4

    add-int/2addr v4, v5

    invoke-static {v10, v4}, Ljava/lang/Math;->min(II)I

    move-result v5

    div-int/lit8 v1, v1, 0x4

    add-int/2addr v2, v1

    invoke-static {v10, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v6, 0x0

    goto :goto_5

    .line 207
    :pswitch_1
    sub-int/2addr v3, v8

    const/4 v6, 0x0

    invoke-static {v6, v3}, Ljava/lang/Math;->max(II)I

    move-result v8

    sub-int/2addr v4, v5

    invoke-static {v6, v4}, Ljava/lang/Math;->max(II)I

    move-result v5

    sub-int/2addr v2, v1

    invoke-static {v6, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    goto :goto_5

    .line 206
    :pswitch_2
    const/4 v6, 0x0

    add-int/2addr v8, v3

    invoke-static {v10, v8}, Ljava/lang/Math;->min(II)I

    move-result v8

    add-int/2addr v5, v4

    invoke-static {v10, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    add-int/2addr v1, v2

    invoke-static {v10, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    goto :goto_5

    .line 205
    :pswitch_3
    const/4 v6, 0x0

    add-int/2addr v8, v3

    div-int/lit8 v8, v8, 0x2

    add-int/2addr v5, v4

    div-int/lit8 v5, v5, 0x2

    add-int/2addr v1, v2

    div-int/lit8 v1, v1, 0x2

    goto :goto_5

    .line 202
    :cond_9
    const/4 v6, 0x0

    .line 211
    :goto_5
    const/high16 v2, -0x1000000

    shl-int/lit8 v3, v8, 0x10

    or-int/2addr v2, v3

    shl-int/lit8 v3, v5, 0x8

    or-int/2addr v2, v3

    or-int/2addr v1, v2

    aput v1, p0, v28

    if-nez v9, :cond_b

    aput v29, p1, v28

    goto :goto_6

    .line 188
    :cond_a
    move/from16 v32, v4

    move/from16 v30, v5

    move/from16 v31, v6

    move/from16 v33, v7

    move/from16 v34, v10

    const/4 v6, 0x0

    .line 185
    :cond_b
    :goto_6
    add-int/lit8 v4, v32, 0x1

    move v8, v6

    move/from16 v5, v30

    move/from16 v6, v31

    move/from16 v7, v33

    move/from16 v10, v34

    const/4 v9, 0x1

    goto/16 :goto_1

    :cond_c
    move/from16 v30, v5

    move/from16 v31, v6

    move/from16 v33, v7

    move v6, v8

    move/from16 v34, v10

    add-int/lit8 v5, v30, 0x1

    move/from16 v6, v31

    const/4 v9, 0x1

    goto/16 :goto_0

    .line 213
    :cond_d
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
