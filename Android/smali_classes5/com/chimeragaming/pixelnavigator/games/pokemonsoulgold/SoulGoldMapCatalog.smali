.class public final Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapCatalog;
.super Ljava/lang/Object;
.source "SoulGoldMapCatalog.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapCatalog$AlternateAsset;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSoulGoldMapCatalog.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SoulGoldMapCatalog.kt\ncom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapCatalog\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Sequences.kt\nkotlin/sequences/SequencesKt___SequencesKt\n*L\n1#1,37:1\n1#2:38\n662#3:39\n743#3,4:40\n*S KotlinDebug\n*F\n+ 1 SoulGoldMapCatalog.kt\ncom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapCatalog\n*L\n18#1:39\n18#1:40,4\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010$\n\u0002\u0010\u0008\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0018\u00002\u00020\u0001:\u0001\u000eB\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u000e\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\rR\u001a\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\t0\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000f"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapCatalog;",
        "",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "alternateAssets",
        "",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapCatalog$AlternateAsset;",
        "path",
        "",
        "location",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;",
        "AlternateAsset",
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
.field private final alternateAssets:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapCatalog$AlternateAsset;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 19
    .param p1, "context"    # Landroid/content/Context;

    move-object/from16 v1, p0

    const-string v0, "context"

    move-object/from16 v2, p1

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 7
    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 26
    nop

    .line 13
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapCatalog;

    move-object v3, v0

    .local v3, "$this$alternateAssets_u24lambda_u242":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapCatalog;
    const/4 v4, 0x0

    .line 14
    .local v4, "$i$a$-runCatching-SoulGoldMapCatalog$alternateAssets$1":I
    nop

    .line 15
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v5, "games/pokemon_soulgold/maps/alternate_layouts.json"

    invoke-virtual {v0, v5}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    const-string v5, "open(...)"

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 16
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
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    move-object v0, v6

    check-cast v0, Ljava/io/BufferedReader;

    .line 38
    .local v0, "it":Ljava/io/BufferedReader;
    const/4 v5, 0x0

    .line 16
    .local v5, "$i$a$-use-SoulGoldMapCatalog$alternateAssets$1$root$1":I
    move-object v7, v0

    check-cast v7, Ljava/io/Reader;

    invoke-static {v7}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .end local v0    # "it":Ljava/io/BufferedReader;
    .end local v5    # "$i$a$-use-SoulGoldMapCatalog$alternateAssets$1$root$1":I
    const/4 v0, 0x0

    :try_start_2
    invoke-static {v6, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 14
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5, v7}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 18
    .local v5, "root":Lorg/json/JSONObject;
    invoke-virtual {v5}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v6

    const-string v7, "keys(...)"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v6}, Lkotlin/sequences/SequencesKt;->asSequence(Ljava/util/Iterator;)Lkotlin/sequences/Sequence;

    move-result-object v6

    .local v6, "$this$associate$iv":Lkotlin/sequences/Sequence;
    const/4 v7, 0x0

    .line 39
    .local v7, "$i$f$associate":I
    new-instance v8, Ljava/util/LinkedHashMap;

    invoke-direct {v8}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v8, Ljava/util/Map;

    .local v8, "destination$iv$iv":Ljava/util/Map;
    move-object v9, v6

    .local v9, "$this$associateTo$iv$iv":Lkotlin/sequences/Sequence;
    const/4 v10, 0x0

    .line 40
    .local v10, "$i$f$associateTo":I
    invoke-interface {v9}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_1
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_3

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .line 41
    .local v12, "element$iv$iv":Ljava/lang/Object;
    move-object v13, v12

    check-cast v13, Ljava/lang/String;

    .local v13, "name":Ljava/lang/String;
    const/4 v14, 0x0

    .line 19
    .local v14, "$i$a$-associate-SoulGoldMapCatalog$alternateAssets$1$1":I
    invoke-virtual {v5, v13}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v15

    .line 22
    .local v15, "entry":Lorg/json/JSONObject;
    nop

    .line 23
    nop

    .line 20
    const-string v0, "romOffset"

    const-string v2, ""

    invoke-virtual {v15, v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 21
    move-object v2, v0

    .line 38
    .local v2, "p0":Ljava/lang/String;
    const/16 v16, 0x0

    .local v16, "$i$a$-takeIf-SoulGoldMapCatalog$alternateAssets$1$1$offset$1":I
    const/16 v17, 0x0

    .line 21
    .local v17, "$i$f$alternateAssets$lambda$2$lambda$1$stub_for_inlining":I
    move-object/from16 v18, v2

    check-cast v18, Ljava/lang/CharSequence;

    invoke-static/range {v18 .. v18}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v18

    .end local v2    # "p0":Ljava/lang/String;
    .end local v16    # "$i$a$-takeIf-SoulGoldMapCatalog$alternateAssets$1$1$offset$1":I
    .end local v17    # "$i$f$alternateAssets$lambda$2$lambda$1$stub_for_inlining":I
    if-nez v18, :cond_1

    goto :goto_2

    :cond_1
    const/4 v0, 0x0

    .line 22
    :goto_2
    if-eqz v0, :cond_2

    .line 20
    nop

    .line 22
    const-string v2, "0x"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v0, v2}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 23
    if-eqz v0, :cond_2

    .line 20
    nop

    .line 23
    const/16 v2, 0x10

    invoke-static {v0, v2}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_3

    .line 22
    :cond_2
    const/4 v0, 0x0

    .line 20
    :goto_3
    nop

    .line 24
    .local v0, "offset":Ljava/lang/Integer;
    const-string v2, "layoutId"

    invoke-virtual {v15, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    move-object/from16 v16, v3

    .end local v3    # "$this$alternateAssets_u24lambda_u242":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapCatalog;
    .local v16, "$this$alternateAssets_u24lambda_u242":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapCatalog;
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapCatalog$AlternateAsset;

    move/from16 v17, v4

    .end local v4    # "$i$a$-runCatching-SoulGoldMapCatalog$alternateAssets$1":I
    .local v17, "$i$a$-runCatching-SoulGoldMapCatalog$alternateAssets$1":I
    const-string v4, "file"

    invoke-virtual {v15, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    move-object/from16 v18, v5

    .end local v5    # "root":Lorg/json/JSONObject;
    .local v18, "root":Lorg/json/JSONObject;
    const-string v5, "getString(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v3, v4, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapCatalog$AlternateAsset;-><init>(Ljava/lang/String;Ljava/lang/Integer;)V

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    .line 41
    .end local v0    # "offset":Ljava/lang/Integer;
    .end local v13    # "name":Ljava/lang/String;
    .end local v14    # "$i$a$-associate-SoulGoldMapCatalog$alternateAssets$1$1":I
    .end local v15    # "entry":Lorg/json/JSONObject;
    invoke-virtual {v2}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v2}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v8, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v2, p1

    move-object/from16 v3, v16

    move/from16 v4, v17

    move-object/from16 v5, v18

    const/4 v0, 0x0

    goto :goto_1

    .line 43
    .end local v12    # "element$iv$iv":Ljava/lang/Object;
    .end local v16    # "$this$alternateAssets_u24lambda_u242":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapCatalog;
    .end local v17    # "$i$a$-runCatching-SoulGoldMapCatalog$alternateAssets$1":I
    .end local v18    # "root":Lorg/json/JSONObject;
    .restart local v3    # "$this$alternateAssets_u24lambda_u242":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapCatalog;
    .restart local v4    # "$i$a$-runCatching-SoulGoldMapCatalog$alternateAssets$1":I
    .restart local v5    # "root":Lorg/json/JSONObject;
    :cond_3
    move-object/from16 v16, v3

    move/from16 v17, v4

    move-object/from16 v18, v5

    .line 39
    .end local v3    # "$this$alternateAssets_u24lambda_u242":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapCatalog;
    .end local v4    # "$i$a$-runCatching-SoulGoldMapCatalog$alternateAssets$1":I
    .end local v5    # "root":Lorg/json/JSONObject;
    .end local v8    # "destination$iv$iv":Ljava/util/Map;
    .end local v9    # "$this$associateTo$iv$iv":Lkotlin/sequences/Sequence;
    .end local v10    # "$i$f$associateTo":I
    .restart local v16    # "$this$alternateAssets_u24lambda_u242":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapCatalog;
    .restart local v17    # "$i$a$-runCatching-SoulGoldMapCatalog$alternateAssets$1":I
    .restart local v18    # "root":Lorg/json/JSONObject;
    nop

    .line 25
    .end local v6    # "$this$associate$iv":Lkotlin/sequences/Sequence;
    .end local v7    # "$i$f$associate":I
    nop

    .line 13
    .end local v16    # "$this$alternateAssets_u24lambda_u242":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapCatalog;
    .end local v17    # "$i$a$-runCatching-SoulGoldMapCatalog$alternateAssets$1":I
    .end local v18    # "root":Lorg/json/JSONObject;
    invoke-static {v8}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_4

    .line 16
    .restart local v3    # "$this$alternateAssets_u24lambda_u242":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapCatalog;
    .restart local v4    # "$i$a$-runCatching-SoulGoldMapCatalog$alternateAssets$1":I
    :catchall_0
    move-exception v0

    move-object/from16 v16, v3

    move/from16 v17, v4

    move-object v2, v0

    .end local v3    # "$this$alternateAssets_u24lambda_u242":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapCatalog;
    .end local v4    # "$i$a$-runCatching-SoulGoldMapCatalog$alternateAssets$1":I
    .end local p1    # "context":Landroid/content/Context;
    :try_start_3
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .restart local v16    # "$this$alternateAssets_u24lambda_u242":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapCatalog;
    .restart local v17    # "$i$a$-runCatching-SoulGoldMapCatalog$alternateAssets$1":I
    .restart local p1    # "context":Landroid/content/Context;
    :catchall_1
    move-exception v0

    move-object v3, v0

    :try_start_4
    invoke-static {v6, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local p1    # "context":Landroid/content/Context;
    throw v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 13
    .end local v16    # "$this$alternateAssets_u24lambda_u242":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapCatalog;
    .end local v17    # "$i$a$-runCatching-SoulGoldMapCatalog$alternateAssets$1":I
    .restart local p1    # "context":Landroid/content/Context;
    :catchall_2
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 26
    :goto_4
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v2

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    move-object v0, v2

    :cond_4
    check-cast v0, Ljava/util/Map;

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapCatalog;->alternateAssets:Ljava/util/Map;

    .line 7
    return-void
.end method


# virtual methods
.method public final path(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;)Ljava/lang/String;
    .locals 5
    .param p1, "location"    # Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;

    const-string v0, "location"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 29
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapCatalog;->alternateAssets:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->getLayoutId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapCatalog$AlternateAsset;

    .line 30
    .local v0, "alternate":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapCatalog$AlternateAsset;
    nop

    .line 32
    nop

    .line 31
    if-eqz v0, :cond_4

    .line 30
    nop

    .line 31
    move-object v1, v0

    .line 38
    .local v1, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapCatalog$AlternateAsset;
    const/4 v2, 0x0

    .line 31
    .local v2, "$i$a$-takeIf-SoulGoldMapCatalog$path$file$1":I
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapCatalog$AlternateAsset;->getExpectedRomOffset()Ljava/lang/Integer;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapCatalog$AlternateAsset;->getExpectedRomOffset()Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->getLayoutRomOffset()I

    move-result v4

    if-nez v3, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ne v3, v4, :cond_1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v3, 0x0

    goto :goto_2

    :cond_2
    :goto_1
    const/4 v3, 0x1

    .end local v1    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapCatalog$AlternateAsset;
    .end local v2    # "$i$a$-takeIf-SoulGoldMapCatalog$path$file$1":I
    :goto_2
    if-eqz v3, :cond_3

    move-object v1, v0

    goto :goto_3

    :cond_3
    const/4 v1, 0x0

    .line 32
    :goto_3
    if-eqz v1, :cond_4

    .line 30
    nop

    .line 32
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapCatalog$AlternateAsset;->getFile()Ljava/lang/String;

    move-result-object v1

    .line 30
    if-eqz v1, :cond_4

    goto :goto_4

    .line 33
    :cond_4
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->getMapGroup()I

    move-result v1

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->getMapNumber()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "map_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "_"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".png"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 30
    :goto_4
    nop

    .line 34
    .local v1, "file":Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "games/pokemon_soulgold/maps/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method
