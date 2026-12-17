.class public final Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;
.super Ljava/lang/Object;
.source "DragonQuestVActors.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Models;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Memory;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Discovery;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneSource;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Selection;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Cached;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Actor;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneMesh;
    }
.end annotation


# instance fields
.field baseLights:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights;

.field head:I

.field lighting:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting;

.field materials:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;

.field final models:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Models;

.field nodes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;",
            ">;"
        }
    .end annotation
.end field

.field scene:I

.field sceneId:Ljava/lang/String;

.field sceneMeshes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneMesh;",
            ">;"
        }
    .end annotation
.end field

.field sceneSources:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneSource;",
            ">;"
        }
    .end annotation
.end field

.field textureFrames:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames;


# direct methods
.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Models;)V
    .locals 1

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->lighting:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->baseLights:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->materials:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->textureFrames:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames;

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->sceneSources:Ljava/util/List;

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->sceneMeshes:Ljava/util/List;

    const-string v0, ""

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->sceneId:Ljava/lang/String;

    .line 39
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->models:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Models;

    return-void
.end method

.method static address(II)Z
    .locals 1

    .line 41
    const/high16 v0, 0x100000

    if-lt p0, v0, :cond_0

    if-ltz p1, :cond_0

    const/high16 v0, 0x2000000

    sub-int/2addr v0, p1

    if-gt p0, v0, :cond_0

    and-int/lit8 p0, p0, 0x3

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static morphWeight([BI)F
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 85
    if-ltz p1, :cond_3

    array-length v0, p0

    add-int/lit8 v0, v0, -0x2c

    if-gt p1, v0, :cond_3

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->word([BI)I

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 86
    :cond_0
    add-int/lit8 v0, p1, 0x20

    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p1, 0x21

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    add-int/lit8 v1, p1, 0x22

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    add-int/lit8 v2, p1, 0x23

    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x8

    or-int/2addr v1, v2

    .line 87
    add-int/lit8 v2, p1, 0x18

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->word([BI)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    add-int/lit8 p1, p1, 0x8

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->word([BI)I

    move-result p0

    int-to-float p0, p0

    const/high16 p1, 0x39800000

    mul-float/2addr p0, p1

    if-lez v0, :cond_1

    if-ge v1, v0, :cond_1

    int-to-float p1, v1

    int-to-float v0, v0

    div-float/2addr p1, v0

    goto :goto_0

    :cond_1
    const/high16 p1, 0x3f800000    # 1.0f

    .line 88
    :goto_0
    sub-float/2addr p0, v2

    mul-float/2addr p0, p1

    add-float/2addr p0, v2

    invoke-static {p0}, Ljava/lang/Float;->isFinite(F)Z

    move-result p1

    if-eqz p1, :cond_2

    return p0

    :cond_2
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Native morph channel value"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 85
    :cond_3
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Native morph record bounds"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static word([BI)I
    .locals 2

    .line 40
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


# virtual methods
.method discover(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Memory;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;)V
    .locals 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 43
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    const v4, 0x7100b4

    const/4 v5, 0x4

    invoke-interface {v1, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Memory;->read(II)[B

    move-result-object v6

    const/4 v7, 0x0

    invoke-static {v6, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->word([BI)I

    move-result v6

    new-instance v8, Ljava/util/HashSet;

    invoke-direct {v8}, Ljava/util/HashSet;-><init>()V

    new-instance v9, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Discovery;

    invoke-direct {v9, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Discovery;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Memory;)V

    new-instance v10, Ljava/util/LinkedHashSet;

    invoke-direct {v10}, Ljava/util/LinkedHashSet;-><init>()V

    move v11, v6

    .line 44
    :goto_0
    const/16 v14, 0x1000

    const/16 v4, 0xc

    const/16 v15, 0x8

    if-eqz v11, :cond_3

    .line 45
    add-int/lit8 v12, v11, -0x4

    const/16 v13, 0x14

    invoke-static {v12, v13}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->address(II)Z

    move-result v17

    if-eqz v17, :cond_2

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v8, v11}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_2

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v11

    if-ge v11, v14, :cond_2

    invoke-virtual {v9, v12, v13}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Discovery;->read(II)[B

    move-result-object v11

    invoke-static {v11, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->word([BI)I

    move-result v4

    .line 46
    if-ne v4, v12, :cond_1

    new-instance v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;

    invoke-direct {v12}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;-><init>()V

    iput v4, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->address:I

    invoke-static {v11, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->word([BI)I

    move-result v13

    iput v13, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->previous:I

    invoke-static {v11, v15}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->word([BI)I

    move-result v13

    iput v13, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->next:I

    invoke-static {v11, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->word([BI)I

    move-result v11

    iput v11, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->type:I

    .line 47
    iget v11, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->type:I

    const v13, 0x6ffe40

    if-ne v11, v13, :cond_0

    add-int/lit16 v4, v4, 0x194

    const/16 v11, 0x28

    invoke-virtual {v9, v4, v11}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Discovery;->read(II)[B

    move-result-object v4

    invoke-static {v4, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->word([BI)I

    move-result v11

    iput v11, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->source:I

    const/16 v11, 0x24

    invoke-static {v4, v11}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->word([BI)I

    move-result v4

    iput v4, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->boneBase:I

    iget v4, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->source:I

    const/16 v11, 0x40

    invoke-static {v4, v11}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->address(II)Z

    move-result v4

    if-eqz v4, :cond_0

    iget v4, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->boneBase:I

    const/16 v11, 0x1a0

    invoke-static {v4, v11}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->address(II)Z

    move-result v4

    if-eqz v4, :cond_0

    iget v4, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->source:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v10, v4}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 48
    :cond_0
    invoke-interface {v3, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget v11, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->next:I

    .line 49
    const v4, 0x7100b4

    goto/16 :goto_0

    .line 46
    :cond_1
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Native scene node identity"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 45
    :cond_2
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Native scene list bounds"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 50
    :cond_3
    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames;

    invoke-direct {v8}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames;-><init>()V

    iput-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->textureFrames:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames;

    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;

    invoke-direct {v8}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;-><init>()V

    iput-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->materials:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;

    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting;

    invoke-direct {v8}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting;-><init>()V

    iput-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->lighting:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting;

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->lighting:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting;

    invoke-virtual {v8, v9}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting;->discover(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Discovery;)V

    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights;

    invoke-direct {v8}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights;-><init>()V

    iput-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->baseLights:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights;

    .line 51
    new-instance v8, Ljava/util/LinkedHashMap;

    invoke-direct {v8}, Ljava/util/LinkedHashMap;-><init>()V

    .line 52
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_1
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_e

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;

    iget v13, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->type:I

    const v14, 0x6ffd88

    if-ne v13, v14, :cond_d

    .line 53
    iget v13, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->address:I

    add-int/lit16 v13, v13, 0x1d8

    const/16 v14, 0x10

    invoke-virtual {v9, v13, v14}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Discovery;->read(II)[B

    move-result-object v13

    invoke-static {v13, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->word([BI)I

    move-result v14

    iput v14, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->nameRecord:I

    invoke-static {v13, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->word([BI)I

    move-result v14

    iput v14, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->geometry:I

    invoke-static {v13, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->word([BI)I

    move-result v13

    iput v13, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->parent:I

    .line 54
    iget v13, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->nameRecord:I

    const/16 v14, 0x20

    invoke-static {v13, v14}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->address(II)Z

    move-result v13

    if-eqz v13, :cond_c

    iget v13, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->geometry:I

    const/16 v14, 0x50

    invoke-static {v13, v14}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->address(II)Z

    move-result v13

    if-eqz v13, :cond_c

    iget v13, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->parent:I

    add-int/lit8 v13, v13, 0x44

    invoke-static {v13, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->address(II)Z

    move-result v13

    if-eqz v13, :cond_c

    .line 55
    iget v13, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->parent:I

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-interface {v8, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneSource;

    if-nez v13, :cond_6

    new-instance v13, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneSource;

    invoke-direct {v13}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneSource;-><init>()V

    iget v14, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->parent:I

    iput v14, v13, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneSource;->parent:I

    iget v14, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->parent:I

    add-int/lit8 v14, v14, 0x44

    invoke-virtual {v9, v14, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Discovery;->read(II)[B

    move-result-object v14

    invoke-static {v14, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->word([BI)I

    move-result v14

    iput v14, v13, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneSource;->address:I

    iget v14, v13, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneSource;->address:I

    const/16 v15, 0x60

    invoke-static {v14, v15}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->address(II)Z

    move-result v14

    if-eqz v14, :cond_5

    iget v14, v13, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneSource;->address:I

    invoke-virtual {v9, v14, v15}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Discovery;->read(II)[B

    move-result-object v14

    iput-object v14, v13, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneSource;->header:[B

    iget-object v14, v13, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneSource;->header:[B

    invoke-static {v14, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->word([BI)I

    move-result v14

    const v15, 0x43534c46

    if-ne v14, v15, :cond_4

    iget-object v14, v13, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneSource;->header:[B

    invoke-static {v14, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->word([BI)I

    move-result v14

    const v15, -0x7ffdfffc

    if-ne v14, v15, :cond_4

    iget-object v14, v13, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneSource;->header:[B

    iget v15, v13, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneSource;->address:I

    invoke-static {v14, v15}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState;->identity([BI)Ljava/lang/String;

    move-result-object v14

    iput-object v14, v13, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneSource;->identity:Ljava/lang/String;

    iget v14, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->parent:I

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-interface {v8, v14, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    :cond_4
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Native mesh scene header"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_5
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Native scene source bounds"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 56
    :cond_6
    :goto_2
    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->textureFrames:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames;

    iget v15, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->address:I

    iget v7, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->geometry:I

    invoke-virtual {v14, v15, v7, v9}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames;->discover(IILcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Discovery;)V

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->materials:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;

    iget v14, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->address:I

    invoke-virtual {v7, v14, v9}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;->discover(ILcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Discovery;)V

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->baseLights:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights;

    iget v14, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->address:I

    iget v15, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->geometry:I

    invoke-virtual {v7, v14, v15, v9}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights;->discover(IILcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Discovery;)V

    .line 57
    iget v7, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->address:I

    add-int/lit16 v7, v7, 0x198

    invoke-virtual {v9, v7, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Discovery;->read(II)[B

    move-result-object v7

    invoke-static {v7, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->word([BI)I

    move-result v14

    iput v14, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->morphPointer:I

    const/16 v14, 0x8

    invoke-static {v7, v14}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->word([BI)I

    move-result v7

    iput v7, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->morphCount:I

    iget v7, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->morphCount:I

    if-ltz v7, :cond_b

    iget v7, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->morphCount:I

    const/16 v14, 0x1000

    if-gt v7, v14, :cond_b

    iget v7, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->morphCount:I

    if-lez v7, :cond_7

    iget v7, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->morphPointer:I

    iget v15, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->morphCount:I

    const/16 v17, 0x2c

    mul-int/lit8 v15, v15, 0x2c

    invoke-static {v7, v15}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->address(II)Z

    move-result v7

    if-eqz v7, :cond_b

    .line 58
    :cond_7
    iput-object v13, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->sceneSource:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneSource;

    iget v7, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->nameRecord:I

    const/16 v13, 0x20

    invoke-virtual {v9, v7, v13}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Discovery;->read(II)[B

    move-result-object v7

    iput-object v7, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->nameBytes:[B

    const/4 v7, 0x0

    :goto_3
    const/16 v13, 0x1a

    if-ge v7, v13, :cond_9

    iget-object v15, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->nameBytes:[B

    aget-byte v15, v15, v7

    if-eqz v15, :cond_9

    iget-object v13, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->nameBytes:[B

    aget-byte v13, v13, v7

    const/16 v15, 0x20

    if-lt v13, v15, :cond_8

    iget-object v13, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->nameBytes:[B

    aget-byte v13, v13, v7

    const/16 v4, 0x7e

    if-gt v13, v4, :cond_8

    add-int/lit8 v7, v7, 0x1

    const/16 v4, 0xc

    goto :goto_3

    :cond_8
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Native mesh name"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_9
    if-eqz v7, :cond_a

    if-eq v7, v13, :cond_a

    new-instance v4, Ljava/lang/String;

    iget-object v13, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->nameBytes:[B

    sget-object v15, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    const/4 v14, 0x0

    invoke-direct {v4, v13, v14, v7, v15}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    iput-object v4, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->meshName:Ljava/lang/String;

    goto :goto_4

    :cond_a
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Native mesh name bounds"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 57
    :cond_b
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Native morph channel bounds"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 54
    :cond_c
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Native mesh resource bounds"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 52
    :cond_d
    :goto_4
    const/16 v4, 0xc

    const/4 v7, 0x0

    const/16 v14, 0x1000

    const/16 v15, 0x8

    goto/16 :goto_1

    .line 60
    :cond_e
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4, v10}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    new-instance v9, Ljava/util/HashMap;

    invoke-direct {v9}, Ljava/util/HashMap;-><init>()V

    .line 61
    const/4 v10, 0x0

    :goto_5
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v11

    if-ge v10, v11, :cond_11

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v11

    sub-int/2addr v11, v10

    const/16 v12, 0x100

    invoke-static {v12, v11}, Ljava/lang/Math;->min(II)I

    move-result v11

    new-array v12, v11, [I

    new-array v13, v11, [I

    const/4 v14, 0x0

    :goto_6
    if-ge v14, v11, :cond_f

    add-int v15, v10, v14

    invoke-interface {v4, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Integer;

    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v15

    aput v15, v12, v14

    const/16 v15, 0x40

    aput v15, v13, v14

    add-int/lit8 v14, v14, 0x1

    goto :goto_6

    :cond_f
    invoke-interface {v1, v12, v13}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Memory;->readMany([I[I)[[B

    move-result-object v13

    const/4 v14, 0x0

    :goto_7
    if-ge v14, v11, :cond_10

    aget v15, v12, v14

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    aget-object v5, v13, v14

    invoke-interface {v7, v15, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v14, v14, 0x1

    const/4 v5, 0x4

    goto :goto_7

    :cond_10
    add-int/lit16 v10, v10, 0x100

    const/4 v5, 0x4

    goto :goto_5

    .line 62
    :cond_11
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_8
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1b

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;

    iget v10, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->type:I

    const v11, 0x6ffe40

    if-ne v10, v11, :cond_1a

    iget v10, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->source:I

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v7, v10}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_1a

    .line 63
    iget v10, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->source:I

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v7, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, [B

    array-length v12, v10

    const/16 v13, 0x40

    if-ne v12, v13, :cond_19

    const/4 v12, 0x0

    invoke-static {v10, v12}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->word([BI)I

    move-result v14

    const v12, 0x444d4b53

    if-ne v14, v12, :cond_19

    const/4 v12, 0x4

    invoke-static {v10, v12}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->word([BI)I

    move-result v14

    const v12, 0x7fffffff

    and-int/2addr v12, v14

    const v14, 0x60001

    if-ne v12, v14, :cond_19

    const/16 v12, 0xa

    move v14, v12

    :goto_9
    const/16 v15, 0x28

    if-ge v14, v15, :cond_12

    aget-byte v16, v10, v14

    if-eqz v16, :cond_12

    add-int/lit8 v14, v14, 0x1

    goto :goto_9

    :cond_12
    new-instance v11, Ljava/lang/String;

    add-int/lit8 v14, v14, -0xa

    sget-object v13, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v11, v10, v12, v14, v13}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    iget v12, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->source:I

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v9, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Selection;

    .line 64
    if-nez v12, :cond_16

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->models:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Models;

    iget v13, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->source:I

    invoke-interface {v12, v11, v13, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Models;->select(Ljava/lang/String;ILcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Memory;)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Selection;

    move-result-object v12

    if-nez v12, :cond_13

    new-instance v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Selection;

    const/4 v13, 0x0

    new-array v14, v13, [I

    new-array v15, v13, [[B

    const/4 v13, 0x0

    invoke-direct {v12, v13, v14, v15}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Selection;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;[I[[B)V

    :cond_13
    iget-object v13, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Selection;->offsets:[I

    array-length v13, v13

    add-int/lit8 v13, v13, 0x1

    new-array v14, v13, [I

    new-array v13, v13, [[B

    const/16 v15, 0x8

    const/16 v18, 0x0

    aput v15, v14, v18

    move-object/from16 v19, v4

    const/16 v4, 0x30

    invoke-static {v10, v15, v4}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v4

    aput-object v4, v13, v18

    const/4 v4, 0x0

    :goto_a
    iget-object v15, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Selection;->offsets:[I

    array-length v15, v15

    if-ge v4, v15, :cond_15

    add-int/lit8 v15, v4, 0x1

    move-object/from16 v18, v7

    iget-object v7, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Selection;->offsets:[I

    aget v7, v7, v4

    aput v7, v14, v15

    iget-object v7, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Selection;->bytes:[[B

    aget-object v4, v7, v4

    aput-object v4, v13, v15

    iget v4, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->source:I

    aget v7, v14, v15

    add-int/2addr v4, v7

    aget-object v7, v13, v15

    array-length v7, v7

    invoke-static {v4, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->address(II)Z

    move-result v4

    if-eqz v4, :cond_14

    move v4, v15

    move-object/from16 v7, v18

    goto :goto_a

    :cond_14
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Native selection signature address"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_15
    move-object/from16 v18, v7

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Selection;

    iget-object v7, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Selection;->model:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;

    invoke-direct {v4, v7, v14, v13}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Selection;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;[I[[B)V

    iget v7, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->source:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v9, v7, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v12, v4

    goto :goto_b

    :cond_16
    move-object/from16 v19, v4

    move-object/from16 v18, v7

    .line 65
    :goto_b
    iput-object v12, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->selection:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Selection;

    iget-object v4, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Selection;->model:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;

    .line 66
    if-eqz v4, :cond_18

    const/16 v7, 0x2c

    aget-byte v12, v10, v7

    and-int/lit16 v12, v12, 0xff

    const/16 v13, 0x2d

    aget-byte v10, v10, v13

    and-int/lit16 v10, v10, 0xff

    const/16 v13, 0x8

    shl-int/2addr v10, v13

    or-int/2addr v10, v12

    iget-object v12, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;->name:Ljava/lang/String;

    invoke-virtual {v12, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_17

    iget v11, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;->bones:I

    if-ne v10, v11, :cond_17

    iget v11, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->boneBase:I

    mul-int/lit16 v10, v10, 0x1a0

    invoke-static {v11, v10}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->address(II)Z

    move-result v10

    if-eqz v10, :cond_17

    new-instance v10, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Cached;

    invoke-direct {v10}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Cached;-><init>()V

    iget v11, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->address:I

    iput v11, v10, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Cached;->address:I

    iget v11, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->source:I

    iput v11, v10, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Cached;->source:I

    iget v11, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->boneBase:I

    iput v11, v10, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Cached;->boneBase:I

    iput-object v4, v10, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Cached;->model:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;

    iput-object v10, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->actor:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Cached;

    goto :goto_c

    :cond_17
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Native character skeleton"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_18
    const/16 v7, 0x2c

    const/16 v13, 0x8

    goto :goto_c

    .line 63
    :cond_19
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Native character header"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 62
    :cond_1a
    move-object/from16 v19, v4

    move-object/from16 v18, v7

    const/16 v7, 0x2c

    const/16 v13, 0x8

    :goto_c
    move-object/from16 v7, v18

    move-object/from16 v4, v19

    goto/16 :goto_8

    .line 68
    :cond_1b
    const v4, 0x7100b4

    const/4 v5, 0x4

    invoke-interface {v1, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Memory;->read(II)[B

    move-result-object v4

    const/4 v7, 0x0

    invoke-static {v4, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->word([BI)I

    move-result v4

    if-ne v4, v6, :cond_1c

    const v4, 0x72b694

    invoke-interface {v1, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Memory;->read(II)[B

    move-result-object v1

    invoke-static {v1, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->word([BI)I

    move-result v1

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->sceneAddress:I

    if-ne v1, v4, :cond_1c

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->nodes:Ljava/util/List;

    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {v8}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->sceneSources:Ljava/util/List;

    iput v6, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->head:I

    iget v1, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->sceneAddress:I

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->scene:I

    iget-object v1, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->sceneId:Ljava/lang/String;

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->sceneId:Ljava/lang/String;

    .line 69
    return-void

    .line 68
    :cond_1c
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Native scene changed during discovery"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public invalidate()V
    .locals 1

    .line 72
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->nodes:Ljava/util/List;

    return-void
.end method

.method public read(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Memory;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;)Ljava/util/List;
    .locals 31
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Memory;",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Actor;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 91
    move-object/from16 v1, p0

    move-object/from16 v0, p2

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->nodes:Ljava/util/List;

    if-eqz v2, :cond_0

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->scene:I

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->sceneAddress:I

    if-ne v2, v3, :cond_0

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->sceneId:Ljava/lang/String;

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->sceneId:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    :cond_0
    invoke-virtual/range {p0 .. p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->discover(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Memory;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;)V

    :cond_1
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->requests()[[I

    move-result-object v2

    const/4 v3, 0x0

    aget-object v4, v2, v3

    const/4 v5, 0x1

    aget-object v2, v2, v5

    move-object/from16 v6, p1

    invoke-interface {v6, v4, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Memory;->readMany([I[I)[[B

    move-result-object v2

    .line 92
    aget-object v4, v2, v3

    invoke-static {v4, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->word([BI)I

    move-result v4

    iget v6, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->head:I

    const/4 v7, 0x0

    if-ne v4, v6, :cond_1b

    array-length v4, v2

    sub-int/2addr v4, v5

    aget-object v4, v2, v4

    invoke-static {v4, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->word([BI)I

    move-result v4

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->sceneAddress:I

    if-ne v4, v0, :cond_1b

    .line 93
    move v0, v3

    :goto_0
    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->nodes:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v0, v4, :cond_3

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->nodes:Ljava/util/List;

    invoke-interface {v4, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;

    add-int/lit8 v0, v0, 0x1

    aget-object v6, v2, v0

    invoke-static {v6, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->word([BI)I

    move-result v8

    iget v9, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->type:I

    if-ne v8, v9, :cond_2

    const/4 v8, 0x4

    invoke-static {v6, v8}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->word([BI)I

    move-result v8

    iget v9, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->previous:I

    if-ne v8, v9, :cond_2

    const/16 v8, 0x8

    invoke-static {v6, v8}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->word([BI)I

    move-result v8

    iget v9, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->next:I

    if-ne v8, v9, :cond_2

    const/16 v8, 0xc

    invoke-static {v6, v8}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->word([BI)I

    move-result v6

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->address:I

    if-ne v6, v4, :cond_2

    goto :goto_0

    :cond_2
    iput-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->nodes:Ljava/util/List;

    new-instance v0, Ljava/io/IOException;

    const-string v2, "Native actor list changed"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 94
    :cond_3
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->nodes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/2addr v0, v5

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->nodes:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_4
    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;

    iget v6, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->type:I

    const v8, 0x6ffe40

    if-ne v6, v8, :cond_4

    add-int/lit8 v6, v0, 0x1

    aget-object v0, v2, v0

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->word([BI)I

    move-result v8

    iget v9, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->source:I

    if-ne v8, v9, :cond_5

    const/16 v8, 0x24

    invoke-static {v0, v8}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->word([BI)I

    move-result v0

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->boneBase:I

    if-ne v0, v5, :cond_5

    move v0, v6

    goto :goto_1

    :cond_5
    iput-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->nodes:Ljava/util/List;

    new-instance v0, Ljava/io/IOException;

    const-string v2, "Native actor resource changed"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 95
    :cond_6
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->validationNodes()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_7
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_9

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->selection:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Selection;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Selection;->bytes:[[B

    array-length v6, v5

    move v8, v3

    :goto_2
    if-ge v8, v6, :cond_7

    aget-object v9, v5, v8

    add-int/lit8 v10, v0, 0x1

    aget-object v0, v2, v0

    invoke-static {v0, v9}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_8

    add-int/lit8 v8, v8, 0x1

    move v0, v10

    goto :goto_2

    :cond_8
    iput-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->nodes:Ljava/util/List;

    new-instance v0, Ljava/io/IOException;

    const-string v2, "Native actor payload changed"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 96
    :cond_9
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->nodes:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_3
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const v7, 0x49742400    # 1000000.0f

    const/high16 v8, 0x3f800000    # 1.0f

    const/16 v9, 0xf

    const/16 v10, 0x10

    if-eqz v6, :cond_f

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;

    iget-object v11, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->actor:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Cached;

    if-eqz v11, :cond_e

    iget-object v11, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->actor:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Cached;

    iget-object v12, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Cached;->model:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;

    iget v12, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;->bones:I

    mul-int/2addr v12, v10

    new-array v12, v12, [F

    .line 97
    iget-object v13, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Cached;->model:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;

    iget-object v13, v13, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;->usedBones:[I

    array-length v14, v13

    move v15, v3

    :goto_4
    if-ge v15, v14, :cond_d

    aget v16, v13, v15

    add-int/lit8 v17, v0, 0x1

    aget-object v0, v2, v0

    :goto_5
    if-ge v3, v10, :cond_b

    mul-int/lit8 v10, v3, 0x4

    invoke-static {v0, v10}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->word([BI)I

    move-result v10

    invoke-static {v10}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v10

    invoke-static {v10}, Ljava/lang/Float;->isFinite(F)Z

    move-result v18

    if-eqz v18, :cond_a

    invoke-static {v10}, Ljava/lang/Math;->abs(F)F

    move-result v18

    cmpl-float v18, v18, v7

    if-gtz v18, :cond_a

    mul-int/lit8 v18, v16, 0x10

    add-int v18, v18, v3

    aput v10, v12, v18

    add-int/lit8 v3, v3, 0x1

    const/16 v10, 0x10

    goto :goto_5

    :cond_a
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Native bone matrix value"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_b
    mul-int/lit8 v16, v16, 0x10

    add-int/lit8 v0, v16, 0x3

    aget v0, v12, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    add-int/lit8 v3, v16, 0x7

    aget v3, v12, v3

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    add-float/2addr v0, v3

    add-int/lit8 v3, v16, 0xb

    aget v3, v12, v3

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    add-float/2addr v0, v3

    add-int/lit8 v16, v16, 0xf

    aget v3, v12, v16

    sub-float/2addr v3, v8

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    add-float/2addr v0, v3

    float-to-double v8, v0

    const-wide v18, 0x3f50624dd2f1a9fcL    # 0.001

    cmpl-double v0, v8, v18

    if-gtz v0, :cond_c

    add-int/lit8 v15, v15, 0x1

    move/from16 v0, v17

    const/4 v3, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    const/16 v9, 0xf

    const/16 v10, 0x10

    goto :goto_4

    :cond_c
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Native bone matrix form"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 98
    :cond_d
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Actor;

    iget v6, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->address:I

    iget-object v7, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Cached;->model:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;

    invoke-direct {v3, v6, v7, v12}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Actor;-><init>(ILcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;[F)V

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 96
    :cond_e
    const/4 v3, 0x0

    goto/16 :goto_3

    .line 99
    :cond_f
    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->sceneSources:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_6
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_11

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneSource;

    add-int/lit8 v8, v0, 0x1

    aget-object v0, v2, v0

    const/4 v9, 0x0

    invoke-static {v0, v9}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->word([BI)I

    move-result v0

    iget v10, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneSource;->address:I

    if-ne v0, v10, :cond_10

    add-int/lit8 v0, v8, 0x1

    aget-object v8, v2, v8

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneSource;->header:[B

    invoke-static {v8, v6}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v6

    if-eqz v6, :cond_10

    goto :goto_6

    :cond_10
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->invalidate()V

    new-instance v0, Ljava/io/IOException;

    const-string v2, "Native terrain scene changed"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 100
    :cond_11
    const/4 v9, 0x0

    :try_start_0
    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->textureFrames:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames;

    invoke-virtual {v5, v2, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames;->read([[BI)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Result;

    move-result-object v0

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Result;->next:I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2

    .line 101
    :try_start_1
    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->materials:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;

    invoke-virtual {v6, v2, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;->read([[BI)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Result;

    move-result-object v5

    iget v6, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Result;->next:I
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    .line 102
    iget-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->lighting:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting;

    invoke-virtual {v8, v2, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting;->read([[BI)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;

    move-result-object v8

    iget-object v10, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->lighting:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting;

    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting;->blockCount()I

    move-result v10

    add-int/2addr v6, v10

    :try_start_2
    iget-object v10, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->baseLights:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights;

    invoke-virtual {v10, v2, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights;->read([[BI)I

    move-result v6
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    new-instance v11, Ljava/util/HashSet;

    invoke-direct {v11}, Ljava/util/HashSet;-><init>()V

    .line 103
    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->nodes:Ljava/util/List;

    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_7
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_1a

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;

    iget-object v14, v13, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->sceneSource:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneSource;

    if-eqz v14, :cond_19

    add-int/lit8 v14, v6, 0x1

    aget-object v6, v2, v6

    add-int/lit8 v15, v14, 0x1

    aget-object v14, v2, v14

    const/16 v3, 0x64

    invoke-static {v6, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->word([BI)I

    move-result v3

    iget v9, v13, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->morphPointer:I

    if-ne v3, v9, :cond_18

    const/16 v3, 0x68

    invoke-static {v6, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->word([BI)I

    move-result v3

    iget v9, v13, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->morphCount:I

    if-ne v3, v9, :cond_18

    const/16 v3, 0xa0

    invoke-static {v6, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->word([BI)I

    move-result v3

    iget v9, v13, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->nameRecord:I

    if-ne v3, v9, :cond_18

    const/16 v3, 0xa4

    invoke-static {v6, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->word([BI)I

    move-result v3

    iget v9, v13, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->geometry:I

    if-ne v3, v9, :cond_18

    const/16 v3, 0xac

    invoke-static {v6, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->word([BI)I

    move-result v3

    iget v9, v13, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->parent:I

    if-ne v3, v9, :cond_18

    iget-object v3, v13, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->nameBytes:[B

    invoke-static {v14, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-eqz v3, :cond_18

    const/16 v3, 0x10

    new-array v9, v3, [F

    const/4 v14, 0x0

    :goto_8
    if-ge v14, v3, :cond_13

    mul-int/lit8 v3, v14, 0x4

    invoke-static {v6, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->word([BI)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    aput v3, v9, v14

    aget v3, v9, v14

    invoke-static {v3}, Ljava/lang/Float;->isFinite(F)Z

    move-result v3

    if-eqz v3, :cond_12

    aget v3, v9, v14

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpl-float v3, v3, v7

    if-gtz v3, :cond_12

    add-int/lit8 v14, v14, 0x1

    const/16 v3, 0x10

    goto :goto_8

    :cond_12
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Native terrain matrix value"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_13
    const/4 v3, 0x3

    aget v3, v9, v3

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const/4 v6, 0x7

    aget v6, v9, v6

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    add-float/2addr v3, v6

    const/16 v6, 0xb

    aget v6, v9, v6

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    add-float/2addr v3, v6

    const/16 v14, 0xf

    aget v6, v9, v14

    const/high16 v16, 0x3f800000    # 1.0f

    sub-float v6, v6, v16

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    add-float/2addr v3, v6

    const v6, 0x3a83126f    # 0.001f

    cmpl-float v3, v3, v6

    if-gtz v3, :cond_17

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, v13, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->sceneSource:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneSource;

    iget v6, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneSource;->address:I

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, ":"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v6, v13, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->meshName:Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v11, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_16

    iget v3, v13, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->morphCount:I

    new-array v6, v3, [F

    iget v7, v13, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->morphCount:I

    if-lez v7, :cond_15

    add-int/lit8 v7, v15, 0x1

    aget-object v15, v2, v15

    const/4 v14, 0x0

    :goto_9
    if-ge v14, v3, :cond_14

    move-object/from16 v27, v2

    mul-int/lit8 v2, v14, 0x2c

    invoke-static {v15, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->morphWeight([BI)F

    move-result v2

    aput v2, v6, v14

    add-int/lit8 v14, v14, 0x1

    move-object/from16 v2, v27

    goto :goto_9

    :cond_14
    move-object/from16 v27, v2

    move v15, v7

    goto :goto_a

    :cond_15
    move-object/from16 v27, v2

    :goto_a
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneMesh;

    iget-object v3, v13, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->meshName:Ljava/lang/String;

    iget-object v7, v13, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->sceneSource:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneSource;

    iget-object v7, v7, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneSource;->identity:Ljava/lang/String;

    iget-object v14, v13, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->sceneSource:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneSource;

    iget v14, v14, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneSource;->address:I

    move-object/from16 v28, v11

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Result;->nodes:Ljava/util/Map;

    move-object/from16 v29, v0

    iget v0, v13, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->address:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move-object/from16 v30, v12

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v12

    invoke-interface {v11, v0, v12}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v24, v0

    check-cast v24, Ljava/util/Map;

    iget-object v0, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Result;->nodes:Ljava/util/Map;

    iget v11, v13, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->address:I

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v12

    invoke-interface {v0, v11, v12}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v25, v0

    check-cast v25, Ljava/util/Map;

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->baseLights:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights;

    iget v11, v13, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->address:I

    invoke-virtual {v0, v11}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights;->value(I)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Base;

    move-result-object v0

    invoke-virtual {v8, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;->withBase(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Base;)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;

    move-result-object v26

    move-object/from16 v18, v2

    move-object/from16 v19, v3

    move-object/from16 v20, v7

    move/from16 v21, v14

    move-object/from16 v22, v9

    move-object/from16 v23, v6

    invoke-direct/range {v18 .. v26}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneMesh;-><init>(Ljava/lang/String;Ljava/lang/String;I[F[FLjava/util/Map;Ljava/util/Map;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;)V

    invoke-interface {v10, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v6, v15

    goto :goto_b

    :cond_16
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Duplicate native terrain instance"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_17
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Native terrain matrix form"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_18
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->invalidate()V

    new-instance v0, Ljava/io/IOException;

    const-string v2, "Native terrain resource changed"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_19
    move-object/from16 v29, v0

    move-object/from16 v27, v2

    move-object/from16 v28, v11

    move-object/from16 v30, v12

    const/high16 v16, 0x3f800000    # 1.0f

    :goto_b
    move-object/from16 v2, v27

    move-object/from16 v11, v28

    move-object/from16 v0, v29

    move-object/from16 v12, v30

    const v7, 0x49742400    # 1000000.0f

    const/4 v9, 0x0

    goto/16 :goto_7

    .line 104
    :cond_1a
    invoke-static {v10}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->sceneMeshes:Ljava/util/List;

    .line 105
    invoke-static {v4}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 102
    :catch_0
    move-exception v0

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->invalidate()V

    throw v0

    .line 101
    :catch_1
    move-exception v0

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->invalidate()V

    throw v0

    .line 100
    :catch_2
    move-exception v0

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->invalidate()V

    throw v0

    .line 92
    :cond_1b
    iput-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->nodes:Ljava/util/List;

    new-instance v0, Ljava/io/IOException;

    const-string v2, "Native scene membership changed"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public ready(I)Z
    .locals 1

    .line 71
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->nodes:Ljava/util/List;

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->scene:I

    if-ne v0, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public requests()[[I
    .locals 11

    .line 74
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->nodes:Ljava/util/List;

    if-eqz v0, :cond_b

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const v2, 0x7100b4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v2, 0x4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 75
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->nodes:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->address:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v4, 0x14

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 76
    :cond_0
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->nodes:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;

    iget v5, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->type:I

    const v6, 0x6ffe40

    if-ne v5, v6, :cond_1

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->address:I

    add-int/lit16 v4, v4, 0x194

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v4, 0x28

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 77
    :cond_2
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->validationNodes()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;

    :goto_2
    iget-object v6, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->selection:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Selection;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Selection;->offsets:[I

    array-length v6, v6

    if-ge v5, v6, :cond_3

    iget v6, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->source:I

    iget-object v7, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->selection:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Selection;

    iget-object v7, v7, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Selection;->offsets:[I

    aget v7, v7, v5

    add-int/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v6, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->selection:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Selection;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Selection;->bytes:[[B

    aget-object v6, v6, v5

    array-length v6, v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 78
    :cond_4
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->nodes:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_5
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;

    iget-object v6, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->actor:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Cached;

    if-eqz v6, :cond_5

    iget-object v6, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->actor:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Cached;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Cached;->model:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;->usedBones:[I

    array-length v7, v6

    move v8, v5

    :goto_3
    if-ge v8, v7, :cond_5

    aget v9, v6, v8

    iget-object v10, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->actor:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Cached;

    iget v10, v10, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Cached;->boneBase:I

    mul-int/lit16 v9, v9, 0x1a0

    add-int/2addr v10, v9

    add-int/lit16 v10, v10, 0x140

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v9, 0x40

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v1, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    .line 79
    :cond_6
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->sceneSources:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_4
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneSource;

    iget v6, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneSource;->parent:I

    add-int/lit8 v6, v6, 0x44

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneSource;->address:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v4, 0x60

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 80
    :cond_7
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->textureFrames:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames;

    invoke-virtual {v3, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames;->requests(Ljava/util/List;Ljava/util/List;)V

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->materials:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;

    invoke-virtual {v3, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;->requests(Ljava/util/List;Ljava/util/List;)V

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->lighting:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting;

    invoke-virtual {v3, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting;->requests(Ljava/util/List;Ljava/util/List;)V

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->baseLights:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights;

    invoke-virtual {v3, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights;->requests(Ljava/util/List;Ljava/util/List;)V

    .line 81
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->nodes:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_8
    :goto_5
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_9

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;

    iget-object v6, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->sceneSource:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneSource;

    if-eqz v6, :cond_8

    iget v6, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->address:I

    add-int/lit16 v6, v6, 0x138

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v6, 0xb0

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget v6, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->nameRecord:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v6, 0x20

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget v6, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->morphCount:I

    if-lez v6, :cond_8

    iget v6, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->morphPointer:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->morphCount:I

    mul-int/lit8 v4, v4, 0x2c

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 82
    :cond_9
    const v3, 0x72b694

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    new-array v3, v2, [I

    new-array v4, v2, [I

    :goto_6
    if-ge v5, v2, :cond_a

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    aput v6, v3, v5

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    aput v6, v4, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_6

    :cond_a
    filled-new-array {v3, v4}, [[I

    move-result-object v0

    return-object v0

    .line 74
    :cond_b
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Native actor layout not ready"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public sceneMeshes()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneMesh;",
            ">;"
        }
    .end annotation

    .line 38
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->sceneMeshes:Ljava/util/List;

    return-object v0
.end method

.method validationNodes()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;",
            ">;"
        }
    .end annotation

    .line 70
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->nodes:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->selection:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Selection;

    if-eqz v3, :cond_0

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;->source:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    new-instance v1, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v1
.end method
