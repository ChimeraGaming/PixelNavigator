.class public final Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;
.super Ljava/lang/Object;
.source "SoulGoldBattleDexCatalog.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSoulGoldBattleDexCatalog.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SoulGoldBattleDexCatalog.kt\ncom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,48:1\n1#2:49\n1187#3,2:50\n1261#3,4:52\n*S KotlinDebug\n*F\n+ 1 SoulGoldBattleDexCatalog.kt\ncom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog\n*L\n16#1:50,2\n16#1:52,4\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00008\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010$\n\u0002\u0010\u0008\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010%\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0000\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0010\u0010\u0006\u001a\u0004\u0018\u00010\t2\u0006\u0010\u000e\u001a\u00020\u0008J\u0010\u0010\u000f\u001a\u0004\u0018\u00010\u000c2\u0006\u0010\u000e\u001a\u00020\u0008J\u0018\u0010\u000f\u001a\u0004\u0018\u00010\u000c2\u0006\u0010\u000e\u001a\u00020\u00082\u0006\u0010\u0010\u001a\u00020\u0011J\u0006\u0010\u0012\u001a\u00020\u0013R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\t0\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\n\u001a\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\u000c0\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\r\u001a\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\u000c0\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0014"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;",
        "",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "species",
        "",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldSpecies;",
        "sprites",
        "",
        "Landroid/graphics/Bitmap;",
        "shinySprites",
        "id",
        "sprite",
        "shiny",
        "",
        "close",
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
.field private final context:Landroid/content/Context;

.field private final shinySprites:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private final species:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldSpecies;",
            ">;"
        }
    .end annotation
.end field

