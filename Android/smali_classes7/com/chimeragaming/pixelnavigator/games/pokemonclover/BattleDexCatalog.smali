.class public final Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;
.super Ljava/lang/Object;
.source "BattleDexCatalog.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nBattleDexCatalog.kt\nKotlin\n*S Kotlin\n*F\n+ 1 BattleDexCatalog.kt\ncom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,49:1\n1#2:50\n1187#3,2:51\n1261#3,4:53\n*S KotlinDebug\n*F\n+ 1 BattleDexCatalog.kt\ncom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog\n*L\n24#1:51,2\n24#1:53,4\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010$\n\u0002\u0010\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010%\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u000b\n\u0000\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0010\u0010\u0006\u001a\u0004\u0018\u00010\t2\u0006\u0010\u0012\u001a\u00020\u0008J\u0010\u0010\u0013\u001a\u0004\u0018\u00010\u00102\u0006\u0010\u0012\u001a\u00020\u0008J\u0018\u0010\u0013\u001a\u0004\u0018\u00010\u00102\u0006\u0010\u0012\u001a\u00020\u00082\u0006\u0010\u0014\u001a\u00020\u0015R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\'\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\t0\u00078BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u000c\u0010\r\u001a\u0004\u0008\n\u0010\u000bR\u001a\u0010\u000e\u001a\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\u00100\u000fX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0011\u001a\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\u00100\u000fX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0016"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;",
        "",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "species",
        "",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexSpecies;",
        "getSpecies",
        "()Ljava/util/Map;",
        "species$delegate",
        "Lkotlin/Lazy;",
        "sprites",
        "",
        "Landroid/graphics/Bitmap;",
        "shinySprites",
        "id",
        "sprite",
        "shiny",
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

.field private final species$delegate:Lkotlin/Lazy;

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
.method public static synthetic $r8$lambda$-wFJjlemu4YYG5pyGSDrhnd0qfE(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;)Ljava/util/Map;
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;->species_delegate$lambda$2(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;->context:Landroid/content/Context;

    .line 20
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;)V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;->species$delegate:Lkotlin/Lazy;

    .line 34
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;->sprites:Ljava/util/Map;

    .line 35
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;->shinySprites:Ljava/util/Map;

    .line 19
    return-void
.end method

.method private final getSpecies()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexSpecies;",
            ">;"
        }
    .end annotation

    .line 20
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;->species$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    return-object v0
.end method

