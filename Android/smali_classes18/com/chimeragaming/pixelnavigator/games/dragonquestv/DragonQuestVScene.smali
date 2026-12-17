.class public final Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;
.super Ljava/lang/Object;
.source "DragonQuestVScene.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Palette;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Reader;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Auxiliary;
    }
.end annotation


# instance fields
.field private additive:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private framebufferOnly:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private framing:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;",
            ">;"
        }
    .end annotation
.end field

.field public final id:Ljava/lang/String;

.field public final meshes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;",
            ">;"
        }
    .end annotation
.end field

.field private final nativeLights:[B

.field private palettes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Palette;",
            ">;>;"
        }
    .end annotation
.end field

.field private final sceneColor:[F

.field private subtractive:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field public final triangleCount:I

.field public final vertexCount:I


# direct methods
.method private constructor <init>(Ljava/lang/String;Ljava/util/List;[F[BII)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;",
            ">;[F[BII)V"
        }
    .end annotation

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->additive:Ljava/util/Map;

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->subtractive:Ljava/util/Map;

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->framebufferOnly:Ljava/util/Map;

    .line 12
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->palettes:Ljava/util/Map;

    .line 79
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->id:Ljava/lang/String;

    invoke-static {p2}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->meshes:Ljava/util/List;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->meshes:Ljava/util/List;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->framing:Ljava/util/List;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->sceneColor:[F

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->nativeLights:[B

    .line 80
    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->vertexCount:I

    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->triangleCount:I

    .line 81
    return-void
.end method

.method public static read(Ljava/io/InputStream;)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;
    .locals 38
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 138
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Reader;

    move-object/from16 v1, p0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Reader;-><init>(Ljava/io/InputStream;)V

    .line 139
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Reader;->integer()I

    move-result v1

    const v2, 0x53355144

    if-ne v1, v2, :cond_11

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Reader;->integer()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_11

    .line 140
    const/16 v1, 0x1000

    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Reader;->count(I)I

    move-result v2

    if-eqz v2, :cond_10

    .line 141
    const/16 v3, 0x80

    invoke-virtual {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Reader;->name(I)Ljava/lang/String;

    move-result-object v5

    const-string v4, "[a-z0-9_]+_[0-9]+"

    invoke-virtual {v5, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_f

    .line 142
    const/4 v4, 0x4

    new-array v7, v4, [F

    const/4 v6, 0x0

    move v8, v6

    :goto_0
    if-ge v8, v4, :cond_0

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Reader;->number()F

    move-result v9

    aput v9, v7, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 143
    :cond_0
    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Reader;->count(I)I

    move-result v1

    mul-int/lit8 v1, v1, 0x50

    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Reader;->bytes(I)[B

    move-result-object v8

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 144
    move v4, v6

    move v9, v4

    move v10, v9

    :goto_1
    if-ge v4, v2, :cond_d

    .line 145
    invoke-virtual {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Reader;->name(I)Ljava/lang/String;

    move-result-object v11

    const/16 v12, 0xa

    new-array v13, v12, [Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves$Curve;

    .line 146
    move v14, v6

    :goto_2
    if-ge v14, v12, :cond_2

    .line 147
    const/high16 v15, 0x100000

    invoke-virtual {v0, v15}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Reader;->count(I)I

    move-result v15

    invoke-virtual {v0, v15}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Reader;->bytes(I)[B

    move-result-object v15

    .line 148
    :try_start_0
    array-length v12, v15

    invoke-static {v15, v6, v12}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves;->read([BII)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves$Curve;

    move-result-object v12

    aput-object v12, v13, v14

    aget-object v12, v13, v14

    iget v12, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves$Curve;->nativeBytes:I

    array-length v15, v15

    if-ne v12, v15, :cond_1

    .line 149
    nop

    .line 146
    add-int/lit8 v14, v14, 0x1

    const/16 v12, 0xa

    goto :goto_2

    .line 148
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Curve tail"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 149
    :catch_0
    move-exception v0

    new-instance v1, Ljava/io/IOException;

    const-string v2, "Native motion encoding"

    invoke-direct {v1, v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 151
    :cond_2
    const/high16 v12, 0x10000

    invoke-virtual {v0, v12}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Reader;->count(I)I

    move-result v12

    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    .line 152
    move v15, v6

    :goto_3
    if-ge v15, v12, :cond_c

    .line 153
    const/16 v6, 0x40

    invoke-virtual {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Reader;->name(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v16

    if-nez v16, :cond_4

    const-string v3, "[0-9a-f]{64}"

    invoke-virtual {v6, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_4

    :cond_3
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Native texture ID"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 154
    :cond_4
    :goto_4
    const/16 v3, 0x80

    invoke-virtual {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Reader;->name(I)Ljava/lang/String;

    move-result-object v18

    const/16 v3, 0x100

    invoke-virtual {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Reader;->count(I)I

    move-result v3

    move/from16 v25, v2

    const/16 v2, 0x2fa

    invoke-virtual {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Reader;->count(I)I

    move-result v2

    move/from16 v26, v12

    const v12, 0xffff

    invoke-virtual {v0, v12}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Reader;->count(I)I

    move-result v12

    .line 155
    if-eqz v3, :cond_b

    rem-int/lit8 v16, v2, 0x3

    if-nez v16, :cond_b

    move-object/from16 v27, v8

    add-int/lit8 v8, v3, -0x2

    move-object/from16 v28, v7

    const/4 v7, 0x0

    invoke-static {v7, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    mul-int/lit8 v8, v8, 0x3

    if-gt v2, v8, :cond_b

    .line 156
    const v7, 0x16e360

    sub-int/2addr v7, v3

    if-gt v9, v7, :cond_a

    .line 157
    mul-int/lit8 v7, v3, 0x1c

    invoke-virtual {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Reader;->bytes(I)[B

    move-result-object v7

    invoke-static {v7}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v7

    sget-object v8, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v7, v8}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v7

    .line 158
    mul-int/lit8 v8, v3, 0x30

    invoke-static {v8}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v8

    move-object/from16 v29, v5

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v5

    invoke-virtual {v8, v5}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v5

    .line 159
    const/4 v8, 0x0

    :goto_5
    if-ge v8, v3, :cond_6

    .line 160
    move/from16 v30, v4

    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v4

    move-object/from16 v31, v1

    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v1

    move-object/from16 v32, v11

    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v11

    .line 161
    invoke-static {v4}, Ljava/lang/Float;->isFinite(F)Z

    move-result v16

    if-eqz v16, :cond_5

    invoke-static {v1}, Ljava/lang/Float;->isFinite(F)Z

    move-result v16

    if-eqz v16, :cond_5

    invoke-static {v11}, Ljava/lang/Float;->isFinite(F)Z

    move-result v16

    if-eqz v16, :cond_5

    .line 162
    invoke-virtual {v5, v4}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    int-to-float v1, v1

    const/high16 v4, 0x45800000    # 4096.0f

    div-float/2addr v1, v4

    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v11

    int-to-float v11, v11

    div-float/2addr v11, v4

    move-object/from16 v33, v13

    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v13

    int-to-float v13, v13

    div-float/2addr v13, v4

    .line 163
    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->get()B

    move-result v4

    and-int/lit16 v4, v4, 0xff

    move/from16 v34, v15

    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->get()B

    move-result v15

    and-int/lit16 v15, v15, 0xff

    move/from16 v35, v10

    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->get()B

    move-result v10

    and-int/lit16 v10, v10, 0xff

    move/from16 v36, v9

    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->get()B

    move-result v9

    and-int/lit16 v9, v9, 0xff

    .line 164
    move-object/from16 v37, v14

    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v14

    int-to-float v14, v14

    const/high16 v16, 0x45800000    # 4096.0f

    div-float v14, v14, v16

    move-object/from16 v17, v6

    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v6

    int-to-float v6, v6

    div-float v6, v6, v16

    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->getShort()S

    .line 165
    invoke-virtual {v5, v1}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v1

    invoke-virtual {v1, v13}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v1

    invoke-virtual {v1, v14}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v1

    int-to-float v4, v4

    const/high16 v6, 0x43000000    # 128.0f

    div-float/2addr v4, v6

    invoke-virtual {v1, v4}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v1

    int-to-float v4, v15

    div-float/2addr v4, v6

    invoke-virtual {v1, v4}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v1

    int-to-float v4, v10

    div-float/2addr v4, v6

    invoke-virtual {v1, v4}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v1

    int-to-float v4, v9

    div-float/2addr v4, v6

    invoke-virtual {v1, v4}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    .line 159
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v6, v17

    move/from16 v4, v30

    move-object/from16 v1, v31

    move-object/from16 v11, v32

    move-object/from16 v13, v33

    move/from16 v15, v34

    move/from16 v10, v35

    move/from16 v9, v36

    move-object/from16 v14, v37

    goto/16 :goto_5

    .line 161
    :cond_5
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Nonfinite native vertex"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 167
    :cond_6
    move-object/from16 v31, v1

    move/from16 v30, v4

    move-object/from16 v17, v6

    move/from16 v36, v9

    move/from16 v35, v10

    move-object/from16 v32, v11

    move-object/from16 v33, v13

    move-object/from16 v37, v14

    move/from16 v34, v15

    const/4 v1, 0x0

    invoke-virtual {v5, v1}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    mul-int/lit8 v1, v2, 0x2

    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->asShortBuffer()Ljava/nio/ShortBuffer;

    move-result-object v1

    .line 168
    const/4 v7, 0x0

    :goto_6
    if-ge v7, v2, :cond_8

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Reader;->half()I

    move-result v4

    if-ge v4, v3, :cond_7

    int-to-short v4, v4

    invoke-virtual {v1, v4}, Ljava/nio/ShortBuffer;->put(S)Ljava/nio/ShortBuffer;

    add-int/lit8 v7, v7, 0x1

    goto :goto_6

    :cond_7
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Native vertex index"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_8
    const/4 v7, 0x0

    invoke-virtual {v1, v7}, Ljava/nio/ShortBuffer;->position(I)Ljava/nio/Buffer;

    .line 169
    new-array v4, v12, [Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Auxiliary;

    move v6, v7

    :goto_7
    if-ge v6, v12, :cond_9

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Auxiliary;->read(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Reader;I)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Auxiliary;

    move-result-object v8

    aput-object v8, v4, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_7

    .line 170
    :cond_9
    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;

    move-object/from16 v16, v6

    move/from16 v19, v3

    move/from16 v20, v2

    move/from16 v21, v12

    move-object/from16 v22, v5

    move-object/from16 v23, v1

    move-object/from16 v24, v4

    invoke-direct/range {v16 .. v24}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;-><init>(Ljava/lang/String;Ljava/lang/String;IIILjava/nio/FloatBuffer;Ljava/nio/ShortBuffer;[Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Auxiliary;)V

    move-object/from16 v1, v37

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int v9, v36, v3

    add-int v10, v35, v2

    .line 152
    add-int/lit8 v15, v34, 0x1

    move-object v14, v1

    move v6, v7

    move/from16 v2, v25

    move/from16 v12, v26

    move-object/from16 v8, v27

    move-object/from16 v7, v28

    move-object/from16 v5, v29

    move/from16 v4, v30

    move-object/from16 v1, v31

    move-object/from16 v11, v32

    move-object/from16 v13, v33

    const/16 v3, 0x80

    goto/16 :goto_3

    .line 156
    :cond_a
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Native vertex limit"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 155
    :cond_b
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Native triangle bounds"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 172
    :cond_c
    move-object/from16 v31, v1

    move/from16 v25, v2

    move/from16 v30, v4

    move-object/from16 v29, v5

    move-object/from16 v28, v7

    move-object/from16 v27, v8

    move/from16 v36, v9

    move/from16 v35, v10

    move-object/from16 v32, v11

    move-object/from16 v33, v13

    move-object v1, v14

    move v7, v6

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;

    move-object/from16 v3, v32

    move-object/from16 v4, v33

    invoke-direct {v2, v3, v1, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;-><init>(Ljava/lang/String;Ljava/util/List;[Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves$Curve;)V

    move-object/from16 v1, v31

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 144
    add-int/lit8 v4, v30, 0x1

    move/from16 v2, v25

    move-object/from16 v7, v28

    const/16 v3, 0x80

    goto/16 :goto_1

    .line 174
    :cond_d
    move-object/from16 v29, v5

    move-object/from16 v28, v7

    move-object/from16 v27, v8

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Reader;->in:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->read()I

    move-result v0

    const/4 v2, -0x1

    if-ne v0, v2, :cond_e

    .line 175
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;

    div-int/lit8 v10, v10, 0x3

    move-object v4, v0

    move-object/from16 v5, v29

    move-object v6, v1

    move-object/from16 v7, v28

    move-object/from16 v8, v27

    invoke-direct/range {v4 .. v10}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;-><init>(Ljava/lang/String;Ljava/util/List;[F[BII)V

    return-object v0

    .line 174
    :cond_e
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Native scene trailing bytes"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 141
    :cond_f
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Native scene ID"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 140
    :cond_10
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Empty native scene"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 139
    :cond_11
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Unsupported native scene format"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public bindInstances(Ljava/util/List;)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 83
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->meshes:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ne v0, v1, :cond_4

    .line 84
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->meshes:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;->name:Ljava/lang/String;

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Duplicate native instance name"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 85
    :cond_1
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 86
    const/4 v2, 0x0

    :goto_1
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_3

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;

    if-eqz v5, :cond_2

    invoke-interface {v1, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->meshes:Ljava/util/List;

    invoke-interface {v7, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;

    iget-object v7, v7, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;->parts:Ljava/util/List;

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;->access$000(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;)[Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves$Curve;

    move-result-object v5

    invoke-direct {v6, v3, v7, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;-><init>(Ljava/lang/String;Ljava/util/List;[Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves$Curve;)V

    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Native geometry instance binding"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 87
    :cond_3
    new-instance p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->id:Ljava/lang/String;

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->sceneColor:[F

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->nativeLights:[B

    iget v7, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->vertexCount:I

    iget v8, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->triangleCount:I

    move-object v2, p1

    invoke-direct/range {v2 .. v8}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;-><init>(Ljava/lang/String;Ljava/util/List;[F[BII)V

    return-object p1

    .line 83
    :cond_4
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Native instance binding count"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public framingMeshes()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;",
            ">;"
        }
    .end annotation

    .line 115
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->framing:Ljava/util/List;

    return-object v0
.end method

.method public isAdditive(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;)Z
    .locals 1

    .line 114
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->additive:Ljava/util/Map;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;->name:Ljava/lang/String;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    if-eqz p1, :cond_0

    iget-object p2, p2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;->material:Ljava/lang/String;

    invoke-interface {p1, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public isFramebufferOnly(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;)Z
    .locals 1

    .line 112
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->framebufferOnly:Ljava/util/Map;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;->name:Ljava/lang/String;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    if-eqz p1, :cond_0

    iget-object p2, p2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;->material:Ljava/lang/String;

    invoke-interface {p1, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public isSubtractive(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;)Z
    .locals 1

    .line 113
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->subtractive:Ljava/util/Map;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;->name:Ljava/lang/String;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    if-eqz p1, :cond_0

    iget-object p2, p2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;->material:Ljava/lang/String;

    invoke-interface {p1, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public nativeLights()[B
    .locals 1

    .line 118
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->nativeLights:[B

    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    return-object v0
.end method

.method public palette(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Palette;
    .locals 1

    .line 111
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->palettes:Ljava/util/Map;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;->name:Ljava/lang/String;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    iget-object p2, p2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;->material:Ljava/lang/String;

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Palette;

    :goto_0
    return-object p1
.end method

.method public sceneColor()[F
    .locals 1

    .line 117
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->sceneColor:[F

    invoke-virtual {v0}, [F->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    return-object v0
.end method

.method public useAdditiveMaterials(Ljava/util/Map;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 90
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0, p1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    .line 91
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->meshes:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;->name:Ljava/lang/String;

    invoke-interface {v0, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Set;

    if-nez v3, :cond_0

    goto :goto_0

    :cond_0
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;->parts:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_1
    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;

    iget-object v7, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;->material:Ljava/lang/String;

    invoke-interface {v3, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;->material:Ljava/lang/String;

    invoke-interface {v4, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_2
    invoke-interface {v4, v3}, Ljava/util/Set;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;->name:Ljava/lang/String;

    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4, v3}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-static {v4}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v3

    invoke-interface {p1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_3
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Native additive material binding"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 92
    :cond_4
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-static {p1}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->additive:Ljava/util/Map;

    .line 93
    return-void

    .line 92
    :cond_5
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Native additive instance binding"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public useFramebufferOnlyMaterials(Ljava/util/Map;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 100
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0, p1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    .line 101
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->meshes:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;->name:Ljava/lang/String;

    invoke-interface {v0, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Set;

    if-nez v3, :cond_0

    goto :goto_0

    :cond_0
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;->parts:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_1
    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;

    iget-object v7, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;->material:Ljava/lang/String;

    invoke-interface {v3, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;->material:Ljava/lang/String;

    invoke-interface {v4, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_2
    invoke-interface {v4, v3}, Ljava/util/Set;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;->name:Ljava/lang/String;

    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4, v3}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-static {v4}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v3

    invoke-interface {p1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_3
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Native framebuffer-only material binding"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 102
    :cond_4
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-static {p1}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->framebufferOnly:Ljava/util/Map;

    .line 103
    return-void

    .line 102
    :cond_5
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Native framebuffer-only instance binding"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public useFramingInstances(Ljava/util/Set;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 116
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->meshes:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;->name:Ljava/lang/String;

    invoke-interface {p1, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result p1

    if-ne v1, p1, :cond_2

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->framing:Ljava/util/List;

    return-void

    :cond_2
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Native framing instance"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public usePalettes(Ljava/util/Map;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Palette;",
            ">;>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 109
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0, p1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->meshes:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;->name:Ljava/lang/String;

    invoke-interface {v0, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map;

    if-nez v3, :cond_0

    goto :goto_0

    :cond_0
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;->parts:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_1
    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;

    iget-object v7, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;->material:Ljava/lang/String;

    invoke-interface {v3, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Palette;

    if-eqz v7, :cond_1

    iget-object v7, v7, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Palette;->texture:Ljava/lang/String;

    iget-object v8, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;->texture:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;->material:Ljava/lang/String;

    invoke-interface {v4, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_2
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Native palette texture identity"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    invoke-interface {v3}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Set;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;->name:Ljava/lang/String;

    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4, v3}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    invoke-static {v4}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v3

    invoke-interface {p1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_4
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Native palette material binding"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_5
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-static {p1}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->palettes:Ljava/util/Map;

    .line 110
    return-void

    .line 109
    :cond_6
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Native palette instance binding"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public useSubtractiveMaterials(Ljava/util/Map;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 95
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0, p1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    .line 96
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->meshes:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;->name:Ljava/lang/String;

    invoke-interface {v0, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Set;

    if-nez v3, :cond_0

    goto :goto_0

    :cond_0
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;->parts:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_1
    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;

    iget-object v7, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;->material:Ljava/lang/String;

    invoke-interface {v3, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-virtual {p0, v2, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->isAdditive(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;)Z

    move-result v7

    if-nez v7, :cond_2

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;->material:Ljava/lang/String;

    invoke-interface {v4, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_2
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Conflicting native blend binding"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    invoke-interface {v4, v3}, Ljava/util/Set;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;->name:Ljava/lang/String;

    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4, v3}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-static {v4}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v3

    invoke-interface {p1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_4
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Native subtractive material binding"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 97
    :cond_5
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-static {p1}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->subtractive:Ljava/util/Map;

    .line 98
    return-void

    .line 97
    :cond_6
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Native subtractive instance binding"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