.field private final sprites:Ljava/util/Map;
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
    .locals 20
    .param p1, "context"    # Landroid/content/Context;

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v0, "context"

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 10
    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;->context:Landroid/content/Context;

    .line 11
    move-object v3, v1

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;

    .local v3, "$this$species_u24lambda_u242":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;
    const/4 v4, 0x0

    .line 12
    .local v4, "$i$a$-run-SoulGoldBattleDexCatalog$species$1":I
    nop

    .line 13
    iget-object v0, v3, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v5, "games/pokemon_soulgold/battle_dex/species.json"

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonBundleInput;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    const-string v5, "open(...)"

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 14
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

    .line 49
    .local v0, "it":Ljava/io/BufferedReader;
    const/4 v5, 0x0

    .line 14
    .local v5, "$i$a$-use-SoulGoldBattleDexCatalog$species$1$array$1":I
    move-object v7, v0

    check-cast v7, Ljava/io/Reader;

    invoke-static {v7}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .end local v0    # "it":Ljava/io/BufferedReader;
    .end local v5    # "$i$a$-use-SoulGoldBattleDexCatalog$species$1$array$1":I
    const/4 v0, 0x0

    invoke-static {v6, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 12
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0, v7}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 16
    .local v0, "array":Lorg/json/JSONArray;
    const/4 v5, 0x0

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v6

    invoke-static {v5, v6}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v5

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$associate$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 50
    .local v6, "$i$f$associate":I
    const/16 v7, 0xa

    invoke-static {v5, v7}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v7

    invoke-static {v7}, Lkotlin/collections/MapsKt;->mapCapacity(I)I

    move-result v7

    const/16 v8, 0x10

    invoke-static {v7, v8}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v7

    .line 51
    .local v7, "capacity$iv":I
    new-instance v8, Ljava/util/LinkedHashMap;

    invoke-direct {v8, v7}, Ljava/util/LinkedHashMap;-><init>(I)V

    check-cast v8, Ljava/util/Map;

    .local v8, "destination$iv$iv":Ljava/util/Map;
    move-object v9, v5

    .local v9, "$this$associateTo$iv$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 52
    .local v10, "$i$f$associateTo":I
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_1
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_1

    move-object v12, v11

    check-cast v12, Lkotlin/collections/IntIterator;

    invoke-virtual {v12}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v12

    .line 53
    .local v12, "element$iv$iv":I
    move v13, v12

    .local v13, "index":I
    const/4 v14, 0x0

    .line 17
    .local v14, "$i$a$-associate-SoulGoldBattleDexCatalog$species$1$1":I
    invoke-virtual {v0, v13}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v15

    .line 18
    .local v15, "value":Lorg/json/JSONObject;
    move-object/from16 v16, v0

    .end local v0    # "array":Lorg/json/JSONArray;
    .local v16, "array":Lorg/json/JSONArray;
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldSpecies;

    .line 19
    const-string v2, "id"

    invoke-virtual {v15, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    move-object/from16 v17, v3

    .end local v3    # "$this$species_u24lambda_u242":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;
    .local v17, "$this$species_u24lambda_u242":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;
    const-string v3, "name"

    invoke-virtual {v15, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move/from16 v18, v4

    .end local v4    # "$i$a$-run-SoulGoldBattleDexCatalog$species$1":I
    .local v18, "$i$a$-run-SoulGoldBattleDexCatalog$species$1":I
    const-string v4, "getString(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "type1"

    invoke-virtual {v15, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    move-object/from16 v19, v5

    .end local v5    # "$this$associate$iv":Ljava/lang/Iterable;
    .local v19, "$this$associate$iv":Ljava/lang/Iterable;
    const-string v5, "type2"

    invoke-virtual {v15, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    .line 18
    invoke-direct {v0, v2, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldSpecies;-><init>(ILjava/lang/String;II)V

    .line 21
    .local v0, "entry":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldSpecies;
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldSpecies;->getId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    .line 53
    .end local v0    # "entry":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldSpecies;
    .end local v13    # "index":I
    .end local v14    # "$i$a$-associate-SoulGoldBattleDexCatalog$species$1$1":I
    .end local v15    # "value":Lorg/json/JSONObject;
    invoke-virtual {v0}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {v8, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v2, p1

    move-object/from16 v0, v16

    move-object/from16 v3, v17

    move/from16 v4, v18

    move-object/from16 v5, v19

    goto :goto_1

    .line 55
    .end local v12    # "element$iv$iv":I
    .end local v16    # "array":Lorg/json/JSONArray;
    .end local v17    # "$this$species_u24lambda_u242":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;
    .end local v18    # "$i$a$-run-SoulGoldBattleDexCatalog$species$1":I
    .end local v19    # "$this$associate$iv":Ljava/lang/Iterable;
    .local v0, "array":Lorg/json/JSONArray;
    .restart local v3    # "$this$species_u24lambda_u242":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;
    .restart local v4    # "$i$a$-run-SoulGoldBattleDexCatalog$species$1":I
    .restart local v5    # "$this$associate$iv":Ljava/lang/Iterable;
    :cond_1
    move-object/from16 v16, v0

    .line 51
    .end local v0    # "array":Lorg/json/JSONArray;
    .end local v8    # "destination$iv$iv":Ljava/util/Map;
    .end local v9    # "$this$associateTo$iv$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$associateTo":I
    .restart local v16    # "array":Lorg/json/JSONArray;
    nop

    .line 22
    .end local v5    # "$this$associate$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$associate":I
    .end local v7    # "capacity$iv":I
    nop

    .line 11
    .end local v3    # "$this$species_u24lambda_u242":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;
    .end local v4    # "$i$a$-run-SoulGoldBattleDexCatalog$species$1":I
    .end local v16    # "array":Lorg/json/JSONArray;
    iput-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;->species:Ljava/util/Map;

    .line 24
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;->sprites:Ljava/util/Map;

    .line 25
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;->shinySprites:Ljava/util/Map;

    .line 10
    return-void

    .line 14
    .restart local v3    # "$this$species_u24lambda_u242":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;
    .restart local v4    # "$i$a$-run-SoulGoldBattleDexCatalog$species$1":I
    :catchall_0
    move-exception v0

    move-object/from16 v17, v3

    move/from16 v18, v4

    move-object v2, v0

    .end local v3    # "$this$species_u24lambda_u242":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;
    .end local v4    # "$i$a$-run-SoulGoldBattleDexCatalog$species$1":I
    .end local p1    # "context":Landroid/content/Context;
    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .restart local v17    # "$this$species_u24lambda_u242":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;
    .restart local v18    # "$i$a$-run-SoulGoldBattleDexCatalog$species$1":I
    .restart local p1    # "context":Landroid/content/Context;
    :catchall_1
    move-exception v0

    move-object v3, v0

    invoke-static {v6, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v3
.end method


# virtual methods
.method public final close()V
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;->sprites:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 45
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;->shinySprites:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 46
    return-void
.end method

.method public final species(I)Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldSpecies;
    .locals 2
    .param p1, "id"    # I

    .line 27
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;->species:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldSpecies;

    return-object v0
.end method

.method public final sprite(I)Landroid/graphics/Bitmap;
    .locals 8
    .param p1, "id"    # I

    .line 29
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;->sprites:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    if-nez v0, :cond_1

    .line 31
    nop

    .line 29
    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;

    .local v1, "$this$sprite_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;
    const/4 v2, 0x0

    .line 30
    .local v2, "$i$a$-runCatching-SoulGoldBattleDexCatalog$sprite$1":I
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;->context:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "games/pokemon_soulgold/battle_dex/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ".png"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonBundleInput;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3

    check-cast v3, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    move-object v4, v3

    check-cast v4, Ljava/io/InputStream;

    .line 49
    .local v4, "p0":Ljava/io/InputStream;
    const/4 v5, 0x0

    .local v5, "$i$a$-use-SoulGoldBattleDexCatalog$sprite$1$1":I
    const/4 v6, 0x0

    .line 30
    .local v6, "$i$f$sprite$lambda$3$stub_for_inlining":I
    invoke-static {v4}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v7
    invoke-static/range {v7 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/SpriteBackground;->clear(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    move-result-object v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .end local v4    # "p0":Ljava/io/InputStream;
    .end local v5    # "$i$a$-use-SoulGoldBattleDexCatalog$sprite$1$1":I
    .end local v6    # "$i$f$sprite$lambda$3$stub_for_inlining":I
    :try_start_2
    invoke-static {v3, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 29
    .end local v1    # "$this$sprite_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;
    .end local v2    # "$i$a$-runCatching-SoulGoldBattleDexCatalog$sprite$1":I
    invoke-static {v7}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_0

    .line 30
    .restart local v1    # "$this$sprite_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;
    .restart local v2    # "$i$a$-runCatching-SoulGoldBattleDexCatalog$sprite$1":I
    :catchall_0
    move-exception v4

    .end local v1    # "$this$sprite_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;
    .end local v2    # "$i$a$-runCatching-SoulGoldBattleDexCatalog$sprite$1":I
    .end local p1    # "id":I
    :try_start_3
    throw v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .restart local v1    # "$this$sprite_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;
    .restart local v2    # "$i$a$-runCatching-SoulGoldBattleDexCatalog$sprite$1":I
    .restart local p1    # "id":I
    :catchall_1
    move-exception v5

    :try_start_4
    invoke-static {v3, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local p1    # "id":I
    throw v5
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 29
    .end local v1    # "$this$sprite_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;
    .end local v2    # "$i$a$-runCatching-SoulGoldBattleDexCatalog$sprite$1":I
    .restart local p1    # "id":I
    :catchall_2
    move-exception v1

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 31
    :goto_0
    invoke-static {v1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    move-object v1, v0

    :cond_0
    check-cast v1, Landroid/graphics/Bitmap;

    if-eqz v1, :cond_1

    .line 29
    nop

    .line 31
    move-object v0, v1

    .line 49
    .local v0, "it":Landroid/graphics/Bitmap;
    const/4 v2, 0x0

    .local v2, "$i$a$-also-SoulGoldBattleDexCatalog$sprite$2":I
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 31
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;->sprites:Ljava/util/Map;

    invoke-interface {v4, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .end local v0    # "it":Landroid/graphics/Bitmap;
    .end local v2    # "$i$a$-also-SoulGoldBattleDexCatalog$sprite$2":I
    :cond_1
    return-object v0
.end method

.method public final sprite(IZ)Landroid/graphics/Bitmap;
    .locals 8
    .param p1, "id"    # I
    .param p2, "shiny"    # Z

    .line 34
    if-nez p2, :cond_0

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;->sprite(I)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0

    .line 35
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;->shinySprites:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    if-nez v0, :cond_3

    .line 40
    nop

    .line 36
    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;

    .local v1, "$this$sprite_u24lambda_u246":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;
    const/4 v2, 0x0

    .line 37
    .local v2, "$i$a$-runCatching-SoulGoldBattleDexCatalog$sprite$3":I
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;->context:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "games/pokemon_soulgold/battle_dex/shiny/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ".png"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonBundleInput;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3

    check-cast v3, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 38
    :try_start_1
    move-object v4, v3

    check-cast v4, Ljava/io/InputStream;

    .line 49
    .local v4, "p0":Ljava/io/InputStream;
    const/4 v5, 0x0

    .local v5, "$i$a$-use-SoulGoldBattleDexCatalog$sprite$3$1":I
    const/4 v6, 0x0

    .line 38
    .local v6, "$i$f$sprite$lambda$6$stub_for_inlining$5":I
    invoke-static {v4}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v7
    invoke-static/range {v7 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/SpriteBackground;->clear(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    move-result-object v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .end local v4    # "p0":Ljava/io/InputStream;
    .end local v5    # "$i$a$-use-SoulGoldBattleDexCatalog$sprite$3$1":I
    .end local v6    # "$i$f$sprite$lambda$6$stub_for_inlining$5":I
    :try_start_2
    invoke-static {v3, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 36
    .end local v1    # "$this$sprite_u24lambda_u246":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;
    .end local v2    # "$i$a$-runCatching-SoulGoldBattleDexCatalog$sprite$3":I
    invoke-static {v7}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_0

    .line 38
    .restart local v1    # "$this$sprite_u24lambda_u246":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;
    .restart local v2    # "$i$a$-runCatching-SoulGoldBattleDexCatalog$sprite$3":I
    :catchall_0
    move-exception v4

    .end local v1    # "$this$sprite_u24lambda_u246":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;
    .end local v2    # "$i$a$-runCatching-SoulGoldBattleDexCatalog$sprite$3":I
    .end local p1    # "id":I
    .end local p2    # "shiny":Z
    :try_start_3
    throw v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .restart local v1    # "$this$sprite_u24lambda_u246":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;
    .restart local v2    # "$i$a$-runCatching-SoulGoldBattleDexCatalog$sprite$3":I
    .restart local p1    # "id":I
    .restart local p2    # "shiny":Z
    :catchall_1
    move-exception v5

    :try_start_4
    invoke-static {v3, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local p1    # "id":I
    .end local p2    # "shiny":Z
    throw v5
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 36
    .end local v1    # "$this$sprite_u24lambda_u246":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;
    .end local v2    # "$i$a$-runCatching-SoulGoldBattleDexCatalog$sprite$3":I
    .restart local p1    # "id":I
    .restart local p2    # "shiny":Z
    :catchall_2
    move-exception v1

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 39
    :goto_0
    invoke-static {v1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    move-object v1, v0

    :cond_1
    check-cast v1, Landroid/graphics/Bitmap;

    .line 36
    if-nez v1, :cond_2

    .line 39
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;->sprite(I)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 36
    :cond_2
    nop

    .line 40
    if-eqz v1, :cond_3

    .line 36
    nop

    .line 40
    move-object v0, v1

    .line 49
    .local v0, "it":Landroid/graphics/Bitmap;
    const/4 v2, 0x0

    .local v2, "$i$a$-also-SoulGoldBattleDexCatalog$sprite$4":I
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 40
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;->shinySprites:Ljava/util/Map;

    invoke-interface {v4, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    .end local v0    # "it":Landroid/graphics/Bitmap;
    .end local v2    # "$i$a$-also-SoulGoldBattleDexCatalog$sprite$4":I
    :cond_3
    return-object v0
.end method
