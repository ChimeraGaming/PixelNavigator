.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;
.super Ljava/lang/Object;
.source "BreathOfFireIVMapCatalog.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nBreathOfFireIVMapCatalog.kt\nKotlin\n*S Kotlin\n*F\n+ 1 BreathOfFireIVMapCatalog.kt\ncom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,104:1\n1#2:105\n1557#3:106\n1628#3,3:107\n1863#3,2:110\n1202#3,2:112\n1230#3,4:114\n*S KotlinDebug\n*F\n+ 1 BreathOfFireIVMapCatalog.kt\ncom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog\n*L\n73#1:106\n73#1:107,3\n74#1:110,2\n81#1:112,2\n81#1:114,4\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00008\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0010\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0018\u0000 \u00142\u00020\u0001:\u0001\u0014B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0018\u0010\u000e\u001a\u0004\u0018\u00010\r2\u0006\u0010\u000f\u001a\u00020\u000b2\u0006\u0010\u0010\u001a\u00020\u000cJ\u0010\u0010\u0011\u001a\u0004\u0018\u00010\u00122\u0006\u0010\u0013\u001a\u00020\rR\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0006\u001a\u0004\u0018\u00010\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R&\u0010\u0008\u001a\u001a\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u000b\u0012\u0004\u0012\u00020\u000c0\n\u0012\u0004\u0012\u00020\r0\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0015"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;",
        "",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "assetPack",
        "Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;",
        "maps",
        "",
        "Lkotlin/Pair;",
        "",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;",
        "resolve",
        "areaKey",
        "descriptor",
        "decode",
        "Landroid/graphics/Bitmap;",
        "asset",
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
.field private static final AREA_KEY:Lkotlin/text/Regex;

.field public static final CATALOG_PATH:Ljava/lang/String; = "games/breath_of_fire_iv/maps/catalog.json"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final Companion:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog$Companion;

.field public static final GAME_ID:Ljava/lang/String; = "breath_of_fire_iv"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MAP_ROOT:Ljava/lang/String; = "games/breath_of_fire_iv/maps"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final PROJECTIONS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final assetPack:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

.field private final context:Landroid/content/Context;

