.class final Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Store;
.super Ljava/lang/Object;
.source "DragonQuestIVScene.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Store"
.end annotation


# instance fields
.field final cache:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;",
            ">;"
        }
    .end annotation
.end field

.field final context:Landroid/content/Context;

.field final cycles:Lorg/json/JSONObject;

.field final effects:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets;

.field final facePolicies:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Assets;

.field final fields:Lorg/json/JSONObject;

.field final scenes:Lorg/json/JSONObject;

.field final special:Lorg/json/JSONObject;

.field final tiles:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    new-instance v0, Ljava/util/LinkedHashMap;

    const/high16 v1, 0x3f400000    # 0.75f

    const/4 v2, 0x1

    const/4 v3, 0x4

    invoke-direct {v0, v3, v1, v2}, Ljava/util/LinkedHashMap;-><init>(IFZ)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Store;->cache:Ljava/util/LinkedHashMap;

    .line 49
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Store;->context:Landroid/content/Context;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Assets;

    invoke-direct {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Assets;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Store;->facePolicies:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Assets;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets;

    invoke-direct {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Store;->effects:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets;

    invoke-direct {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Store;->tiles:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;

    invoke-direct {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;-><init>(Landroid/content/Context;)V

    iget-object p1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;->fields:Lorg/json/JSONObject;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Store;->fields:Lorg/json/JSONObject;

    const-string p1, "maps/texture_cycles/catalog-r7.json"

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;->json(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Store;->cycles:Lorg/json/JSONObject;

    const-string p1, "maps/scenes/catalog-r6.json"

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;->json(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Store;->scenes:Lorg/json/JSONObject;

    :try_start_0
    const-string p1, "maps/scenes/special-r10.json"

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;->json(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v1, "scenes"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    :goto_0
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Store;->special:Lorg/json/JSONObject;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Store;->scenes:Lorg/json/JSONObject;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;->worldScenes:Lorg/json/JSONObject;

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;->merge(Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    return-void
.end method


# virtual methods
.method scene(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 51
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Store;->fields:Lorg/json/JSONObject;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->fieldKey:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    :cond_0
    const-string v1, "geometry"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 52
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Store;->cache:Ljava/util/LinkedHashMap;

    invoke-virtual {v1, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;

    if-eqz v1, :cond_1

    return-object v1

    :cond_1
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Store;->scenes:Lorg/json/JSONObject;

    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 53
    const-string v9, "file"

    const/4 v2, 0x0

    if-nez v1, :cond_4

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Store;->special:Lorg/json/JSONObject;

    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-nez v1, :cond_2

    return-object v0

    :cond_2
    const-string v0, "staticInstances"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_3

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;

    const/4 v1, 0x6

    new-array v4, v1, [F

    new-array v5, v2, [Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Texture;

    new-array v6, v2, [Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;

    const-wide/16 v7, 0x0

    move-object v2, v0

    move-object v3, p1

    invoke-direct/range {v2 .. v8}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;-><init>(Ljava/lang/String;[F[Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Texture;[Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;J)V

    goto :goto_0

    :cond_3
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Invalid native empty field"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_4
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Store;->context:Landroid/content/Context;

    invoke-virtual {v1, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "world"

    invoke-virtual {v1, v4, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-static {v0, p1, v3, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->read(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;

    move-result-object v0

    :goto_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Store;->facePolicies:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Assets;

    invoke-virtual {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Assets;->scene(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;)Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy;

    move-result-object v1

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->facePolicy:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Store;->effects:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets;

    invoke-virtual {v1, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets;->scene(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Source;

    move-result-object v1

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->effects:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Source;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Store;->tiles:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets;

    invoke-virtual {v1, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets;->scene(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets$Source;

    move-result-object v1

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->tiles:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets$Source;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Store;->cycles:Lorg/json/JSONObject;

    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_6

    invoke-virtual {v1, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "maps/texture_cycles/[0-9a-f]{64}\\.dq4cycles"

    invoke-virtual {v1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    new-instance v2, Ljava/io/DataInputStream;

    new-instance v3, Ljava/io/BufferedInputStream;

    new-instance v4, Ljava/util/zip/InflaterInputStream;

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Store;->context:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "games/dragon_quest_iv/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetOpener;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    invoke-direct {v4, v1}, Ljava/util/zip/InflaterInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v3, v4}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v2, v3}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    :try_start_0
    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles;->read(Ljava/io/DataInputStream;)Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles;

    move-result-object v1

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->textureCycles:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v2}, Ljava/io/DataInputStream;->close()V

    goto :goto_2

    :catchall_0
    move-exception p1

    :try_start_1
    invoke-virtual {v2}, Ljava/io/DataInputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p1

    :cond_5
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Native texture cycle path"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_6
    :goto_2
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Store;->cache:Ljava/util/LinkedHashMap;

    invoke-virtual {v1, p1, v0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Store;->cache:Ljava/util/LinkedHashMap;

    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const-wide/16 v1, 0x0

    move-wide v3, v1

    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_8

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;

    iget-wide v6, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->bytes:J

    iget-object v8, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->textureCycles:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles;

    if-nez v8, :cond_7

    move-wide v8, v1

    goto :goto_4

    :cond_7
    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->textureCycles:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles;

    iget-wide v8, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles;->bytes:J

    :goto_4
    add-long/2addr v6, v8

    add-long/2addr v3, v6

    goto :goto_3

    .line 54
    :cond_8
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Store;->cache:Ljava/util/LinkedHashMap;

    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_5
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Store;->cache:Ljava/util/LinkedHashMap;

    invoke-virtual {v5}, Ljava/util/LinkedHashMap;->size()I

    move-result v5

    const/4 v6, 0x2

    if-gt v5, v6, :cond_a

    const-wide/32 v5, 0x7000000

    cmp-long v5, v3, v5

    if-lez v5, :cond_9

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Store;->cache:Ljava/util/LinkedHashMap;

    invoke-virtual {v5}, Ljava/util/LinkedHashMap;->size()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_9

    goto :goto_6

    :cond_9
    return-object v0

    :cond_a
    :goto_6
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;

    iget-wide v6, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->bytes:J

    iget-object v8, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->textureCycles:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles;

    if-nez v8, :cond_b

    move-wide v8, v1

    goto :goto_7

    :cond_b
    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->textureCycles:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles;

    iget-wide v8, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles;->bytes:J

    :goto_7
    add-long/2addr v6, v8

    sub-long/2addr v3, v6

    invoke-interface {p1}, Ljava/util/Iterator;->remove()V

    goto :goto_5
.end method
