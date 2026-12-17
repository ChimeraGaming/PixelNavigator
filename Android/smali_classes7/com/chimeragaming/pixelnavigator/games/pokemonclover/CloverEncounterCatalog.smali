.class public final Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverEncounterCatalog;
.super Ljava/lang/Object;
.source "CloverEncounterCatalog.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCloverEncounterCatalog.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CloverEncounterCatalog.kt\ncom/chimeragaming/pixelnavigator/games/pokemonclover/CloverEncounterCatalog\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,28:1\n1#2:29\n1557#3:30\n1628#3,3:31\n1062#3:34\n*S KotlinDebug\n*F\n+ 1 CloverEncounterCatalog.kt\ncom/chimeragaming/pixelnavigator/games/pokemonclover/CloverEncounterCatalog\n*L\n22#1:30\n22#1:31,3\n25#1:34\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u001c\u0010\u0008\u001a\u0008\u0012\u0004\u0012\u00020\n0\t2\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u000eR\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000f"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverEncounterCatalog;",
        "",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "maps",
        "Lorg/json/JSONObject;",
        "forSurface",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverEncounter;",
        "location",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;",
        "surface",
        "Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;",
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
.field private final maps:Lorg/json/JSONObject;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 5
    .param p1, "context"    # Landroid/content/Context;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    nop

    .line 11
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    .line 12
    const-string v1, "games/pokemon_clover/battle_dex/wild_encounters.json"

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonBundleInput;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    const-string v1, "open(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 13
    sget-object v1, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-direct {v2, v0, v1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    check-cast v2, Ljava/io/Reader;

    instance-of v0, v2, Ljava/io/BufferedReader;

    if-eqz v0, :cond_0

    check-cast v2, Ljava/io/BufferedReader;

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/io/BufferedReader;

    const/16 v1, 0x2000

    invoke-direct {v0, v2, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object v2, v0

    :goto_0
    check-cast v2, Ljava/io/Closeable;

    :try_start_0
    move-object v0, v2

    check-cast v0, Ljava/io/BufferedReader;

    .line 29
    .local v0, "it":Ljava/io/BufferedReader;
    const/4 v1, 0x0

    .line 13
    .local v1, "$i$a$-use-CloverEncounterCatalog$maps$1":I
    new-instance v3, Lorg/json/JSONObject;

    move-object v4, v0

    check-cast v4, Ljava/io/Reader;

    invoke-static {v4}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .end local v0    # "it":Ljava/io/BufferedReader;
    .end local v1    # "$i$a$-use-CloverEncounterCatalog$maps$1":I
    const/4 v0, 0x0

    invoke-static {v2, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    iput-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverEncounterCatalog;->maps:Lorg/json/JSONObject;

    .line 10
    return-void

    .line 13
    :catchall_0
    move-exception v0

    .end local p1    # "context":Landroid/content/Context;
    :try_start_1
    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .restart local p1    # "context":Landroid/content/Context;
    :catchall_1
    move-exception v1

    invoke-static {v2, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1
.end method


# virtual methods
.method public final forSurface(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;)Ljava/util/List;
    .locals 23
    .param p1, "location"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .param p2, "surface"    # Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;",
            "Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverEncounter;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p2

    const-string v1, "location"

    move-object/from16 v2, p1

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "surface"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 16
    move-object/from16 v1, p0

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverEncounterCatalog;->maps:Lorg/json/JSONObject;

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I

    move-result v4

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I

    move-result v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, ":"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_0

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    return-object v3

    .line 17
    .local v3, "node":Ljava/lang/Object;
    :cond_0
    nop

    .line 18
    instance-of v4, v3, Lorg/json/JSONArray;

    const/4 v5, 0x0

    if-eqz v4, :cond_1

    sget-object v4, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;->LAND:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    if-ne v0, v4, :cond_3

    move-object v5, v3

    check-cast v5, Lorg/json/JSONArray;

    goto :goto_0

    .line 19
    :cond_1
    instance-of v4, v3, Lorg/json/JSONObject;

    if-eqz v4, :cond_2

    move-object v4, v3

    check-cast v4, Lorg/json/JSONObject;

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;->getJsonKey()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    goto :goto_0

    .line 20
    :cond_2
    nop

    .line 17
    :cond_3
    :goto_0
    if-nez v5, :cond_4

    .line 21
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    return-object v4

    .line 17
    :cond_4
    move-object v4, v5

    .line 22
    .local v4, "values":Lorg/json/JSONArray;
    const/4 v5, 0x0

    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v6

    invoke-static {v5, v6}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v5

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 30
    .local v6, "$i$f$map":I
    new-instance v7, Ljava/util/ArrayList;

    const/16 v8, 0xa

    invoke-static {v5, v8}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v8

    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v7, Ljava/util/Collection;

    .local v7, "destination$iv$iv":Ljava/util/Collection;
    move-object v8, v5

    .local v8, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 31
    .local v9, "$i$f$mapTo":I
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_1
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_5

    move-object v11, v10

    check-cast v11, Lkotlin/collections/IntIterator;

    invoke-virtual {v11}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v11

    .line 32
    .local v11, "item$iv$iv":I
    move v12, v11

    .local v12, "index":I
    const/4 v13, 0x0

    .line 23
    .local v13, "$i$a$-map-CloverEncounterCatalog$forSurface$1":I
    invoke-virtual {v4, v12}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v14

    .line 24
    .local v14, "item":Lorg/json/JSONObject;
    new-instance v15, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverEncounter;

    const-string v0, "species"

    invoke-virtual {v14, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v16

    const-string v0, "minLevel"

    invoke-virtual {v14, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v17

    const-string v0, "maxLevel"

    invoke-virtual {v14, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v18

    const-string v0, "chance"

    invoke-virtual {v14, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v19

    const/16 v21, 0x10

    const/16 v22, 0x0

    const/16 v20, 0x0

    move-object v0, v15

    invoke-direct/range {v15 .. v22}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverEncounter;-><init>(IIIIZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 32
    .end local v12    # "index":I
    .end local v13    # "$i$a$-map-CloverEncounterCatalog$forSurface$1":I
    .end local v14    # "item":Lorg/json/JSONObject;
    invoke-interface {v7, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v0, p2

    goto :goto_1

    .line 33
    .end local v11    # "item$iv$iv":I
    :cond_5
    nop

    .end local v7    # "destination$iv$iv":Ljava/util/Collection;
    .end local v8    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$mapTo":I
    move-object v0, v7

    check-cast v0, Ljava/util/List;

    .line 30
    nop

    .end local v5    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$map":I
    check-cast v0, Ljava/lang/Iterable;

    .line 25
    nop

    .local v0, "$this$sortedByDescending$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 34
    .local v5, "$i$f$sortedByDescending":I
    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverEncounterCatalog$forSurface$$inlined$sortedByDescending$1;

    invoke-direct {v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverEncounterCatalog$forSurface$$inlined$sortedByDescending$1;-><init>()V

    check-cast v6, Ljava/util/Comparator;

    invoke-static {v0, v6}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    .line 22
    .end local v0    # "$this$sortedByDescending$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$sortedByDescending":I
    return-object v0
.end method
