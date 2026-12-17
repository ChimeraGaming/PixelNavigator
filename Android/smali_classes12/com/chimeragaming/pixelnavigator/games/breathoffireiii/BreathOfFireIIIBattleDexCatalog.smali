.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;
.super Ljava/lang/Object;
.source "BreathOfFireIIIBattleDexCatalog.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nBreathOfFireIIIBattleDexCatalog.kt\nKotlin\n*S Kotlin\n*F\n+ 1 BreathOfFireIIIBattleDexCatalog.kt\ncom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 Maps.kt\nkotlin/collections/MapsKt__MapsKt\n*L\n1#1,84:1\n1#2:85\n381#3,7:86\n*S KotlinDebug\n*F\n+ 1 BreathOfFireIIIBattleDexCatalog.kt\ncom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog\n*L\n33#1:86,7\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010%\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0002\u0018\u0002\n\u0002\u0008\t\u0018\u0000 \u00142\u00020\u0001:\u0001\u0014B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0010\u0010\r\u001a\u0004\u0018\u00010\u000c2\u0006\u0010\u000e\u001a\u00020\u0008J\u0010\u0010\u000f\u001a\u0004\u0018\u00010\t2\u0006\u0010\u000e\u001a\u00020\u0008J\u0010\u0010\u0010\u001a\u0004\u0018\u00010\t2\u0006\u0010\u000e\u001a\u00020\u0008J\u0012\u0010\u0011\u001a\u0004\u0018\u00010\t2\u0006\u0010\u0012\u001a\u00020\u0008H\u0002J\u0014\u0010\u0013\u001a\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\u000c0\u000bH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001c\u0010\u0006\u001a\u0010\u0012\u0004\u0012\u00020\u0008\u0012\u0006\u0012\u0004\u0018\u00010\t0\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\n\u001a\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\u000c0\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0015"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;",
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
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalogEntry;",
        "enemy",
        "name",
        "enemySprite",
        "partySprite",
        "bitmap",
        "relativePath",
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
.field private static final CATALOG_PATH:Ljava/lang/String; = "games/breath_of_fire_iii/battle_dex/enemies.json"

.field public static final Companion:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog$Companion;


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
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalogEntry;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;->Companion:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;->context:Landroid/content/Context;

    .line 21
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;->bitmapCache:Ljava/util/Map;

    .line 22
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;->loadEnemies()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;->enemies:Ljava/util/Map;

    .line 20
    return-void
.end method

