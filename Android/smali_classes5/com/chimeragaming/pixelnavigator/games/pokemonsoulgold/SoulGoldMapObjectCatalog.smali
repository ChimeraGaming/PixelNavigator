.class public final Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectCatalog;
.super Ljava/lang/Object;
.source "SoulGoldMapObjectCatalog.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSoulGoldMapObjectCatalog.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SoulGoldMapObjectCatalog.kt\ncom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectCatalog\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Sequences.kt\nkotlin/sequences/SequencesKt___SequencesKt\n+ 4 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 5 Maps.kt\nkotlin/collections/MapsKt__MapsKt\n*L\n1#1,50:1\n1#2:51\n763#3,2:52\n779#3,2:54\n782#3:60\n1557#4:56\n1628#4,3:57\n381#5,7:61\n*S KotlinDebug\n*F\n+ 1 SoulGoldMapObjectCatalog.kt\ncom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectCatalog\n*L\n24#1:52,2\n24#1:54,2\n24#1:60\n26#1:56\n26#1:57,3\n42#1:61,7\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000<\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010%\n\u0002\u0010\u0008\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0014\u0010\u000f\u001a\u0008\u0012\u0004\u0012\u00020\u000e0\r2\u0006\u0010\u0010\u001a\u00020\u0011J\u0010\u0010\u0012\u001a\u0004\u0018\u00010\t2\u0006\u0010\u0013\u001a\u00020\u0008R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001c\u0010\u0006\u001a\u0010\u0012\u0004\u0012\u00020\u0008\u0012\u0006\u0012\u0004\u0018\u00010\t0\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R \u0010\n\u001a\u0014\u0012\u0004\u0012\u00020\u000c\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u000e0\r0\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0014"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectCatalog;",
        "",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "spriteCache",
        "",
        "",
        "Landroid/graphics/Bitmap;",
        "maps",
        "",
        "",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectDefinition;",
        "objects",
        "location",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;",
        "sprite",
        "graphicsId",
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
.field private final context:Landroid/content/Context;

.field private final maps:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectDefinition;",
            ">;>;"
        }
    .end annotation
.end field

