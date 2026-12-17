.class public final Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverObjectLayerCatalog;
.super Ljava/lang/Object;
.source "CloverObjectLayerCatalog.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCloverObjectLayerCatalog.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CloverObjectLayerCatalog.kt\ncom/chimeragaming/pixelnavigator/games/pokemonclover/CloverObjectLayerCatalog\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Sequences.kt\nkotlin/sequences/SequencesKt___SequencesKt\n*L\n1#1,32:1\n1#2:33\n763#3,2:34\n779#3,4:36\n*S KotlinDebug\n*F\n+ 1 CloverObjectLayerCatalog.kt\ncom/chimeragaming/pixelnavigator/games/pokemonclover/CloverObjectLayerCatalog\n*L\n19#1:34,2\n19#1:36,4\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0010\u0010\n\u001a\u0004\u0018\u00010\t2\u0006\u0010\u000b\u001a\u00020\u000cR\u001a\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\t0\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\r"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverObjectLayerCatalog;",
        "",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "layers",
        "",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverObjectLayerAsset;",
        "find",
        "location",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;",
        "app_debug"
    }
    k = 0x1
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final layers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverObjectLayerAsset;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 24
    .param p1, "context"    # Landroid/content/Context;

    move-object/from16 v1, p0

    const-string v0, "context"

    move-object/from16 v2, p1

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 13
    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 14
    move-object v3, v1

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverObjectLayerCatalog;

    .local v3, "$this$layers_u24lambda_u242":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverObjectLayerCatalog;
    const/4 v4, 0x0

    .line 15
    .local v4, "$i$a$-run-CloverObjectLayerCatalog$layers$1":I
    nop

    .line 16
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v5, "games/pokemon_clover/objects/object_layers.json"

    invoke-virtual {v0, v5}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    const-string v5, "open(...)"

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 17
    sget-object v5, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v6, Ljava/io/InputStreamReader;

    invoke-direct {v6, v0, v5}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    check-cast v6, Ljava/io/Reader;

    instance-of v0, v6, Ljava/io/BufferedReader;

    if-eqz v0, :cond_0

    check-cast v6, Ljava/io/BufferedReader;

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/io/BufferedReader;

    const/16 v5, 0x2000

    invoke-direct {v0, v6, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object v6, v0

    :goto_0
    check-cast v6, Ljava/io/Closeable;

    :try_start_0
    move-object v0, v6

    check-cast v0, Ljava/io/BufferedReader;

    .line 33
    .local v0, "it":Ljava/io/BufferedReader;
    const/4 v5, 0x0

    .line 17
    .local v5, "$i$a$-use-CloverObjectLayerCatalog$layers$1$root$1":I
    move-object v7, v0

    check-cast v7, Ljava/io/Reader;

    invoke-static {v7}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .end local v0    # "it":Ljava/io/BufferedReader;
    .end local v5    # "$i$a$-use-CloverObjectLayerCatalog$layers$1$root$1":I
    const/4 v0, 0x0

    invoke-static {v6, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 15
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, v7}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 19
    .local v0, "root":Lorg/json/JSONObject;
    invoke-virtual {v0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v5

    const-string v6, "keys(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v5}, Lkotlin/sequences/SequencesKt;->asSequence(Ljava/util/Iterator;)Lkotlin/sequences/Sequence;

    move-result-object v5

    .local v5, "$this$associateWith$iv":Lkotlin/sequences/Sequence;
    const/4 v6, 0x0

    .line 34
    .local v6, "$i$f$associateWith":I
    new-instance v7, Ljava/util/LinkedHashMap;

    invoke-direct {v7}, Ljava/util/LinkedHashMap;-><init>()V

    .line 35
    .local v7, "result$iv":Ljava/util/LinkedHashMap;
    move-object v8, v5

    .local v8, "$this$associateWithTo$iv$iv":Lkotlin/sequences/Sequence;
    const/4 v9, 0x0

    .line 36
    .local v9, "$i$f$associateWithTo":I
    invoke-interface {v8}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_1
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_1

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .line 37
    .local v11, "element$iv$iv":Ljava/lang/Object;
    move-object v12, v7

    check-cast v12, Ljava/util/Map;

    move-object v15, v11

    check-cast v15, Ljava/lang/String;

    .local v15, "key":Ljava/lang/String;
    const/16 v19, 0x0

    .line 20
    .local v19, "$i$a$-associateWith-CloverObjectLayerCatalog$layers$1$1":I
    invoke-virtual {v0, v15}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v14

    .line 21
    .local v14, "bounds":Lorg/json/JSONObject;
    new-instance v13, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverObjectLayerAsset;

    .line 22
    const/16 v17, 0x4

    const/16 v18, 0x0

    const/16 v16, 0x3a

    const/16 v20, 0x5f

    const/16 v21, 0x0

    move-object/from16 v22, v0

    move-object v0, v13

    .end local v0    # "root":Lorg/json/JSONObject;
    .local v22, "root":Lorg/json/JSONObject;
    move-object v13, v15

    move-object v2, v14

    .end local v14    # "bounds":Lorg/json/JSONObject;
    .local v2, "bounds":Lorg/json/JSONObject;
    move/from16 v14, v16

    move-object/from16 v23, v15

    .end local v15    # "key":Ljava/lang/String;
    .local v23, "key":Ljava/lang/String;
    move/from16 v15, v20

    move/from16 v16, v21

    invoke-static/range {v13 .. v18}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "games/pokemon_clover/objects/map_"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, ".png"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 23
    const-string v14, "left"

    invoke-virtual {v2, v14}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v14

    .line 24
    const-string v15, "top"

    invoke-virtual {v2, v15}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v15

    .line 21
    invoke-direct {v0, v13, v14, v15}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverObjectLayerAsset;-><init>(Ljava/lang/String;II)V

    .line 25
    nop

    .line 37
    .end local v2    # "bounds":Lorg/json/JSONObject;
    .end local v19    # "$i$a$-associateWith-CloverObjectLayerCatalog$layers$1$1":I
    .end local v23    # "key":Ljava/lang/String;
    invoke-interface {v12, v11, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v2, p1

    move-object/from16 v0, v22

    goto :goto_1

    .line 39
    .end local v11    # "element$iv$iv":Ljava/lang/Object;
    .end local v22    # "root":Lorg/json/JSONObject;
    .restart local v0    # "root":Lorg/json/JSONObject;
    :cond_1
    move-object/from16 v22, v0

    .end local v0    # "root":Lorg/json/JSONObject;
    .restart local v22    # "root":Lorg/json/JSONObject;
    move-object v0, v7

    check-cast v0, Ljava/util/Map;

    .line 35
    .end local v8    # "$this$associateWithTo$iv$iv":Lkotlin/sequences/Sequence;
    .end local v9    # "$i$f$associateWithTo":I
    nop

    .line 26
    .end local v5    # "$this$associateWith$iv":Lkotlin/sequences/Sequence;
    .end local v6    # "$i$f$associateWith":I
    .end local v7    # "result$iv":Ljava/util/LinkedHashMap;
    nop

    .line 14
    .end local v3    # "$this$layers_u24lambda_u242":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverObjectLayerCatalog;
    .end local v4    # "$i$a$-run-CloverObjectLayerCatalog$layers$1":I
    .end local v22    # "root":Lorg/json/JSONObject;
    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverObjectLayerCatalog;->layers:Ljava/util/Map;

    .line 13
    return-void

    .line 17
    .restart local v3    # "$this$layers_u24lambda_u242":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverObjectLayerCatalog;
    .restart local v4    # "$i$a$-run-CloverObjectLayerCatalog$layers$1":I
    :catchall_0
    move-exception v0

    move-object v2, v0

    .end local v3    # "$this$layers_u24lambda_u242":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverObjectLayerCatalog;
    .end local v4    # "$i$a$-run-CloverObjectLayerCatalog$layers$1":I
    .end local p1    # "context":Landroid/content/Context;
    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .restart local v3    # "$this$layers_u24lambda_u242":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverObjectLayerCatalog;
    .restart local v4    # "$i$a$-run-CloverObjectLayerCatalog$layers$1":I
    .restart local p1    # "context":Landroid/content/Context;
    :catchall_1
    move-exception v0

    move-object v5, v0

    invoke-static {v6, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v5
.end method


# virtual methods
.method public final find(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverObjectLayerAsset;
    .locals 4
    .param p1, "location"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    const-string v0, "location"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 30
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverObjectLayerCatalog;->layers:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I

    move-result v1

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ":"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverObjectLayerAsset;

    return-object v0
.end method