.method private final bitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 12
    .param p1, "relativePath"    # Ljava/lang/String;

    .line 33
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;->bitmapCache:Ljava/util/Map;

    .local v0, "$this$getOrPut$iv":Ljava/util/Map;
    const/4 v1, 0x0

    .line 86
    .local v1, "$i$f$getOrPut":I
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 87
    .local v2, "value$iv":Ljava/lang/Object;
    if-nez v2, :cond_1

    .line 88
    const/4 v3, 0x0

    .line 34
    .local v3, "$i$a$-getOrPut-BreathOfFireIIIBattleDexCatalog$bitmap$1":I
    const/4 v4, 0x0

    :try_start_0
    sget-object v5, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v5, p0

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;

    .local v5, "$this$bitmap_u24lambda_u242_u24lambda_u241":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;
    const/4 v6, 0x0

    .line 35
    .local v6, "$i$a$-runCatching-BreathOfFireIIIBattleDexCatalog$bitmap$1$1":I
    iget-object v7, v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;->context:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "games/breath_of_fire_iii/battle_dex/"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v7

    check-cast v7, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    move-object v8, v7

    check-cast v8, Ljava/io/InputStream;

    .line 85
    .local v8, "p0":Ljava/io/InputStream;
    const/4 v9, 0x0

    .local v9, "$i$a$-use-BreathOfFireIIIBattleDexCatalog$bitmap$1$1$1":I
    const/4 v10, 0x0

    .line 35
    .local v10, "$i$f$bitmap$lambda$2$lambda$1$stub_for_inlining$0":I
    invoke-static {v8}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v11
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .end local v8    # "p0":Ljava/io/InputStream;
    .end local v9    # "$i$a$-use-BreathOfFireIIIBattleDexCatalog$bitmap$1$1$1":I
    .end local v10    # "$i$f$bitmap$lambda$2$lambda$1$stub_for_inlining$0":I
    :try_start_2
    invoke-static {v7, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 34
    .end local v5    # "$this$bitmap_u24lambda_u242_u24lambda_u241":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;
    .end local v6    # "$i$a$-runCatching-BreathOfFireIIIBattleDexCatalog$bitmap$1$1":I
    invoke-static {v11}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_0

    .line 35
    .restart local v5    # "$this$bitmap_u24lambda_u242_u24lambda_u241":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;
    .restart local v6    # "$i$a$-runCatching-BreathOfFireIIIBattleDexCatalog$bitmap$1$1":I
    :catchall_0
    move-exception v8

    .end local v0    # "$this$getOrPut$iv":Ljava/util/Map;
    .end local v1    # "$i$f$getOrPut":I
    .end local v2    # "value$iv":Ljava/lang/Object;
    .end local v3    # "$i$a$-getOrPut-BreathOfFireIIIBattleDexCatalog$bitmap$1":I
    .end local v5    # "$this$bitmap_u24lambda_u242_u24lambda_u241":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;
    .end local v6    # "$i$a$-runCatching-BreathOfFireIIIBattleDexCatalog$bitmap$1$1":I
    .end local p1    # "relativePath":Ljava/lang/String;
    :try_start_3
    throw v8
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .restart local v0    # "$this$getOrPut$iv":Ljava/util/Map;
    .restart local v1    # "$i$f$getOrPut":I
    .restart local v2    # "value$iv":Ljava/lang/Object;
    .restart local v3    # "$i$a$-getOrPut-BreathOfFireIIIBattleDexCatalog$bitmap$1":I
    .restart local v5    # "$this$bitmap_u24lambda_u242_u24lambda_u241":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;
    .restart local v6    # "$i$a$-runCatching-BreathOfFireIIIBattleDexCatalog$bitmap$1$1":I
    .restart local p1    # "relativePath":Ljava/lang/String;
    :catchall_1
    move-exception v9

    :try_start_4
    invoke-static {v7, v8}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v0    # "$this$getOrPut$iv":Ljava/util/Map;
    .end local v1    # "$i$f$getOrPut":I
    .end local v2    # "value$iv":Ljava/lang/Object;
    .end local v3    # "$i$a$-getOrPut-BreathOfFireIIIBattleDexCatalog$bitmap$1":I
    .end local p1    # "relativePath":Ljava/lang/String;
    throw v9
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 34
    .end local v5    # "$this$bitmap_u24lambda_u242_u24lambda_u241":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;
    .end local v6    # "$i$a$-runCatching-BreathOfFireIIIBattleDexCatalog$bitmap$1$1":I
    .restart local v0    # "$this$getOrPut$iv":Ljava/util/Map;
    .restart local v1    # "$i$f$getOrPut":I
    .restart local v2    # "value$iv":Ljava/lang/Object;
    .restart local v3    # "$i$a$-getOrPut-BreathOfFireIIIBattleDexCatalog$bitmap$1":I
    .restart local p1    # "relativePath":Ljava/lang/String;
    :catchall_2
    move-exception v5

    sget-object v6, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v5}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 36
    :goto_0
    invoke-static {v5}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    goto :goto_1

    :cond_0
    move-object v4, v5

    :goto_1
    check-cast v4, Landroid/graphics/Bitmap;

    .line 88
    .end local v3    # "$i$a$-getOrPut-BreathOfFireIIIBattleDexCatalog$bitmap$1":I
    move-object v3, v4

    .line 89
    .local v3, "answer$iv":Ljava/lang/Object;
    invoke-interface {v0, p1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 90
    nop

    .end local v3    # "answer$iv":Ljava/lang/Object;
    goto :goto_2

    .line 92
    :cond_1
    move-object v3, v2

    .line 87
    :goto_2
    nop

    .end local v0    # "$this$getOrPut$iv":Ljava/util/Map;
    .end local v1    # "$i$f$getOrPut":I
    .end local v2    # "value$iv":Ljava/lang/Object;
    check-cast v3, Landroid/graphics/Bitmap;

    .line 37
    return-object v3
.end method

.method private final loadEnemies()Ljava/util/Map;
    .locals 34
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalogEntry;",
            ">;"
        }
    .end annotation

    .line 39
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v0, p0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;

    move-object v1, v0

    .local v1, "$this$loadEnemies_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;
    const/4 v2, 0x0

    .line 40
    .local v2, "$i$a$-runCatching-BreathOfFireIIIBattleDexCatalog$loadEnemies$1":I
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v3, "games/breath_of_fire_iii/battle_dex/enemies.json"

    invoke-virtual {v0, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    const-string v3, "open(...)"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v3, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v4, Ljava/io/InputStreamReader;

    invoke-direct {v4, v0, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    check-cast v4, Ljava/io/Reader;

    instance-of v0, v4, Ljava/io/BufferedReader;

    if-eqz v0, :cond_0

    check-cast v4, Ljava/io/BufferedReader;

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/io/BufferedReader;

    const/16 v3, 0x2000

    invoke-direct {v0, v4, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object v4, v0

    :goto_0
    check-cast v4, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    move-object v0, v4

    check-cast v0, Ljava/io/BufferedReader;

    .line 85
    .local v0, "it":Ljava/io/BufferedReader;
    const/4 v3, 0x0

    .line 40
    .local v3, "$i$a$-use-BreathOfFireIIIBattleDexCatalog$loadEnemies$1$root$1":I
    new-instance v5, Lorg/json/JSONObject;

    move-object v6, v0

    check-cast v6, Ljava/io/Reader;

    invoke-static {v6}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .end local v0    # "it":Ljava/io/BufferedReader;
    .end local v3    # "$i$a$-use-BreathOfFireIIIBattleDexCatalog$loadEnemies$1$root$1":I
    const/4 v0, 0x0

    :try_start_2
    invoke-static {v4, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    move-object v3, v5

    .line 41
    .local v3, "root":Lorg/json/JSONObject;
    const-string v4, "enemies"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    .line 42
    .local v4, "array":Lorg/json/JSONArray;
    invoke-static {}, Lkotlin/collections/MapsKt;->createMapBuilder()Ljava/util/Map;

    move-result-object v5

    move-object v6, v5

    .local v6, "$this$loadEnemies_u24lambda_u248_u24lambda_u247":Ljava/util/Map;
    const/4 v7, 0x0

    .line 43
    .local v7, "$i$a$-buildMap-BreathOfFireIIIBattleDexCatalog$loadEnemies$1$1":I
    const/4 v8, 0x0

    .local v8, "index":I
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v9

    :goto_1
    if-ge v8, v9, :cond_5

    .line 44
    invoke-virtual {v4, v8}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    .line 45
    .local v10, "item":Lorg/json/JSONObject;
    const-string v11, "drops"

    invoke-virtual {v10, v11}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v11

    .line 46
    .local v11, "dropsJson":Lorg/json/JSONArray;
    invoke-static {}, Lkotlin/collections/CollectionsKt;->createListBuilder()Ljava/util/List;

    move-result-object v12
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    move-object v13, v12

    .local v13, "$this$loadEnemies_u24lambda_u248_u24lambda_u247_u24lambda_u244":Ljava/util/List;
    const/4 v14, 0x0

    .line 47
    .local v14, "$i$a$-buildList-BreathOfFireIIIBattleDexCatalog$loadEnemies$1$1$drops$1":I
    move-object v15, v1

    .end local v1    # "$this$loadEnemies_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;
    .local v15, "$this$loadEnemies_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;
    const-string v0, "ratePercent"

    const-string v1, "getString(...)"

    move/from16 v16, v2

    .end local v2    # "$i$a$-runCatching-BreathOfFireIIIBattleDexCatalog$loadEnemies$1":I
    .local v16, "$i$a$-runCatching-BreathOfFireIIIBattleDexCatalog$loadEnemies$1":I
    const-string v2, "name"

    if-eqz v11, :cond_2

    const/16 v17, 0x0

    move-object/from16 v18, v3

    .end local v3    # "root":Lorg/json/JSONObject;
    .local v17, "dropIndex":I
    .local v18, "root":Lorg/json/JSONObject;
    :try_start_3
    invoke-virtual {v11}, Lorg/json/JSONArray;->length()I

    move-result v3

    move-object/from16 v19, v4

    move/from16 v4, v17

    .end local v17    # "dropIndex":I
    .local v4, "dropIndex":I
    .local v19, "array":Lorg/json/JSONArray;
    :goto_2
    if-ge v4, v3, :cond_1

    .line 48
    invoke-virtual {v11, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v17

    move-object/from16 v20, v17

    .line 49
    .local v20, "drop":Lorg/json/JSONObject;
    move/from16 v17, v3

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIDrop;

    move/from16 v21, v7

    move-object/from16 v7, v20

    move/from16 v20, v9

    .end local v20    # "drop":Lorg/json/JSONObject;
    .local v7, "drop":Lorg/json/JSONObject;
    .local v21, "$i$a$-buildMap-BreathOfFireIIIBattleDexCatalog$loadEnemies$1$1":I
    invoke-virtual {v7, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v24, v5

    move-object/from16 v25, v6

    move/from16 v22, v14

    move-object/from16 v23, v15

    const-wide/16 v14, 0x0

    .end local v6    # "$this$loadEnemies_u24lambda_u248_u24lambda_u247":Ljava/util/Map;
    .end local v14    # "$i$a$-buildList-BreathOfFireIIIBattleDexCatalog$loadEnemies$1$1$drops$1":I
    .end local v15    # "$this$loadEnemies_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;
    .local v22, "$i$a$-buildList-BreathOfFireIIIBattleDexCatalog$loadEnemies$1$1$drops$1":I
    .local v23, "$this$loadEnemies_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;
    .local v25, "$this$loadEnemies_u24lambda_u248_u24lambda_u247":Ljava/util/Map;
    invoke-virtual {v7, v0, v14, v15}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v5

    double-to-float v5, v5

    invoke-direct {v3, v9, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIDrop;-><init>(Ljava/lang/String;F)V

    invoke-interface {v13, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 47
    .end local v7    # "drop":Lorg/json/JSONObject;
    add-int/lit8 v4, v4, 0x1

    move/from16 v3, v17

    move/from16 v9, v20

    move/from16 v7, v21

    move/from16 v14, v22

    move-object/from16 v15, v23

    move-object/from16 v5, v24

    move-object/from16 v6, v25

    goto :goto_2

    .end local v21    # "$i$a$-buildMap-BreathOfFireIIIBattleDexCatalog$loadEnemies$1$1":I
    .end local v22    # "$i$a$-buildList-BreathOfFireIIIBattleDexCatalog$loadEnemies$1$1$drops$1":I
    .end local v23    # "$this$loadEnemies_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;
    .end local v25    # "$this$loadEnemies_u24lambda_u248_u24lambda_u247":Ljava/util/Map;
    .restart local v6    # "$this$loadEnemies_u24lambda_u248_u24lambda_u247":Ljava/util/Map;
    .local v7, "$i$a$-buildMap-BreathOfFireIIIBattleDexCatalog$loadEnemies$1$1":I
    .restart local v14    # "$i$a$-buildList-BreathOfFireIIIBattleDexCatalog$loadEnemies$1$1$drops$1":I
    .restart local v15    # "$this$loadEnemies_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;
    :cond_1
    move-object/from16 v24, v5

    move-object/from16 v25, v6

    move/from16 v21, v7

    move/from16 v20, v9

    move/from16 v22, v14

    move-object/from16 v23, v15

    .end local v6    # "$this$loadEnemies_u24lambda_u248_u24lambda_u247":Ljava/util/Map;
    .end local v7    # "$i$a$-buildMap-BreathOfFireIIIBattleDexCatalog$loadEnemies$1$1":I
    .end local v14    # "$i$a$-buildList-BreathOfFireIIIBattleDexCatalog$loadEnemies$1$1$drops$1":I
    .end local v15    # "$this$loadEnemies_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;
    .restart local v21    # "$i$a$-buildMap-BreathOfFireIIIBattleDexCatalog$loadEnemies$1$1":I
    .restart local v22    # "$i$a$-buildList-BreathOfFireIIIBattleDexCatalog$loadEnemies$1$1$drops$1":I
    .restart local v23    # "$this$loadEnemies_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;
    .restart local v25    # "$this$loadEnemies_u24lambda_u248_u24lambda_u247":Ljava/util/Map;
    goto :goto_3

    .end local v18    # "root":Lorg/json/JSONObject;
    .end local v19    # "array":Lorg/json/JSONArray;
    .end local v21    # "$i$a$-buildMap-BreathOfFireIIIBattleDexCatalog$loadEnemies$1$1":I
    .end local v22    # "$i$a$-buildList-BreathOfFireIIIBattleDexCatalog$loadEnemies$1$1$drops$1":I
    .end local v23    # "$this$loadEnemies_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;
    .end local v25    # "$this$loadEnemies_u24lambda_u248_u24lambda_u247":Ljava/util/Map;
    .restart local v3    # "root":Lorg/json/JSONObject;
    .local v4, "array":Lorg/json/JSONArray;
    .restart local v6    # "$this$loadEnemies_u24lambda_u248_u24lambda_u247":Ljava/util/Map;
    .restart local v7    # "$i$a$-buildMap-BreathOfFireIIIBattleDexCatalog$loadEnemies$1$1":I
    .restart local v14    # "$i$a$-buildList-BreathOfFireIIIBattleDexCatalog$loadEnemies$1$1$drops$1":I
    .restart local v15    # "$this$loadEnemies_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;
    :cond_2
    move-object/from16 v18, v3

    move-object/from16 v19, v4

    move-object/from16 v24, v5

    move-object/from16 v25, v6

    move/from16 v21, v7

    move/from16 v20, v9

    move/from16 v22, v14

    move-object/from16 v23, v15

    .line 51
    .end local v3    # "root":Lorg/json/JSONObject;
    .end local v4    # "array":Lorg/json/JSONArray;
    .end local v6    # "$this$loadEnemies_u24lambda_u248_u24lambda_u247":Ljava/util/Map;
    .end local v7    # "$i$a$-buildMap-BreathOfFireIIIBattleDexCatalog$loadEnemies$1$1":I
    .end local v14    # "$i$a$-buildList-BreathOfFireIIIBattleDexCatalog$loadEnemies$1$1$drops$1":I
    .end local v15    # "$this$loadEnemies_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;
    .restart local v18    # "root":Lorg/json/JSONObject;
    .restart local v19    # "array":Lorg/json/JSONArray;
    .restart local v21    # "$i$a$-buildMap-BreathOfFireIIIBattleDexCatalog$loadEnemies$1$1":I
    .restart local v22    # "$i$a$-buildList-BreathOfFireIIIBattleDexCatalog$loadEnemies$1$1$drops$1":I
    .restart local v23    # "$this$loadEnemies_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;
    .restart local v25    # "$this$loadEnemies_u24lambda_u248_u24lambda_u247":Ljava/util/Map;
    :goto_3
    nop

    .line 46
    .end local v13    # "$this$loadEnemies_u24lambda_u248_u24lambda_u247_u24lambda_u244":Ljava/util/List;
    .end local v22    # "$i$a$-buildList-BreathOfFireIIIBattleDexCatalog$loadEnemies$1$1$drops$1":I
    invoke-static {v12}, Lkotlin/collections/CollectionsKt;->build(Ljava/util/List;)Ljava/util/List;

    move-result-object v28

    .line 52
    .local v28, "drops":Ljava/util/List;
    const-string v3, "steal"

    invoke-virtual {v10, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 53
    .local v3, "stealJson":Lorg/json/JSONObject;
    const-string v4, "learnableSkills"

    invoke-virtual {v10, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    .line 54
    .local v4, "skillsJson":Lorg/json/JSONArray;
    invoke-static {}, Lkotlin/collections/CollectionsKt;->createListBuilder()Ljava/util/List;

    move-result-object v5

    move-object v6, v5

    .local v6, "$this$loadEnemies_u24lambda_u248_u24lambda_u247_u24lambda_u245":Ljava/util/List;
    const/4 v7, 0x0

    .line 55
    .local v7, "$i$a$-buildList-BreathOfFireIIIBattleDexCatalog$loadEnemies$1$1$skills$1":I
    if-eqz v4, :cond_3

    const/4 v9, 0x0

    .local v9, "skillIndex":I
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v12

    :goto_4
    if-ge v9, v12, :cond_3

    invoke-virtual {v4, v9}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v13

    invoke-interface {v6, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v9, v9, 0x1

    goto :goto_4

    .line 56
    .end local v9    # "skillIndex":I
    :cond_3
    nop

    .line 54
    .end local v6    # "$this$loadEnemies_u24lambda_u248_u24lambda_u247_u24lambda_u245":Ljava/util/List;
    .end local v7    # "$i$a$-buildList-BreathOfFireIIIBattleDexCatalog$loadEnemies$1$1$skills$1":I
    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->build(Ljava/util/List;)Ljava/util/List;

    move-result-object v32

    .line 57
    .local v32, "skills":Ljava/util/List;
    nop

    .line 58
    const-string v5, "key"

    invoke-virtual {v10, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 59
    nop

    .line 60
    const-string v6, "level"

    invoke-virtual {v10, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v27

    .line 61
    nop

    .line 62
    const-string v6, "zenny"

    invoke-virtual {v10, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v29

    .line 63
    const-string v6, "experience"

    invoke-virtual {v10, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v30

    .line 64
    if-eqz v3, :cond_4

    move-object v6, v3

    .local v6, "it":Lorg/json/JSONObject;
    const/4 v7, 0x0

    .line 65
    .local v7, "$i$a$-let-BreathOfFireIIIBattleDexCatalog$loadEnemies$1$1$1":I
    new-instance v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIDrop;

    invoke-virtual {v6, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide/16 v12, 0x0

    invoke-virtual {v6, v0, v12, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v0

    double-to-float v0, v0

    invoke-direct {v9, v2, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIDrop;-><init>(Ljava/lang/String;F)V

    .line 64
    .end local v6    # "it":Lorg/json/JSONObject;
    .end local v7    # "$i$a$-let-BreathOfFireIIIBattleDexCatalog$loadEnemies$1$1$1":I
    move-object/from16 v31, v9

    goto :goto_5

    :cond_4
    const/16 v31, 0x0

    .line 67
    :goto_5
    nop

    .line 68
    const-string v0, "sprite"

    invoke-virtual {v10, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "optString(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 59
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalogEntry;

    move-object/from16 v26, v1

    move-object/from16 v33, v0

    invoke-direct/range {v26 .. v33}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalogEntry;-><init>(ILjava/util/List;IILcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIDrop;Ljava/util/List;Ljava/lang/String;)V

    .line 57
    move-object/from16 v0, v25

    .end local v25    # "$this$loadEnemies_u24lambda_u248_u24lambda_u247":Ljava/util/Map;
    .local v0, "$this$loadEnemies_u24lambda_u248_u24lambda_u247":Ljava/util/Map;
    invoke-interface {v0, v5, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 43
    .end local v3    # "stealJson":Lorg/json/JSONObject;
    .end local v4    # "skillsJson":Lorg/json/JSONArray;
    .end local v10    # "item":Lorg/json/JSONObject;
    .end local v11    # "dropsJson":Lorg/json/JSONArray;
    .end local v28    # "drops":Ljava/util/List;
    .end local v32    # "skills":Ljava/util/List;
    add-int/lit8 v8, v8, 0x1

    move-object v6, v0

    move/from16 v2, v16

    move-object/from16 v3, v18

    move-object/from16 v4, v19

    move/from16 v9, v20

    move/from16 v7, v21

    move-object/from16 v1, v23

    move-object/from16 v5, v24

    const/4 v0, 0x0

    goto/16 :goto_1

    .end local v0    # "$this$loadEnemies_u24lambda_u248_u24lambda_u247":Ljava/util/Map;
    .end local v16    # "$i$a$-runCatching-BreathOfFireIIIBattleDexCatalog$loadEnemies$1":I
    .end local v18    # "root":Lorg/json/JSONObject;
    .end local v19    # "array":Lorg/json/JSONArray;
    .end local v21    # "$i$a$-buildMap-BreathOfFireIIIBattleDexCatalog$loadEnemies$1$1":I
    .end local v23    # "$this$loadEnemies_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;
    .restart local v1    # "$this$loadEnemies_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;
    .restart local v2    # "$i$a$-runCatching-BreathOfFireIIIBattleDexCatalog$loadEnemies$1":I
    .local v3, "root":Lorg/json/JSONObject;
    .local v4, "array":Lorg/json/JSONArray;
    .local v6, "$this$loadEnemies_u24lambda_u248_u24lambda_u247":Ljava/util/Map;
    .local v7, "$i$a$-buildMap-BreathOfFireIIIBattleDexCatalog$loadEnemies$1$1":I
    :cond_5
    move-object/from16 v23, v1

    move/from16 v16, v2

    move-object/from16 v18, v3

    move-object/from16 v19, v4

    move-object/from16 v24, v5

    move-object v0, v6

    move/from16 v21, v7

    .line 72
    .end local v1    # "$this$loadEnemies_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;
    .end local v2    # "$i$a$-runCatching-BreathOfFireIIIBattleDexCatalog$loadEnemies$1":I
    .end local v3    # "root":Lorg/json/JSONObject;
    .end local v4    # "array":Lorg/json/JSONArray;
    .end local v6    # "$this$loadEnemies_u24lambda_u248_u24lambda_u247":Ljava/util/Map;
    .end local v7    # "$i$a$-buildMap-BreathOfFireIIIBattleDexCatalog$loadEnemies$1$1":I
    .end local v8    # "index":I
    .restart local v0    # "$this$loadEnemies_u24lambda_u248_u24lambda_u247":Ljava/util/Map;
    .restart local v16    # "$i$a$-runCatching-BreathOfFireIIIBattleDexCatalog$loadEnemies$1":I
    .restart local v18    # "root":Lorg/json/JSONObject;
    .restart local v19    # "array":Lorg/json/JSONArray;
    .restart local v21    # "$i$a$-buildMap-BreathOfFireIIIBattleDexCatalog$loadEnemies$1$1":I
    .restart local v23    # "$this$loadEnemies_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;
    nop

    .line 42
    .end local v0    # "$this$loadEnemies_u24lambda_u248_u24lambda_u247":Ljava/util/Map;
    .end local v21    # "$i$a$-buildMap-BreathOfFireIIIBattleDexCatalog$loadEnemies$1$1":I
    invoke-static/range {v24 .. v24}, Lkotlin/collections/MapsKt;->build(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    .line 72
    nop

    .line 39
    .end local v16    # "$i$a$-runCatching-BreathOfFireIIIBattleDexCatalog$loadEnemies$1":I
    .end local v18    # "root":Lorg/json/JSONObject;
    .end local v19    # "array":Lorg/json/JSONArray;
    .end local v23    # "$this$loadEnemies_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_6

    .line 40
    .restart local v1    # "$this$loadEnemies_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;
    .restart local v2    # "$i$a$-runCatching-BreathOfFireIIIBattleDexCatalog$loadEnemies$1":I
    :catchall_0
    move-exception v0

    move-object/from16 v23, v1

    move/from16 v16, v2

    move-object v1, v0

    .end local v1    # "$this$loadEnemies_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;
    .end local v2    # "$i$a$-runCatching-BreathOfFireIIIBattleDexCatalog$loadEnemies$1":I
    :try_start_4
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .restart local v16    # "$i$a$-runCatching-BreathOfFireIIIBattleDexCatalog$loadEnemies$1":I
    .restart local v23    # "$this$loadEnemies_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;
    :catchall_1
    move-exception v0

    move-object v2, v0

    :try_start_5
    invoke-static {v4, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 39
    .end local v16    # "$i$a$-runCatching-BreathOfFireIIIBattleDexCatalog$loadEnemies$1":I
    .end local v23    # "$this$loadEnemies_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;
    :catchall_2
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 73
    :goto_6
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v1

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    move-object v0, v1

    :cond_6
    check-cast v0, Ljava/util/Map;

    return-object v0
.end method


# virtual methods
.method public final enemy(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalogEntry;
    .locals 2
    .param p1, "name"    # Ljava/lang/String;

    const-string v0, "name"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 24
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;->enemies:Ljava/util/Map;

    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;->Companion:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog$Companion;

    invoke-static {v1, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog$Companion;->access$normalize(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog$Companion;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalogEntry;

    return-object v0
.end method

.method public final enemySprite(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 5
    .param p1, "name"    # Ljava/lang/String;

    const-string v0, "name"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 27
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;->enemy(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalogEntry;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalogEntry;->getSpriteFile()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    move-object v1, v0

    .line 85
    .local v1, "p0":Ljava/lang/String;
    const/4 v2, 0x0

    .local v2, "$i$f$enemySprite$stub_for_inlining":I
    const/4 v3, 0x0

    .line 27
    .local v3, "$i$a$-takeIf-BreathOfFireIIIBattleDexCatalog$enemySprite$file$1":I
    move-object v4, v1

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    .end local v1    # "p0":Ljava/lang/String;
    .end local v2    # "$i$f$enemySprite$stub_for_inlining":I
    .end local v3    # "$i$a$-takeIf-BreathOfFireIIIBattleDexCatalog$enemySprite$file$1":I
    if-nez v4, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_2

    :cond_1
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;->Companion:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog$Companion;

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog$Companion;->access$normalize(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog$Companion;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".png"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 28
    .local v0, "file":Ljava/lang/String;
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "enemies/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;->bitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    return-object v1
.end method

.method public final partySprite(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 1
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3DexSupport;->partyPath(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;->bitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;
    move-result-object v0
    return-object v0
.end method