.field private final spriteCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 35
    .param p1, "context"    # Landroid/content/Context;

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v0, "context"

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 17
    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectCatalog;->context:Landroid/content/Context;

    .line 18
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectCatalog;->spriteCache:Ljava/util/Map;

    .line 19
    move-object v3, v1

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectCatalog;

    .local v3, "$this$maps_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectCatalog;
    const/4 v4, 0x0

    .line 20
    .local v4, "$i$a$-run-SoulGoldMapObjectCatalog$maps$1":I
    nop

    .line 21
    iget-object v0, v3, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectCatalog;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v5, "games/pokemon_soulgold/objects/map_objects.json"

    invoke-virtual {v0, v5}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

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

    .line 51
    .local v0, "it":Ljava/io/BufferedReader;
    const/4 v5, 0x0

    .line 22
    .local v5, "$i$a$-use-SoulGoldMapObjectCatalog$maps$1$root$1":I
    move-object v7, v0

    check-cast v7, Ljava/io/Reader;

    invoke-static {v7}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .end local v0    # "it":Ljava/io/BufferedReader;
    .end local v5    # "$i$a$-use-SoulGoldMapObjectCatalog$maps$1$root$1":I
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

    .line 52
    .local v6, "$i$f$associateWith":I
    new-instance v7, Ljava/util/LinkedHashMap;

    invoke-direct {v7}, Ljava/util/LinkedHashMap;-><init>()V

    .line 53
    .local v7, "result$iv":Ljava/util/LinkedHashMap;
    move-object v8, v5

    .local v8, "$this$associateWithTo$iv$iv":Lkotlin/sequences/Sequence;
    const/4 v9, 0x0

    .line 54
    .local v9, "$i$f$associateWithTo":I
    invoke-interface {v8}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_1
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_2

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .line 55
    .local v11, "element$iv$iv":Ljava/lang/Object;
    move-object v12, v7

    check-cast v12, Ljava/util/Map;

    move-object v13, v11

    check-cast v13, Ljava/lang/String;

    .local v13, "key":Ljava/lang/String;
    const/4 v14, 0x0

    .line 25
    .local v14, "$i$a$-associateWith-SoulGoldMapObjectCatalog$maps$1$1":I
    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v15

    .line 26
    .local v15, "values":Lorg/json/JSONArray;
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

    .line 56
    .local v2, "$i$f$map":I
    move/from16 v17, v2

    .end local v2    # "$i$f$map":I
    .local v17, "$i$f$map":I
    new-instance v2, Ljava/util/ArrayList;

    move-object/from16 v18, v3

    .end local v3    # "$this$maps_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectCatalog;
    .local v18, "$this$maps_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectCatalog;
    const/16 v3, 0xa

    invoke-static {v0, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v2, Ljava/util/Collection;

    .local v2, "destination$iv$iv":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/16 v19, 0x0

    .line 57
    .local v19, "$i$f$mapTo":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v20

    :goto_2
    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->hasNext()Z

    move-result v21

    if-eqz v21, :cond_1

    move-object/from16 v21, v20

    check-cast v21, Lkotlin/collections/IntIterator;

    invoke-virtual/range {v21 .. v21}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v21

    .line 58
    .local v21, "item$iv$iv":I
    move/from16 v22, v21

    .local v22, "index":I
    const/16 v23, 0x0

    .line 27
    .local v23, "$i$a$-map-SoulGoldMapObjectCatalog$maps$1$1$1":I
    move-object/from16 v24, v0

    move/from16 v0, v22

    move-object/from16 v22, v3

    .end local v3    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .local v0, "index":I
    .local v22, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .local v24, "$this$map$iv":Ljava/lang/Iterable;
    invoke-virtual {v15, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 28
    .local v3, "item":Lorg/json/JSONObject;
    move/from16 v32, v0

    .end local v0    # "index":I
    .local v32, "index":I
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectDefinition;

    .line 29
    move/from16 v33, v4

    .end local v4    # "$i$a$-run-SoulGoldMapObjectCatalog$maps$1":I
    .local v33, "$i$a$-run-SoulGoldMapObjectCatalog$maps$1":I
    const-string v4, "localId"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v26

    .line 30
    const-string v4, "graphicsId"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v27

    .line 31
    const-string v4, "movementType"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    move-object/from16 v34, v5

    .end local v5    # "$this$associateWith$iv":Lkotlin/sequences/Sequence;
    .local v34, "$this$associateWith$iv":Lkotlin/sequences/Sequence;
    const-string v5, "getString(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 32
    const-string v5, "x"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v29

    .line 33
    const-string v5, "y"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v30

    .line 34
    const-string v5, "flag"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v31

    .line 28
    move-object/from16 v25, v0

    move-object/from16 v28, v4

    invoke-direct/range {v25 .. v31}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectDefinition;-><init>(IILjava/lang/String;III)V

    .line 35
    nop

    .line 58
    .end local v3    # "item":Lorg/json/JSONObject;
    .end local v23    # "$i$a$-map-SoulGoldMapObjectCatalog$maps$1$1$1":I
    .end local v32    # "index":I
    invoke-interface {v2, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v3, v22

    move-object/from16 v0, v24

    move/from16 v4, v33

    move-object/from16 v5, v34

    goto :goto_2

    .line 59
    .end local v21    # "item$iv$iv":I
    .end local v22    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v24    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v33    # "$i$a$-run-SoulGoldMapObjectCatalog$maps$1":I
    .end local v34    # "$this$associateWith$iv":Lkotlin/sequences/Sequence;
    .local v0, "$this$map$iv":Ljava/lang/Iterable;
    .local v3, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .restart local v4    # "$i$a$-run-SoulGoldMapObjectCatalog$maps$1":I
    .restart local v5    # "$this$associateWith$iv":Lkotlin/sequences/Sequence;
    :cond_1
    move-object/from16 v24, v0

    move-object/from16 v22, v3

    move/from16 v33, v4

    move-object/from16 v34, v5

    .end local v0    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$a$-run-SoulGoldMapObjectCatalog$maps$1":I
    .end local v5    # "$this$associateWith$iv":Lkotlin/sequences/Sequence;
    .end local v19    # "$i$f$mapTo":I
    .restart local v24    # "$this$map$iv":Ljava/lang/Iterable;
    .restart local v33    # "$i$a$-run-SoulGoldMapObjectCatalog$maps$1":I
    .restart local v34    # "$this$associateWith$iv":Lkotlin/sequences/Sequence;
    move-object v0, v2

    check-cast v0, Ljava/util/List;

    .line 56
    nop

    .line 36
    .end local v17    # "$i$f$map":I
    .end local v24    # "$this$map$iv":Ljava/lang/Iterable;
    nop

    .line 55
    .end local v13    # "key":Ljava/lang/String;
    .end local v14    # "$i$a$-associateWith-SoulGoldMapObjectCatalog$maps$1$1":I
    .end local v15    # "values":Lorg/json/JSONArray;
    invoke-interface {v12, v11, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v2, p1

    move-object/from16 v0, v16

    move-object/from16 v3, v18

    goto/16 :goto_1

    .line 60
    .end local v11    # "element$iv$iv":Ljava/lang/Object;
    .end local v16    # "root":Lorg/json/JSONObject;
    .end local v18    # "$this$maps_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectCatalog;
    .end local v33    # "$i$a$-run-SoulGoldMapObjectCatalog$maps$1":I
    .end local v34    # "$this$associateWith$iv":Lkotlin/sequences/Sequence;
    .local v0, "root":Lorg/json/JSONObject;
    .local v3, "$this$maps_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectCatalog;
    .restart local v4    # "$i$a$-run-SoulGoldMapObjectCatalog$maps$1":I
    .restart local v5    # "$this$associateWith$iv":Lkotlin/sequences/Sequence;
    :cond_2
    move-object/from16 v16, v0

    .end local v0    # "root":Lorg/json/JSONObject;
    .restart local v16    # "root":Lorg/json/JSONObject;
    move-object v0, v7

    check-cast v0, Ljava/util/Map;

    .line 53
    .end local v8    # "$this$associateWithTo$iv$iv":Lkotlin/sequences/Sequence;
    .end local v9    # "$i$f$associateWithTo":I
    nop

    .line 37
    .end local v5    # "$this$associateWith$iv":Lkotlin/sequences/Sequence;
    .end local v6    # "$i$f$associateWith":I
    .end local v7    # "result$iv":Ljava/util/LinkedHashMap;
    nop

    .line 19
    .end local v3    # "$this$maps_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectCatalog;
    .end local v4    # "$i$a$-run-SoulGoldMapObjectCatalog$maps$1":I
    .end local v16    # "root":Lorg/json/JSONObject;
    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectCatalog;->maps:Ljava/util/Map;

    .line 17
    return-void

    .line 22
    .restart local v3    # "$this$maps_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectCatalog;
    .restart local v4    # "$i$a$-run-SoulGoldMapObjectCatalog$maps$1":I
    :catchall_0
    move-exception v0

    move-object/from16 v18, v3

    move/from16 v33, v4

    move-object v2, v0

    .end local v3    # "$this$maps_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectCatalog;
    .end local v4    # "$i$a$-run-SoulGoldMapObjectCatalog$maps$1":I
    .end local p1    # "context":Landroid/content/Context;
    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .restart local v18    # "$this$maps_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectCatalog;
    .restart local v33    # "$i$a$-run-SoulGoldMapObjectCatalog$maps$1":I
    .restart local p1    # "context":Landroid/content/Context;
    :catchall_1
    move-exception v0

    move-object v3, v0

    invoke-static {v6, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v3
.end method


# virtual methods
.method public final objects(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;)Ljava/util/List;
    .locals 2
    .param p1, "location"    # Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectDefinition;",
            ">;"
        }
    .end annotation

    const-string v0, "location"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 40
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectCatalog;->maps:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->getAssetKey()Ljava/lang/String;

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

.method public final sprite(I)Landroid/graphics/Bitmap;
    .locals 11
    .param p1, "graphicsId"    # I

    .line 42
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectCatalog;->spriteCache:Ljava/util/Map;

    .local v0, "$this$getOrPut$iv":Ljava/util/Map;
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .local v1, "key$iv":Ljava/lang/Object;
    const/4 v2, 0x0

    .line 61
    .local v2, "$i$f$getOrPut":I
    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 62
    .local v3, "value$iv":Ljava/lang/Object;
    if-nez v3, :cond_0

    .line 63
    const/4 v4, 0x0

    .line 43
    .local v4, "$i$a$-getOrPut-SoulGoldMapObjectCatalog$sprite$1":I
    nop

    .line 44
    const/4 v5, 0x0

    :try_start_0
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectCatalog;->context:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "games/pokemon_soulgold/objects/sprites/"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ".png"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v6

    check-cast v6, Ljava/io/Closeable;
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    move-object v7, v6

    check-cast v7, Ljava/io/InputStream;

    .line 51
    .local v7, "p0":Ljava/io/InputStream;
    const/4 v8, 0x0

    .local v8, "$i$a$-use-SoulGoldMapObjectCatalog$sprite$1$1":I
    const/4 v9, 0x0

    .line 44
    .local v9, "$i$f$sprite$lambda$4$stub_for_inlining":I
    invoke-static {v7}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v10
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .end local v7    # "p0":Ljava/io/InputStream;
    .end local v8    # "$i$a$-use-SoulGoldMapObjectCatalog$sprite$1$1":I
    .end local v9    # "$i$f$sprite$lambda$4$stub_for_inlining":I
    :try_start_2
    invoke-static {v6, v5}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_2
    .catch Ljava/io/FileNotFoundException; {:try_start_2 .. :try_end_2} :catch_0

    move-object v5, v10

    goto :goto_0

    :catchall_0
    move-exception v7

    .end local v0    # "$this$getOrPut$iv":Ljava/util/Map;
    .end local v1    # "key$iv":Ljava/lang/Object;
    .end local v2    # "$i$f$getOrPut":I
    .end local v3    # "value$iv":Ljava/lang/Object;
    .end local v4    # "$i$a$-getOrPut-SoulGoldMapObjectCatalog$sprite$1":I
    .end local p1    # "graphicsId":I
    :try_start_3
    throw v7
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .restart local v0    # "$this$getOrPut$iv":Ljava/util/Map;
    .restart local v1    # "key$iv":Ljava/lang/Object;
    .restart local v2    # "$i$f$getOrPut":I
    .restart local v3    # "value$iv":Ljava/lang/Object;
    .restart local v4    # "$i$a$-getOrPut-SoulGoldMapObjectCatalog$sprite$1":I
    .restart local p1    # "graphicsId":I
    :catchall_1
    move-exception v8

    :try_start_4
    invoke-static {v6, v7}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v0    # "$this$getOrPut$iv":Ljava/util/Map;
    .end local v1    # "key$iv":Ljava/lang/Object;
    .end local v2    # "$i$f$getOrPut":I
    .end local v3    # "value$iv":Ljava/lang/Object;
    .end local v4    # "$i$a$-getOrPut-SoulGoldMapObjectCatalog$sprite$1":I
    .end local p1    # "graphicsId":I
    throw v8
    :try_end_4
    .catch Ljava/io/FileNotFoundException; {:try_start_4 .. :try_end_4} :catch_0

    .line 45
    .restart local v0    # "$this$getOrPut$iv":Ljava/util/Map;
    .restart local v1    # "key$iv":Ljava/lang/Object;
    .restart local v2    # "$i$f$getOrPut":I
    .restart local v3    # "value$iv":Ljava/lang/Object;
    .restart local v4    # "$i$a$-getOrPut-SoulGoldMapObjectCatalog$sprite$1":I
    .restart local p1    # "graphicsId":I
    :catch_0
    move-exception v6

    .line 46
    .local v6, "<unused var>":Ljava/io/FileNotFoundException;
    nop

    .line 47
    .end local v6    # "<unused var>":Ljava/io/FileNotFoundException;
    :goto_0
    nop

    .line 63
    .end local v4    # "$i$a$-getOrPut-SoulGoldMapObjectCatalog$sprite$1":I
    move-object v4, v5

    .line 64
    .local v4, "answer$iv":Ljava/lang/Object;
    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    nop

    .end local v4    # "answer$iv":Ljava/lang/Object;
    goto :goto_1

    .line 67
    :cond_0
    move-object v4, v3

    .line 62
    :goto_1
    nop

    .end local v0    # "$this$getOrPut$iv":Ljava/util/Map;
    .end local v1    # "key$iv":Ljava/lang/Object;
    .end local v2    # "$i$f$getOrPut":I
    .end local v3    # "value$iv":Ljava/lang/Object;
    check-cast v4, Landroid/graphics/Bitmap;

    .line 48
    return-object v4
.end method
