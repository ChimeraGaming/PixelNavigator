.class public final Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;
.super Ljava/lang/Object;
.source "GameAssetPack.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nGameAssetPack.kt\nKotlin\n*S Kotlin\n*F\n+ 1 GameAssetPack.kt\ncom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,59:1\n1#2:60\n1187#3,2:61\n1261#3,2:63\n1557#3:65\n1628#3,3:66\n1264#3:69\n*S KotlinDebug\n*F\n+ 1 GameAssetPack.kt\ncom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry\n*L\n35#1:61,2\n35#1:63,2\n44#1:65\n44#1:66,3\n35#1:69\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000$\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0018\u0010\u0008\u001a\u0004\u0018\u00010\u00072\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u0006J\u001c\u0010\u000c\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00070\u00052\u0006\u0010\t\u001a\u00020\nH\u0002R\u001c\u0010\u0004\u001a\u0010\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u0007\u0018\u00010\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\r"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;",
        "",
        "<init>",
        "()V",
        "cached",
        "",
        "",
        "Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;",
        "find",
        "context",
        "Landroid/content/Context;",
        "gameId",
        "all",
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


# static fields
.field public static final INSTANCE:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;

.field private static volatile cached:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;->INSTANCE:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final all(Landroid/content/Context;)Ljava/util/Map;
    .locals 45
    .param p1, "context"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;",
            ">;"
        }
    .end annotation

    .line 29
    sget-object v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;->cached:Ljava/util/Map;

    if-nez v0, :cond_4

    monitor-enter p0

    const/4 v1, 0x0

    .line 30
    .local v1, "$i$a$-synchronized-GameAssetPackRegistry$all$1":I
    :try_start_0
    sget-object v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;->cached:Ljava/util/Map;

    if-nez v0, :cond_3

    sget-object v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;->INSTANCE:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;

    move-object v2, v0

    .local v2, "$this$all_u24lambda_u245_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;
    const/4 v3, 0x0

    .line 31
    .local v3, "$i$a$-run-GameAssetPackRegistry$all$1$1":I
    nop

    .line 32
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v4, "game_asset_packs.json"

    invoke-virtual {v0, v4}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    const-string v4, "open(...)"

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v4, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v5, Ljava/io/InputStreamReader;

    invoke-direct {v5, v0, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    check-cast v5, Ljava/io/Reader;

    instance-of v0, v5, Ljava/io/BufferedReader;

    if-eqz v0, :cond_0

    check-cast v5, Ljava/io/BufferedReader;

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/io/BufferedReader;

    const/16 v4, 0x2000

    invoke-direct {v0, v5, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object v5, v0

    :goto_0
    check-cast v5, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    move-object v0, v5

    check-cast v0, Ljava/io/BufferedReader;

    .line 60
    .local v0, "it":Ljava/io/BufferedReader;
    const/4 v4, 0x0

    .line 32
    .local v4, "$i$a$-use-GameAssetPackRegistry$all$1$1$root$1":I
    move-object v6, v0

    check-cast v6, Ljava/io/Reader;

    invoke-static {v6}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .end local v0    # "it":Ljava/io/BufferedReader;
    .end local v4    # "$i$a$-use-GameAssetPackRegistry$all$1$1$root$1":I
    const/4 v0, 0x0

    :try_start_2
    invoke-static {v5, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 31
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, v6}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 34
    .local v0, "root":Lorg/json/JSONObject;
    const-string v4, "packs"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    .line 35
    .local v4, "packs":Lorg/json/JSONArray;
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v5

    const/4 v6, 0x0

    invoke-static {v6, v5}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v5

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$associate$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 61
    .local v7, "$i$f$associate":I
    const/16 v8, 0xa

    invoke-static {v5, v8}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v9

    invoke-static {v9}, Lkotlin/collections/MapsKt;->mapCapacity(I)I

    move-result v9

    const/16 v10, 0x10

    invoke-static {v9, v10}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v9

    .line 62
    .local v9, "capacity$iv":I
    new-instance v10, Ljava/util/LinkedHashMap;

    invoke-direct {v10, v9}, Ljava/util/LinkedHashMap;-><init>(I)V

    check-cast v10, Ljava/util/Map;

    .local v10, "destination$iv$iv":Ljava/util/Map;
    move-object v11, v5

    .local v11, "$this$associateTo$iv$iv":Ljava/lang/Iterable;
    const/4 v12, 0x0

    .line 63
    .local v12, "$i$f$associateTo":I
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_1
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_2

    move-object v14, v13

    check-cast v14, Lkotlin/collections/IntIterator;

    invoke-virtual {v14}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v14

    .line 64
    .local v14, "element$iv$iv":I
    move v15, v14

    .local v15, "index":I
    const/16 v16, 0x0

    .line 36
    .local v16, "$i$a$-associate-GameAssetPackRegistry$all$1$1$1":I
    invoke-virtual {v4, v15}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v17

    move-object/from16 v18, v17

    .line 37
    .local v18, "item":Lorg/json/JSONObject;
    const-string v8, "shards"

    move-object/from16 v6, v18

    .end local v18    # "item":Lorg/json/JSONObject;
    .local v6, "item":Lorg/json/JSONObject;
    invoke-virtual {v6, v8}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    .line 38
    .local v8, "shardValues":Lorg/json/JSONArray;
    nop

    .line 39
    move-object/from16 v18, v0

    .end local v0    # "root":Lorg/json/JSONObject;
    .local v18, "root":Lorg/json/JSONObject;
    const-string v0, "gameId"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move/from16 v28, v1

    .end local v1    # "$i$a$-synchronized-GameAssetPackRegistry$all$1":I
    .local v28, "$i$a$-synchronized-GameAssetPackRegistry$all$1":I
    const-string v1, "getString(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 40
    const-string v1, "displayName"

    invoke-virtual {v6, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object/from16 v29, v2

    .end local v2    # "$this$all_u24lambda_u245_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;
    .local v29, "$this$all_u24lambda_u245_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;
    const-string v2, "getString(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 41
    const-string v2, "version"

    invoke-virtual {v6, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move/from16 v30, v3

    .end local v3    # "$i$a$-run-GameAssetPackRegistry$all$1$1":I
    .local v30, "$i$a$-run-GameAssetPackRegistry$all$1$1":I
    const-string v3, "getString(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 42
    const-string v3, "installVersion"

    move-object/from16 v31, v4

    .end local v4    # "packs":Lorg/json/JSONArray;
    .local v31, "packs":Lorg/json/JSONArray;
    const-string v4, "version"

    invoke-virtual {v6, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "optString(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 43
    const-string v4, "installedBytes"

    invoke-virtual {v6, v4}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v25

    .line 44
    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v4

    move-object/from16 v32, v5

    const/4 v5, 0x0

    .end local v5    # "$this$associate$iv":Ljava/lang/Iterable;
    .local v32, "$this$associate$iv":Ljava/lang/Iterable;
    invoke-static {v5, v4}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$map$iv":Ljava/lang/Iterable;
    const/16 v19, 0x0

    .line 65
    .local v19, "$i$f$map":I
    new-instance v5, Ljava/util/ArrayList;

    move-object/from16 v33, v6

    move/from16 v17, v7

    const/16 v6, 0xa

    .end local v6    # "item":Lorg/json/JSONObject;
    .end local v7    # "$i$f$associate":I
    .local v17, "$i$f$associate":I
    .local v33, "item":Lorg/json/JSONObject;
    invoke-static {v4, v6}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v7

    invoke-direct {v5, v7}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v5, Ljava/util/Collection;

    .local v5, "destination$iv$iv":Ljava/util/Collection;
    move-object v7, v4

    .local v7, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/16 v20, 0x0

    .line 66
    .local v20, "$i$f$mapTo":I
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v21

    :goto_2
    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->hasNext()Z

    move-result v22

    if-eqz v22, :cond_1

    move-object/from16 v22, v21

    check-cast v22, Lkotlin/collections/IntIterator;

    invoke-virtual/range {v22 .. v22}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v22

    .line 67
    .local v22, "item$iv$iv":I
    move/from16 v23, v22

    .local v23, "shardIndex":I
    const/16 v24, 0x0

    .line 45
    .local v24, "$i$a$-map-GameAssetPackRegistry$all$1$1$1$pack$1":I
    move/from16 v6, v23

    .end local v23    # "shardIndex":I
    .local v6, "shardIndex":I
    invoke-virtual {v8, v6}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v23

    move-object/from16 v27, v23

    .line 46
    .local v27, "shard":Lorg/json/JSONObject;
    move-object/from16 v23, v4

    .end local v4    # "$this$map$iv":Ljava/lang/Iterable;
    .local v23, "$this$map$iv":Ljava/lang/Iterable;
    new-instance v4, Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;

    .line 47
    move/from16 v40, v6

    .end local v6    # "shardIndex":I
    .local v40, "shardIndex":I
    const-string v6, "name"

    move-object/from16 v41, v7

    move-object/from16 v7, v27

    .end local v27    # "shard":Lorg/json/JSONObject;
    .local v7, "shard":Lorg/json/JSONObject;
    .local v41, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    invoke-virtual {v7, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    move-object/from16 v42, v8

    .end local v8    # "shardValues":Lorg/json/JSONArray;
    .local v42, "shardValues":Lorg/json/JSONArray;
    const-string v8, "getString(...)"

    invoke-static {v6, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 48
    const-string v8, "url"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    move/from16 v43, v9

    .end local v9    # "capacity$iv":I
    .local v43, "capacity$iv":I
    const-string v9, "getString(...)"

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 49
    const-string v9, "sha256"

    invoke-virtual {v7, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    move-object/from16 v44, v11

    .end local v11    # "$this$associateTo$iv$iv":Ljava/lang/Iterable;
    .local v44, "$this$associateTo$iv$iv":Ljava/lang/Iterable;
    const-string v11, "getString(...)"

    invoke-static {v9, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 50
    const-string v11, "bytes"

    invoke-virtual {v7, v11}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v38

    .line 46
    move-object/from16 v34, v4

    move-object/from16 v35, v6

    move-object/from16 v36, v8

    move-object/from16 v37, v9

    invoke-direct/range {v34 .. v39}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V

    .line 51
    nop

    .line 67
    .end local v7    # "shard":Lorg/json/JSONObject;
    .end local v24    # "$i$a$-map-GameAssetPackRegistry$all$1$1$1$pack$1":I
    .end local v40    # "shardIndex":I
    invoke-interface {v5, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v4, v23

    move-object/from16 v7, v41

    move-object/from16 v8, v42

    move/from16 v9, v43

    move-object/from16 v11, v44

    const/16 v6, 0xa

    goto :goto_2

    .line 68
    .end local v22    # "item$iv$iv":I
    .end local v23    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v41    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v42    # "shardValues":Lorg/json/JSONArray;
    .end local v43    # "capacity$iv":I
    .end local v44    # "$this$associateTo$iv$iv":Ljava/lang/Iterable;
    .restart local v4    # "$this$map$iv":Ljava/lang/Iterable;
    .local v7, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .restart local v8    # "shardValues":Lorg/json/JSONArray;
    .restart local v9    # "capacity$iv":I
    .restart local v11    # "$this$associateTo$iv$iv":Ljava/lang/Iterable;
    :cond_1
    move-object/from16 v23, v4

    move-object/from16 v41, v7

    move-object/from16 v42, v8

    move/from16 v43, v9

    move-object/from16 v44, v11

    .end local v4    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v5    # "destination$iv$iv":Ljava/util/Collection;
    .end local v7    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v8    # "shardValues":Lorg/json/JSONArray;
    .end local v9    # "capacity$iv":I
    .end local v11    # "$this$associateTo$iv$iv":Ljava/lang/Iterable;
    .end local v20    # "$i$f$mapTo":I
    .restart local v23    # "$this$map$iv":Ljava/lang/Iterable;
    .restart local v42    # "shardValues":Lorg/json/JSONArray;
    .restart local v43    # "capacity$iv":I
    .restart local v44    # "$this$associateTo$iv$iv":Ljava/lang/Iterable;
    move-object/from16 v27, v5

    check-cast v27, Ljava/util/List;

    .line 65
    nop

    .line 38
    .end local v19    # "$i$f$map":I
    .end local v23    # "$this$map$iv":Ljava/lang/Iterable;
    new-instance v4, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    move-object/from16 v20, v4

    move-object/from16 v21, v0

    move-object/from16 v22, v1

    move-object/from16 v23, v2

    move-object/from16 v24, v3

    invoke-direct/range {v20 .. v27}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/util/List;)V

    move-object v0, v4

    .line 54
    .local v0, "pack":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;->getGameId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    .line 64
    .end local v0    # "pack":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    .end local v15    # "index":I
    .end local v16    # "$i$a$-associate-GameAssetPackRegistry$all$1$1$1":I
    .end local v33    # "item":Lorg/json/JSONObject;
    .end local v42    # "shardValues":Lorg/json/JSONArray;
    invoke-virtual {v1}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v10, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move/from16 v7, v17

    move-object/from16 v0, v18

    move/from16 v1, v28

    move-object/from16 v2, v29

    move/from16 v3, v30

    move-object/from16 v4, v31

    move-object/from16 v5, v32

    move/from16 v9, v43

    move-object/from16 v11, v44

    const/4 v6, 0x0

    const/16 v8, 0xa

    goto/16 :goto_1

    .line 69
    .end local v14    # "element$iv$iv":I
    .end local v17    # "$i$f$associate":I
    .end local v18    # "root":Lorg/json/JSONObject;
    .end local v28    # "$i$a$-synchronized-GameAssetPackRegistry$all$1":I
    .end local v29    # "$this$all_u24lambda_u245_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;
    .end local v30    # "$i$a$-run-GameAssetPackRegistry$all$1$1":I
    .end local v31    # "packs":Lorg/json/JSONArray;
    .end local v32    # "$this$associate$iv":Ljava/lang/Iterable;
    .end local v43    # "capacity$iv":I
    .end local v44    # "$this$associateTo$iv$iv":Ljava/lang/Iterable;
    .local v0, "root":Lorg/json/JSONObject;
    .restart local v1    # "$i$a$-synchronized-GameAssetPackRegistry$all$1":I
    .restart local v2    # "$this$all_u24lambda_u245_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;
    .restart local v3    # "$i$a$-run-GameAssetPackRegistry$all$1$1":I
    .local v4, "packs":Lorg/json/JSONArray;
    .local v5, "$this$associate$iv":Ljava/lang/Iterable;
    .local v7, "$i$f$associate":I
    .restart local v9    # "capacity$iv":I
    .restart local v11    # "$this$associateTo$iv$iv":Ljava/lang/Iterable;
    :cond_2
    move-object/from16 v18, v0

    move/from16 v28, v1

    move-object/from16 v29, v2

    move/from16 v30, v3

    move-object/from16 v31, v4

    move-object/from16 v32, v5

    move/from16 v17, v7

    move/from16 v43, v9

    move-object/from16 v44, v11

    .line 62
    .end local v0    # "root":Lorg/json/JSONObject;
    .end local v1    # "$i$a$-synchronized-GameAssetPackRegistry$all$1":I
    .end local v2    # "$this$all_u24lambda_u245_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;
    .end local v3    # "$i$a$-run-GameAssetPackRegistry$all$1$1":I
    .end local v4    # "packs":Lorg/json/JSONArray;
    .end local v5    # "$this$associate$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$associate":I
    .end local v9    # "capacity$iv":I
    .end local v10    # "destination$iv$iv":Ljava/util/Map;
    .end local v11    # "$this$associateTo$iv$iv":Ljava/lang/Iterable;
    .end local v12    # "$i$f$associateTo":I
    .restart local v17    # "$i$f$associate":I
    .restart local v18    # "root":Lorg/json/JSONObject;
    .restart local v28    # "$i$a$-synchronized-GameAssetPackRegistry$all$1":I
    .restart local v29    # "$this$all_u24lambda_u245_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;
    .restart local v30    # "$i$a$-run-GameAssetPackRegistry$all$1$1":I
    .restart local v31    # "packs":Lorg/json/JSONArray;
    .restart local v32    # "$this$associate$iv":Ljava/lang/Iterable;
    .restart local v43    # "capacity$iv":I
    nop

    .line 55
    .end local v17    # "$i$f$associate":I
    .end local v32    # "$this$associate$iv":Ljava/lang/Iterable;
    .end local v43    # "capacity$iv":I
    move-object v0, v10

    .line 60
    .local v0, "it":Ljava/util/Map;
    const/4 v1, 0x0

    .line 55
    .local v1, "$i$a$-also-GameAssetPackRegistry$all$1$1$2":I
    sput-object v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;->cached:Ljava/util/Map;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 30
    .end local v0    # "it":Ljava/util/Map;
    .end local v1    # "$i$a$-also-GameAssetPackRegistry$all$1$1$2":I
    .end local v18    # "root":Lorg/json/JSONObject;
    .end local v29    # "$this$all_u24lambda_u245_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;
    .end local v30    # "$i$a$-run-GameAssetPackRegistry$all$1$1":I
    .end local v31    # "packs":Lorg/json/JSONArray;
    move-object v0, v10

    goto :goto_3

    .line 32
    .end local v28    # "$i$a$-synchronized-GameAssetPackRegistry$all$1":I
    .local v1, "$i$a$-synchronized-GameAssetPackRegistry$all$1":I
    .restart local v2    # "$this$all_u24lambda_u245_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;
    .restart local v3    # "$i$a$-run-GameAssetPackRegistry$all$1$1":I
    :catchall_0
    move-exception v0

    move/from16 v28, v1

    move-object/from16 v29, v2

    move/from16 v30, v3

    move-object v1, v0

    .end local v1    # "$i$a$-synchronized-GameAssetPackRegistry$all$1":I
    .end local v2    # "$this$all_u24lambda_u245_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;
    .end local v3    # "$i$a$-run-GameAssetPackRegistry$all$1$1":I
    .end local p1    # "context":Landroid/content/Context;
    :try_start_3
    throw v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .restart local v28    # "$i$a$-synchronized-GameAssetPackRegistry$all$1":I
    .restart local v29    # "$this$all_u24lambda_u245_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;
    .restart local v30    # "$i$a$-run-GameAssetPackRegistry$all$1$1":I
    .restart local p1    # "context":Landroid/content/Context;
    :catchall_1
    move-exception v0

    move-object v2, v0

    :try_start_4
    invoke-static {v5, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local p1    # "context":Landroid/content/Context;
    throw v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 30
    .end local v28    # "$i$a$-synchronized-GameAssetPackRegistry$all$1":I
    .end local v29    # "$this$all_u24lambda_u245_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;
    .end local v30    # "$i$a$-run-GameAssetPackRegistry$all$1$1":I
    .restart local v1    # "$i$a$-synchronized-GameAssetPackRegistry$all$1":I
    .restart local p1    # "context":Landroid/content/Context;
    :cond_3
    move/from16 v28, v1

    .line 56
    .end local v1    # "$i$a$-synchronized-GameAssetPackRegistry$all$1":I
    .restart local v28    # "$i$a$-synchronized-GameAssetPackRegistry$all$1":I
    :goto_3
    nop

    .line 29
    .end local v28    # "$i$a$-synchronized-GameAssetPackRegistry$all$1":I
    monitor-exit p0

    goto :goto_4

    :catchall_2
    move-exception v0

    monitor-exit p0

    throw v0

    .line 57
    :cond_4
    :goto_4
    return-object v0
.end method


# virtual methods
.method public final find(Landroid/content/Context;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "gameId"    # Ljava/lang/String;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "gameId"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 27
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;->all(Landroid/content/Context;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    return-object v0
.end method
