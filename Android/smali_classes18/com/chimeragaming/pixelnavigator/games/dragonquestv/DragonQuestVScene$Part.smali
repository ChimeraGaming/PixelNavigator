.class public final Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;
.super Ljava/lang/Object;
.source "DragonQuestVScene.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Part"
.end annotation


# instance fields
.field private final auxiliary:[Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Auxiliary;

.field public final auxiliaryPackets:I

.field public final indexCount:I

.field private final indices:Ljava/nio/ShortBuffer;

.field public final material:Ljava/lang/String;

.field public final texture:Ljava/lang/String;

.field public final vertexCount:I

.field private final vertices:Ljava/nio/FloatBuffer;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;IIILjava/nio/FloatBuffer;Ljava/nio/ShortBuffer;[Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Auxiliary;)V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;->texture:Ljava/lang/String;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;->material:Ljava/lang/String;

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;->vertexCount:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;->indexCount:I

    .line 37
    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;->auxiliaryPackets:I

    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;->vertices:Ljava/nio/FloatBuffer;

    iput-object p7, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;->indices:Ljava/nio/ShortBuffer;

    iput-object p8, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;->auxiliary:[Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Auxiliary;

    .line 38
    return-void
.end method


# virtual methods
.method public indices()Ljava/nio/ShortBuffer;
    .locals 2

    .line 41
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;->indices:Ljava/nio/ShortBuffer;

    invoke-virtual {v0}, Ljava/nio/ShortBuffer;->asReadOnlyBuffer()Ljava/nio/ShortBuffer;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/nio/ShortBuffer;->position(I)Ljava/nio/Buffer;

    return-object v0
.end method

.method public vertices()Ljava/nio/FloatBuffer;
    .locals 2

    .line 40
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;->vertices:Ljava/nio/FloatBuffer;

    invoke-virtual {v0}, Ljava/nio/FloatBuffer;->asReadOnlyBuffer()Ljava/nio/FloatBuffer;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    return-object v0
.end method

.method public vertices([FLjava/nio/FloatBuffer;)Ljava/nio/FloatBuffer;
    .locals 18

    .line 43
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    if-eqz v1, :cond_10

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;->auxiliary:[Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Auxiliary;

    array-length v3, v3

    if-nez v3, :cond_0

    goto/16 :goto_b

    .line 44
    :cond_0
    if-eqz v2, :cond_f

    invoke-virtual/range {p2 .. p2}, Ljava/nio/FloatBuffer;->capacity()I

    move-result v3

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;->vertexCount:I

    mul-int/lit8 v4, v4, 0xc

    if-ne v3, v4, :cond_f

    .line 45
    const/4 v4, 0x0

    :goto_0
    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;->vertexCount:I

    mul-int/lit8 v5, v5, 0xc

    if-ge v4, v5, :cond_1

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;->vertices:Ljava/nio/FloatBuffer;

    invoke-virtual {v5, v4}, Ljava/nio/FloatBuffer;->get(I)F

    move-result v5

    invoke-virtual {v2, v4, v5}, Ljava/nio/FloatBuffer;->put(IF)Ljava/nio/FloatBuffer;

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 46
    :cond_1
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;->auxiliary:[Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Auxiliary;

    array-length v5, v4

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_1
    const/4 v8, 0x3

    const/4 v9, 0x0

    const/high16 v10, 0x45800000    # 4096.0f

    if-ge v6, v5, :cond_c

    aget-object v11, v4, v6

    .line 47
    iget v12, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Auxiliary;->channel:I

    array-length v13, v1

    if-lt v12, v13, :cond_2

    :goto_2
    goto/16 :goto_8

    :cond_2
    iget v12, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Auxiliary;->channel:I

    aget v12, v1, v12

    invoke-static {v12}, Ljava/lang/Float;->isFinite(F)Z

    move-result v13

    if-eqz v13, :cond_b

    cmpg-float v9, v12, v9

    if-gtz v9, :cond_3

    goto :goto_2

    .line 48
    :cond_3
    iget v9, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Auxiliary;->type:I

    const/4 v13, 0x2

    if-ne v9, v13, :cond_4

    goto :goto_3

    :cond_4
    move v13, v8

    :goto_3
    iget v9, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Auxiliary;->type:I

    const/4 v14, 0x1

    if-nez v9, :cond_5

    const/4 v8, 0x0

    goto :goto_4

    :cond_5
    iget v9, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Auxiliary;->type:I

    if-ne v9, v14, :cond_6

    goto :goto_4

    :cond_6
    const/4 v8, 0x6

    .line 49
    :goto_4
    const/4 v9, 0x0

    :goto_5
    iget-object v15, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Auxiliary;->indices:[I

    array-length v15, v15

    if-ge v9, v15, :cond_9

    const/4 v15, 0x0

    :goto_6
    if-ge v15, v13, :cond_8

    .line 50
    iget-object v3, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Auxiliary;->indices:[I

    aget v3, v3, v9

    mul-int/lit8 v3, v3, 0xc

    add-int/2addr v3, v8

    add-int/2addr v3, v15

    invoke-virtual {v2, v3}, Ljava/nio/FloatBuffer;->get(I)F

    move-result v16

    iget-object v14, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Auxiliary;->values:[F

    mul-int v17, v9, v13

    add-int v17, v17, v15

    aget v14, v14, v17

    mul-float/2addr v14, v12

    add-float v16, v16, v14

    .line 51
    iget v14, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Auxiliary;->type:I

    if-eqz v14, :cond_7

    mul-float v14, v16, v10

    float-to-int v14, v14

    int-to-float v14, v14

    div-float v16, v14, v10

    :cond_7
    move/from16 v14, v16

    invoke-virtual {v2, v3, v14}, Ljava/nio/FloatBuffer;->put(IF)Ljava/nio/FloatBuffer;

    .line 49
    add-int/lit8 v15, v15, 0x1

    const/4 v14, 0x1

    goto :goto_6

    :cond_8
    add-int/lit8 v9, v9, 0x1

    const/4 v14, 0x1

    goto :goto_5

    .line 53
    :cond_9
    iget v3, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Auxiliary;->type:I

    const/4 v8, 0x1

    if-ne v3, v8, :cond_a

    move v14, v8

    goto :goto_7

    :cond_a
    const/4 v14, 0x0

    :goto_7
    or-int/2addr v7, v14

    .line 46
    :goto_8
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 47
    :cond_b
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Native morph weight"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 55
    :cond_c
    if-eqz v7, :cond_e

    const/4 v1, 0x0

    :goto_9
    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;->vertexCount:I

    if-ge v1, v3, :cond_e

    .line 56
    mul-int/lit8 v3, v1, 0xc

    add-int/2addr v3, v8

    invoke-virtual {v2, v3}, Ljava/nio/FloatBuffer;->get(I)F

    move-result v4

    add-int/lit8 v5, v3, 0x1

    invoke-virtual {v2, v5}, Ljava/nio/FloatBuffer;->get(I)F

    move-result v6

    add-int/lit8 v7, v3, 0x2

    invoke-virtual {v2, v7}, Ljava/nio/FloatBuffer;->get(I)F

    move-result v11

    mul-float v12, v4, v4

    mul-float v13, v6, v6

    add-float/2addr v12, v13

    mul-float v13, v11, v11

    add-float/2addr v12, v13

    .line 57
    cmpl-float v13, v12, v9

    if-lez v13, :cond_d

    float-to-double v12, v12

    invoke-static {v12, v13}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v12

    const-wide/high16 v14, 0x3ff0000000000000L    # 1.0

    div-double/2addr v14, v12

    double-to-float v12, v14

    goto :goto_a

    :cond_d
    move v12, v9

    .line 58
    :goto_a
    mul-float/2addr v4, v12

    mul-float/2addr v4, v10

    float-to-int v4, v4

    int-to-float v4, v4

    div-float/2addr v4, v10

    invoke-virtual {v2, v3, v4}, Ljava/nio/FloatBuffer;->put(IF)Ljava/nio/FloatBuffer;

    mul-float/2addr v6, v12

    mul-float/2addr v6, v10

    float-to-int v3, v6

    int-to-float v3, v3

    div-float/2addr v3, v10

    invoke-virtual {v2, v5, v3}, Ljava/nio/FloatBuffer;->put(IF)Ljava/nio/FloatBuffer;

    mul-float/2addr v11, v12

    mul-float/2addr v11, v10

    float-to-int v3, v11

    int-to-float v3, v3

    div-float/2addr v3, v10

    invoke-virtual {v2, v7, v3}, Ljava/nio/FloatBuffer;->put(IF)Ljava/nio/FloatBuffer;

    .line 55
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 60
    :cond_e
    const/4 v1, 0x0

    invoke-virtual {v2, v1}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    return-object v2

    .line 44
    :cond_f
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Native animated vertex buffer"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 43
    :cond_10
    :goto_b
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;->vertices()Ljava/nio/FloatBuffer;

    move-result-object v1

    return-object v1
.end method
