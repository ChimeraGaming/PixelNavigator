.class public final Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapCatalog;
.super Ljava/lang/Object;
.source "LegacyOfGokuMapCatalog.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapCatalog$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLegacyOfGokuMapCatalog.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LegacyOfGokuMapCatalog.kt\ncom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapCatalog\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,71:1\n1#2:72\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010$\n\u0002\u0010\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0018\u0000 \u000e2\u00020\u0001:\u0001\u000eB\u0019\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0004\u0008\u0006\u0010\u0007R\u001d\u0010\u0008\u001a\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\u000b0\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\r\u00a8\u0006\u000f"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapCatalog;",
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
        "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapAsset;",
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
.field public static final BUNDLED_ROOT:Ljava/lang/String; = "games/dragon_ball_z_legacy_of_goku"

.field public static final Companion:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapCatalog$Companion;


# instance fields
.field private final maps:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapAsset;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapCatalog$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapCatalog$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapCatalog;->Companion:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapCatalog$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;)V
    .locals 29
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "pack"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v0, "Area "

    const-string v3, "context"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 17
    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 51
    nop

    .line 21
    :try_start_0
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v3, v1

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapCatalog;

    .local v3, "$this$maps_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapCatalog;
    const/4 v4, 0x0

    .line 22
    .local v4, "$i$a$-runCatching-LegacyOfGokuMapCatalog$maps$1":I
    sget-object v5, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->INSTANCE:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;

    .line 23
    nop

    .line 24
    nop

    .line 25
    const-string v6, "maps/catalog.json"

    .line 26
    const-string v7, "games/dragon_ball_z_legacy_of_goku/maps/catalog.json"

    .line 22
    move-object/from16 v8, p2

    invoke-virtual {v5, v2, v8, v6, v7}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->open(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Ljava/lang/String;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v5

    if-eqz v5, :cond_3

    .line 28
    .local v5, "stream":Ljava/io/InputStream;
    sget-object v6, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v7, Ljava/io/InputStreamReader;

    invoke-direct {v7, v5, v6}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    check-cast v7, Ljava/io/Reader;

    instance-of v6, v7, Ljava/io/BufferedReader;

    if-eqz v6, :cond_0

    check-cast v7, Ljava/io/BufferedReader;

    goto :goto_0

    :cond_0
    new-instance v6, Ljava/io/BufferedReader;

    const/16 v9, 0x2000

    invoke-direct {v6, v7, v9}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object v7, v6

    :goto_0
    check-cast v7, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    move-object v6, v7

    check-cast v6, Ljava/io/BufferedReader;

    .line 72
    .local v6, "it":Ljava/io/BufferedReader;
    const/4 v9, 0x0

    .line 28
    .local v9, "$i$a$-use-LegacyOfGokuMapCatalog$maps$1$root$1":I
    move-object v10, v6

    check-cast v10, Ljava/io/Reader;

    invoke-static {v10}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v10
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .end local v6    # "it":Ljava/io/BufferedReader;
    .end local v9    # "$i$a$-use-LegacyOfGokuMapCatalog$maps$1$root$1":I
    const/4 v6, 0x0

    :try_start_2
    invoke-static {v7, v6}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6, v10}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 29
    .local v6, "root":Lorg/json/JSONObject;
    const-string v7, "maps"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    .line 30
    .local v7, "values":Lorg/json/JSONArray;
    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v9

    invoke-static {v9}, Lkotlin/collections/MapsKt;->createMapBuilder(I)Ljava/util/Map;

    move-result-object v9

    move-object v10, v9

    .local v10, "$this$maps_u24lambda_u244_u24lambda_u243":Ljava/util/Map;
    const/4 v11, 0x0

    .line 31
    .local v11, "$i$a$-buildMap-LegacyOfGokuMapCatalog$maps$1$1":I
    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v12

    const/4 v13, 0x0

    :goto_1
    if-ge v13, v12, :cond_2

    move v14, v13

    .local v14, "index":I
    const/4 v15, 0x0

    .line 32
    .local v15, "$i$a$-repeat-LegacyOfGokuMapCatalog$maps$1$1$1":I
    invoke-virtual {v7, v14}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v16

    move-object/from16 v17, v16

    .line 33
    .local v17, "item":Lorg/json/JSONObject;
    const-string v2, "id"

    move-object/from16 v16, v3

    move-object/from16 v3, v17

    .end local v17    # "item":Lorg/json/JSONObject;
    .local v3, "item":Lorg/json/JSONObject;
    .local v16, "$this$maps_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapCatalog;
    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    .line 34
    .local v2, "id":I
    nop

    .line 35
    move/from16 v25, v4

    .end local v4    # "$i$a$-runCatching-LegacyOfGokuMapCatalog$maps$1":I
    .local v25, "$i$a$-runCatching-LegacyOfGokuMapCatalog$maps$1":I
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 36
    nop

    .line 37
    nop

    .line 38
    move-object/from16 v26, v5

    .end local v5    # "stream":Ljava/io/InputStream;
    .local v26, "stream":Ljava/io/InputStream;
    const-string v5, "name"

    move-object/from16 v27, v6

    .end local v6    # "root":Lorg/json/JSONObject;
    .local v27, "root":Lorg/json/JSONObject;
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    move-object/from16 v28, v7

    .end local v7    # "values":Lorg/json/JSONArray;
    .local v28, "values":Lorg/json/JSONArray;
    const/16 v7, 0x30

    const/4 v8, 0x2

    invoke-static {v6, v8, v7}, Lkotlin/text/StringsKt;->padStart(Ljava/lang/String;IC)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    .line 39
    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 72
    const/4 v5, 0x0

    .line 39
    .local v5, "$i$a$-ifBlank-LegacyOfGokuMapCatalog$maps$1$1$1$1":I
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0x30

    invoke-static {v6, v8, v7}, Lkotlin/text/StringsKt;->padStart(Ljava/lang/String;IC)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    move-object v5, v6

    .end local v5    # "$i$a$-ifBlank-LegacyOfGokuMapCatalog$maps$1$1$1$1":I
    :cond_1
    const-string v6, "ifBlank(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v19, v5

    check-cast v19, Ljava/lang/String;

    .line 40
    sget-object v5, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapCatalog;->Companion:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapCatalog$Companion;

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 41
    const-string v6, "descriptor"

    .line 42
    sget-object v7, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader$Companion;

    invoke-virtual {v7, v2}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMemoryReader$Companion;->descriptorFor$app_debug(I)J

    move-result-wide v7

    .line 40
    invoke-static {v5, v3, v6, v7, v8}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapCatalog$Companion;->access$optAddress(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapCatalog$Companion;Lorg/json/JSONObject;Ljava/lang/String;J)J

    move-result-wide v20

    .line 44
    const-string v5, "file"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "games/dragon_ball_z_legacy_of_goku/maps/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v22

    .line 45
    const-string v5, "width"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v23

    .line 46
    const-string v5, "height"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v24

    .line 36
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapAsset;

    move-object/from16 v17, v5

    move/from16 v18, v2

    invoke-direct/range {v17 .. v24}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapAsset;-><init>(ILjava/lang/String;JLjava/lang/String;II)V

    .line 34
    invoke-interface {v10, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 49
    nop

    .line 31
    .end local v2    # "id":I
    .end local v3    # "item":Lorg/json/JSONObject;
    .end local v14    # "index":I
    .end local v15    # "$i$a$-repeat-LegacyOfGokuMapCatalog$maps$1$1$1":I
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v2, p1

    move-object/from16 v8, p2

    move-object/from16 v3, v16

    move/from16 v4, v25

    move-object/from16 v5, v26

    move-object/from16 v6, v27

    move-object/from16 v7, v28

    goto/16 :goto_1

    .line 50
    .end local v16    # "$this$maps_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapCatalog;
    .end local v25    # "$i$a$-runCatching-LegacyOfGokuMapCatalog$maps$1":I
    .end local v26    # "stream":Ljava/io/InputStream;
    .end local v27    # "root":Lorg/json/JSONObject;
    .end local v28    # "values":Lorg/json/JSONArray;
    .local v3, "$this$maps_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapCatalog;
    .restart local v4    # "$i$a$-runCatching-LegacyOfGokuMapCatalog$maps$1":I
    .local v5, "stream":Ljava/io/InputStream;
    .restart local v6    # "root":Lorg/json/JSONObject;
    .restart local v7    # "values":Lorg/json/JSONArray;
    :cond_2
    move-object/from16 v16, v3

    move/from16 v25, v4

    move-object/from16 v26, v5

    move-object/from16 v27, v6

    move-object/from16 v28, v7

    .line 30
    .end local v3    # "$this$maps_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapCatalog;
    .end local v4    # "$i$a$-runCatching-LegacyOfGokuMapCatalog$maps$1":I
    .end local v5    # "stream":Ljava/io/InputStream;
    .end local v6    # "root":Lorg/json/JSONObject;
    .end local v7    # "values":Lorg/json/JSONArray;
    .end local v10    # "$this$maps_u24lambda_u244_u24lambda_u243":Ljava/util/Map;
    .end local v11    # "$i$a$-buildMap-LegacyOfGokuMapCatalog$maps$1$1":I
    .restart local v16    # "$this$maps_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapCatalog;
    .restart local v25    # "$i$a$-runCatching-LegacyOfGokuMapCatalog$maps$1":I
    .restart local v26    # "stream":Ljava/io/InputStream;
    .restart local v27    # "root":Lorg/json/JSONObject;
    .restart local v28    # "values":Lorg/json/JSONArray;
    invoke-static {v9}, Lkotlin/collections/MapsKt;->build(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    .line 50
    nop

    .line 21
    .end local v16    # "$this$maps_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapCatalog;
    .end local v25    # "$i$a$-runCatching-LegacyOfGokuMapCatalog$maps$1":I
    .end local v26    # "stream":Ljava/io/InputStream;
    .end local v27    # "root":Lorg/json/JSONObject;
    .end local v28    # "values":Lorg/json/JSONArray;
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    .line 28
    .restart local v3    # "$this$maps_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapCatalog;
    .restart local v4    # "$i$a$-runCatching-LegacyOfGokuMapCatalog$maps$1":I
    .restart local v5    # "stream":Ljava/io/InputStream;
    :catchall_0
    move-exception v0

    move-object/from16 v16, v3

    move/from16 v25, v4

    move-object/from16 v26, v5

    move-object v2, v0

    .end local v3    # "$this$maps_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapCatalog;
    .end local v4    # "$i$a$-runCatching-LegacyOfGokuMapCatalog$maps$1":I
    .end local v5    # "stream":Ljava/io/InputStream;
    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "pack":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    :try_start_3
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .restart local v16    # "$this$maps_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapCatalog;
    .restart local v25    # "$i$a$-runCatching-LegacyOfGokuMapCatalog$maps$1":I
    .restart local v26    # "stream":Ljava/io/InputStream;
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "pack":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    :catchall_1
    move-exception v0

    move-object v3, v0

    :try_start_4
    invoke-static {v7, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "pack":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    throw v3

    .line 22
    .end local v16    # "$this$maps_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapCatalog;
    .end local v25    # "$i$a$-runCatching-LegacyOfGokuMapCatalog$maps$1":I
    .end local v26    # "stream":Ljava/io/InputStream;
    .restart local v3    # "$this$maps_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapCatalog;
    .restart local v4    # "$i$a$-runCatching-LegacyOfGokuMapCatalog$maps$1":I
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "pack":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    :cond_3
    move-object/from16 v16, v3

    move/from16 v25, v4

    .end local v3    # "$this$maps_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapCatalog;
    .end local v4    # "$i$a$-runCatching-LegacyOfGokuMapCatalog$maps$1":I
    .restart local v16    # "$this$maps_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapCatalog;
    .restart local v25    # "$i$a$-runCatching-LegacyOfGokuMapCatalog$maps$1":I
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 27
    const-string v2, "Legacy of Goku map catalog is unavailable"

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "pack":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 21
    .end local v16    # "$this$maps_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapCatalog;
    .end local v25    # "$i$a$-runCatching-LegacyOfGokuMapCatalog$maps$1":I
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "pack":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    :catchall_2
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 51
    :goto_2
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v2

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    move-object v0, v2

    :cond_4
    check-cast v0, Ljava/util/Map;

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapCatalog;->maps:Ljava/util/Map;

    .line 17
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
            "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapAsset;",
            ">;"
        }
    .end annotation

    .line 21
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapCatalog;->maps:Ljava/util/Map;

    return-object v0
.end method
