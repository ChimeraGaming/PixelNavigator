.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog;
.super Ljava/lang/Object;
.source "BreathOfFireIVBattleDexCatalog.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nBreathOfFireIVBattleDexCatalog.kt\nKotlin\n*S Kotlin\n*F\n+ 1 BreathOfFireIVBattleDexCatalog.kt\ncom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 Maps.kt\nkotlin/collections/MapsKt__MapsKt\n*L\n1#1,98:1\n1#2:99\n381#3,7:100\n381#3,7:107\n*S KotlinDebug\n*F\n+ 1 BreathOfFireIVBattleDexCatalog.kt\ncom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog\n*L\n28#1:100,7\n38#1:107,7\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010%\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0002\u0018\u0002\n\u0002\u0008\u0007\u0018\u0000 \u00122\u00020\u0001:\u0001\u0012B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0010\u0010\r\u001a\u0004\u0018\u00010\u000c2\u0006\u0010\u000e\u001a\u00020\u0008J\u0010\u0010\u000f\u001a\u0004\u0018\u00010\t2\u0006\u0010\u000e\u001a\u00020\u0008J\u0010\u0010\u0010\u001a\u0004\u0018\u00010\t2\u0006\u0010\u000e\u001a\u00020\u0008J\u0014\u0010\u0011\u001a\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\u000c0\u000bH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001c\u0010\u0006\u001a\u0010\u0012\u0004\u0012\u00020\u0008\u0012\u0006\u0012\u0004\u0018\u00010\t0\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\n\u001a\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\u000c0\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0013"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog;",
        "",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "bitmapCache",
        "",
        "",
        "Landroid/graphics/Bitmap;",
        "enemies",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalogEntry;",
        "enemy",
        "name",
        "enemySprite",
        "partySprite",
        "loadEnemies",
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
.field private static final CATALOG_PATH:Ljava/lang/String; = "games/breath_of_fire_iv/battle_dex/enemies.json"

.field public static final Companion:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog$Companion;


# instance fields
.field private final bitmapCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private final context:Landroid/content/Context;

.field private final enemies:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalogEntry;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog;->Companion:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog;->context:Landroid/content/Context;

    .line 21
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog;->bitmapCache:Ljava/util/Map;

    .line 22
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog;->loadEnemies()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog;->enemies:Ljava/util/Map;

    .line 20
    return-void
.end method