.method private static final species_delegate$lambda$2(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;)Ljava/util/Map;
    .locals 26
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;

    .line 21
    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v2, "games/pokemon_clover/battle_dex/species.json"

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonBundleInput;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    const-string v2, "open(...)"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 22
    sget-object v2, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v3, Ljava/io/InputStreamReader;

    invoke-direct {v3, v0, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    check-cast v3, Ljava/io/Reader;

    instance-of v0, v3, Ljava/io/BufferedReader;

    if-eqz v0, :cond_0

    check-cast v3, Ljava/io/BufferedReader;

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/io/BufferedReader;

    const/16 v2, 0x2000

    invoke-direct {v0, v3, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object v3, v0

    :goto_0
    check-cast v3, Ljava/io/Closeable;

    :try_start_0
    move-object v0, v3

    check-cast v0, Ljava/io/BufferedReader;

    .line 50
    .local v0, "it":Ljava/io/BufferedReader;
    const/4 v2, 0x0

    .line 22
    .local v2, "$i$a$-use-BattleDexCatalog$species$2$text$1":I
    move-object v4, v0

    check-cast v4, Ljava/io/Reader;

    invoke-static {v4}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .end local v0    # "it":Ljava/io/BufferedReader;
    .end local v2    # "$i$a$-use-BattleDexCatalog$species$2$text$1":I
    const/4 v0, 0x0

    invoke-static {v3, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 21
    move-object v0, v4

    .line 23
    .local v0, "text":Ljava/lang/String;
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 24
    .local v2, "array":Lorg/json/JSONArray;
    const/4 v3, 0x0

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    invoke-static {v3, v4}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$associate$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 51
    .local v4, "$i$f$associate":I
    const/16 v5, 0xa

    invoke-static {v3, v5}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-static {v5}, Lkotlin/collections/MapsKt;->mapCapacity(I)I

    move-result v5

    const/16 v6, 0x10

    invoke-static {v5, v6}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v5

    .line 52
    .local v5, "capacity$iv":I
    new-instance v6, Ljava/util/LinkedHashMap;

    invoke-direct {v6, v5}, Ljava/util/LinkedHashMap;-><init>(I)V

    check-cast v6, Ljava/util/Map;

    .local v6, "destination$iv$iv":Ljava/util/Map;
    move-object v7, v3

    .local v7, "$this$associateTo$iv$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 53
    .local v8, "$i$f$associateTo":I
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_1
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_1

    move-object v10, v9

    check-cast v10, Lkotlin/collections/IntIterator;

    invoke-virtual {v10}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v10

    .line 54
    .local v10, "element$iv$iv":I
    move v11, v10

    .local v11, "index":I
    const/4 v12, 0x0

    .line 25
    .local v12, "$i$a$-associate-BattleDexCatalog$species$2$1":I
    invoke-virtual {v2, v11}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v13

    .line 26
    .local v13, "item":Lorg/json/JSONObject;
    new-instance v23, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexSpecies;

    .line 27
    const-string v14, "id"

    invoke-virtual {v13, v14}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v15

    const-string v14, "name"

    invoke-virtual {v13, v14}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    move-object/from16 v24, v0

    .end local v0    # "text":Ljava/lang/String;
    .local v24, "text":Ljava/lang/String;
    const-string v0, "getString(...)"

    invoke-static {v14, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "type1"

    invoke-virtual {v13, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v17

    const-string v0, "type2"

    invoke-virtual {v13, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v18

    .line 28
    const-string v0, "category"

    invoke-virtual {v13, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "optString(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v25, v2

    .end local v2    # "array":Lorg/json/JSONArray;
    .local v25, "array":Lorg/json/JSONArray;
    const-string v2, "height"

    invoke-virtual {v13, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v20

    const-string v2, "weight"

    invoke-virtual {v13, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v21

    .line 29
    const-string v2, "description"

    invoke-virtual {v13, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 26
    move-object v1, v14

    move-object/from16 v14, v23

    move-object/from16 v16, v1

    move-object/from16 v19, v0

    move-object/from16 v22, v2

    invoke-direct/range {v14 .. v22}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexSpecies;-><init>(ILjava/lang/String;IILjava/lang/String;IILjava/lang/String;)V

    move-object/from16 v0, v23

    .line 31
    .local v0, "entry":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexSpecies;
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexSpecies;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    .line 54
    .end local v0    # "entry":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexSpecies;
    .end local v11    # "index":I
    .end local v12    # "$i$a$-associate-BattleDexCatalog$species$2$1":I
    .end local v13    # "item":Lorg/json/JSONObject;
    invoke-virtual {v0}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {v6, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v1, p0

    move-object/from16 v0, v24

    move-object/from16 v2, v25

    goto/16 :goto_1

    .line 56
    .end local v10    # "element$iv$iv":I
    .end local v24    # "text":Ljava/lang/String;
    .end local v25    # "array":Lorg/json/JSONArray;
    .local v0, "text":Ljava/lang/String;
    .restart local v2    # "array":Lorg/json/JSONArray;
    :cond_1
    nop

    .line 52
    .end local v6    # "destination$iv$iv":Ljava/util/Map;
    .end local v7    # "$this$associateTo$iv$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$associateTo":I
    nop

    .line 32
    .end local v3    # "$this$associate$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$associate":I
    .end local v5    # "capacity$iv":I
    return-object v6

    .line 22
    .end local v0    # "text":Ljava/lang/String;
    .end local v2    # "array":Lorg/json/JSONArray;
    :catchall_0
    move-exception v0

    move-object v1, v0

    .end local p0    # "this$0":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .restart local p0    # "this$0":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;
    :catchall_1
    move-exception v0

    move-object v2, v0

    invoke-static {v3, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v2
.end method


# virtual methods
.method public final species(I)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexSpecies;
    .locals 2
    .param p1, "id"    # I

    .line 37
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;->getSpecies()Ljava/util/Map;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexSpecies;

    return-object v0
.end method

.method public final sprite(I)Landroid/graphics/Bitmap;
    .locals 8
    .param p1, "id"    # I

    .line 38
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;->sprites:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    if-nez v0, :cond_1

    .line 40
    nop

    .line 38
    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;

    .local v1, "$this$sprite_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;
    const/4 v2, 0x0

    .line 39
    .local v2, "$i$a$-runCatching-BattleDexCatalog$sprite$1":I
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;->context:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "games/pokemon_clover/battle_dex/"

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

    .line 50
    .local v4, "p0":Ljava/io/InputStream;
    const/4 v5, 0x0

    .local v5, "$i$a$-use-BattleDexCatalog$sprite$1$1":I
    const/4 v6, 0x0

    .line 39
    .local v6, "$i$f$sprite$lambda$3$stub_for_inlining":I
    invoke-static {v4}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v7
    invoke-static/range {v7 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/SpriteBackground;->clear(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    move-result-object v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .end local v4    # "p0":Ljava/io/InputStream;
    .end local v5    # "$i$a$-use-BattleDexCatalog$sprite$1$1":I
    .end local v6    # "$i$f$sprite$lambda$3$stub_for_inlining":I
    :try_start_2
    invoke-static {v3, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 38
    .end local v1    # "$this$sprite_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;
    .end local v2    # "$i$a$-runCatching-BattleDexCatalog$sprite$1":I
    invoke-static {v7}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_0

    .line 39
    .restart local v1    # "$this$sprite_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;
    .restart local v2    # "$i$a$-runCatching-BattleDexCatalog$sprite$1":I
    :catchall_0
    move-exception v4

    .end local v1    # "$this$sprite_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;
    .end local v2    # "$i$a$-runCatching-BattleDexCatalog$sprite$1":I
    .end local p1    # "id":I
    :try_start_3
    throw v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .restart local v1    # "$this$sprite_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;
    .restart local v2    # "$i$a$-runCatching-BattleDexCatalog$sprite$1":I
    .restart local p1    # "id":I
    :catchall_1
    move-exception v5

    :try_start_4
    invoke-static {v3, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local p1    # "id":I
    throw v5
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 38
    .end local v1    # "$this$sprite_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;
    .end local v2    # "$i$a$-runCatching-BattleDexCatalog$sprite$1":I
    .restart local p1    # "id":I
    :catchall_2
    move-exception v1

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 40
    :goto_0
    invoke-static {v1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    move-object v1, v0

    :cond_0
    check-cast v1, Landroid/graphics/Bitmap;

    if-eqz v1, :cond_1

    .line 38
    nop

    .line 40
    move-object v0, v1

    .line 50
    .local v0, "it":Landroid/graphics/Bitmap;
    const/4 v2, 0x0

    .local v2, "$i$a$-also-BattleDexCatalog$sprite$2":I
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 40
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;->sprites:Ljava/util/Map;

    invoke-interface {v4, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .end local v0    # "it":Landroid/graphics/Bitmap;
    .end local v2    # "$i$a$-also-BattleDexCatalog$sprite$2":I
    :cond_1
    return-object v0
.end method

.method public final sprite(IZ)Landroid/graphics/Bitmap;
    .locals 8
    .param p1, "id"    # I
    .param p2, "shiny"    # Z

    .line 43
    if-nez p2, :cond_0

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;->sprite(I)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0

    .line 44
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;->shinySprites:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    if-nez v0, :cond_3

    .line 46
    nop

    .line 44
    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;

    .local v1, "$this$sprite_u24lambda_u246":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;
    const/4 v2, 0x0

    .line 45
    .local v2, "$i$a$-runCatching-BattleDexCatalog$sprite$3":I
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;->context:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "games/pokemon_clover/battle_dex/shiny/"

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

    .line 50
    .local v4, "p0":Ljava/io/InputStream;
    const/4 v5, 0x0

    .local v5, "$i$a$-use-BattleDexCatalog$sprite$3$1":I
    const/4 v6, 0x0

    .line 45
    .local v6, "$i$f$sprite$lambda$6$stub_for_inlining$5":I
    invoke-static {v4}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v7
    invoke-static/range {v7 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/SpriteBackground;->clear(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    move-result-object v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .end local v4    # "p0":Ljava/io/InputStream;
    .end local v5    # "$i$a$-use-BattleDexCatalog$sprite$3$1":I
    .end local v6    # "$i$f$sprite$lambda$6$stub_for_inlining$5":I
    :try_start_2
    invoke-static {v3, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 44
    .end local v1    # "$this$sprite_u24lambda_u246":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;
    .end local v2    # "$i$a$-runCatching-BattleDexCatalog$sprite$3":I
    invoke-static {v7}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_0

    .line 45
    .restart local v1    # "$this$sprite_u24lambda_u246":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;
    .restart local v2    # "$i$a$-runCatching-BattleDexCatalog$sprite$3":I
    :catchall_0
    move-exception v4

    .end local v1    # "$this$sprite_u24lambda_u246":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;
    .end local v2    # "$i$a$-runCatching-BattleDexCatalog$sprite$3":I
    .end local p1    # "id":I
    .end local p2    # "shiny":Z
    :try_start_3
    throw v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .restart local v1    # "$this$sprite_u24lambda_u246":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;
    .restart local v2    # "$i$a$-runCatching-BattleDexCatalog$sprite$3":I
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

    .line 44
    .end local v1    # "$this$sprite_u24lambda_u246":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;
    .end local v2    # "$i$a$-runCatching-BattleDexCatalog$sprite$3":I
    .restart local p1    # "id":I
    .restart local p2    # "shiny":Z
    :catchall_2
    move-exception v1

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 46
    :goto_0
    invoke-static {v1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    move-object v1, v0

    :cond_1
    check-cast v1, Landroid/graphics/Bitmap;

    if-eqz v1, :cond_2

    .line 44
    nop

    .line 46
    move-object v0, v1

    .line 50
    .local v0, "it":Landroid/graphics/Bitmap;
    const/4 v2, 0x0

    .local v2, "$i$a$-also-BattleDexCatalog$sprite$4":I
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 46
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;->shinySprites:Ljava/util/Map;

    invoke-interface {v4, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    .end local v0    # "it":Landroid/graphics/Bitmap;
    .end local v2    # "$i$a$-also-BattleDexCatalog$sprite$4":I
    :cond_2
    if-nez v0, :cond_3

    .line 46
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;->sprite(I)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 44
    :cond_3
    return-object v0
.end method
