.class public final Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1MapCatalog;
.super Ljava/lang/Object;
.source "MegaManBn1MapCatalog.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1MapCatalog$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMegaManBn1MapCatalog.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MegaManBn1MapCatalog.kt\ncom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1MapCatalog\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,38:1\n1#2:39\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010$\n\u0002\u0010\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0018\u0000 \u000e2\u00020\u0001:\u0001\u000eB\u0019\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0004\u0008\u0006\u0010\u0007R\u001d\u0010\u0008\u001a\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\u000b0\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\r\u00a8\u0006\u000f"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1MapCatalog;",
        "",
        "context",
        "Landroid/content/Context;",
        "pack",
        "Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;",
        "<init>",
        "(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;)V",
        "maps",
        "",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1MapAsset;",
        "getMaps",
        "()Ljava/util/Map;",
        "Companion",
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
.field public static final Companion:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1MapCatalog$Companion;

.field public static final ROOT:Ljava/lang/String; = "games/mega_man_battle_network"


# instance fields
.field private final maps:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1MapAsset;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1MapCatalog$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1MapCatalog$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1MapCatalog;->Companion:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1MapCatalog$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;)V
    .locals 26
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "pack"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v0, "context"

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 16
    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 34
    nop

    .line 17
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1MapCatalog;

    move-object v3, v0

    .local v3, "$this$maps_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1MapCatalog;
    const/4 v4, 0x0

    .line 18
    .local v4, "$i$a$-runCatching-MegaManBn1MapCatalog$maps$1":I
    sget-object v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->INSTANCE:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;

    const-string v5, "maps/catalog.json"

    const-string v6, "games/mega_man_battle_network/maps/catalog.json"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    move-object/from16 v7, p2

    :try_start_1
    invoke-virtual {v0, v2, v7, v5, v6}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->open(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Ljava/lang/String;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    if-eqz v0, :cond_2

    move-object v5, v0

    .line 20
    .local v5, "stream":Ljava/io/InputStream;
    sget-object v0, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v6, Ljava/io/InputStreamReader;

    invoke-direct {v6, v5, v0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    check-cast v6, Ljava/io/Reader;

    instance-of v0, v6, Ljava/io/BufferedReader;

    if-eqz v0, :cond_0

    check-cast v6, Ljava/io/BufferedReader;

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/io/BufferedReader;

    const/16 v8, 0x2000

    invoke-direct {v0, v6, v8}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object v6, v0

    :goto_0
    check-cast v6, Ljava/io/Closeable;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    :try_start_2
    move-object v0, v6

    check-cast v0, Ljava/io/BufferedReader;

    .line 39
    .local v0, "it":Ljava/io/BufferedReader;
    const/4 v8, 0x0

    .line 20
    .local v8, "$i$a$-use-MegaManBn1MapCatalog$maps$1$array$1":I
    move-object v9, v0

    check-cast v9, Ljava/io/Reader;

    invoke-static {v9}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v9
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .end local v0    # "it":Ljava/io/BufferedReader;
    .end local v8    # "$i$a$-use-MegaManBn1MapCatalog$maps$1$array$1":I
    const/4 v0, 0x0

    :try_start_3
    invoke-static {v6, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, v9}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v6, "maps"

    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 21
    .local v0, "array":Lorg/json/JSONArray;
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v6

    invoke-static {v6}, Lkotlin/collections/MapsKt;->createMapBuilder(I)Ljava/util/Map;

    move-result-object v6

    move-object v8, v6

    .local v8, "$this$maps_u24lambda_u243_u24lambda_u242":Ljava/util/Map;
    const/4 v9, 0x0

    .line 22
    .local v9, "$i$a$-buildMap-MegaManBn1MapCatalog$maps$1$1":I
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v10

    const/4 v11, 0x0

    :goto_1
    if-ge v11, v10, :cond_1

    move v12, v11

    .local v12, "index":I
    const/4 v13, 0x0

    .line 23
    .local v13, "$i$a$-repeat-MegaManBn1MapCatalog$maps$1$1$1":I
    invoke-virtual {v0, v12}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v14

    .line 24
    .local v14, "item":Lorg/json/JSONObject;
    const-string v15, "id"

    invoke-virtual {v14, v15}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v17

    .line 25
    .local v17, "id":I
    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    move-object/from16 v22, v0

    .end local v0    # "array":Lorg/json/JSONArray;
    .local v22, "array":Lorg/json/JSONArray;
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1MapAsset;

    .line 26
    nop

    .line 27
    const-string v2, "name"

    invoke-virtual {v14, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v23, v3

    .end local v3    # "$this$maps_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1MapCatalog;
    .local v23, "$this$maps_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1MapCatalog;
    const-string v3, "getString(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 28
    const-string v3, "file"

    invoke-virtual {v14, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move/from16 v24, v4

    .end local v4    # "$i$a$-runCatching-MegaManBn1MapCatalog$maps$1":I
    .local v24, "$i$a$-runCatching-MegaManBn1MapCatalog$maps$1":I
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v25, v5

    .end local v5    # "stream":Ljava/io/InputStream;
    .local v25, "stream":Ljava/io/InputStream;
    const-string v5, "games/mega_man_battle_network/maps/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v19

    .line 29
    const-string v3, "width"

    invoke-virtual {v14, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v20

    .line 30
    const-string v3, "height"

    invoke-virtual {v14, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v21

    .line 25
    move-object/from16 v16, v0

    move-object/from16 v18, v2

    invoke-direct/range {v16 .. v21}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1MapAsset;-><init>(ILjava/lang/String;Ljava/lang/String;II)V

    invoke-interface {v8, v15, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 32
    nop

    .line 22
    .end local v12    # "index":I
    .end local v13    # "$i$a$-repeat-MegaManBn1MapCatalog$maps$1$1$1":I
    .end local v14    # "item":Lorg/json/JSONObject;
    .end local v17    # "id":I
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v2, p1

    move-object/from16 v0, v22

    move-object/from16 v3, v23

    move/from16 v4, v24

    move-object/from16 v5, v25

    goto :goto_1

    .line 33
    .end local v22    # "array":Lorg/json/JSONArray;
    .end local v23    # "$this$maps_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1MapCatalog;
    .end local v24    # "$i$a$-runCatching-MegaManBn1MapCatalog$maps$1":I
    .end local v25    # "stream":Ljava/io/InputStream;
    .restart local v0    # "array":Lorg/json/JSONArray;
    .restart local v3    # "$this$maps_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1MapCatalog;
    .restart local v4    # "$i$a$-runCatching-MegaManBn1MapCatalog$maps$1":I
    .restart local v5    # "stream":Ljava/io/InputStream;
    :cond_1
    move-object/from16 v22, v0

    move-object/from16 v23, v3

    move/from16 v24, v4

    move-object/from16 v25, v5

    .line 21
    .end local v0    # "array":Lorg/json/JSONArray;
    .end local v3    # "$this$maps_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1MapCatalog;
    .end local v4    # "$i$a$-runCatching-MegaManBn1MapCatalog$maps$1":I
    .end local v5    # "stream":Ljava/io/InputStream;
    .end local v8    # "$this$maps_u24lambda_u243_u24lambda_u242":Ljava/util/Map;
    .end local v9    # "$i$a$-buildMap-MegaManBn1MapCatalog$maps$1$1":I
    .restart local v22    # "array":Lorg/json/JSONArray;
    .restart local v23    # "$this$maps_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1MapCatalog;
    .restart local v24    # "$i$a$-runCatching-MegaManBn1MapCatalog$maps$1":I
    .restart local v25    # "stream":Ljava/io/InputStream;
    invoke-static {v6}, Lkotlin/collections/MapsKt;->build(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    .line 33
    nop

    .line 17
    .end local v22    # "array":Lorg/json/JSONArray;
    .end local v23    # "$this$maps_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1MapCatalog;
    .end local v24    # "$i$a$-runCatching-MegaManBn1MapCatalog$maps$1":I
    .end local v25    # "stream":Ljava/io/InputStream;
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_3

    .line 20
    .restart local v3    # "$this$maps_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1MapCatalog;
    .restart local v4    # "$i$a$-runCatching-MegaManBn1MapCatalog$maps$1":I
    .restart local v5    # "stream":Ljava/io/InputStream;
    :catchall_0
    move-exception v0

    move-object/from16 v23, v3

    move/from16 v24, v4

    move-object/from16 v25, v5

    move-object v2, v0

    .end local v3    # "$this$maps_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1MapCatalog;
    .end local v4    # "$i$a$-runCatching-MegaManBn1MapCatalog$maps$1":I
    .end local v5    # "stream":Ljava/io/InputStream;
    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "pack":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    :try_start_4
    throw v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .restart local v23    # "$this$maps_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1MapCatalog;
    .restart local v24    # "$i$a$-runCatching-MegaManBn1MapCatalog$maps$1":I
    .restart local v25    # "stream":Ljava/io/InputStream;
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "pack":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    :catchall_1
    move-exception v0

    move-object v3, v0

    :try_start_5
    invoke-static {v6, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "pack":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    throw v3

    .line 18
    .end local v23    # "$this$maps_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1MapCatalog;
    .end local v24    # "$i$a$-runCatching-MegaManBn1MapCatalog$maps$1":I
    .end local v25    # "stream":Ljava/io/InputStream;
    .restart local v3    # "$this$maps_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1MapCatalog;
    .restart local v4    # "$i$a$-runCatching-MegaManBn1MapCatalog$maps$1":I
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "pack":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    :cond_2
    move-object/from16 v23, v3

    move/from16 v24, v4

    .end local v3    # "$this$maps_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1MapCatalog;
    .end local v4    # "$i$a$-runCatching-MegaManBn1MapCatalog$maps$1":I
    .restart local v23    # "$this$maps_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1MapCatalog;
    .restart local v24    # "$i$a$-runCatching-MegaManBn1MapCatalog$maps$1":I
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 19
    const-string v2, "Mega Man Battle Network map catalog is unavailable"

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "pack":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 17
    .end local v23    # "$this$maps_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1MapCatalog;
    .end local v24    # "$i$a$-runCatching-MegaManBn1MapCatalog$maps$1":I
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "pack":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    :catchall_2
    move-exception v0

    goto :goto_2

    :catchall_3
    move-exception v0

    move-object/from16 v7, p2

    :goto_2
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 34
    :goto_3
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v2

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    move-object v0, v2

    :cond_3
    check-cast v0, Ljava/util/Map;

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1MapCatalog;->maps:Ljava/util/Map;

    .line 16
    return-void
.end method


# virtual methods
.method public final getMaps()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1MapAsset;",
            ">;"
        }
    .end annotation

    .line 17
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1MapCatalog;->maps:Ljava/util/Map;

    return-object v0
.end method
