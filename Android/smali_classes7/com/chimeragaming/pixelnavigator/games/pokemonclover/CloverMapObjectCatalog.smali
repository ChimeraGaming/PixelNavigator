.class public final Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectCatalog;
.super Ljava/lang/Object;
.source "CloverMapObjectCatalog.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCloverMapObjectCatalog.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CloverMapObjectCatalog.kt\ncom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectCatalog\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Sequences.kt\nkotlin/sequences/SequencesKt___SequencesKt\n+ 4 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,47:1\n1#2:48\n763#3,2:49\n779#3,2:51\n782#3:59\n1187#4,2:53\n1261#4,4:55\n*S KotlinDebug\n*F\n+ 1 CloverMapObjectCatalog.kt\ncom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectCatalog\n*L\n24#1:49,2\n24#1:51,2\n24#1:59\n26#1:53,2\n26#1:55,4\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0002\u0010\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u001e\n\u0000\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0018\u0010\u000b\u001a\u0004\u0018\u00010\n2\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\tJ\u0014\u0010\u000f\u001a\u0008\u0012\u0004\u0012\u00020\n0\u00102\u0006\u0010\u000c\u001a\u00020\rR&\u0010\u0006\u001a\u001a\u0012\u0004\u0012\u00020\u0008\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\t\u0012\u0004\u0012\u00020\n0\u00070\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectCatalog;",
        "",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "maps",
        "",
        "",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectDefinition;",
        "find",
        "location",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;",
        "localId",
        "objects",
        "",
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
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectDefinition;",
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

    .line 18
    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 19
    move-object v3, v1

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectCatalog;

    .local v3, "$this$maps_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectCatalog;
    const/4 v4, 0x0

    .line 20
    .local v4, "$i$a$-run-CloverMapObjectCatalog$maps$1":I
    nop

    .line 21
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v5, "games/pokemon_clover/battle_dex/map_objects.json"

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonBundleInput;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    const-string v5, "open(...)"

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 22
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

    .line 48
    .local v0, "it":Ljava/io/BufferedReader;
    const/4 v5, 0x0

    .line 22
    .local v5, "$i$a$-use-CloverMapObjectCatalog$maps$1$root$1":I
    move-object v7, v0

    check-cast v7, Ljava/io/Reader;

    invoke-static {v7}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .end local v0    # "it":Ljava/io/BufferedReader;
    .end local v5    # "$i$a$-use-CloverMapObjectCatalog$maps$1$root$1":I
    const/4 v0, 0x0

    invoke-static {v6, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 20
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, v7}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 24
    .local v0, "root":Lorg/json/JSONObject;
    invoke-virtual {v0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v5

    const-string v6, "keys(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v5}, Lkotlin/sequences/SequencesKt;->asSequence(Ljava/util/Iterator;)Lkotlin/sequences/Sequence;

    move-result-object v5

    .local v5, "$this$associateWith$iv":Lkotlin/sequences/Sequence;
    const/4 v6, 0x0

    .line 49
    .local v6, "$i$f$associateWith":I
    new-instance v7, Ljava/util/LinkedHashMap;

    invoke-direct {v7}, Ljava/util/LinkedHashMap;-><init>()V

    .line 50
    .local v7, "result$iv":Ljava/util/LinkedHashMap;
    move-object v8, v5

    .local v8, "$this$associateWithTo$iv$iv":Lkotlin/sequences/Sequence;
    const/4 v9, 0x0

    .line 51
    .local v9, "$i$f$associateWithTo":I
    invoke-interface {v8}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_1
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_2

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .line 52
    .local v11, "element$iv$iv":Ljava/lang/Object;
    move-object v12, v7

    check-cast v12, Ljava/util/Map;

    move-object v13, v11

    check-cast v13, Ljava/lang/String;

    .local v13, "key":Ljava/lang/String;
    const/4 v14, 0x0

    .line 25
    .local v14, "$i$a$-associateWith-CloverMapObjectCatalog$maps$1$1":I
    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v15

    .line 26
    .local v15, "array":Lorg/json/JSONArray;
    move-object/from16 v16, v0

    .end local v0    # "root":Lorg/json/JSONObject;
    .local v16, "root":Lorg/json/JSONObject;
    invoke-virtual {v15}, Lorg/json/JSONArray;->length()I

    move-result v0

    const/4 v2, 0x0

    invoke-static {v2, v0}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$associate$iv":Ljava/lang/Iterable;
    const/16 v17, 0x0

    .line 53
    .local v17, "$i$f$associate":I
    const/16 v2, 0xa

    invoke-static {v0, v2}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-static {v2}, Lkotlin/collections/MapsKt;->mapCapacity(I)I

    move-result v2

    move-object/from16 v19, v3

    .end local v3    # "$this$maps_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectCatalog;
    .local v19, "$this$maps_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectCatalog;
    const/16 v3, 0x10

    invoke-static {v2, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v2

    .line 54
    .local v2, "capacity$iv":I
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3, v2}, Ljava/util/LinkedHashMap;-><init>(I)V

    check-cast v3, Ljava/util/Map;

    .local v3, "destination$iv$iv":Ljava/util/Map;
    move-object/from16 v20, v0

    .local v20, "$this$associateTo$iv$iv":Ljava/lang/Iterable;
    const/16 v21, 0x0

    .line 55
    .local v21, "$i$f$associateTo":I
    invoke-interface/range {v20 .. v20}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v22

    :goto_2
    invoke-interface/range {v22 .. v22}, Ljava/util/Iterator;->hasNext()Z

    move-result v23

    if-eqz v23, :cond_1

    move-object/from16 v23, v22

    check-cast v23, Lkotlin/collections/IntIterator;

    invoke-virtual/range {v23 .. v23}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v23

    .line 56
    .local v23, "element$iv$iv":I
    move/from16 v24, v23

    .local v24, "index":I
    const/16 v25, 0x0

    .line 27
    .local v25, "$i$a$-associate-CloverMapObjectCatalog$maps$1$1$1":I
    move-object/from16 v26, v0

    move/from16 v0, v24

    move/from16 v24, v2

    .end local v2    # "capacity$iv":I
    .local v0, "index":I
    .local v24, "capacity$iv":I
    .local v26, "$this$associate$iv":Ljava/lang/Iterable;
    invoke-virtual {v15, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 28
    .local v2, "item":Lorg/json/JSONObject;
    new-instance v34, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectDefinition;

    .line 29
    move/from16 v35, v0

    .end local v0    # "index":I
    .local v35, "index":I
    const-string v0, "localId"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v28

    .line 30
    const-string v0, "graphicsId"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v29

    .line 31
    const-string v0, "x"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v30

    .line 32
    const-string v0, "y"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v31

    .line 33
    const-string v0, "flag"

    move/from16 v36, v4

    const/4 v4, 0x0

    .end local v4    # "$i$a$-run-CloverMapObjectCatalog$maps$1":I
    .local v36, "$i$a$-run-CloverMapObjectCatalog$maps$1":I
    invoke-virtual {v2, v0, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v32

    .line 34
    const-string v0, "movementType"

    invoke-virtual {v2, v0, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v33

    .line 28
    move-object/from16 v27, v34

    invoke-direct/range {v27 .. v33}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectDefinition;-><init>(IIIIII)V

    move-object/from16 v0, v34

    .line 36
    .local v0, "definition":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectDefinition;
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectDefinition;->getLocalId()I

    move-result v18

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v4, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    .line 56
    .end local v0    # "definition":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectDefinition;
    .end local v2    # "item":Lorg/json/JSONObject;
    .end local v25    # "$i$a$-associate-CloverMapObjectCatalog$maps$1$1$1":I
    .end local v35    # "index":I
    invoke-virtual {v0}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {v3, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move/from16 v2, v24

    move-object/from16 v0, v26

    move/from16 v4, v36

    goto :goto_2

    .line 58
    .end local v23    # "element$iv$iv":I
    .end local v24    # "capacity$iv":I
    .end local v26    # "$this$associate$iv":Ljava/lang/Iterable;
    .end local v36    # "$i$a$-run-CloverMapObjectCatalog$maps$1":I
    .local v0, "$this$associate$iv":Ljava/lang/Iterable;
    .local v2, "capacity$iv":I
    .restart local v4    # "$i$a$-run-CloverMapObjectCatalog$maps$1":I
    :cond_1
    move-object/from16 v26, v0

    move/from16 v24, v2

    move/from16 v36, v4

    .line 54
    .end local v0    # "$this$associate$iv":Ljava/lang/Iterable;
    .end local v2    # "capacity$iv":I
    .end local v3    # "destination$iv$iv":Ljava/util/Map;
    .end local v4    # "$i$a$-run-CloverMapObjectCatalog$maps$1":I
    .end local v20    # "$this$associateTo$iv$iv":Ljava/lang/Iterable;
    .end local v21    # "$i$f$associateTo":I
    .restart local v24    # "capacity$iv":I
    .restart local v26    # "$this$associate$iv":Ljava/lang/Iterable;
    .restart local v36    # "$i$a$-run-CloverMapObjectCatalog$maps$1":I
    nop

    .line 37
    .end local v17    # "$i$f$associate":I
    .end local v24    # "capacity$iv":I
    .end local v26    # "$this$associate$iv":Ljava/lang/Iterable;
    nop

    .line 52
    .end local v13    # "key":Ljava/lang/String;
    .end local v14    # "$i$a$-associateWith-CloverMapObjectCatalog$maps$1$1":I
    .end local v15    # "array":Lorg/json/JSONArray;
    invoke-interface {v12, v11, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v2, p1

    move-object/from16 v0, v16

    move-object/from16 v3, v19

    goto/16 :goto_1

    .line 59
    .end local v11    # "element$iv$iv":Ljava/lang/Object;
    .end local v16    # "root":Lorg/json/JSONObject;
    .end local v19    # "$this$maps_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectCatalog;
    .end local v36    # "$i$a$-run-CloverMapObjectCatalog$maps$1":I
    .local v0, "root":Lorg/json/JSONObject;
    .local v3, "$this$maps_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectCatalog;
    .restart local v4    # "$i$a$-run-CloverMapObjectCatalog$maps$1":I
    :cond_2
    move-object/from16 v16, v0

    .end local v0    # "root":Lorg/json/JSONObject;
    .restart local v16    # "root":Lorg/json/JSONObject;
    move-object v0, v7

    check-cast v0, Ljava/util/Map;

    .line 50
    .end local v8    # "$this$associateWithTo$iv$iv":Lkotlin/sequences/Sequence;
    .end local v9    # "$i$f$associateWithTo":I
    nop

    .line 38
    .end local v5    # "$this$associateWith$iv":Lkotlin/sequences/Sequence;
    .end local v6    # "$i$f$associateWith":I
    .end local v7    # "result$iv":Ljava/util/LinkedHashMap;
    nop

    .line 19
    .end local v3    # "$this$maps_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectCatalog;
    .end local v4    # "$i$a$-run-CloverMapObjectCatalog$maps$1":I
    .end local v16    # "root":Lorg/json/JSONObject;
    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectCatalog;->maps:Ljava/util/Map;

    .line 18
    return-void

    .line 22
    .restart local v3    # "$this$maps_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectCatalog;
    .restart local v4    # "$i$a$-run-CloverMapObjectCatalog$maps$1":I
    :catchall_0
    move-exception v0

    move-object/from16 v19, v3

    move/from16 v36, v4

    move-object v2, v0

    .end local v3    # "$this$maps_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectCatalog;
    .end local v4    # "$i$a$-run-CloverMapObjectCatalog$maps$1":I
    .end local p1    # "context":Landroid/content/Context;
    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .restart local v19    # "$this$maps_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectCatalog;
    .restart local v36    # "$i$a$-run-CloverMapObjectCatalog$maps$1":I
    .restart local p1    # "context":Landroid/content/Context;
    :catchall_1
    move-exception v0

    move-object v3, v0

    invoke-static {v6, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v3
.end method


# virtual methods
.method public final find(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;I)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectDefinition;
    .locals 4
    .param p1, "location"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .param p2, "localId"    # I

    const-string v0, "location"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 42
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectCatalog;->maps:Ljava/util/Map;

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

    check-cast v0, Ljava/util/Map;

    if-eqz v0, :cond_0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectDefinition;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public final objects(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)Ljava/util/Collection;
    .locals 4
    .param p1, "location"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;",
            ")",
            "Ljava/util/Collection<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectDefinition;",
            ">;"
        }
    .end annotation

    const-string v0, "location"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 45
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectCatalog;->maps:Ljava/util/Map;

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

    check-cast v0, Ljava/util/Map;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    :cond_1
    return-object v0
.end method
