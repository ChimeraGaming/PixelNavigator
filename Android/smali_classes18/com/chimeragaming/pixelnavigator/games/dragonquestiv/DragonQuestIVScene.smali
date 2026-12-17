.class final Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;
.super Ljava/lang/Object;
.source "DragonQuestIVScene.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Texture;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Store;
    }
.end annotation


# instance fields
.field final bounds:[F

.field final bytes:J

.field effects:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Source;

.field facePolicy:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy;

.field final groups:[Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;

.field final key:Ljava/lang/String;

.field textureCycles:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles;

.field final textures:[Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Texture;

.field tiles:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets$Source;

.field final world:Z


# direct methods
.method constructor <init>(Ljava/lang/String;[F[Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Texture;[Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;J)V
    .locals 8

    .line 14
    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-wide v5, p5

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;-><init>(Ljava/lang/String;[F[Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Texture;[Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;JZ)V

    return-void
.end method

.method constructor <init>(Ljava/lang/String;[F[Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Texture;[Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;JZ)V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->key:Ljava/lang/String;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->bounds:[F

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->textures:[Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Texture;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->groups:[Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;

    iput-wide p5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->bytes:J

    iput-boolean p7, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->world:Z

    return-void
.end method

.method static direct(I)Ljava/nio/ByteBuffer;
    .locals 1

    .line 16
    invoke-static {p0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p0

    return-object p0
.end method

.method static read(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 17
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->read(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;

    move-result-object p0

    return-object p0
.end method

.method static read(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;
    .locals 27
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 19
    move-object/from16 v0, p2

    const-string v1, "maps/scenes/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_13

    const-string v1, ".."

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_13

    const-string v1, ".dq4mesh"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_13

    .line 20
    new-instance v1, Ljava/io/DataInputStream;

    new-instance v2, Ljava/io/BufferedInputStream;

    new-instance v3, Ljava/util/zip/InflaterInputStream;

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "games/dragon_quest_iv/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetOpener;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/util/zip/InflaterInputStream;-><init>(Ljava/io/InputStream;)V

    const/high16 v0, 0x10000

    invoke-direct {v2, v3, v0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    invoke-direct {v1, v2}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 21
    const/16 v0, 0x8

    :try_start_0
    new-array v2, v0, [B

    invoke-virtual {v1, v2}, Ljava/io/DataInputStream;->readFully([B)V

    new-array v3, v0, [B

    fill-array-data v3, :array_0

    invoke-static {v2, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-nez v3, :cond_1

    new-array v0, v0, [B

    fill-array-data v0, :array_1

    invoke-static {v2, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Unknown native scene format"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 22
    :cond_1
    :goto_0
    const/4 v0, 0x6

    new-array v6, v0, [F

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v0, :cond_3

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readFloat()F

    move-result v5

    aput v5, v6, v4

    aget v5, v6, v4

    invoke-static {v5}, Ljava/lang/Float;->isFinite(F)Z

    move-result v5

    if-eqz v5, :cond_2

    aget v5, v6, v4

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    const v7, 0x49742400    # 1000000.0f

    cmpl-float v5, v5, v7

    if-gtz v5, :cond_2

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_2
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Invalid native scene bounds"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 23
    :cond_3
    const/4 v0, 0x0

    :goto_2
    const/4 v4, 0x3

    if-ge v0, v4, :cond_5

    aget v4, v6, v0

    add-int/lit8 v5, v0, 0x3

    aget v5, v6, v5

    cmpl-float v4, v4, v5

    if-gtz v4, :cond_4

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_4
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Invalid native scene extent"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 24
    :cond_5
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    move-result v5

    if-ltz v0, :cond_12

    const/16 v7, 0x1000

    if-gt v0, v7, :cond_12

    const/4 v8, 0x1

    if-lt v5, v8, :cond_12

    const/16 v9, 0x2000

    if-gt v5, v9, :cond_12

    .line 25
    new-array v9, v0, [Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Texture;

    new-array v10, v5, [Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 26
    const-wide/16 v11, 0x0

    const/4 v13, 0x0

    :goto_3
    const-string v14, "Native scene exceeds memory budget"

    const-wide/32 v15, 0x6000000

    if-ge v13, v0, :cond_8

    .line 27
    :try_start_1
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    move-result v4

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    move-result v2

    if-lt v4, v8, :cond_7

    if-lt v2, v8, :cond_7

    if-gt v4, v7, :cond_7

    if-gt v2, v7, :cond_7

    .line 28
    mul-int v17, v4, v2

    mul-int/lit8 v7, v17, 0x4

    move-object/from16 v18, v9

    int-to-long v8, v7

    add-long/2addr v11, v8

    cmp-long v8, v11, v15

    if-gtz v8, :cond_6

    .line 29
    new-array v8, v7, [B

    invoke-virtual {v1, v8}, Ljava/io/DataInputStream;->readFully([B)V

    invoke-static {v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->direct(I)Ljava/nio/ByteBuffer;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object v8

    const/4 v9, 0x0

    invoke-virtual {v8, v9}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Texture;

    invoke-direct {v8, v4, v2, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Texture;-><init>(IILjava/nio/ByteBuffer;)V

    aput-object v8, v18, v13

    .line 26
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v9, v18

    const/4 v4, 0x3

    const/16 v7, 0x1000

    const/4 v8, 0x1

    goto :goto_3

    .line 28
    :cond_6
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v14}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 27
    :cond_7
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Invalid native texture size"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 31
    :cond_8
    move-object/from16 v18, v9

    const/4 v9, 0x0

    :goto_4
    const/4 v2, -0x1

    if-ge v9, v5, :cond_10

    .line 32
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    move-result v4

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    move-result v7

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    move-result v8

    and-int/lit8 v21, v7, 0x1

    .line 33
    if-lt v4, v2, :cond_f

    if-ge v4, v0, :cond_f

    if-ltz v7, :cond_f

    if-eqz v3, :cond_9

    const/16 v13, 0x1f

    goto :goto_5

    :cond_9
    const/4 v13, 0x1

    :goto_5
    if-gt v7, v13, :cond_f

    const/4 v13, 0x3

    if-lt v8, v13, :cond_f

    const v13, 0x1e8480

    if-gt v8, v13, :cond_f

    rem-int/lit8 v13, v8, 0x3

    if-nez v13, :cond_f

    .line 34
    move v13, v3

    int-to-long v2, v8

    const-wide/16 v19, 0x2c

    mul-long v2, v2, v19

    add-long/2addr v11, v2

    cmp-long v19, v11, v15

    if-gtz v19, :cond_e

    .line 35
    long-to-int v2, v2

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->direct(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v2

    const/4 v3, 0x0

    :goto_6
    mul-int/lit8 v15, v8, 0xb

    if-ge v3, v15, :cond_b

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readFloat()F

    move-result v15

    invoke-static {v15}, Ljava/lang/Float;->isFinite(F)Z

    move-result v16

    if-eqz v16, :cond_a

    invoke-virtual {v2, v15}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    add-int/lit8 v3, v3, 0x1

    const-wide/32 v15, 0x6000000

    goto :goto_6

    :cond_a
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Invalid native vertex"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_b
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    new-instance v15, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;

    if-eqz v13, :cond_c

    and-int/lit8 v16, v7, 0x2

    if-eqz v16, :cond_c

    shr-int/lit8 v16, v7, 0x2

    const/16 v26, 0x3

    and-int/lit8 v16, v16, 0x3

    move/from16 v24, v16

    goto :goto_7

    :cond_c
    const/16 v26, 0x3

    const/16 v24, -0x1

    :goto_7
    if-eqz v13, :cond_d

    and-int/lit8 v7, v7, 0x10

    if-eqz v7, :cond_d

    const/16 v25, 0x1

    goto :goto_8

    :cond_d
    move/from16 v25, v3

    :goto_8
    move-object/from16 v19, v15

    move/from16 v20, v4

    move/from16 v22, v8

    move-object/from16 v23, v2

    invoke-direct/range {v19 .. v25}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;-><init>(IIILjava/nio/FloatBuffer;IZ)V

    aput-object v15, v10, v9

    .line 31
    add-int/lit8 v9, v9, 0x1

    move v3, v13

    const-wide/32 v15, 0x6000000

    goto/16 :goto_4

    .line 34
    :cond_e
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v14}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 33
    :cond_f
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Invalid native mesh group"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 37
    :cond_10
    invoke-virtual {v1}, Ljava/io/DataInputStream;->read()I

    move-result v0

    const/4 v2, -0x1

    if-ne v0, v2, :cond_11

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;

    move-object v4, v0

    move-object/from16 v5, p1

    move-object/from16 v7, v18

    move-object v8, v10

    move-wide v9, v11

    move/from16 v11, p3

    invoke-direct/range {v4 .. v11}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;-><init>(Ljava/lang/String;[F[Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Texture;[Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;JZ)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 38
    invoke-virtual {v1}, Ljava/io/DataInputStream;->close()V

    .line 37
    return-object v0

    :cond_11
    :try_start_2
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Unexpected native scene data"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 24
    :cond_12
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Invalid native scene counts"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 20
    :catchall_0
    move-exception v0

    move-object v2, v0

    :try_start_3
    invoke-virtual {v1}, Ljava/io/DataInputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_9

    :catchall_1
    move-exception v0

    move-object v1, v0

    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_9
    throw v2

    .line 19
    :cond_13
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid native scene path"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    nop

    :array_0
    .array-data 1
        0x44t
        0x51t
        0x34t
        0x4dt
        0x30t
        0x30t
        0x32t
        0x0t
    .end array-data

    :array_1
    .array-data 1
        0x44t
        0x51t
        0x34t
        0x4dt
        0x30t
        0x30t
        0x31t
        0x0t
    .end array-data
.end method
