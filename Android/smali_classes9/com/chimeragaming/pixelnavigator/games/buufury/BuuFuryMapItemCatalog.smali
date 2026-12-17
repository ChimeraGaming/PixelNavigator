.class public final Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemCatalog;
.super Ljava/lang/Object;
.source "BuuFuryMapItemCatalog.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nBuuFuryMapItemCatalog.kt\nKotlin\n*S Kotlin\n*F\n+ 1 BuuFuryMapItemCatalog.kt\ncom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemCatalog\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Sequences.kt\nkotlin/sequences/SequencesKt___SequencesKt\n+ 4 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,44:1\n1#2:45\n662#3:46\n743#3,2:47\n746#3:53\n1557#4:49\n1628#4,3:50\n*S KotlinDebug\n*F\n+ 1 BuuFuryMapItemCatalog.kt\ncom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemCatalog\n*L\n23#1:46\n23#1:47,2\n23#1:53\n26#1:49\n26#1:50,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010$\n\u0002\u0010\t\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0014\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\n0\t2\u0006\u0010\u000c\u001a\u00020\u0008R \u0010\u0006\u001a\u0014\u0012\u0004\u0012\u00020\u0008\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\n0\t0\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\r"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemCatalog;",
        "",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "itemsByDescriptor",
        "",
        "",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;",
        "items",
        "descriptor",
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
.field private final itemsByDescriptor:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 39
    .param p1, "context"    # Landroid/content/Context;

    move-object/from16 v1, p0

    const-string v0, "context"

    move-object/from16 v2, p1

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 17
    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 18
    move-object v3, v1

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemCatalog;

    .local v3, "$this$itemsByDescriptor_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemCatalog;
    const/4 v4, 0x0

    .line 19
    .local v4, "$i$a$-run-BuuFuryMapItemCatalog$itemsByDescriptor$1":I
    nop

    .line 20
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v5, "games/dragon_ball_z_buus_fury/items/map_items.json"

    invoke-virtual {v0, v5}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    const-string v5, "open(...)"

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 21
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

    .line 45
    .local v0, "it":Ljava/io/BufferedReader;
    const/4 v5, 0x0

    .line 21
    .local v5, "$i$a$-use-BuuFuryMapItemCatalog$itemsByDescriptor$1$root$1":I
    move-object v7, v0

    check-cast v7, Ljava/io/Reader;

    invoke-static {v7}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .end local v0    # "it":Ljava/io/BufferedReader;
    .end local v5    # "$i$a$-use-BuuFuryMapItemCatalog$itemsByDescriptor$1$root$1":I
    const/4 v0, 0x0

    invoke-static {v6, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 19
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, v7}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 23
    .local v0, "root":Lorg/json/JSONObject;
    invoke-virtual {v0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v5

    const-string v6, "keys(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v5}, Lkotlin/sequences/SequencesKt;->asSequence(Ljava/util/Iterator;)Lkotlin/sequences/Sequence;

    move-result-object v5

    .local v5, "$this$associate$iv":Lkotlin/sequences/Sequence;
    const/4 v6, 0x0

    .line 46
    .local v6, "$i$f$associate":I
    new-instance v7, Ljava/util/LinkedHashMap;

    invoke-direct {v7}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v7, Ljava/util/Map;

    .local v7, "destination$iv$iv":Ljava/util/Map;
    move-object v8, v5

    .local v8, "$this$associateTo$iv$iv":Lkotlin/sequences/Sequence;
    const/4 v9, 0x0

    .line 47
    .local v9, "$i$f$associateTo":I
    invoke-interface {v8}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_1
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_2

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .line 48
    .local v11, "element$iv$iv":Ljava/lang/Object;
    move-object v12, v11

    check-cast v12, Ljava/lang/String;

    .local v12, "descriptorText":Ljava/lang/String;
    const/4 v13, 0x0

    .line 24
    .local v13, "$i$a$-associate-BuuFuryMapItemCatalog$itemsByDescriptor$1$1":I
    invoke-static {v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/16 v14, 0x10

    invoke-static {v14}, Lkotlin/text/CharsKt;->checkRadix(I)I

    move-result v14

    invoke-static {v12, v14}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v24

    .line 25
    .local v24, "descriptor":J
    invoke-virtual {v0, v12}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v14

    .line 26
    .local v14, "values":Lorg/json/JSONArray;
    invoke-static/range {v24 .. v25}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    move-object/from16 v26, v0

    .end local v0    # "root":Lorg/json/JSONObject;
    .local v26, "root":Lorg/json/JSONObject;
    const/4 v0, 0x0

    invoke-virtual {v14}, Lorg/json/JSONArray;->length()I

    move-result v2

    invoke-static {v0, v2}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 49
    .local v2, "$i$f$map":I
    move/from16 v27, v2

    .end local v2    # "$i$f$map":I
    .local v27, "$i$f$map":I
    new-instance v2, Ljava/util/ArrayList;

    move-object/from16 v28, v3

    .end local v3    # "$this$itemsByDescriptor_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemCatalog;
    .local v28, "$this$itemsByDescriptor_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemCatalog;
    const/16 v3, 0xa

    invoke-static {v0, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v2, Ljava/util/Collection;

    .local v2, "destination$iv$iv":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/16 v29, 0x0

    .line 50
    .local v29, "$i$f$mapTo":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v30

    :goto_2
    invoke-interface/range {v30 .. v30}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_1

    move-object/from16 v16, v30

    check-cast v16, Lkotlin/collections/IntIterator;

    invoke-virtual/range {v16 .. v16}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v31

    .line 51
    .local v31, "item$iv$iv":I
    move/from16 v32, v31

    .local v32, "index":I
    const/16 v33, 0x0

    .line 27
    .local v33, "$i$a$-map-BuuFuryMapItemCatalog$itemsByDescriptor$1$1$1":I
    move-object/from16 v34, v0

    move/from16 v0, v32

    move-object/from16 v32, v3

    .end local v3    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .local v0, "index":I
    .local v32, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .local v34, "$this$map$iv":Ljava/lang/Iterable;
    invoke-virtual {v14, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 28
    .local v3, "item":Lorg/json/JSONObject;
    move/from16 v35, v0

    .end local v0    # "index":I
    .local v35, "index":I
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;

    .line 29
    nop

    .line 30
    move/from16 v36, v4

    .end local v4    # "$i$a$-run-BuuFuryMapItemCatalog$itemsByDescriptor$1":I
    .local v36, "$i$a$-run-BuuFuryMapItemCatalog$itemsByDescriptor$1":I
    const-string v4, "kind"

    move-object/from16 v37, v5

    .end local v5    # "$this$associate$iv":Lkotlin/sequences/Sequence;
    .local v37, "$this$associate$iv":Lkotlin/sequences/Sequence;
    const-string v5, "chest"

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "optString(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 31
    const-string v5, "x"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v19

    .line 32
    const-string v5, "y"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v20

    .line 33
    const-string v5, "itemId"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v21

    .line 34
    const-string v5, "name"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    move/from16 v38, v6

    .end local v6    # "$i$f$associate":I
    .local v38, "$i$f$associate":I
    const-string v6, "getString(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 35
    const-string v6, "flag"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v23

    .line 28
    move-object v6, v15

    move-object v15, v0

    move-wide/from16 v16, v24

    move-object/from16 v18, v4

    move-object/from16 v22, v5

    invoke-direct/range {v15 .. v23}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;-><init>(JLjava/lang/String;IIILjava/lang/String;I)V

    .line 36
    nop

    .line 51
    .end local v3    # "item":Lorg/json/JSONObject;
    .end local v33    # "$i$a$-map-BuuFuryMapItemCatalog$itemsByDescriptor$1$1$1":I
    .end local v35    # "index":I
    invoke-interface {v2, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object v15, v6

    move-object/from16 v3, v32

    move-object/from16 v0, v34

    move/from16 v4, v36

    move-object/from16 v5, v37

    move/from16 v6, v38

    goto :goto_2

    .line 52
    .end local v31    # "item$iv$iv":I
    .end local v32    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v34    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v36    # "$i$a$-run-BuuFuryMapItemCatalog$itemsByDescriptor$1":I
    .end local v37    # "$this$associate$iv":Lkotlin/sequences/Sequence;
    .end local v38    # "$i$f$associate":I
    .local v0, "$this$map$iv":Ljava/lang/Iterable;
    .local v3, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .restart local v4    # "$i$a$-run-BuuFuryMapItemCatalog$itemsByDescriptor$1":I
    .restart local v5    # "$this$associate$iv":Lkotlin/sequences/Sequence;
    .restart local v6    # "$i$f$associate":I
    :cond_1
    move-object/from16 v34, v0

    move-object/from16 v32, v3

    move/from16 v36, v4

    move-object/from16 v37, v5

    move/from16 v38, v6

    move-object v6, v15

    .end local v0    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$a$-run-BuuFuryMapItemCatalog$itemsByDescriptor$1":I
    .end local v5    # "$this$associate$iv":Lkotlin/sequences/Sequence;
    .end local v6    # "$i$f$associate":I
    .end local v29    # "$i$f$mapTo":I
    .restart local v34    # "$this$map$iv":Ljava/lang/Iterable;
    .restart local v36    # "$i$a$-run-BuuFuryMapItemCatalog$itemsByDescriptor$1":I
    .restart local v37    # "$this$associate$iv":Lkotlin/sequences/Sequence;
    .restart local v38    # "$i$f$associate":I
    move-object v0, v2

    check-cast v0, Ljava/util/List;

    .line 49
    nop

    .line 26
    .end local v27    # "$i$f$map":I
    .end local v34    # "$this$map$iv":Ljava/lang/Iterable;
    invoke-static {v6, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    .line 37
    nop

    .line 48
    .end local v12    # "descriptorText":Ljava/lang/String;
    .end local v13    # "$i$a$-associate-BuuFuryMapItemCatalog$itemsByDescriptor$1$1":I
    .end local v14    # "values":Lorg/json/JSONArray;
    .end local v24    # "descriptor":J
    invoke-virtual {v0}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {v7, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v2, p1

    move-object/from16 v0, v26

    move-object/from16 v3, v28

    move/from16 v6, v38

    goto/16 :goto_1

    .line 53
    .end local v11    # "element$iv$iv":Ljava/lang/Object;
    .end local v26    # "root":Lorg/json/JSONObject;
    .end local v28    # "$this$itemsByDescriptor_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemCatalog;
    .end local v36    # "$i$a$-run-BuuFuryMapItemCatalog$itemsByDescriptor$1":I
    .end local v37    # "$this$associate$iv":Lkotlin/sequences/Sequence;
    .end local v38    # "$i$f$associate":I
    .local v0, "root":Lorg/json/JSONObject;
    .local v3, "$this$itemsByDescriptor_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemCatalog;
    .restart local v4    # "$i$a$-run-BuuFuryMapItemCatalog$itemsByDescriptor$1":I
    .restart local v5    # "$this$associate$iv":Lkotlin/sequences/Sequence;
    .restart local v6    # "$i$f$associate":I
    :cond_2
    nop

    .line 46
    .end local v7    # "destination$iv$iv":Ljava/util/Map;
    .end local v8    # "$this$associateTo$iv$iv":Lkotlin/sequences/Sequence;
    .end local v9    # "$i$f$associateTo":I
    nop

    .line 38
    .end local v5    # "$this$associate$iv":Lkotlin/sequences/Sequence;
    .end local v6    # "$i$f$associate":I
    nop

    .line 18
    .end local v0    # "root":Lorg/json/JSONObject;
    .end local v3    # "$this$itemsByDescriptor_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemCatalog;
    .end local v4    # "$i$a$-run-BuuFuryMapItemCatalog$itemsByDescriptor$1":I
    iput-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemCatalog;->itemsByDescriptor:Ljava/util/Map;

    .line 17
    return-void

    .line 21
    .restart local v3    # "$this$itemsByDescriptor_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemCatalog;
    .restart local v4    # "$i$a$-run-BuuFuryMapItemCatalog$itemsByDescriptor$1":I
    :catchall_0
    move-exception v0

    move-object/from16 v28, v3

    move/from16 v36, v4

    move-object v2, v0

    .end local v3    # "$this$itemsByDescriptor_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemCatalog;
    .end local v4    # "$i$a$-run-BuuFuryMapItemCatalog$itemsByDescriptor$1":I
    .end local p1    # "context":Landroid/content/Context;
    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .restart local v28    # "$this$itemsByDescriptor_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemCatalog;
    .restart local v36    # "$i$a$-run-BuuFuryMapItemCatalog$itemsByDescriptor$1":I
    .restart local p1    # "context":Landroid/content/Context;
    :catchall_1
    move-exception v0

    move-object v3, v0

    invoke-static {v6, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v3
.end method


# virtual methods
.method public final items(J)Ljava/util/List;
    .locals 2
    .param p1, "descriptor"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;",
            ">;"
        }
    .end annotation

    .line 42
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemCatalog;->itemsByDescriptor:Ljava/util/Map;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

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
