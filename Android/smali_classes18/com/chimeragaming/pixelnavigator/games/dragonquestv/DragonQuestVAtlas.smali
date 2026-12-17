.class final Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;
.super Ljava/lang/Object;
.source "DragonQuestVAtlas.java"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Models;
.implements Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Textures;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas$Pickup;
    }
.end annotation


# static fields
.field static final BASE:Ljava/lang/String; = "games/dragon_quest_v_ps2/maps/"


# instance fields
.field actorEntries:Lorg/json/JSONObject;

.field final actorModels:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;",
            ">;"
        }
    .end annotation
.end field

.field final context:Landroid/content/Context;

.field final entries:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lorg/json/JSONObject;",
            ">;>;"
        }
    .end annotation
.end field

.field final framebufferOnlyMaterials:Lorg/json/JSONObject;

.field final framingInstances:Lorg/json/JSONObject;

.field final geometryInstances:Lorg/json/JSONObject;

.field final itemNames:[Ljava/lang/String;

.field final loaded:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;",
            ">;"
        }
    .end annotation
.end field

.field final materialBlends:Lorg/json/JSONObject;

.field final palettePixels:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPaletteIndices;",
            ">;"
        }
    .end annotation
.end field

.field final paletteScenes:Lorg/json/JSONObject;

.field final subtractiveMaterials:Lorg/json/JSONObject;

.field final textures:Lorg/json/JSONObject;