.method private final loadEnemies()Ljava/util/Map;
    .locals 31
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalogEntry;",
            ">;"
        }
    .end annotation

    .line 46
    const-string v0, "drops"

    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v1, p0

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog;

    .local v1, "$this$loadEnemies_u24lambda_u2412":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog;
    const/4 v2, 0x0

    .line 47
    .local v2, "$i$a$-runCatching-BreathOfFireIVBattleDexCatalog$loadEnemies$1":I
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog;->context:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    const-string v4, "games/breath_of_fire_iv/battle_dex/enemies.json"

    invoke-virtual {v3, v4}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3

    const-string v4, "open(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v4, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v5, Ljava/io/InputStreamReader;

    invoke-direct {v5, v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    check-cast v5, Ljava/io/Reader;

    instance-of v3, v5, Ljava/io/BufferedReader;

    if-eqz v3, :cond_0

    check-cast v5, Ljava/io/BufferedReader;

    goto :goto_0

    :cond_0
    new-instance v3, Ljava/io/BufferedReader;

    const/16 v4, 0x2000

    invoke-direct {v3, v5, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object v5, v3

    :goto_0
    check-cast v5, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    move-object v3, v5

    check-cast v3, Ljava/io/BufferedReader;

    .line 99
    .local v3, "it":Ljava/io/BufferedReader;
    const/4 v4, 0x0

    .line 47
    .local v4, "$i$a$-use-BreathOfFireIVBattleDexCatalog$loadEnemies$1$root$1":I
    new-instance v6, Lorg/json/JSONObject;

    move-object v7, v3

    check-cast v7, Ljava/io/Reader;

    invoke-static {v7}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .end local v3    # "it":Ljava/io/BufferedReader;
    .end local v4    # "$i$a$-use-BreathOfFireIVBattleDexCatalog$loadEnemies$1$root$1":I
    const/4 v3, 0x0

    :try_start_2
    invoke-static {v5, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    move-object v4, v6

    .line 48
    .local v4, "root":Lorg/json/JSONObject;
    const-string v5, "enemies"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    .line 49
    .local v5, "array":Lorg/json/JSONArray;
    invoke-static {}, Lkotlin/collections/MapsKt;->createMapBuilder()Ljava/util/Map;

    move-result-object v6

    move-object v7, v6

    .local v7, "$this$loadEnemies_u24lambda_u2412_u24lambda_u2411":Ljava/util/Map;
    const/4 v8, 0x0

    .line 50
    .local v8, "$i$a$-buildMap-BreathOfFireIVBattleDexCatalog$loadEnemies$1$1":I
    const/4 v9, 0x0

    .local v9, "index":I
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v10

    :goto_1
    if-ge v9, v10, :cond_6

    .line 51
    invoke-virtual {v5, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v11

    .line 52
    .local v11, "item":Lorg/json/JSONObject;
    invoke-static {}, Lkotlin/collections/CollectionsKt;->createListBuilder()Ljava/util/List;

    move-result-object v12

    move-object v13, v12

    .local v13, "$this$loadEnemies_u24lambda_u2412_u24lambda_u2411_u24lambda_u248":Ljava/util/List;
    const/4 v14, 0x0

    .line 53
    .local v14, "$i$a$-buildList-BreathOfFireIVBattleDexCatalog$loadEnemies$1$1$drops$1":I
    invoke-virtual {v11, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v15
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 54
    .local v15, "dropsJson":Lorg/json/JSONArray;
    const-string v3, "rateRank"

    move-object/from16 v16, v1

    .end local v1    # "$this$loadEnemies_u24lambda_u2412":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog;
    .local v16, "$this$loadEnemies_u24lambda_u2412":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog;
    const-string v1, "getString(...)"

    move/from16 v17, v2

    .end local v2    # "$i$a$-runCatching-BreathOfFireIVBattleDexCatalog$loadEnemies$1":I
    .local v17, "$i$a$-runCatching-BreathOfFireIVBattleDexCatalog$loadEnemies$1":I
    const-string v2, "name"

    if-eqz v15, :cond_2

    .line 55
    const/16 v18, 0x0

    move-object/from16 v19, v4

    .end local v4    # "root":Lorg/json/JSONObject;
    .local v18, "dropIndex":I
    .local v19, "root":Lorg/json/JSONObject;
    :try_start_3
    invoke-virtual {v15}, Lorg/json/JSONArray;->length()I

    move-result v4

    move-object/from16 v20, v5

    move/from16 v5, v18

    .end local v18    # "dropIndex":I
    .local v5, "dropIndex":I
    .local v20, "array":Lorg/json/JSONArray;
    :goto_2
    if-ge v5, v4, :cond_1

    .line 56
    invoke-virtual {v15, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v18

    move-object/from16 v21, v18

    .line 57
    .local v21, "drop":Lorg/json/JSONObject;
    move/from16 v18, v4

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVReward;

    move/from16 v22, v8

    move-object/from16 v8, v21

    move/from16 v21, v10

    .end local v21    # "drop":Lorg/json/JSONObject;
    .local v8, "drop":Lorg/json/JSONObject;
    .local v22, "$i$a$-buildMap-BreathOfFireIVBattleDexCatalog$loadEnemies$1$1":I
    invoke-virtual {v8, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move/from16 v23, v14

    .end local v14    # "$i$a$-buildList-BreathOfFireIVBattleDexCatalog$loadEnemies$1$1$drops$1":I
    .local v23, "$i$a$-buildList-BreathOfFireIVBattleDexCatalog$loadEnemies$1$1$drops$1":I
    invoke-virtual {v8, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v14

    invoke-direct {v4, v10, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVReward;-><init>(Ljava/lang/String;I)V

    invoke-interface {v13, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 55
    .end local v8    # "drop":Lorg/json/JSONObject;
    add-int/lit8 v5, v5, 0x1

    move/from16 v4, v18

    move/from16 v10, v21

    move/from16 v8, v22

    move/from16 v14, v23

    goto :goto_2

    .end local v22    # "$i$a$-buildMap-BreathOfFireIVBattleDexCatalog$loadEnemies$1$1":I
    .end local v23    # "$i$a$-buildList-BreathOfFireIVBattleDexCatalog$loadEnemies$1$1$drops$1":I
    .local v8, "$i$a$-buildMap-BreathOfFireIVBattleDexCatalog$loadEnemies$1$1":I
    .restart local v14    # "$i$a$-buildList-BreathOfFireIVBattleDexCatalog$loadEnemies$1$1$drops$1":I
    :cond_1
    move/from16 v22, v8

    move/from16 v21, v10

    move/from16 v23, v14

    .end local v8    # "$i$a$-buildMap-BreathOfFireIVBattleDexCatalog$loadEnemies$1$1":I
    .end local v14    # "$i$a$-buildList-BreathOfFireIVBattleDexCatalog$loadEnemies$1$1$drops$1":I
    .restart local v22    # "$i$a$-buildMap-BreathOfFireIVBattleDexCatalog$loadEnemies$1$1":I
    .restart local v23    # "$i$a$-buildList-BreathOfFireIVBattleDexCatalog$loadEnemies$1$1$drops$1":I
    goto :goto_3

    .line 62
    .end local v19    # "root":Lorg/json/JSONObject;
    .end local v20    # "array":Lorg/json/JSONArray;
    .end local v22    # "$i$a$-buildMap-BreathOfFireIVBattleDexCatalog$loadEnemies$1$1":I
    .end local v23    # "$i$a$-buildList-BreathOfFireIVBattleDexCatalog$loadEnemies$1$1$drops$1":I
    .restart local v4    # "root":Lorg/json/JSONObject;
    .local v5, "array":Lorg/json/JSONArray;
    .restart local v8    # "$i$a$-buildMap-BreathOfFireIVBattleDexCatalog$loadEnemies$1$1":I
    .restart local v14    # "$i$a$-buildList-BreathOfFireIVBattleDexCatalog$loadEnemies$1$1$drops$1":I
    :cond_2
    move-object/from16 v19, v4

    move-object/from16 v20, v5

    move/from16 v22, v8

    move/from16 v21, v10

    move/from16 v23, v14

    .end local v4    # "root":Lorg/json/JSONObject;
    .end local v5    # "array":Lorg/json/JSONArray;
    .end local v8    # "$i$a$-buildMap-BreathOfFireIVBattleDexCatalog$loadEnemies$1$1":I
    .end local v14    # "$i$a$-buildList-BreathOfFireIVBattleDexCatalog$loadEnemies$1$1$drops$1":I
    .restart local v19    # "root":Lorg/json/JSONObject;
    .restart local v20    # "array":Lorg/json/JSONArray;
    .restart local v22    # "$i$a$-buildMap-BreathOfFireIVBattleDexCatalog$loadEnemies$1$1":I
    .restart local v23    # "$i$a$-buildList-BreathOfFireIVBattleDexCatalog$loadEnemies$1$1$drops$1":I
    invoke-virtual {v11, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_3

    .local v4, "drop":Lorg/json/JSONObject;
    const/4 v5, 0x0

    .line 63
    .local v5, "$i$a$-let-BreathOfFireIVBattleDexCatalog$loadEnemies$1$1$drops$1$1":I
    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVReward;

    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v14

    invoke-direct {v8, v10, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVReward;-><init>(Ljava/lang/String;I)V

    invoke-interface {v13, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 64
    nop

    .line 62
    .end local v4    # "drop":Lorg/json/JSONObject;
    .end local v5    # "$i$a$-let-BreathOfFireIVBattleDexCatalog$loadEnemies$1$1$drops$1$1":I
    :cond_3
    nop

    .line 66
    :goto_3
    nop

    .line 52
    .end local v13    # "$this$loadEnemies_u24lambda_u2412_u24lambda_u2411_u24lambda_u248":Ljava/util/List;
    .end local v15    # "dropsJson":Lorg/json/JSONArray;
    .end local v23    # "$i$a$-buildList-BreathOfFireIVBattleDexCatalog$loadEnemies$1$1$drops$1":I
    invoke-static {v12}, Lkotlin/collections/CollectionsKt;->build(Ljava/util/List;)Ljava/util/List;

    move-result-object v27

    .line 67
    .local v27, "drops":Ljava/util/List;
    const-string v4, "steal"

    invoke-virtual {v11, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_4

    .local v4, "it":Lorg/json/JSONObject;
    const/4 v5, 0x0

    .line 68
    .local v5, "$i$a$-let-BreathOfFireIVBattleDexCatalog$loadEnemies$1$1$steal$1":I
    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVReward;

    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    invoke-direct {v8, v2, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVReward;-><init>(Ljava/lang/String;I)V

    .line 67
    .end local v4    # "it":Lorg/json/JSONObject;
    .end local v5    # "$i$a$-let-BreathOfFireIVBattleDexCatalog$loadEnemies$1$1$steal$1":I
    move-object/from16 v28, v8

    goto :goto_4

    :cond_4
    const/16 v28, 0x0

    .line 70
    .local v28, "steal":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVReward;
    :goto_4
    const-string v1, "learnableSkills"

    invoke-virtual {v11, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 71
    .local v1, "skillsJson":Lorg/json/JSONArray;
    invoke-static {}, Lkotlin/collections/CollectionsKt;->createListBuilder()Ljava/util/List;

    move-result-object v2

    move-object v3, v2

    .local v3, "$this$loadEnemies_u24lambda_u2412_u24lambda_u2411_u24lambda_u2410":Ljava/util/List;
    const/4 v4, 0x0

    .line 72
    .local v4, "$i$a$-buildList-BreathOfFireIVBattleDexCatalog$loadEnemies$1$1$skills$1":I
    if-eqz v1, :cond_5

    const/4 v5, 0x0

    .local v5, "skillIndex":I
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v8

    :goto_5
    if-ge v5, v8, :cond_5

    .line 73
    invoke-virtual {v1, v5}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-interface {v3, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 72
    add-int/lit8 v5, v5, 0x1

    goto :goto_5

    .line 75
    .end local v5    # "skillIndex":I
    :cond_5
    nop

    .line 71
    .end local v3    # "$this$loadEnemies_u24lambda_u2412_u24lambda_u2411_u24lambda_u2410":Ljava/util/List;
    .end local v4    # "$i$a$-buildList-BreathOfFireIVBattleDexCatalog$loadEnemies$1$1$skills$1":I
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->build(Ljava/util/List;)Ljava/util/List;

    move-result-object v29

    .line 76
    .local v29, "skills":Ljava/util/List;
    nop

    .line 77
    const-string v2, "key"

    invoke-virtual {v11, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 78
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalogEntry;

    .line 79
    const-string v4, "experience"

    invoke-virtual {v11, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v25

    .line 80
    const-string v4, "zenny"

    invoke-virtual {v11, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v26

    .line 81
    nop

    .line 82
    nop

    .line 83
    nop

    .line 84
    const-string v4, "sprite"

    invoke-virtual {v11, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "optString(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 78
    move-object/from16 v24, v3

    move-object/from16 v30, v4

    invoke-direct/range {v24 .. v30}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalogEntry;-><init>(IILjava/util/List;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVReward;Ljava/util/List;Ljava/lang/String;)V

    .line 76
    invoke-interface {v7, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 50
    .end local v1    # "skillsJson":Lorg/json/JSONArray;
    .end local v11    # "item":Lorg/json/JSONObject;
    .end local v27    # "drops":Ljava/util/List;
    .end local v28    # "steal":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVReward;
    .end local v29    # "skills":Ljava/util/List;
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v1, v16

    move/from16 v2, v17

    move-object/from16 v4, v19

    move-object/from16 v5, v20

    move/from16 v10, v21

    move/from16 v8, v22

    const/4 v3, 0x0

    goto/16 :goto_1

    .end local v16    # "$this$loadEnemies_u24lambda_u2412":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog;
    .end local v17    # "$i$a$-runCatching-BreathOfFireIVBattleDexCatalog$loadEnemies$1":I
    .end local v19    # "root":Lorg/json/JSONObject;
    .end local v20    # "array":Lorg/json/JSONArray;
    .end local v22    # "$i$a$-buildMap-BreathOfFireIVBattleDexCatalog$loadEnemies$1$1":I
    .local v1, "$this$loadEnemies_u24lambda_u2412":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog;
    .restart local v2    # "$i$a$-runCatching-BreathOfFireIVBattleDexCatalog$loadEnemies$1":I
    .local v4, "root":Lorg/json/JSONObject;
    .local v5, "array":Lorg/json/JSONArray;
    .restart local v8    # "$i$a$-buildMap-BreathOfFireIVBattleDexCatalog$loadEnemies$1$1":I
    :cond_6
    move-object/from16 v16, v1

    move/from16 v17, v2

    move-object/from16 v19, v4

    move-object/from16 v20, v5

    move/from16 v22, v8

    .line 88
    .end local v1    # "$this$loadEnemies_u24lambda_u2412":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog;
    .end local v2    # "$i$a$-runCatching-BreathOfFireIVBattleDexCatalog$loadEnemies$1":I
    .end local v4    # "root":Lorg/json/JSONObject;
    .end local v5    # "array":Lorg/json/JSONArray;
    .end local v8    # "$i$a$-buildMap-BreathOfFireIVBattleDexCatalog$loadEnemies$1$1":I
    .end local v9    # "index":I
    .restart local v16    # "$this$loadEnemies_u24lambda_u2412":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog;
    .restart local v17    # "$i$a$-runCatching-BreathOfFireIVBattleDexCatalog$loadEnemies$1":I
    .restart local v19    # "root":Lorg/json/JSONObject;
    .restart local v20    # "array":Lorg/json/JSONArray;
    .restart local v22    # "$i$a$-buildMap-BreathOfFireIVBattleDexCatalog$loadEnemies$1$1":I
    nop

    .line 49
    .end local v7    # "$this$loadEnemies_u24lambda_u2412_u24lambda_u2411":Ljava/util/Map;
    .end local v22    # "$i$a$-buildMap-BreathOfFireIVBattleDexCatalog$loadEnemies$1$1":I
    invoke-static {v6}, Lkotlin/collections/MapsKt;->build(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    .line 88
    nop

    .line 46
    .end local v16    # "$this$loadEnemies_u24lambda_u2412":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog;
    .end local v17    # "$i$a$-runCatching-BreathOfFireIVBattleDexCatalog$loadEnemies$1":I
    .end local v19    # "root":Lorg/json/JSONObject;
    .end local v20    # "array":Lorg/json/JSONArray;
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_6

    .line 47
    .restart local v1    # "$this$loadEnemies_u24lambda_u2412":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog;
    .restart local v2    # "$i$a$-runCatching-BreathOfFireIVBattleDexCatalog$loadEnemies$1":I
    :catchall_0
    move-exception v0

    move-object/from16 v16, v1

    move/from16 v17, v2

    move-object v1, v0

    .end local v1    # "$this$loadEnemies_u24lambda_u2412":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog;
    .end local v2    # "$i$a$-runCatching-BreathOfFireIVBattleDexCatalog$loadEnemies$1":I
    :try_start_4
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .restart local v16    # "$this$loadEnemies_u24lambda_u2412":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog;
    .restart local v17    # "$i$a$-runCatching-BreathOfFireIVBattleDexCatalog$loadEnemies$1":I
    :catchall_1
    move-exception v0

    move-object v2, v0

    :try_start_5
    invoke-static {v5, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 46
    .end local v16    # "$this$loadEnemies_u24lambda_u2412":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog;
    .end local v17    # "$i$a$-runCatching-BreathOfFireIVBattleDexCatalog$loadEnemies$1":I
    :catchall_2
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 89
    :goto_6
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v1

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    move-object v0, v1

    :cond_7
    check-cast v0, Ljava/util/Map;

    return-object v0
.end method


# virtual methods
.method public final enemy(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalogEntry;
    .locals 2
    .param p1, "name"    # Ljava/lang/String;

    const-string v0, "name"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 24
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog;->enemies:Ljava/util/Map;

    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog;->Companion:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog$Companion;

    invoke-static {v1, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog$Companion;->access$normalize(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog$Companion;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalogEntry;

    return-object v0
.end method

.method public final enemySprite(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 13
    .param p1, "name"    # Ljava/lang/String;

    const-string v0, "name"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 27
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog;->enemy(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalogEntry;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalogEntry;->getSpriteFile()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    move-object v2, v0

    .line 99
    .local v2, "p0":Ljava/lang/String;
    const/4 v3, 0x0

    .local v3, "$i$f$enemySprite$stub_for_inlining":I
    const/4 v4, 0x0

    .line 27
    .local v4, "$i$a$-takeIf-BreathOfFireIVBattleDexCatalog$enemySprite$file$1":I
    move-object v5, v2

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    .end local v2    # "p0":Ljava/lang/String;
    .end local v3    # "$i$f$enemySprite$stub_for_inlining":I
    .end local v4    # "$i$a$-takeIf-BreathOfFireIVBattleDexCatalog$enemySprite$file$1":I
    if-nez v5, :cond_0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    if-nez v0, :cond_2

    :cond_1
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog;->Companion:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog$Companion;

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog$Companion;->access$normalize(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog$Companion;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ".png"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 28
    .local v0, "file":Ljava/lang/String;
    :cond_2
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog;->bitmapCache:Ljava/util/Map;

    .local v2, "$this$getOrPut$iv":Ljava/util/Map;
    const/4 v3, 0x0

    .line 100
    .local v3, "$i$f$getOrPut":I
    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 101
    .local v4, "value$iv":Ljava/lang/Object;
    if-nez v4, :cond_4

    .line 102
    const/4 v5, 0x0

    .line 29
    .local v5, "$i$a$-getOrPut-BreathOfFireIVBattleDexCatalog$enemySprite$1":I
    :try_start_0
    sget-object v6, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v6, p0

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog;

    .local v6, "$this$enemySprite_u24lambda_u242_u24lambda_u241":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog;
    const/4 v7, 0x0

    .line 30
    .local v7, "$i$a$-runCatching-BreathOfFireIVBattleDexCatalog$enemySprite$1$1":I
    iget-object v8, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog;->context:Landroid/content/Context;

    invoke-virtual {v8}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "games/breath_of_fire_iv/battle_dex/enemies/"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v8

    check-cast v8, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 31
    :try_start_1
    move-object v9, v8

    check-cast v9, Ljava/io/InputStream;

    .line 99
    .local v9, "p0":Ljava/io/InputStream;
    const/4 v10, 0x0

    .local v10, "$i$a$-use-BreathOfFireIVBattleDexCatalog$enemySprite$1$1$1":I
    const/4 v11, 0x0

    .line 31
    .local v11, "$i$f$enemySprite$lambda$2$lambda$1$stub_for_inlining$0":I
    invoke-static {v9}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v12
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .end local v9    # "p0":Ljava/io/InputStream;
    .end local v10    # "$i$a$-use-BreathOfFireIVBattleDexCatalog$enemySprite$1$1$1":I
    .end local v11    # "$i$f$enemySprite$lambda$2$lambda$1$stub_for_inlining$0":I
    :try_start_2
    invoke-static {v8, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 29
    .end local v6    # "$this$enemySprite_u24lambda_u242_u24lambda_u241":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog;
    .end local v7    # "$i$a$-runCatching-BreathOfFireIVBattleDexCatalog$enemySprite$1$1":I
    invoke-static {v12}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    .line 31
    .restart local v6    # "$this$enemySprite_u24lambda_u242_u24lambda_u241":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog;
    .restart local v7    # "$i$a$-runCatching-BreathOfFireIVBattleDexCatalog$enemySprite$1$1":I
    :catchall_0
    move-exception v9

    .end local v0    # "file":Ljava/lang/String;
    .end local v2    # "$this$getOrPut$iv":Ljava/util/Map;
    .end local v3    # "$i$f$getOrPut":I
    .end local v4    # "value$iv":Ljava/lang/Object;
    .end local v5    # "$i$a$-getOrPut-BreathOfFireIVBattleDexCatalog$enemySprite$1":I
    .end local v6    # "$this$enemySprite_u24lambda_u242_u24lambda_u241":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog;
    .end local v7    # "$i$a$-runCatching-BreathOfFireIVBattleDexCatalog$enemySprite$1$1":I
    .end local p1    # "name":Ljava/lang/String;
    :try_start_3
    throw v9
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .restart local v0    # "file":Ljava/lang/String;
    .restart local v2    # "$this$getOrPut$iv":Ljava/util/Map;
    .restart local v3    # "$i$f$getOrPut":I
    .restart local v4    # "value$iv":Ljava/lang/Object;
    .restart local v5    # "$i$a$-getOrPut-BreathOfFireIVBattleDexCatalog$enemySprite$1":I
    .restart local v6    # "$this$enemySprite_u24lambda_u242_u24lambda_u241":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog;
    .restart local v7    # "$i$a$-runCatching-BreathOfFireIVBattleDexCatalog$enemySprite$1$1":I
    .restart local p1    # "name":Ljava/lang/String;
    :catchall_1
    move-exception v10

    :try_start_4
    invoke-static {v8, v9}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v0    # "file":Ljava/lang/String;
    .end local v2    # "$this$getOrPut$iv":Ljava/util/Map;
    .end local v3    # "$i$f$getOrPut":I
    .end local v4    # "value$iv":Ljava/lang/Object;
    .end local v5    # "$i$a$-getOrPut-BreathOfFireIVBattleDexCatalog$enemySprite$1":I
    .end local p1    # "name":Ljava/lang/String;
    throw v10
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 29
    .end local v6    # "$this$enemySprite_u24lambda_u242_u24lambda_u241":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog;
    .end local v7    # "$i$a$-runCatching-BreathOfFireIVBattleDexCatalog$enemySprite$1$1":I
    .restart local v0    # "file":Ljava/lang/String;
    .restart local v2    # "$this$getOrPut$iv":Ljava/util/Map;
    .restart local v3    # "$i$f$getOrPut":I
    .restart local v4    # "value$iv":Ljava/lang/Object;
    .restart local v5    # "$i$a$-getOrPut-BreathOfFireIVBattleDexCatalog$enemySprite$1":I
    .restart local p1    # "name":Ljava/lang/String;
    :catchall_2
    move-exception v6

    sget-object v7, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v6}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    .line 32
    :goto_1
    invoke-static {v6}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    goto :goto_2

    :cond_3
    move-object v1, v6

    :goto_2
    check-cast v1, Landroid/graphics/Bitmap;

    .line 102
    .end local v5    # "$i$a$-getOrPut-BreathOfFireIVBattleDexCatalog$enemySprite$1":I
    nop

    .line 103
    .local v1, "answer$iv":Ljava/lang/Object;
    invoke-interface {v2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 104
    nop

    .end local v1    # "answer$iv":Ljava/lang/Object;
    goto :goto_3

    .line 106
    :cond_4
    move-object v1, v4

    .line 101
    :goto_3
    nop

    .end local v2    # "$this$getOrPut$iv":Ljava/util/Map;
    .end local v3    # "$i$f$getOrPut":I
    .end local v4    # "value$iv":Ljava/lang/Object;
    check-cast v1, Landroid/graphics/Bitmap;

    .line 28
    return-object v1
.end method

.method public final partySprite(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 13
    .param p1, "name"    # Ljava/lang/String;

    const-string v0, "name"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 37
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog;->Companion:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog$Companion;

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog$Companion;->access$normalize(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog$Companion;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "party/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".png"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 38
    .local v0, "file":Ljava/lang/String;
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog;->bitmapCache:Ljava/util/Map;

    .local v1, "$this$getOrPut$iv":Ljava/util/Map;
    const/4 v2, 0x0

    .line 107
    .local v2, "$i$f$getOrPut":I
    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 108
    .local v3, "value$iv":Ljava/lang/Object;
    if-nez v3, :cond_1

    .line 109
    const/4 v4, 0x0

    .line 39
    .local v4, "$i$a$-getOrPut-BreathOfFireIVBattleDexCatalog$partySprite$1":I
    const/4 v5, 0x0

    :try_start_0
    sget-object v6, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v6, p0

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog;

    .local v6, "$this$partySprite_u24lambda_u245_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog;
    const/4 v7, 0x0

    .line 40
    .local v7, "$i$a$-runCatching-BreathOfFireIVBattleDexCatalog$partySprite$1$1":I
    iget-object v8, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog;->context:Landroid/content/Context;

    invoke-virtual {v8}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "games/breath_of_fire_iv/battle_dex/"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v8

    check-cast v8, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 41
    :try_start_1
    move-object v9, v8

    check-cast v9, Ljava/io/InputStream;

    .line 99
    .local v9, "p0":Ljava/io/InputStream;
    const/4 v10, 0x0

    .local v10, "$i$a$-use-BreathOfFireIVBattleDexCatalog$partySprite$1$1$1":I
    const/4 v11, 0x0

    .line 41
    .local v11, "$i$f$partySprite$lambda$5$lambda$4$stub_for_inlining$3":I
    invoke-static {v9}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v12
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .end local v9    # "p0":Ljava/io/InputStream;
    .end local v10    # "$i$a$-use-BreathOfFireIVBattleDexCatalog$partySprite$1$1$1":I
    .end local v11    # "$i$f$partySprite$lambda$5$lambda$4$stub_for_inlining$3":I
    :try_start_2
    invoke-static {v8, v5}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 39
    .end local v6    # "$this$partySprite_u24lambda_u245_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog;
    .end local v7    # "$i$a$-runCatching-BreathOfFireIVBattleDexCatalog$partySprite$1$1":I
    invoke-static {v12}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_0

    .line 41
    .restart local v6    # "$this$partySprite_u24lambda_u245_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog;
    .restart local v7    # "$i$a$-runCatching-BreathOfFireIVBattleDexCatalog$partySprite$1$1":I
    :catchall_0
    move-exception v9

    .end local v0    # "file":Ljava/lang/String;
    .end local v1    # "$this$getOrPut$iv":Ljava/util/Map;
    .end local v2    # "$i$f$getOrPut":I
    .end local v3    # "value$iv":Ljava/lang/Object;
    .end local v4    # "$i$a$-getOrPut-BreathOfFireIVBattleDexCatalog$partySprite$1":I
    .end local v6    # "$this$partySprite_u24lambda_u245_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog;
    .end local v7    # "$i$a$-runCatching-BreathOfFireIVBattleDexCatalog$partySprite$1$1":I
    .end local p1    # "name":Ljava/lang/String;
    :try_start_3
    throw v9
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .restart local v0    # "file":Ljava/lang/String;
    .restart local v1    # "$this$getOrPut$iv":Ljava/util/Map;
    .restart local v2    # "$i$f$getOrPut":I
    .restart local v3    # "value$iv":Ljava/lang/Object;
    .restart local v4    # "$i$a$-getOrPut-BreathOfFireIVBattleDexCatalog$partySprite$1":I
    .restart local v6    # "$this$partySprite_u24lambda_u245_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog;
    .restart local v7    # "$i$a$-runCatching-BreathOfFireIVBattleDexCatalog$partySprite$1$1":I
    .restart local p1    # "name":Ljava/lang/String;
    :catchall_1
    move-exception v10

    :try_start_4
    invoke-static {v8, v9}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v0    # "file":Ljava/lang/String;
    .end local v1    # "$this$getOrPut$iv":Ljava/util/Map;
    .end local v2    # "$i$f$getOrPut":I
    .end local v3    # "value$iv":Ljava/lang/Object;
    .end local v4    # "$i$a$-getOrPut-BreathOfFireIVBattleDexCatalog$partySprite$1":I
    .end local p1    # "name":Ljava/lang/String;
    throw v10
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 39
    .end local v6    # "$this$partySprite_u24lambda_u245_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexCatalog;
    .end local v7    # "$i$a$-runCatching-BreathOfFireIVBattleDexCatalog$partySprite$1$1":I
    .restart local v0    # "file":Ljava/lang/String;
    .restart local v1    # "$this$getOrPut$iv":Ljava/util/Map;
    .restart local v2    # "$i$f$getOrPut":I
    .restart local v3    # "value$iv":Ljava/lang/Object;
    .restart local v4    # "$i$a$-getOrPut-BreathOfFireIVBattleDexCatalog$partySprite$1":I
    .restart local p1    # "name":Ljava/lang/String;
    :catchall_2
    move-exception v6

    sget-object v7, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v6}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    .line 42
    :goto_0
    invoke-static {v6}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    goto :goto_1

    :cond_0
    move-object v5, v6

    :goto_1
    check-cast v5, Landroid/graphics/Bitmap;

    .line 109
    .end local v4    # "$i$a$-getOrPut-BreathOfFireIVBattleDexCatalog$partySprite$1":I
    move-object v4, v5

    .line 110
    .local v4, "answer$iv":Ljava/lang/Object;
    invoke-interface {v1, v0, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 111
    nop

    .end local v4    # "answer$iv":Ljava/lang/Object;
    goto :goto_2

    .line 113
    :cond_1
    move-object v4, v3

    .line 108
    :goto_2
    nop

    .end local v1    # "$this$getOrPut$iv":Ljava/util/Map;
    .end local v2    # "$i$f$getOrPut":I
    .end local v3    # "value$iv":Ljava/lang/Object;
    check-cast v4, Landroid/graphics/Bitmap;

    .line 38
    return-object v4
.end method