.field private final maps:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lkotlin/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;->Companion:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog$Companion;

    .line 100
    new-instance v0, Lkotlin/text/Regex;

    const-string v1, "[DEMS][0-9]{3}"

    invoke-direct {v0, v1}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;->AREA_KEY:Lkotlin/text/Regex;

    .line 101
    const/4 v0, 0x6

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "top"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "iso-ne"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "iso-nw"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "iso-se"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "iso-sw"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "native-default"

    aput-object v2, v0, v1

    invoke-static {v0}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;->PROJECTIONS:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 47
    .param p1, "context"    # Landroid/content/Context;

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v0, "getString(...)"

    const-string v3, "context"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 31
    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;->context:Landroid/content/Context;

    .line 32
    sget-object v3, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;->INSTANCE:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;->context:Landroid/content/Context;

    const-string v5, "breath_of_fire_iv"

    invoke-virtual {v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;->find(Landroid/content/Context;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    move-result-object v3

    iput-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;->assetPack:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    .line 82
    nop

    .line 33
    :try_start_0
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v3, v1

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;

    .local v3, "$this$maps_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;
    const/4 v4, 0x0

    .line 34
    .local v4, "$i$a$-runCatching-BreathOfFireIVMapCatalog$maps$1":I
    sget-object v6, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->INSTANCE:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;

    iget-object v7, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;->context:Landroid/content/Context;

    iget-object v8, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;->assetPack:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    const-string v9, "maps/catalog.json"

    const-string v10, "games/breath_of_fire_iv/maps/catalog.json"

    invoke-virtual {v6, v7, v8, v9, v10}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->open(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Ljava/lang/String;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v6

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 35
    sget-object v7, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v8, Ljava/io/InputStreamReader;

    invoke-direct {v8, v6, v7}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    check-cast v8, Ljava/io/Reader;

    instance-of v6, v8, Ljava/io/BufferedReader;

    if-eqz v6, :cond_0

    check-cast v8, Ljava/io/BufferedReader;

    goto :goto_0

    :cond_0
    new-instance v6, Ljava/io/BufferedReader;

    const/16 v7, 0x2000

    invoke-direct {v6, v8, v7}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object v8, v6

    :goto_0
    check-cast v8, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    move-object v6, v8

    check-cast v6, Ljava/io/BufferedReader;

    .local v6, "reader":Ljava/io/BufferedReader;
    const/4 v7, 0x0

    .line 36
    .local v7, "$i$a$-use-BreathOfFireIVMapCatalog$maps$1$root$1":I
    new-instance v9, Lorg/json/JSONObject;

    move-object v10, v6

    check-cast v10, Ljava/io/Reader;

    invoke-static {v10}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v9, v10}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 35
    .end local v6    # "reader":Ljava/io/BufferedReader;
    .end local v7    # "$i$a$-use-BreathOfFireIVMapCatalog$maps$1$root$1":I
    const/4 v6, 0x0

    :try_start_2
    invoke-static {v8, v6}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 34
    move-object v7, v9

    .line 38
    .local v7, "root":Lorg/json/JSONObject;
    const-string v8, "gameId"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    const-string v8, "Failed requirement."

    if-eqz v5, :cond_13

    .line 39
    :try_start_3
    const-string v5, "schema"

    invoke-virtual {v7, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    const/4 v9, 0x6

    if-ne v5, v9, :cond_1

    const/4 v5, 0x1

    goto :goto_1

    :cond_1
    const/4 v5, 0x0

    :goto_1
    if-eqz v5, :cond_12

    .line 40
    const-string v5, "build"

    invoke-virtual {v7, v5}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    const-string v9, "discExecutable"

    invoke-virtual {v5, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v9, "SLUS_013.24"

    invoke-static {v5, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_11

    .line 41
    const-string v5, "maps"

    invoke-virtual {v7, v5}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    .line 42
    .local v5, "entries":Lorg/json/JSONArray;
    invoke-static {}, Lkotlin/collections/CollectionsKt;->createListBuilder()Ljava/util/List;

    move-result-object v9

    move-object v12, v9

    .local v12, "$this$maps_u24lambda_u248_u24lambda_u243":Ljava/util/List;
    const/4 v13, 0x0

    .line 43
    .local v13, "$i$a$-buildList-BreathOfFireIVMapCatalog$maps$1$1":I
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v14

    const/4 v15, 0x0

    :goto_2
    if-ge v15, v14, :cond_6

    move/from16 v16, v15

    .local v16, "index":I
    const/16 v17, 0x0

    .line 44
    .local v17, "$i$a$-repeat-BreathOfFireIVMapCatalog$maps$1$1$1":I
    move/from16 v10, v16

    .end local v16    # "index":I
    .local v10, "index":I
    invoke-virtual {v5, v10}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v16

    move-object/from16 v18, v16

    .line 45
    .local v18, "entry":Lorg/json/JSONObject;
    const-string v6, "file"

    move-object/from16 v11, v18

    .end local v18    # "entry":Lorg/json/JSONObject;
    .local v11, "entry":Lorg/json/JSONObject;
    invoke-virtual {v11, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 46
    .local v6, "file":Ljava/lang/String;
    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object/from16 v18, v6

    check-cast v18, Ljava/lang/CharSequence;

    invoke-static/range {v18 .. v18}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v18

    if-nez v18, :cond_2

    move-object v2, v6

    check-cast v2, Ljava/lang/CharSequence;

    const-string v18, ".."

    move-object/from16 v19, v3

    .end local v3    # "$this$maps_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;
    .local v19, "$this$maps_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;
    move-object/from16 v3, v18

    check-cast v3, Ljava/lang/CharSequence;

    move/from16 v18, v4

    .end local v4    # "$i$a$-runCatching-BreathOfFireIVMapCatalog$maps$1":I
    .local v18, "$i$a$-runCatching-BreathOfFireIVMapCatalog$maps$1":I
    const/4 v4, 0x2

    move-object/from16 v20, v5

    move/from16 v16, v10

    const/4 v5, 0x0

    const/4 v10, 0x0

    .end local v5    # "entries":Lorg/json/JSONArray;
    .end local v10    # "index":I
    .restart local v16    # "index":I
    .local v20, "entries":Lorg/json/JSONArray;
    invoke-static {v2, v3, v10, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    move-object v2, v6

    check-cast v2, Ljava/lang/CharSequence;

    const/16 v3, 0x2f

    invoke-static {v2, v3, v10, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;CZILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    move-object v2, v6

    check-cast v2, Ljava/lang/CharSequence;

    const/16 v3, 0x5c

    invoke-static {v2, v3, v10, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;CZILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    const/4 v10, 0x1

    goto :goto_3

    .end local v16    # "index":I
    .end local v18    # "$i$a$-runCatching-BreathOfFireIVMapCatalog$maps$1":I
    .end local v19    # "$this$maps_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;
    .end local v20    # "entries":Lorg/json/JSONArray;
    .restart local v3    # "$this$maps_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;
    .restart local v4    # "$i$a$-runCatching-BreathOfFireIVMapCatalog$maps$1":I
    .restart local v5    # "entries":Lorg/json/JSONArray;
    .restart local v10    # "index":I
    :cond_2
    move-object/from16 v19, v3

    move/from16 v18, v4

    move-object/from16 v20, v5

    move/from16 v16, v10

    const/4 v5, 0x0

    .end local v3    # "$this$maps_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;
    .end local v4    # "$i$a$-runCatching-BreathOfFireIVMapCatalog$maps$1":I
    .end local v5    # "entries":Lorg/json/JSONArray;
    .end local v10    # "index":I
    .restart local v16    # "index":I
    .restart local v18    # "$i$a$-runCatching-BreathOfFireIVMapCatalog$maps$1":I
    .restart local v19    # "$this$maps_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;
    .restart local v20    # "entries":Lorg/json/JSONArray;
    :cond_3
    const/4 v10, 0x0

    :goto_3
    if-eqz v10, :cond_5

    .line 47
    const-string v2, "areaKey"

    invoke-virtual {v11, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v23

    .line 48
    .local v23, "areaKey":Ljava/lang/String;
    const-string v2, "layerOrder"

    invoke-virtual {v11, v2}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 49
    .local v2, "layers":Lorg/json/JSONArray;
    nop

    .line 50
    nop

    .line 51
    const-string v3, "key"

    invoke-virtual {v11, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 52
    invoke-static/range {v23 .. v23}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 53
    const-string v4, "descriptor"

    invoke-virtual {v11, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v24

    .line 54
    const-string v4, "name"

    invoke-virtual {v11, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 55
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "games/breath_of_fire_iv/maps/"

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v26

    .line 56
    const-string v5, "width"

    invoke-virtual {v11, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v27

    .line 57
    const-string v5, "height"

    invoke-virtual {v11, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v28

    .line 58
    const-string v5, "projection"

    invoke-virtual {v11, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 59
    const-string v10, "projectedMinX"

    move/from16 v39, v13

    move/from16 v40, v14

    .end local v13    # "$i$a$-buildList-BreathOfFireIVMapCatalog$maps$1$1":I
    .local v39, "$i$a$-buildList-BreathOfFireIVMapCatalog$maps$1$1":I
    invoke-virtual {v11, v10}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v13

    double-to-float v10, v13

    .line 60
    const-string v13, "projectedMinY"

    invoke-virtual {v11, v13}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v13

    double-to-float v13, v13

    .line 61
    const-string v14, "renderScale"

    move-object/from16 v41, v0

    invoke-virtual {v11, v14}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v0

    double-to-float v0, v0

    .line 62
    const-string v1, "margin"

    move-object/from16 v42, v6

    move-object v14, v7

    .end local v6    # "file":Ljava/lang/String;
    .end local v7    # "root":Lorg/json/JSONObject;
    .local v14, "root":Lorg/json/JSONObject;
    .local v42, "file":Ljava/lang/String;
    invoke-virtual {v11, v1}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v6

    double-to-float v1, v6

    .line 63
    const-string v6, "playerOffsetX"

    invoke-virtual {v11, v6}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v6

    double-to-float v6, v6

    .line 64
    const-string v7, "playerOffsetY"

    move-object/from16 v43, v8

    invoke-virtual {v11, v7}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v7

    double-to-float v7, v7

    .line 65
    const-string v8, "playerOffsetZ"

    move-object/from16 v44, v9

    invoke-virtual {v11, v8}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v8

    double-to-float v8, v8

    .line 66
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v9

    move-object/from16 v45, v14

    .end local v14    # "root":Lorg/json/JSONObject;
    .local v45, "root":Lorg/json/JSONObject;
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14, v9}, Ljava/util/ArrayList;-><init>(I)V

    move/from16 v46, v15

    const/4 v15, 0x0

    :goto_4
    if-ge v15, v9, :cond_4

    .line 105
    move/from16 v21, v15

    .local v21, "layerIndex":I
    const/16 v22, 0x0

    .line 66
    .local v22, "$i$a$-List-BreathOfFireIVMapCatalog$maps$1$1$1$1":I
    move/from16 v25, v9

    move/from16 v9, v21

    .end local v21    # "layerIndex":I
    .local v9, "layerIndex":I
    invoke-virtual {v2, v9}, Lorg/json/JSONArray;->getInt(I)I

    move-result v21

    .end local v9    # "layerIndex":I
    .end local v22    # "$i$a$-List-BreathOfFireIVMapCatalog$maps$1$1$1$1":I
    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v14, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v15, v15, 0x1

    move/from16 v9, v25

    goto :goto_4

    :cond_4
    move-object/from16 v37, v14

    check-cast v37, Ljava/util/List;

    .line 67
    const-string v9, "runtimeDependent"

    const/4 v14, 0x0

    invoke-virtual {v11, v9, v14}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v38

    .line 50
    new-instance v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;

    move-object/from16 v21, v9

    move-object/from16 v22, v3

    move-object/from16 v25, v4

    move-object/from16 v29, v5

    move/from16 v30, v10

    move/from16 v31, v13

    move/from16 v32, v0

    move/from16 v33, v1

    move/from16 v34, v6

    move/from16 v35, v7

    move/from16 v36, v8

    invoke-direct/range {v21 .. v38}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;IILjava/lang/String;FFFFFFFLjava/util/List;Z)V

    .line 49
    invoke-interface {v12, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 70
    nop

    .line 43
    .end local v2    # "layers":Lorg/json/JSONArray;
    .end local v11    # "entry":Lorg/json/JSONObject;
    .end local v16    # "index":I
    .end local v17    # "$i$a$-repeat-BreathOfFireIVMapCatalog$maps$1$1$1":I
    .end local v23    # "areaKey":Ljava/lang/String;
    .end local v42    # "file":Ljava/lang/String;
    add-int/lit8 v15, v46, 0x1

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v4, v18

    move-object/from16 v3, v19

    move-object/from16 v5, v20

    move/from16 v13, v39

    move/from16 v14, v40

    move-object/from16 v0, v41

    move-object/from16 v8, v43

    move-object/from16 v9, v44

    move-object/from16 v7, v45

    const/4 v6, 0x0

    goto/16 :goto_2

    .line 46
    .end local v39    # "$i$a$-buildList-BreathOfFireIVMapCatalog$maps$1$1":I
    .end local v45    # "root":Lorg/json/JSONObject;
    .restart local v6    # "file":Ljava/lang/String;
    .restart local v7    # "root":Lorg/json/JSONObject;
    .restart local v11    # "entry":Lorg/json/JSONObject;
    .restart local v13    # "$i$a$-buildList-BreathOfFireIVMapCatalog$maps$1$1":I
    .restart local v16    # "index":I
    .restart local v17    # "$i$a$-repeat-BreathOfFireIVMapCatalog$maps$1$1$1":I
    :cond_5
    move-object/from16 v42, v6

    move-object/from16 v45, v7

    move-object/from16 v43, v8

    move/from16 v39, v13

    .end local v6    # "file":Ljava/lang/String;
    .end local v7    # "root":Lorg/json/JSONObject;
    .end local v13    # "$i$a$-buildList-BreathOfFireIVMapCatalog$maps$1$1":I
    .restart local v39    # "$i$a$-buildList-BreathOfFireIVMapCatalog$maps$1$1":I
    .restart local v42    # "file":Ljava/lang/String;
    .restart local v45    # "root":Lorg/json/JSONObject;
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual/range {v43 .. v43}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p1    # "context":Landroid/content/Context;
    throw v0

    .line 71
    .end local v11    # "entry":Lorg/json/JSONObject;
    .end local v16    # "index":I
    .end local v17    # "$i$a$-repeat-BreathOfFireIVMapCatalog$maps$1$1$1":I
    .end local v18    # "$i$a$-runCatching-BreathOfFireIVMapCatalog$maps$1":I
    .end local v19    # "$this$maps_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;
    .end local v20    # "entries":Lorg/json/JSONArray;
    .end local v39    # "$i$a$-buildList-BreathOfFireIVMapCatalog$maps$1$1":I
    .end local v42    # "file":Ljava/lang/String;
    .end local v45    # "root":Lorg/json/JSONObject;
    .restart local v3    # "$this$maps_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;
    .restart local v4    # "$i$a$-runCatching-BreathOfFireIVMapCatalog$maps$1":I
    .restart local v5    # "entries":Lorg/json/JSONArray;
    .restart local v7    # "root":Lorg/json/JSONObject;
    .restart local v13    # "$i$a$-buildList-BreathOfFireIVMapCatalog$maps$1$1":I
    .restart local p1    # "context":Landroid/content/Context;
    :cond_6
    move-object/from16 v19, v3

    move/from16 v18, v4

    move-object/from16 v20, v5

    move-object/from16 v45, v7

    move-object/from16 v43, v8

    move-object/from16 v44, v9

    move/from16 v39, v13

    const/4 v14, 0x0

    .line 42
    .end local v3    # "$this$maps_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;
    .end local v4    # "$i$a$-runCatching-BreathOfFireIVMapCatalog$maps$1":I
    .end local v5    # "entries":Lorg/json/JSONArray;
    .end local v7    # "root":Lorg/json/JSONObject;
    .end local v12    # "$this$maps_u24lambda_u248_u24lambda_u243":Ljava/util/List;
    .end local v13    # "$i$a$-buildList-BreathOfFireIVMapCatalog$maps$1$1":I
    .restart local v18    # "$i$a$-runCatching-BreathOfFireIVMapCatalog$maps$1":I
    .restart local v19    # "$this$maps_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;
    .restart local v20    # "entries":Lorg/json/JSONArray;
    .restart local v45    # "root":Lorg/json/JSONObject;
    invoke-static/range {v44 .. v44}, Lkotlin/collections/CollectionsKt;->build(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 71
    move-object v1, v0

    .local v1, "assets":Ljava/util/List;
    const/4 v2, 0x0

    .line 72
    .local v2, "$i$a$-also-BreathOfFireIVMapCatalog$maps$1$2":I
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    const-string v4, "mapCount"

    move-object/from16 v5, v45

    .end local v45    # "root":Lorg/json/JSONObject;
    .local v5, "root":Lorg/json/JSONObject;
    invoke-virtual {v5, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    if-ne v3, v4, :cond_7

    const/4 v10, 0x1

    goto :goto_5

    :cond_7
    move v10, v14

    :goto_5
    if-eqz v10, :cond_10

    .line 73
    move-object v3, v1

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 106
    .local v4, "$i$f$map":I
    new-instance v6, Ljava/util/ArrayList;

    const/16 v7, 0xa

    invoke-static {v3, v7}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v8

    invoke-direct {v6, v8}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v6, Ljava/util/Collection;

    .local v6, "destination$iv$iv":Ljava/util/Collection;
    move-object v8, v3

    .local v8, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 107
    .local v9, "$i$f$mapTo":I
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_6
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_8

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .line 108
    .local v11, "item$iv$iv":Ljava/lang/Object;
    move-object v12, v11

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;

    .local v12, "it":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;
    const/4 v13, 0x0

    .line 73
    .local v13, "$i$a$-map-BreathOfFireIVMapCatalog$maps$1$2$1":I
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;->getAreaKey()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;->getDescriptor()I

    move-result v16

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static {v15, v14}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v14

    .line 108
    .end local v12    # "it":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;
    .end local v13    # "$i$a$-map-BreathOfFireIVMapCatalog$maps$1$2$1":I
    invoke-interface {v6, v14}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    const/4 v14, 0x0

    goto :goto_6

    .line 109
    .end local v11    # "item$iv$iv":Ljava/lang/Object;
    :cond_8
    nop

    .end local v6    # "destination$iv$iv":Ljava/util/Collection;
    .end local v8    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$mapTo":I
    check-cast v6, Ljava/util/List;

    .line 106
    nop

    .end local v3    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$map":I
    check-cast v6, Ljava/lang/Iterable;

    .line 73
    invoke-static {v6}, Lkotlin/collections/CollectionsKt;->toSet(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->size()I

    move-result v3

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    if-ne v3, v4, :cond_9

    const/4 v10, 0x1

    goto :goto_7

    :cond_9
    const/4 v10, 0x0

    :goto_7
    if-eqz v10, :cond_f

    .line 74
    move-object v3, v1

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 110
    .local v4, "$i$f$forEach":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_8
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_d

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .local v8, "element$iv":Ljava/lang/Object;
    move-object v9, v8

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;

    .local v9, "asset":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;
    const/4 v10, 0x0

    .line 76
    .local v10, "$i$a$-forEach-BreathOfFireIVMapCatalog$maps$1$2$2":I
    sget-object v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;->AREA_KEY:Lkotlin/text/Regex;

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;->getAreaKey()Ljava/lang/String;

    move-result-object v12

    check-cast v12, Ljava/lang/CharSequence;

    invoke-virtual {v11, v12}, Lkotlin/text/Regex;->matches(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_b

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;->getDescriptor()I

    move-result v11

    if-ltz v11, :cond_a

    const/16 v12, 0x100

    if-ge v11, v12, :cond_a

    const/4 v11, 0x1

    goto :goto_9

    :cond_a
    const/4 v11, 0x0

    :goto_9
    if-eqz v11, :cond_b

    .line 77
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;->getWidth()I

    move-result v11

    if-lez v11, :cond_b

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;->getHeight()I

    move-result v11

    if-lez v11, :cond_b

    sget-object v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;->PROJECTIONS:Ljava/util/Set;

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;->getProjection()Ljava/lang/String;

    move-result-object v12

    invoke-interface {v11, v12}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_b

    .line 78
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;->getRenderScale()F

    move-result v11

    const/4 v12, 0x0

    cmpl-float v11, v11, v12

    if-lez v11, :cond_b

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;->getMargin()F

    move-result v11

    cmpl-float v11, v11, v12

    if-ltz v11, :cond_b

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;->getLayerOrder()Ljava/util/List;

    move-result-object v11

    check-cast v11, Ljava/util/Collection;

    invoke-interface {v11}, Ljava/util/Collection;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_b

    const/4 v11, 0x1

    goto :goto_a

    :cond_b
    const/4 v11, 0x0

    .line 75
    :goto_a
    if-eqz v11, :cond_c

    .line 80
    nop

    .line 110
    .end local v9    # "asset":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;
    .end local v10    # "$i$a$-forEach-BreathOfFireIVMapCatalog$maps$1$2$2":I
    nop

    .end local v8    # "element$iv":Ljava/lang/Object;
    goto :goto_8

    .line 75
    .restart local v8    # "element$iv":Ljava/lang/Object;
    .restart local v9    # "asset":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;
    .restart local v10    # "$i$a$-forEach-BreathOfFireIVMapCatalog$maps$1$2$2":I
    :cond_c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual/range {v43 .. v43}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v0, v6}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p1    # "context":Landroid/content/Context;
    throw v0

    .line 111
    .end local v8    # "element$iv":Ljava/lang/Object;
    .end local v9    # "asset":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;
    .end local v10    # "$i$a$-forEach-BreathOfFireIVMapCatalog$maps$1$2$2":I
    .restart local p1    # "context":Landroid/content/Context;
    :cond_d
    nop

    .line 81
    .end local v3    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$forEach":I
    nop

    .line 71
    .end local v1    # "assets":Ljava/util/List;
    .end local v2    # "$i$a$-also-BreathOfFireIVMapCatalog$maps$1$2":I
    check-cast v0, Ljava/lang/Iterable;

    .line 81
    nop

    .local v0, "$this$associateBy$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 112
    .local v1, "$i$f$associateBy":I
    invoke-static {v0, v7}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-static {v2}, Lkotlin/collections/MapsKt;->mapCapacity(I)I

    move-result v2

    const/16 v3, 0x10

    invoke-static {v2, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v2

    .line 113
    .local v2, "capacity$iv":I
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3, v2}, Ljava/util/LinkedHashMap;-><init>(I)V

    check-cast v3, Ljava/util/Map;

    .local v3, "destination$iv$iv":Ljava/util/Map;
    move-object v4, v0

    .local v4, "$this$associateByTo$iv$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 114
    .local v6, "$i$f$associateByTo":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_b
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_e

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 115
    .local v8, "element$iv$iv":Ljava/lang/Object;
    move-object v9, v8

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;

    .local v9, "it":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;
    const/4 v10, 0x0

    .line 81
    .local v10, "$i$a$-associateBy-BreathOfFireIVMapCatalog$maps$1$3":I
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;->getAreaKey()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;->getDescriptor()I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static {v11, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v11

    .line 115
    .end local v9    # "it":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;
    .end local v10    # "$i$a$-associateBy-BreathOfFireIVMapCatalog$maps$1$3":I
    invoke-interface {v3, v11, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_b

    .line 117
    .end local v8    # "element$iv$iv":Ljava/lang/Object;
    :cond_e
    nop

    .line 113
    .end local v3    # "destination$iv$iv":Ljava/util/Map;
    .end local v4    # "$this$associateByTo$iv$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$associateByTo":I
    nop

    .line 81
    .end local v0    # "$this$associateBy$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$associateBy":I
    .end local v2    # "capacity$iv":I
    nop

    .line 33
    .end local v5    # "root":Lorg/json/JSONObject;
    .end local v18    # "$i$a$-runCatching-BreathOfFireIVMapCatalog$maps$1":I
    .end local v19    # "$this$maps_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;
    .end local v20    # "entries":Lorg/json/JSONArray;
    invoke-static {v3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_c

    .line 73
    .local v1, "assets":Ljava/util/List;
    .local v2, "$i$a$-also-BreathOfFireIVMapCatalog$maps$1$2":I
    .restart local v5    # "root":Lorg/json/JSONObject;
    .restart local v18    # "$i$a$-runCatching-BreathOfFireIVMapCatalog$maps$1":I
    .restart local v19    # "$this$maps_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;
    .restart local v20    # "entries":Lorg/json/JSONArray;
    :cond_f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual/range {v43 .. v43}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p1    # "context":Landroid/content/Context;
    throw v0

    .line 72
    .restart local p1    # "context":Landroid/content/Context;
    :cond_10
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual/range {v43 .. v43}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p1    # "context":Landroid/content/Context;
    throw v0

    .line 40
    .end local v1    # "assets":Ljava/util/List;
    .end local v2    # "$i$a$-also-BreathOfFireIVMapCatalog$maps$1$2":I
    .end local v5    # "root":Lorg/json/JSONObject;
    .end local v18    # "$i$a$-runCatching-BreathOfFireIVMapCatalog$maps$1":I
    .end local v19    # "$this$maps_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;
    .end local v20    # "entries":Lorg/json/JSONArray;
    .local v3, "$this$maps_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;
    .local v4, "$i$a$-runCatching-BreathOfFireIVMapCatalog$maps$1":I
    .restart local v7    # "root":Lorg/json/JSONObject;
    .restart local p1    # "context":Landroid/content/Context;
    :cond_11
    move-object/from16 v19, v3

    move/from16 v18, v4

    move-object v5, v7

    move-object/from16 v43, v8

    .end local v3    # "$this$maps_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;
    .end local v4    # "$i$a$-runCatching-BreathOfFireIVMapCatalog$maps$1":I
    .end local v7    # "root":Lorg/json/JSONObject;
    .restart local v5    # "root":Lorg/json/JSONObject;
    .restart local v18    # "$i$a$-runCatching-BreathOfFireIVMapCatalog$maps$1":I
    .restart local v19    # "$this$maps_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual/range {v43 .. v43}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p1    # "context":Landroid/content/Context;
    throw v0

    .line 39
    .end local v5    # "root":Lorg/json/JSONObject;
    .end local v18    # "$i$a$-runCatching-BreathOfFireIVMapCatalog$maps$1":I
    .end local v19    # "$this$maps_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;
    .restart local v3    # "$this$maps_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;
    .restart local v4    # "$i$a$-runCatching-BreathOfFireIVMapCatalog$maps$1":I
    .restart local v7    # "root":Lorg/json/JSONObject;
    .restart local p1    # "context":Landroid/content/Context;
    :cond_12
    move-object/from16 v19, v3

    move/from16 v18, v4

    move-object v5, v7

    move-object/from16 v43, v8

    .end local v3    # "$this$maps_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;
    .end local v4    # "$i$a$-runCatching-BreathOfFireIVMapCatalog$maps$1":I
    .end local v7    # "root":Lorg/json/JSONObject;
    .restart local v5    # "root":Lorg/json/JSONObject;
    .restart local v18    # "$i$a$-runCatching-BreathOfFireIVMapCatalog$maps$1":I
    .restart local v19    # "$this$maps_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual/range {v43 .. v43}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p1    # "context":Landroid/content/Context;
    throw v0

    .line 38
    .end local v5    # "root":Lorg/json/JSONObject;
    .end local v18    # "$i$a$-runCatching-BreathOfFireIVMapCatalog$maps$1":I
    .end local v19    # "$this$maps_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;
    .restart local v3    # "$this$maps_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;
    .restart local v4    # "$i$a$-runCatching-BreathOfFireIVMapCatalog$maps$1":I
    .restart local v7    # "root":Lorg/json/JSONObject;
    .restart local p1    # "context":Landroid/content/Context;
    :cond_13
    move-object/from16 v19, v3

    move/from16 v18, v4

    move-object v5, v7

    move-object/from16 v43, v8

    .end local v3    # "$this$maps_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;
    .end local v4    # "$i$a$-runCatching-BreathOfFireIVMapCatalog$maps$1":I
    .end local v7    # "root":Lorg/json/JSONObject;
    .restart local v5    # "root":Lorg/json/JSONObject;
    .restart local v18    # "$i$a$-runCatching-BreathOfFireIVMapCatalog$maps$1":I
    .restart local v19    # "$this$maps_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual/range {v43 .. v43}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p1    # "context":Landroid/content/Context;
    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 35
    .end local v5    # "root":Lorg/json/JSONObject;
    .end local v18    # "$i$a$-runCatching-BreathOfFireIVMapCatalog$maps$1":I
    .end local v19    # "$this$maps_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;
    .restart local v3    # "$this$maps_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;
    .restart local v4    # "$i$a$-runCatching-BreathOfFireIVMapCatalog$maps$1":I
    .restart local p1    # "context":Landroid/content/Context;
    :catchall_0
    move-exception v0

    move-object/from16 v19, v3

    move/from16 v18, v4

    move-object v1, v0

    .end local v3    # "$this$maps_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;
    .end local v4    # "$i$a$-runCatching-BreathOfFireIVMapCatalog$maps$1":I
    .end local p1    # "context":Landroid/content/Context;
    :try_start_4
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .restart local v18    # "$i$a$-runCatching-BreathOfFireIVMapCatalog$maps$1":I
    .restart local v19    # "$this$maps_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;
    .restart local p1    # "context":Landroid/content/Context;
    :catchall_1
    move-exception v0

    move-object v2, v0

    :try_start_5
    invoke-static {v8, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local p1    # "context":Landroid/content/Context;
    throw v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 33
    .end local v18    # "$i$a$-runCatching-BreathOfFireIVMapCatalog$maps$1":I
    .end local v19    # "$this$maps_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;
    .restart local p1    # "context":Landroid/content/Context;
    :catchall_2
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 82
    :goto_c
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v1

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_14

    move-object v0, v1

    :cond_14
    check-cast v0, Ljava/util/Map;

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;->maps:Ljava/util/Map;

    .line 31
    return-void
.end method

.method public static final synthetic access$getAREA_KEY$cp()Lkotlin/text/Regex;
    .locals 1

    .line 31
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;->AREA_KEY:Lkotlin/text/Regex;

    return-object v0
.end method

.method public static final synthetic access$getPROJECTIONS$cp()Ljava/util/Set;
    .locals 1

    .line 31
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;->PROJECTIONS:Ljava/util/Set;

    return-object v0
.end method


# virtual methods
.method public final decode(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;)Landroid/graphics/Bitmap;
    .locals 8
    .param p1, "asset"    # Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;

    const-string v0, "asset"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 86
    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;

    .local v1, "$this$decode_u24lambda_u2410":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;
    const/4 v2, 0x0

    .line 92
    .local v2, "$i$a$-runCatching-BreathOfFireIVMapCatalog$decode$1":I
    nop

    .line 93
    nop

    .line 87
    sget-object v3, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->INSTANCE:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;

    .line 88
    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;->context:Landroid/content/Context;

    .line 89
    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;->assetPack:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    .line 90
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;->getPath()Ljava/lang/String;

    move-result-object v6

    const-string v7, "games/breath_of_fire_iv/"

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v6, v7}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    .line 91
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;->getPath()Ljava/lang/String;

    move-result-object v7

    .line 87
    invoke-virtual {v3, v4, v5, v6, v7}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->open(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Ljava/lang/String;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3

    .line 92
    if-eqz v3, :cond_2

    .line 87
    check-cast v3, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 92
    :try_start_1
    move-object v4, v3

    check-cast v4, Ljava/io/InputStream;

    .line 105
    .local v4, "p0":Ljava/io/InputStream;
    const/4 v5, 0x0

    .local v5, "$i$a$-use-BreathOfFireIVMapCatalog$decode$1$1":I
    const/4 v6, 0x0

    .line 92
    .local v6, "$i$f$decode$lambda$10$stub_for_inlining":I
    invoke-static {v4}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .end local v4    # "p0":Ljava/io/InputStream;
    .end local v5    # "$i$a$-use-BreathOfFireIVMapCatalog$decode$1$1":I
    .end local v6    # "$i$f$decode$lambda$10$stub_for_inlining":I
    :try_start_2
    invoke-static {v3, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 93
    if-eqz v7, :cond_2

    .line 87
    nop

    .line 93
    move-object v3, v7

    .line 105
    .local v3, "it":Landroid/graphics/Bitmap;
    const/4 v4, 0x0

    .line 93
    .local v4, "$i$a$-takeIf-BreathOfFireIVMapCatalog$decode$1$2":I
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;->getWidth()I

    move-result v6

    if-ne v5, v6, :cond_0

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;->getHeight()I

    move-result v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-ne v5, v6, :cond_0

    const/4 v5, 0x1

    goto :goto_0

    :cond_0
    const/4 v5, 0x0

    .end local v3    # "it":Landroid/graphics/Bitmap;
    .end local v4    # "$i$a$-takeIf-BreathOfFireIVMapCatalog$decode$1$2":I
    :goto_0
    if-eqz v5, :cond_1

    goto :goto_1

    :cond_1
    move-object v7, v0

    goto :goto_1

    .line 92
    :catchall_0
    move-exception v4

    .end local v1    # "$this$decode_u24lambda_u2410":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;
    .end local v2    # "$i$a$-runCatching-BreathOfFireIVMapCatalog$decode$1":I
    .end local p1    # "asset":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;
    :try_start_3
    throw v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .restart local v1    # "$this$decode_u24lambda_u2410":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;
    .restart local v2    # "$i$a$-runCatching-BreathOfFireIVMapCatalog$decode$1":I
    .restart local p1    # "asset":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;
    :catchall_1
    move-exception v5

    :try_start_4
    invoke-static {v3, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local p1    # "asset":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;
    throw v5

    .restart local p1    # "asset":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;
    :cond_2
    move-object v7, v0

    .line 93
    :goto_1
    nop

    .line 86
    .end local v1    # "$this$decode_u24lambda_u2410":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;
    .end local v2    # "$i$a$-runCatching-BreathOfFireIVMapCatalog$decode$1":I
    invoke-static {v7}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception v1

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 94
    :goto_2
    invoke-static {v1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_3

    :cond_3
    move-object v0, v1

    :goto_3
    check-cast v0, Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public final resolve(Ljava/lang/String;I)Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;
    .locals 2
    .param p1, "areaKey"    # Ljava/lang/String;
    .param p2, "descriptor"    # I

    const-string v0, "areaKey"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 84
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;->maps:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p1, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;

    return-object v0
.end method