.field variantEntries:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->actorEntries:Lorg/json/JSONObject;

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->variantEntries:Lorg/json/JSONObject;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->actorModels:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->entries:Ljava/util/Map;

    .line 15
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas$1;

    const/4 v1, 0x4

    const/high16 v2, 0x3f400000    # 0.75f

    const/4 v3, 0x1

    invoke-direct {v0, p0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;IFZ)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->loaded:Ljava/util/Map;

    .line 72
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas$2;

    const/16 v1, 0x10

    invoke-direct {v0, p0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas$2;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;IFZ)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->palettePixels:Ljava/util/Map;

    .line 17
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->context:Landroid/content/Context;

    new-instance p1, Lorg/json/JSONObject;

    new-instance v0, Ljava/lang/String;

    const-string v1, "catalog-r12.json"

    const/high16 v2, 0x1000000

    invoke-virtual {p0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->bytes(Ljava/lang/String;I)[B

    move-result-object v1

    const-string v2, "UTF-8"

    invoke-direct {v0, v1, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {p1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 18
    const-string v0, "format"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "DQ5S"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    const-string v0, "version"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v1

    if-ne v1, v3, :cond_f

    .line 19
    new-instance v1, Lorg/json/JSONObject;

    new-instance v4, Ljava/lang/String;

    const-string v5, "item_names.json"

    const/high16 v6, 0x100000

    invoke-virtual {p0, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->bytes(Ljava/lang/String;I)[B

    move-result-object v5

    invoke-direct {v4, v5, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v1, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    if-ne v4, v3, :cond_e

    const-string v4, "names"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v4

    const/16 v5, 0x104

    if-ne v4, v5, :cond_d

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v4

    new-array v4, v4, [Ljava/lang/String;

    iput-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->itemNames:[Ljava/lang/String;

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->itemNames:[Ljava/lang/String;

    array-length v6, v6

    if-ge v5, v6, :cond_1

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->itemNames:[Ljava/lang/String;

    invoke-virtual {v1, v5}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v5

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->itemNames:[Ljava/lang/String;

    aget-object v6, v6, v5

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_0

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->itemNames:[Ljava/lang/String;

    aget-object v6, v6, v5

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    const/16 v7, 0x30

    if-gt v6, v7, :cond_0

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Native item label"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 21
    :cond_1
    new-instance v1, Lorg/json/JSONObject;

    new-instance v5, Ljava/lang/String;

    const-string v6, "scene_bindings-r12.json"

    const/high16 v7, 0x400000

    invoke-virtual {p0, v6, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->bytes(Ljava/lang/String;I)[B

    move-result-object v6

    invoke-direct {v5, v6, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v1, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    if-ne v5, v3, :cond_c

    const-string v5, "geometryInstanceNames"

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    iput-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->geometryInstances:Lorg/json/JSONObject;

    const-string v5, "framingInstances"

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->framingInstances:Lorg/json/JSONObject;

    new-instance v1, Lorg/json/JSONObject;

    new-instance v5, Ljava/lang/String;

    const-string v6, "material_blends-r12.json"

    invoke-virtual {p0, v6, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->bytes(Ljava/lang/String;I)[B

    move-result-object v6

    invoke-direct {v5, v6, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v1, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    if-ne v5, v3, :cond_b

    const-string v5, "additive"

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    iput-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->materialBlends:Lorg/json/JSONObject;

    const-string v5, "subtractive"

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->subtractiveMaterials:Lorg/json/JSONObject;

    new-instance v1, Lorg/json/JSONObject;

    new-instance v5, Ljava/lang/String;

    const-string v6, "actors/catalog-r10.json"

    invoke-virtual {p0, v6, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->bytes(Ljava/lang/String;I)[B

    move-result-object v6

    invoke-direct {v5, v6, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v1, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v5, "models"

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    iput-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->actorEntries:Lorg/json/JSONObject;

    const-string v5, "variants"

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    if-eqz v5, :cond_2

    iput-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->variantEntries:Lorg/json/JSONObject;

    .line 22
    :cond_2
    new-instance v5, Lorg/json/JSONObject;

    new-instance v6, Ljava/lang/String;

    const-string v8, "material_tests-r13.json"

    invoke-virtual {p0, v8, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->bytes(Ljava/lang/String;I)[B

    move-result-object v8

    invoke-direct {v6, v8, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v5, v6}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    if-ne v6, v3, :cond_a

    const-string v6, "cutoutTest"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    const v8, 0x5003d

    if-ne v6, v8, :cond_a

    const-string v6, "framebufferOnlyTest"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    const v8, 0x51001

    if-ne v6, v8, :cond_a

    const-string v6, "framebufferOnly"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    iput-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->framebufferOnlyMaterials:Lorg/json/JSONObject;

    .line 23
    new-instance v5, Lorg/json/JSONObject;

    new-instance v6, Ljava/lang/String;

    const-string v8, "palette_indices/catalog-r14.json"

    invoke-virtual {p0, v8, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->bytes(Ljava/lang/String;I)[B

    move-result-object v7

    invoke-direct {v6, v7, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v5, v6}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    if-ne v0, v3, :cond_9

    const-string v0, "scenes"

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    iput-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->paletteScenes:Lorg/json/JSONObject;

    .line 24
    const-string v2, "textures"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    iput-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->textures:Lorg/json/JSONObject;

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_5

    invoke-virtual {v1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->textures:Lorg/json/JSONObject;

    invoke-virtual {v5, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_3

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->textures:Lorg/json/JSONObject;

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    invoke-virtual {v5, v3, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_2

    :cond_3
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->textures:Lorg/json/JSONObject;

    invoke-virtual {v5, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    const-string v6, "pngSha256"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    :goto_2
    goto :goto_1

    :cond_4
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Conflicting native texture"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_5
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 25
    nop

    :goto_3
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v4, v0, :cond_8

    invoke-virtual {p1, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "nativeIdentity"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "[0-9a-f]{192}"

    invoke-virtual {v1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_7

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->entries:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    if-nez v2, :cond_6

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->entries:Ljava/util/Map;

    invoke-interface {v3, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_6
    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    :cond_7
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Native scene signature"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 27
    :cond_8
    return-void

    .line 23
    :cond_9
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Native palette catalog version"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 22
    :cond_a
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Native material test version"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 21
    :cond_b
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Native blend version"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_c
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Native binding version"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 19
    :cond_d
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Native item label count"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_e
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Native item label version"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 18
    :cond_f
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Unsupported DQ5 map package"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static verify([BLjava/lang/String;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 35
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SHA-256"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-byte v3, p0, v2

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v5, "%02x"

    and-int/lit16 v3, v3, 0xff

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v4, v5, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 36
    nop

    .line 37
    return-void

    .line 35
    :cond_1
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Native asset checksum"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0

    .line 36
    :catch_0
    move-exception p0

    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method


# virtual methods
.method bytes(Ljava/lang/String;I)[B
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 29
    const-string v0, "[a-zA-Z0-9_./-]+"

    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, ".."

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 30
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "games/dragon_quest_v_ps2/maps/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetOpener;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 31
    const/16 v1, 0x4000

    :try_start_1
    new-array v1, v1, [B

    :goto_0
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_1

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v3

    sub-int v4, p2, v2

    if-gt v3, v4, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    :cond_0
    new-instance p2, Ljava/io/IOException;

    const-string v1, "Native asset size"

    invoke-direct {p2, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_1
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 32
    :try_start_2
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 31
    :cond_2
    return-object p2

    .line 30
    :catchall_0
    move-exception p2

    :try_start_3
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {p2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p2

    if-eqz p1, :cond_3

    :try_start_5
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p1

    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_2
    throw p2

    .line 29
    :cond_4
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Native asset path"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public load(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 73
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->texture(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method loadModel(Ljava/lang/String;Lorg/json/JSONObject;)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 48
    :try_start_0
    const-string v0, "file"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->actorModels:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;

    if-eqz v1, :cond_0

    return-object v1

    :cond_0
    const/high16 v1, 0x1000000

    invoke-virtual {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->bytes(Ljava/lang/String;I)[B

    move-result-object v1

    const-string v2, "sha256"

    invoke-virtual {p2, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->verify([BLjava/lang/String;)V

    new-instance v2, Ljava/io/ByteArrayInputStream;

    invoke-direct {v2, v1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;->read(Ljava/io/InputStream;)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;

    move-result-object v1

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;->name:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget p1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;->bones:I

    const-string v2, "bones"

    invoke-virtual {p2, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p2

    if-ne p1, p2, :cond_1

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->actorModels:Ljava/util/Map;

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v1

    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Native actor identity"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 49
    :catch_0
    move-exception p1

    new-instance p2, Ljava/io/IOException;

    const-string v0, "Native actor catalog"

    invoke-direct {p2, v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
.end method

.method public model(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 46
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->actorEntries:Lorg/json/JSONObject;

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->loadModel(Ljava/lang/String;Lorg/json/JSONObject;)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method public palette(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPaletteIndices;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 74
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->palettePixels:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPaletteIndices;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    const-string v0, "[0-9a-f]{64}"

    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "palette_indices/pixels/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".dq5p"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x1000000

    invoke-virtual {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->bytes(Ljava/lang/String;I)[B

    move-result-object v0

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->verify([BLjava/lang/String;)V

    new-instance v1, Ljava/io/ByteArrayInputStream;

    invoke-direct {v1, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPaletteIndices;->read(Ljava/io/InputStream;)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPaletteIndices;

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->palettePixels:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0

    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Native indexed pixel identity"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method pickups(Ljava/util/List;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups$Pickup;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas$Pickup;",
            ">;"
        }
    .end annotation

    .line 63
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 64
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups$Pickup;

    .line 65
    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups$Pickup;->item:I

    if-lez v3, :cond_1

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups$Pickup;->item:I

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->itemNames:[Ljava/lang/String;

    array-length v4, v4

    if-ge v3, v4, :cond_1

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->itemNames:[Ljava/lang/String;

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups$Pickup;->item:I

    aget-object v3, v3, v4

    const v4, -0xbd2b0c

    goto :goto_1

    .line 66
    :cond_1
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups$Pickup;->gold()I

    move-result v3

    if-lez v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups$Pickup;->gold()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " gold"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/16 v4, -0x34c8

    .line 68
    :goto_1
    iget v5, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups$Pickup;->flag:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v1, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas$Pickup;

    invoke-direct {v5, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas$Pickup;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups$Pickup;Ljava/lang/String;I)V

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 69
    :cond_2
    goto :goto_0

    .line 70
    :cond_3
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method scene(ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Memory;)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;
    .locals 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 40
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->entries:Ljava/util/Map;

    move-object/from16 v2, p2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return-object v2

    :cond_0
    const/4 v3, 0x0

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/json/JSONObject;

    .line 41
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v5

    const/high16 v6, 0x4000000

    const/4 v7, 0x1

    if-le v5, v7, :cond_c

    const-string v5, "nativeProbes"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    const-string v9, "renderSha256"

    if-eqz v8, :cond_a

    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v10

    if-lez v10, :cond_a

    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v4

    new-array v10, v4, [I

    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v11

    new-array v11, v11, [I

    move v12, v3

    :goto_0
    const-string v13, "hex"

    if-ge v12, v4, :cond_2

    invoke-virtual {v8, v12}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v14

    const-string v15, "offset"

    invoke-virtual {v14, v15}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v14

    invoke-virtual {v8, v12}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v15

    invoke-virtual {v15, v13}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const/16 v15, 0x60

    if-lt v14, v15, :cond_1

    if-gt v14, v6, :cond_1

    const-string v15, "[0-9a-f]{2}"

    invoke-virtual {v13, v15}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_1

    add-int v13, p1, v14

    aput v13, v10, v12

    aput v7, v11, v12

    add-int/lit8 v12, v12, 0x1

    goto :goto_0

    :cond_1
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Native scene probe bounds"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_2
    move-object/from16 v4, p3

    invoke-interface {v4, v10, v11}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Memory;->readMany([I[I)[[B

    move-result-object v4

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move-object v8, v2

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_8

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lorg/json/JSONObject;

    invoke-virtual {v10, v5}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v11

    move v12, v3

    move v14, v7

    :goto_2
    array-length v15, v4

    if-ge v12, v15, :cond_4

    aget-object v15, v4, v12

    aget-byte v15, v15, v3

    and-int/lit16 v15, v15, 0xff

    invoke-virtual {v11, v12}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    invoke-virtual {v7, v13}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/16 v3, 0x10

    invoke-static {v7, v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v3

    if-eq v15, v3, :cond_3

    const/4 v14, 0x0

    :cond_3
    add-int/lit8 v12, v12, 0x1

    const/4 v3, 0x0

    const/4 v7, 0x1

    goto :goto_2

    :cond_4
    if-eqz v14, :cond_7

    if-eqz v8, :cond_6

    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v10, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    goto :goto_3

    :cond_5
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Ambiguous native scene"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_6
    :goto_3
    move-object v8, v10

    :cond_7
    const/4 v3, 0x0

    const/4 v7, 0x1

    goto :goto_1

    :cond_8
    if-nez v8, :cond_9

    return-object v2

    :cond_9
    move-object v4, v8

    goto :goto_5

    .line 42
    :cond_a
    invoke-virtual {v4, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/json/JSONObject;

    invoke-virtual {v5, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_b

    goto :goto_4

    :cond_b
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Native scene variant requires probes"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 44
    :cond_c
    :goto_5
    const-string v1, "scene"

    invoke-virtual {v4, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->loaded:Ljava/util/Map;

    invoke-interface {v3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;

    if-eqz v3, :cond_d

    return-object v3

    :cond_d
    const-string v3, "file"

    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->bytes(Ljava/lang/String;I)[B

    move-result-object v3

    const-string v5, "sha256"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->verify([BLjava/lang/String;)V

    new-instance v5, Ljava/io/ByteArrayInputStream;

    invoke-direct {v5, v3}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->read(Ljava/io/InputStream;)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;

    move-result-object v3

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->geometryInstances:Lorg/json/JSONObject;

    invoke-virtual {v5, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    const/4 v7, 0x0

    :goto_6
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v7, v8, :cond_e

    invoke-virtual {v5, v7}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v7, v7, 0x1

    goto :goto_6

    :cond_e
    invoke-virtual {v3, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->bindInstances(Ljava/util/List;)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;

    move-result-object v3

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->materialBlends:Lorg/json/JSONObject;

    invoke-virtual {v5, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    if-eqz v5, :cond_10

    invoke-virtual {v5}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v7

    :goto_7
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_10

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v5, v8}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v9

    new-instance v10, Ljava/util/HashSet;

    invoke-direct {v10}, Ljava/util/HashSet;-><init>()V

    const/4 v11, 0x0

    :goto_8
    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v12

    if-ge v11, v12, :cond_f

    invoke-virtual {v9, v11}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v12

    invoke-interface {v10, v12}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v11, v11, 0x1

    goto :goto_8

    :cond_f
    invoke-interface {v6, v8, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_7

    :cond_10
    invoke-virtual {v3, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->useAdditiveMaterials(Ljava/util/Map;)V

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->subtractiveMaterials:Lorg/json/JSONObject;

    if-nez v5, :cond_11

    move-object v5, v2

    goto :goto_9

    :cond_11
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->subtractiveMaterials:Lorg/json/JSONObject;

    invoke-virtual {v5, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    :goto_9
    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    if-eqz v5, :cond_13

    invoke-virtual {v5}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v7

    :goto_a
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_13

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v5, v8}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v9

    new-instance v10, Ljava/util/HashSet;

    invoke-direct {v10}, Ljava/util/HashSet;-><init>()V

    const/4 v11, 0x0

    :goto_b
    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v12

    if-ge v11, v12, :cond_12

    invoke-virtual {v9, v11}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v12

    invoke-interface {v10, v12}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v11, v11, 0x1

    goto :goto_b

    :cond_12
    invoke-interface {v6, v8, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_a

    :cond_13
    invoke-virtual {v3, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->useSubtractiveMaterials(Ljava/util/Map;)V

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->framebufferOnlyMaterials:Lorg/json/JSONObject;

    invoke-virtual {v5, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    if-eqz v5, :cond_16

    invoke-virtual {v5}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v7

    :goto_c
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_16

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v5, v8}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v9

    new-instance v10, Ljava/util/HashSet;

    invoke-direct {v10}, Ljava/util/HashSet;-><init>()V

    invoke-virtual {v9}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v11

    :goto_d
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_15

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    invoke-virtual {v9, v12}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_14

    invoke-interface {v10, v12}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_14
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Native framebuffer material value"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_15
    invoke-interface {v6, v8, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_c

    :cond_16
    invoke-virtual {v3, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->useFramebufferOnlyMaterials(Ljava/util/Map;)V

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->paletteScenes:Lorg/json/JSONObject;

    invoke-virtual {v5, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "[0-9a-f]{64}"

    invoke-virtual {v5, v6}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1e

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "palette_indices/bindings/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ".json"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/high16 v7, 0x400000

    invoke-virtual {v0, v6, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->bytes(Ljava/lang/String;I)[B

    move-result-object v6

    invoke-static {v6, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->verify([BLjava/lang/String;)V

    new-instance v5, Lorg/json/JSONObject;

    new-instance v7, Ljava/lang/String;

    const-string v8, "UTF-8"

    invoke-direct {v7, v6, v8}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v5, v7}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    invoke-virtual {v5}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v7

    :goto_e
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_19

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v5, v8}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v9

    new-instance v10, Ljava/util/HashMap;

    invoke-direct {v10}, Ljava/util/HashMap;-><init>()V

    invoke-virtual {v9}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v11

    :goto_f
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_18

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    invoke-virtual {v9, v12}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v13

    invoke-virtual {v13}, Lorg/json/JSONArray;->length()I

    move-result v14

    const/4 v15, 0x5

    if-ne v14, v15, :cond_17

    new-instance v14, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Palette;

    const/4 v15, 0x0

    invoke-virtual {v13, v15}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v17

    const/4 v2, 0x1

    invoke-virtual {v13, v2}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v18

    const/4 v2, 0x2

    invoke-virtual {v13, v2}, Lorg/json/JSONArray;->getInt(I)I

    move-result v19

    const/4 v2, 0x3

    invoke-virtual {v13, v2}, Lorg/json/JSONArray;->getInt(I)I

    move-result v20

    const/4 v2, 0x4

    invoke-virtual {v13, v2}, Lorg/json/JSONArray;->getInt(I)I

    move-result v21

    move-object/from16 v16, v14

    invoke-direct/range {v16 .. v21}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Palette;-><init>(Ljava/lang/String;Ljava/lang/String;III)V

    invoke-interface {v10, v12, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v2, 0x0

    goto :goto_f

    :cond_17
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Native palette binding record"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_18
    const/4 v15, 0x0

    invoke-interface {v6, v8, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v2, 0x0

    goto :goto_e

    :cond_19
    const/4 v15, 0x0

    invoke-virtual {v3, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->usePalettes(Ljava/util/Map;)V

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->framingInstances:Lorg/json/JSONObject;

    if-nez v2, :cond_1a

    const/4 v2, 0x0

    goto :goto_10

    :cond_1a
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->framingInstances:Lorg/json/JSONObject;

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    :goto_10
    if-eqz v2, :cond_1c

    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    :goto_11
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v15, v6, :cond_1b

    invoke-virtual {v2, v15}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v15, v15, 0x1

    goto :goto_11

    :cond_1b
    invoke-virtual {v3, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->useFramingInstances(Ljava/util/Set;)V

    :cond_1c
    iget-object v2, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->id:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1d

    iget-object v2, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->meshes:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const-string v5, "meshes"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    if-ne v2, v4, :cond_1d

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->loaded:Ljava/util/Map;

    invoke-interface {v2, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v3

    :cond_1d
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Native scene identity"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1e
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Native palette binding identity"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method scene(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Memory;)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 38
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->sceneAddress:I

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->nativeIdentity:Ljava/lang/String;

    invoke-virtual {p0, v0, v1, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->scene(ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Memory;)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;

    move-result-object p2

    if-eqz p2, :cond_1

    iget-object v0, p2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->meshes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->meshCount:I

    if-ne v0, p1, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Native scene instance count"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :goto_0
    return-object p2
.end method

.method public select(Ljava/lang/String;ILcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Memory;)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Selection;
    .locals 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 52
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const-string v2, "sha256"

    const-string v3, "probes"

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->variantEntries:Lorg/json/JSONObject;

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    const/4 v5, 0x0

    if-nez v4, :cond_0

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Selection;

    invoke-virtual/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->model(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;

    move-result-object v0

    new-array v3, v5, [I

    new-array v4, v5, [[B

    invoke-direct {v2, v0, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Selection;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;[I[[B)V

    return-object v2

    .line 53
    :cond_0
    :try_start_0
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v6

    const/4 v7, 0x2

    if-lt v6, v7, :cond_f

    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v6

    const/16 v8, 0x10

    if-gt v6, v8, :cond_f

    invoke-virtual {v4, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    invoke-virtual {v6, v3}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v9

    const/4 v10, 0x1

    if-lt v9, v10, :cond_e

    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v9

    const/4 v11, 0x4

    if-gt v9, v11, :cond_e

    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v9

    new-array v11, v9, [I

    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v12

    new-array v12, v12, [I

    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v13

    new-array v13, v13, [I
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    move v14, v5

    :goto_0
    const-string v15, "hex"

    const-string v5, "offset"

    if-ge v14, v9, :cond_3

    :try_start_1
    invoke-virtual {v6, v14}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    invoke-virtual {v8, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    aput v5, v11, v14

    invoke-virtual {v8, v15}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    aget v8, v11, v14

    const/16 v15, 0x40

    if-lt v8, v15, :cond_2

    aget v8, v11, v14

    const/high16 v15, 0x1000000

    if-gt v8, v15, :cond_2

    const-string v8, "[0-9a-f]{2,128}"

    invoke-virtual {v5, v8}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_2

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v8

    and-int/2addr v8, v10

    if-nez v8, :cond_2

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    div-int/2addr v5, v7

    aput v5, v13, v14

    aget v5, v11, v14

    add-int v5, p2, v5

    aput v5, v12, v14

    aget v5, v12, v14

    aget v8, v13, v14

    invoke-static {v5, v8}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->address(II)Z

    move-result v5

    if-eqz v5, :cond_1

    add-int/lit8 v14, v14, 0x1

    const/4 v5, 0x0

    const/16 v8, 0x10

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Native actor probe address"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    :goto_1
    throw v0

    :cond_2
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Native actor probe bounds"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    move-object/from16 v6, p3

    invoke-interface {v6, v12, v13}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Memory;->readMany([I[I)[[B

    move-result-object v6

    .line 54
    const/4 v12, 0x0

    const/4 v14, 0x0

    :goto_2
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v12, v8, :cond_c

    invoke-virtual {v4, v12}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    invoke-virtual {v8, v3}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v10

    invoke-virtual {v10}, Lorg/json/JSONArray;->length()I

    move-result v7
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    move-object/from16 v17, v3

    const-string v3, "Native actor variant probe layout"

    if-ne v7, v9, :cond_b

    const/4 v7, 0x0

    const/16 v18, 0x1

    :goto_3
    if-ge v7, v9, :cond_7

    move-object/from16 v19, v4

    :try_start_2
    invoke-virtual {v10, v7}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    move/from16 v20, v9

    invoke-virtual {v4, v15}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    move-object/from16 v21, v5

    aget v5, v11, v7

    if-ne v4, v5, :cond_6

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v4

    aget v5, v13, v7

    const/16 v16, 0x2

    mul-int/lit8 v5, v5, 0x2

    if-ne v4, v5, :cond_6

    const-string v4, "[0-9a-f]+"

    invoke-virtual {v9, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_6

    aget v4, v11, v7

    const-string v5, "nativeBytes"

    invoke-virtual {v8, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    aget v22, v13, v7

    sub-int v5, v5, v22

    if-gt v4, v5, :cond_6

    const/4 v4, 0x0

    :goto_4
    aget v5, v13, v7

    if-ge v4, v5, :cond_5

    aget-object v5, v6, v7

    aget-byte v5, v5, v4

    and-int/lit16 v5, v5, 0xff

    move-object/from16 p3, v10

    mul-int/lit8 v10, v4, 0x2

    move-object/from16 v22, v13

    add-int/lit8 v13, v10, 0x2

    invoke-virtual {v9, v10, v13}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    const/16 v13, 0x10

    invoke-static {v10, v13}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v10

    if-eq v5, v10, :cond_4

    const/16 v18, 0x0

    :cond_4
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v10, p3

    move-object/from16 v13, v22

    goto :goto_4

    :cond_5
    move-object/from16 p3, v10

    move-object/from16 v22, v13

    const/16 v13, 0x10

    add-int/lit8 v7, v7, 0x1

    move-object/from16 v4, v19

    move/from16 v9, v20

    move-object/from16 v5, v21

    move-object/from16 v13, v22

    goto :goto_3

    :cond_6
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    :goto_5
    throw v0

    :cond_7
    move-object/from16 v19, v4

    move-object/from16 v21, v5

    move/from16 v20, v9

    move-object/from16 v22, v13

    const/16 v13, 0x10

    const/16 v16, 0x2

    if-eqz v18, :cond_a

    if-eqz v14, :cond_9

    invoke-virtual {v14, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v8, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8

    goto :goto_6

    :cond_8
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Ambiguous native actor payload"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    goto :goto_5

    :cond_9
    :goto_6
    move-object v14, v8

    :cond_a
    add-int/lit8 v12, v12, 0x1

    move/from16 v7, v16

    move-object/from16 v3, v17

    move-object/from16 v4, v19

    move/from16 v9, v20

    move-object/from16 v5, v21

    move-object/from16 v13, v22

    const/4 v10, 0x1

    goto/16 :goto_2

    :cond_b
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    goto :goto_5

    .line 55
    :cond_c
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Selection;

    if-nez v14, :cond_d

    const/4 v8, 0x0

    goto :goto_7

    :cond_d
    invoke-virtual {v1, v0, v14}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->loadModel(Ljava/lang/String;Lorg/json/JSONObject;)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;

    move-result-object v8

    :goto_7
    invoke-direct {v2, v8, v11, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Selection;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;[I[[B)V

    return-object v2

    .line 53
    :cond_e
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Native actor probe count"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    goto/16 :goto_1

    :cond_f
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Native actor variant count"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_0

    goto/16 :goto_1

    .line 56
    :catch_0
    move-exception v0

    new-instance v2, Ljava/io/IOException;

    const-string v3, "Native actor variant catalog"

    invoke-direct {v2, v3, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2
.end method

.method texture(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 76
    :try_start_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->textures:Lorg/json/JSONObject;

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "textures/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ".png"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/high16 v1, 0x1000000

    invoke-virtual {p0, p1, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->bytes(Ljava/lang/String;I)[B

    move-result-object p1

    const-string v1, "pngSha256"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->verify([BLjava/lang/String;)V

    .line 77
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v2, 0x0

    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inPremultiplied:Z

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    iput-object v3, v1, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 78
    array-length v3, p1

    invoke-static {p1, v2, v3, v1}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 79
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    const-string v2, "width"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    if-ne v1, v2, :cond_0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    const-string v2, "height"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    if-ne v1, v0, :cond_0

    return-object p1

    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    new-instance p1, Ljava/io/IOException;

    const-string v0, "Native texture dimensions"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 78
    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Native texture unavailable"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 80
    :catch_0
    move-exception p1

    new-instance v0, Ljava/io/IOException;

    const-string v1, "Native texture catalog"

    invoke-direct {v0, v1, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method
