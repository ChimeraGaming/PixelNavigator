.class public final Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemCatalog;
.super Ljava/lang/Object;
.source "CloverMapItemCatalog.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCloverMapItemCatalog.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CloverMapItemCatalog.kt\ncom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemCatalog\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Sequences.kt\nkotlin/sequences/SequencesKt___SequencesKt\n+ 4 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,42:1\n1#2:43\n763#3,2:44\n779#3,2:46\n782#3:52\n1557#4:48\n1628#4,3:49\n*S KotlinDebug\n*F\n+ 1 CloverMapItemCatalog.kt\ncom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemCatalog\n*L\n22#1:44,2\n22#1:46,2\n22#1:52\n24#1:48\n24#1:49,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0014\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\n0\t2\u0006\u0010\u000c\u001a\u00020\rR \u0010\u0006\u001a\u0014\u0012\u0004\u0012\u00020\u0008\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\n0\t0\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000e"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemCatalog;",
        "",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "maps",
        "",
        "",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;",
        "items",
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
.field private final maps:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 37
    .param p1, "context"    # Landroid/content/Context;

    move-object/from16 v1, p0

    const-string v0, "context"

    move-object/from16 v2, p1

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 16
    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 17
    move-object v3, v1

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemCatalog;

    .local v3, "$this$maps_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemCatalog;
    const/4 v4, 0x0

    .line 18
    .local v4, "$i$a$-run-CloverMapItemCatalog$maps$1":I
    nop

    .line 19
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v5, "games/pokemon_clover/battle_dex/map_items.json"

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonBundleInput;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    const-string v5, "open(...)"

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 20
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

    .line 43
    .local v0, "it":Ljava/io/BufferedReader;
    const/4 v5, 0x0

    .line 20
    .local v5, "$i$a$-use-CloverMapItemCatalog$maps$1$root$1":I
    move-object v7, v0

    check-cast v7, Ljava/io/Reader;

    invoke-static {v7}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .end local v0    # "it":Ljava/io/BufferedReader;
    .end local v5    # "$i$a$-use-CloverMapItemCatalog$maps$1$root$1":I
    const/4 v0, 0x0

    invoke-static {v6, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 18
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, v7}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 22
    .local v0, "root":Lorg/json/JSONObject;
    invoke-virtual {v0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v5

    const-string v6, "keys(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v5}, Lkotlin/sequences/SequencesKt;->asSequence(Ljava/util/Iterator;)Lkotlin/sequences/Sequence;

    move-result-object v5

    .local v5, "$this$associateWith$iv":Lkotlin/sequences/Sequence;
    const/4 v6, 0x0

    .line 44
    .local v6, "$i$f$associateWith":I
    new-instance v7, Ljava/util/LinkedHashMap;

    invoke-direct {v7}, Ljava/util/LinkedHashMap;-><init>()V

    .line 45
    .local v7, "result$iv":Ljava/util/LinkedHashMap;
    move-object v8, v5

    .local v8, "$this$associateWithTo$iv$iv":Lkotlin/sequences/Sequence;
    const/4 v9, 0x0

    .line 46
    .local v9, "$i$f$associateWithTo":I
    invoke-interface {v8}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_1
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_3

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .line 47
    .local v11, "element$iv$iv":Ljava/lang/Object;
    move-object v12, v7

    check-cast v12, Ljava/util/Map;

    move-object v13, v11

    check-cast v13, Ljava/lang/String;

    .local v13, "key":Ljava/lang/String;
    const/4 v14, 0x0

    .line 23
    .local v14, "$i$a$-associateWith-CloverMapItemCatalog$maps$1$1":I
    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v15

    .line 24
    .local v15, "array":Lorg/json/JSONArray;
    move-object/from16 v16, v0

    .end local v0    # "root":Lorg/json/JSONObject;
    .local v16, "root":Lorg/json/JSONObject;
    const/4 v0, 0x0

    invoke-virtual {v15}, Lorg/json/JSONArray;->length()I

    move-result v2

    invoke-static {v0, v2}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 48
    .local v2, "$i$f$map":I
    move/from16 v17, v2

    .end local v2    # "$i$f$map":I
    .local v17, "$i$f$map":I
    new-instance v2, Ljava/util/ArrayList;

    move-object/from16 v18, v3

    .end local v3    # "$this$maps_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemCatalog;
    .local v18, "$this$maps_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemCatalog;
    const/16 v3, 0xa

    invoke-static {v0, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v2, Ljava/util/Collection;

    .local v2, "destination$iv$iv":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/16 v19, 0x0

    .line 49
    .local v19, "$i$f$mapTo":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v20

    :goto_2
    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->hasNext()Z

    move-result v21

    if-eqz v21, :cond_2

    move-object/from16 v21, v20

    check-cast v21, Lkotlin/collections/IntIterator;

    invoke-virtual/range {v21 .. v21}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v21

    .line 50
    .local v21, "item$iv$iv":I
    move/from16 v22, v21

    .local v22, "index":I
    const/16 v23, 0x0

    .line 25
    .local v23, "$i$a$-map-CloverMapItemCatalog$maps$1$1$1":I
    move-object/from16 v24, v0

    move/from16 v0, v22

    move-object/from16 v22, v3

    .end local v3    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .local v0, "index":I
    .local v22, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .local v24, "$this$map$iv":Ljava/lang/Iterable;
    invoke-virtual {v15, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 26
    .local v3, "item":Lorg/json/JSONObject;
    nop

    .line 27
    move/from16 v25, v0

    .end local v0    # "index":I
    .local v25, "index":I
    const-string v0, "kind"

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move/from16 v34, v4

    .end local v4    # "$i$a$-run-CloverMapItemCatalog$maps$1":I
    .local v34, "$i$a$-run-CloverMapItemCatalog$maps$1":I
    const-string v4, "getString(...)"

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 28
    const-string v4, "x"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v28

    .line 29
    const-string v4, "y"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v29

    .line 30
    const-string v4, "itemId"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v30

    .line 31
    move-object/from16 v35, v5

    .end local v5    # "$this$associateWith$iv":Lkotlin/sequences/Sequence;
    .local v35, "$this$associateWith$iv":Lkotlin/sequences/Sequence;
    const-string v5, "name"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v26

    if-eqz v26, :cond_1

    .line 43
    const/4 v5, 0x0

    .line 31
    .local v5, "$i$a$-ifBlank-CloverMapItemCatalog$maps$1$1$1$1":I
    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    move/from16 v26, v5

    .end local v5    # "$i$a$-ifBlank-CloverMapItemCatalog$maps$1$1$1$1":I
    .local v26, "$i$a$-ifBlank-CloverMapItemCatalog$maps$1$1$1$1":I
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v36, v6

    .end local v6    # "$i$f$associateWith":I
    .local v36, "$i$f$associateWith":I
    const-string v6, "Item "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .end local v26    # "$i$a$-ifBlank-CloverMapItemCatalog$maps$1$1$1$1":I
    goto :goto_3

    .end local v36    # "$i$f$associateWith":I
    .restart local v6    # "$i$f$associateWith":I
    :cond_1
    move/from16 v36, v6

    .end local v6    # "$i$f$associateWith":I
    .restart local v36    # "$i$f$associateWith":I
    :goto_3
    const-string v4, "ifBlank(...)"

    invoke-static {v5, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v31, v5

    check-cast v31, Ljava/lang/String;

    .line 32
    const-string v4, "flag"

    const/4 v5, -0x1

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v32

    .line 33
    const-string v4, "hiddenId"

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v33

    .line 26
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;

    move-object/from16 v26, v4

    move-object/from16 v27, v0

    invoke-direct/range {v26 .. v33}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;-><init>(Ljava/lang/String;IIILjava/lang/String;II)V

    .line 34
    nop

    .line 50
    .end local v3    # "item":Lorg/json/JSONObject;
    .end local v23    # "$i$a$-map-CloverMapItemCatalog$maps$1$1$1":I
    .end local v25    # "index":I
    invoke-interface {v2, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v3, v22

    move-object/from16 v0, v24

    move/from16 v4, v34

    move-object/from16 v5, v35

    move/from16 v6, v36

    goto/16 :goto_2

    .line 51
    .end local v21    # "item$iv$iv":I
    .end local v22    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v24    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v34    # "$i$a$-run-CloverMapItemCatalog$maps$1":I
    .end local v35    # "$this$associateWith$iv":Lkotlin/sequences/Sequence;
    .end local v36    # "$i$f$associateWith":I
    .local v0, "$this$map$iv":Ljava/lang/Iterable;
    .local v3, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .restart local v4    # "$i$a$-run-CloverMapItemCatalog$maps$1":I
    .local v5, "$this$associateWith$iv":Lkotlin/sequences/Sequence;
    .restart local v6    # "$i$f$associateWith":I
    :cond_2
    move-object/from16 v24, v0

    move-object/from16 v22, v3

    move/from16 v34, v4

    move-object/from16 v35, v5

    move/from16 v36, v6

    .end local v0    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$a$-run-CloverMapItemCatalog$maps$1":I
    .end local v5    # "$this$associateWith$iv":Lkotlin/sequences/Sequence;
    .end local v6    # "$i$f$associateWith":I
    .end local v19    # "$i$f$mapTo":I
    .restart local v24    # "$this$map$iv":Ljava/lang/Iterable;
    .restart local v34    # "$i$a$-run-CloverMapItemCatalog$maps$1":I
    .restart local v35    # "$this$associateWith$iv":Lkotlin/sequences/Sequence;
    .restart local v36    # "$i$f$associateWith":I
    move-object v0, v2

    check-cast v0, Ljava/util/List;

    .line 48
    nop

    .line 35
    .end local v17    # "$i$f$map":I
    .end local v24    # "$this$map$iv":Ljava/lang/Iterable;
    nop

    .line 47
    .end local v13    # "key":Ljava/lang/String;
    .end local v14    # "$i$a$-associateWith-CloverMapItemCatalog$maps$1$1":I
    .end local v15    # "array":Lorg/json/JSONArray;
    invoke-interface {v12, v11, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v2, p1

    move-object/from16 v0, v16

    move-object/from16 v3, v18

    goto/16 :goto_1

    .line 52
    .end local v11    # "element$iv$iv":Ljava/lang/Object;
    .end local v16    # "root":Lorg/json/JSONObject;
    .end local v18    # "$this$maps_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemCatalog;
    .end local v34    # "$i$a$-run-CloverMapItemCatalog$maps$1":I
    .end local v35    # "$this$associateWith$iv":Lkotlin/sequences/Sequence;
    .end local v36    # "$i$f$associateWith":I
    .local v0, "root":Lorg/json/JSONObject;
    .local v3, "$this$maps_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemCatalog;
    .restart local v4    # "$i$a$-run-CloverMapItemCatalog$maps$1":I
    .restart local v5    # "$this$associateWith$iv":Lkotlin/sequences/Sequence;
    .restart local v6    # "$i$f$associateWith":I
    :cond_3
    move-object/from16 v16, v0

    .end local v0    # "root":Lorg/json/JSONObject;
    .restart local v16    # "root":Lorg/json/JSONObject;
    move-object v0, v7

    check-cast v0, Ljava/util/Map;

    .line 45
    .end local v8    # "$this$associateWithTo$iv$iv":Lkotlin/sequences/Sequence;
    .end local v9    # "$i$f$associateWithTo":I
    nop

    .line 36
    .end local v5    # "$this$associateWith$iv":Lkotlin/sequences/Sequence;
    .end local v6    # "$i$f$associateWith":I
    .end local v7    # "result$iv":Ljava/util/LinkedHashMap;
    nop

    .line 17
    .end local v3    # "$this$maps_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemCatalog;
    .end local v4    # "$i$a$-run-CloverMapItemCatalog$maps$1":I
    .end local v16    # "root":Lorg/json/JSONObject;
    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemCatalog;->maps:Ljava/util/Map;

    .line 16
    return-void

    .line 20
    .restart local v3    # "$this$maps_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemCatalog;
    .restart local v4    # "$i$a$-run-CloverMapItemCatalog$maps$1":I
    :catchall_0
    move-exception v0

    move-object/from16 v18, v3

    move/from16 v34, v4

    move-object v2, v0

    .end local v3    # "$this$maps_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemCatalog;
    .end local v4    # "$i$a$-run-CloverMapItemCatalog$maps$1":I
    .end local p1    # "context":Landroid/content/Context;
    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .restart local v18    # "$this$maps_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemCatalog;
    .restart local v34    # "$i$a$-run-CloverMapItemCatalog$maps$1":I
    .restart local p1    # "context":Landroid/content/Context;
    :catchall_1
    move-exception v0

    move-object v3, v0

    invoke-static {v6, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v3
.end method


# virtual methods
.method public final items(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)Ljava/util/List;
    .locals 4
    .param p1, "location"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;",
            ">;"
        }
    .end annotation

    const-string v0, "location"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 40
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemCatalog;->maps:Ljava/util/Map;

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

    check-cast v0, Ljava/util/List;

    if-nez v0, :cond_0

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    :cond_0
    return-object v0
.end method
