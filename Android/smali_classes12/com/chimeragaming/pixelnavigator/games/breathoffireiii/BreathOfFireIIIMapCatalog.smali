.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapCatalog;
.super Ljava/lang/Object;
.source "BreathOfFireIIIMapCatalog.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapCatalog$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nBreathOfFireIIIMapCatalog.kt\nKotlin\n*S Kotlin\n*F\n+ 1 BreathOfFireIIIMapCatalog.kt\ncom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapCatalog\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,75:1\n1#2:76\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010$\n\u0002\u0010\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0018\u0000 \u000f2\u00020\u0001:\u0001\u000fB\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0010\u0010\n\u001a\u0004\u0018\u00010\t2\u0006\u0010\u000b\u001a\u00020\u0008J\u0010\u0010\u000c\u001a\u0004\u0018\u00010\r2\u0006\u0010\u000e\u001a\u00020\tR\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\t0\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0010"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapCatalog;",
        "",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "maps",
        "",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;",
        "find",
        "areaId",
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
.field public static final AREA_COUNT:I = 0xc8
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final CATALOG_PATH:Ljava/lang/String; = "games/breath_of_fire_iii/maps/catalog.json"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final Companion:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapCatalog$Companion;

.field public static final DIMENSION_EPSILON:F = 0.01f
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MAP_ROOT:Ljava/lang/String; = "games/breath_of_fire_iii/maps"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# instance fields
.field private final context:Landroid/content/Context;

.field private final maps:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapCatalog$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapCatalog$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapCatalog;->Companion:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapCatalog$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 34
    .param p1, "context"    # Landroid/content/Context;

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v0, "id"

    const-string v3, "context"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 23
    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapCatalog;->context:Landroid/content/Context;

    .line 59
    nop

    .line 24
    :try_start_0
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v3, v1

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapCatalog;

    .local v3, "$this$maps_u24lambda_u245":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapCatalog;
    const/4 v4, 0x0

    .line 25
    .local v4, "$i$a$-runCatching-BreathOfFireIIIMapCatalog$maps$1":I
    iget-object v5, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapCatalog;->context:Landroid/content/Context;

    const-string v6, "games/breath_of_fire_iii/maps/catalog.json"

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3MapPack;->open(Landroid/content/Context;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v5

    const-string v6, "open(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v6, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v7, Ljava/io/InputStreamReader;

    invoke-direct {v7, v5, v6}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    check-cast v7, Ljava/io/Reader;

    instance-of v5, v7, Ljava/io/BufferedReader;

    if-eqz v5, :cond_0

    check-cast v7, Ljava/io/BufferedReader;

    goto :goto_0

    :cond_0
    new-instance v5, Ljava/io/BufferedReader;

    const/16 v6, 0x2000

    invoke-direct {v5, v7, v6}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object v7, v5

    :goto_0
    check-cast v7, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    move-object v5, v7

    check-cast v5, Ljava/io/BufferedReader;

    .local v5, "reader":Ljava/io/BufferedReader;
    const/4 v6, 0x0

    .line 26
    .local v6, "$i$a$-use-BreathOfFireIIIMapCatalog$maps$1$root$1":I
    new-instance v8, Lorg/json/JSONObject;

    move-object v9, v5

    check-cast v9, Ljava/io/Reader;

    invoke-static {v9}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v9}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 25
    .end local v5    # "reader":Ljava/io/BufferedReader;
    .end local v6    # "$i$a$-use-BreathOfFireIIIMapCatalog$maps$1$root$1":I
    const/4 v5, 0x0

    :try_start_2
    invoke-static {v7, v5}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    move-object v6, v8

    .line 28
    .local v6, "root":Lorg/json/JSONObject;
    const-string v7, "maps"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    .line 29
    .local v7, "entries":Lorg/json/JSONArray;
    invoke-static {}, Lkotlin/collections/MapsKt;->createMapBuilder()Ljava/util/Map;

    move-result-object v8

    move-object v9, v8

    .local v9, "$this$maps_u24lambda_u245_u24lambda_u243":Ljava/util/Map;
    const/4 v10, 0x0

    .line 30
    .local v10, "$i$a$-buildMap-BreathOfFireIIIMapCatalog$maps$1$1":I
    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v11
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    const/4 v13, 0x0

    :goto_1
    const-string v15, "Failed requirement."

    if-ge v13, v11, :cond_c

    move/from16 v16, v13

    .local v16, "index":I
    const/16 v17, 0x0

    .line 31
    .local v17, "$i$a$-repeat-BreathOfFireIIIMapCatalog$maps$1$1$1":I
    move/from16 v14, v16

    .end local v16    # "index":I
    .local v14, "index":I
    :try_start_3
    invoke-virtual {v7, v14}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v16

    move-object/from16 v18, v16

    .line 32
    .local v18, "entry":Lorg/json/JSONObject;
    const-string v5, "file"

    move-object/from16 v12, v18

    .end local v18    # "entry":Lorg/json/JSONObject;
    .local v12, "entry":Lorg/json/JSONObject;
    invoke-virtual {v12, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 33
    .local v5, "file":Ljava/lang/String;
    nop

    .line 34
    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object/from16 v18, v5

    check-cast v18, Ljava/lang/CharSequence;

    invoke-static/range {v18 .. v18}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v18

    const/16 v19, 0x1

    if-nez v18, :cond_1

    move-object v2, v5

    check-cast v2, Ljava/lang/CharSequence;

    const-string v18, ".."

    move-object/from16 v20, v3

    .end local v3    # "$this$maps_u24lambda_u245":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapCatalog;
    .local v20, "$this$maps_u24lambda_u245":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapCatalog;
    move-object/from16 v3, v18

    check-cast v3, Ljava/lang/CharSequence;

    move/from16 v18, v4

    .end local v4    # "$i$a$-runCatching-BreathOfFireIIIMapCatalog$maps$1":I
    .local v18, "$i$a$-runCatching-BreathOfFireIIIMapCatalog$maps$1":I
    const/4 v4, 0x2

    move-object/from16 v21, v6

    move-object/from16 v16, v7

    const/4 v6, 0x0

    const/4 v7, 0x0

    .end local v6    # "root":Lorg/json/JSONObject;
    .end local v7    # "entries":Lorg/json/JSONArray;
    .local v16, "entries":Lorg/json/JSONArray;
    .local v21, "root":Lorg/json/JSONObject;
    invoke-static {v2, v3, v7, v4, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 35
    move-object v2, v5

    check-cast v2, Ljava/lang/CharSequence;

    const/16 v3, 0x2f

    invoke-static {v2, v3, v7, v4, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;CZILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    move-object v2, v5

    check-cast v2, Ljava/lang/CharSequence;

    const/16 v3, 0x5c

    invoke-static {v2, v3, v7, v4, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;CZILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    move/from16 v7, v19

    goto :goto_2

    .line 34
    .end local v16    # "entries":Lorg/json/JSONArray;
    .end local v18    # "$i$a$-runCatching-BreathOfFireIIIMapCatalog$maps$1":I
    .end local v20    # "$this$maps_u24lambda_u245":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapCatalog;
    .end local v21    # "root":Lorg/json/JSONObject;
    .restart local v3    # "$this$maps_u24lambda_u245":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapCatalog;
    .restart local v4    # "$i$a$-runCatching-BreathOfFireIIIMapCatalog$maps$1":I
    .restart local v6    # "root":Lorg/json/JSONObject;
    .restart local v7    # "entries":Lorg/json/JSONArray;
    :cond_1
    move-object/from16 v20, v3

    move/from16 v18, v4

    move-object/from16 v21, v6

    move-object/from16 v16, v7

    const/4 v6, 0x0

    .line 35
    .end local v3    # "$this$maps_u24lambda_u245":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapCatalog;
    .end local v4    # "$i$a$-runCatching-BreathOfFireIIIMapCatalog$maps$1":I
    .end local v6    # "root":Lorg/json/JSONObject;
    .end local v7    # "entries":Lorg/json/JSONArray;
    .restart local v16    # "entries":Lorg/json/JSONArray;
    .restart local v18    # "$i$a$-runCatching-BreathOfFireIIIMapCatalog$maps$1":I
    .restart local v20    # "$this$maps_u24lambda_u245":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapCatalog;
    .restart local v21    # "root":Lorg/json/JSONObject;
    :cond_2
    const/4 v7, 0x0

    :goto_2
    if-eqz v7, :cond_b

    .line 37
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;

    .line 38
    invoke-virtual {v12, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v23

    .line 39
    const-string v3, "name"

    invoke-virtual {v12, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    const/4 v7, 0x3

    const/16 v6, 0x30

    invoke-static {v4, v7, v6}, Lkotlin/text/StringsKt;->padStart(Ljava/lang/String;IC)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "AREA"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v12, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "optString(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 40
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "games/breath_of_fire_iii/maps/"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v25

    .line 41
    const-string v4, "width"

    invoke-virtual {v12, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v26

    .line 42
    const-string v4, "height"

    invoke-virtual {v12, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v27

    .line 43
    const-string v4, "gridWidth"

    invoke-virtual {v12, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v28

    .line 44
    const-string v4, "gridHeight"

    invoke-virtual {v12, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v29

    .line 45
    const-string v4, "originX"

    const-wide/16 v6, 0x0

    move-object/from16 v33, v5

    .end local v5    # "file":Ljava/lang/String;
    .local v33, "file":Ljava/lang/String;
    invoke-virtual {v12, v4, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v4

    double-to-float v4, v4

    .line 46
    const-string v5, "originY"

    invoke-virtual {v12, v5, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v5

    double-to-float v5, v5

    .line 47
    const-string v6, "pixelsPerCell"

    invoke-virtual {v12, v6}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v6

    double-to-float v6, v6

    .line 37
    move-object/from16 v22, v2

    move-object/from16 v24, v3

    move/from16 v30, v4

    move/from16 v31, v5

    move/from16 v32, v6

    invoke-direct/range {v22 .. v32}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;-><init>(ILjava/lang/String;Ljava/lang/String;IIIIFFF)V

    .line 50
    .local v2, "asset":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;->getAreaId()I

    move-result v3

    if-ltz v3, :cond_3

    const/16 v4, 0xc8

    if-ge v3, v4, :cond_3

    move/from16 v7, v19

    goto :goto_3

    :cond_3
    const/4 v7, 0x0

    :goto_3
    if-eqz v7, :cond_7

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;->getWidth()I

    move-result v3

    if-lez v3, :cond_7

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;->getHeight()I

    move-result v3

    if-lez v3, :cond_7

    .line 51
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;->getGridWidth()I

    move-result v3

    if-lez v3, :cond_7

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;->getGridHeight()I

    move-result v3

    if-lez v3, :cond_7

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;->getOriginX()F

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v4

    if-nez v4, :cond_4

    invoke-static {v3}, Ljava/lang/Float;->isNaN(F)Z

    move-result v3

    if-nez v3, :cond_4

    move/from16 v7, v19

    goto :goto_4

    :cond_4
    const/4 v7, 0x0

    :goto_4
    if-eqz v7, :cond_7

    .line 52
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;->getOriginY()F

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v4

    if-nez v4, :cond_5

    invoke-static {v3}, Ljava/lang/Float;->isNaN(F)Z

    move-result v3

    if-nez v3, :cond_5

    move/from16 v7, v19

    goto :goto_5

    :cond_5
    const/4 v7, 0x0

    :goto_5
    if-eqz v7, :cond_7

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;->getPixelsPerCell()F

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v4

    if-nez v4, :cond_6

    invoke-static {v3}, Ljava/lang/Float;->isNaN(F)Z

    move-result v3

    if-nez v3, :cond_6

    move/from16 v7, v19

    goto :goto_6

    :cond_6
    const/4 v7, 0x0

    :goto_6
    if-eqz v7, :cond_7

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;->getPixelsPerCell()F

    move-result v3

    const/4 v4, 0x0

    cmpl-float v3, v3, v4

    if-lez v3, :cond_7

    .line 53
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;->getWidth()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;->getGridWidth()I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;->getPixelsPerCell()F

    move-result v5

    mul-float/2addr v4, v5

    sub-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const v4, 0x3c23d70a    # 0.01f

    cmpg-float v3, v3, v4

    if-gez v3, :cond_7

    .line 54
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;->getHeight()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;->getGridHeight()I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;->getPixelsPerCell()F

    move-result v6

    mul-float/2addr v5, v6

    sub-float/2addr v3, v5

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpg-float v3, v3, v4

    if-gez v3, :cond_7

    move/from16 v7, v19

    goto :goto_7

    :cond_7
    const/4 v7, 0x0

    .line 49
    :goto_7
    if-eqz v7, :cond_a

    .line 56
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;->getAreaId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v9, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_8

    goto :goto_8

    :cond_8
    const/16 v19, 0x0

    :goto_8
    if-eqz v19, :cond_9

    .line 57
    nop

    .line 30
    .end local v2    # "asset":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;
    .end local v12    # "entry":Lorg/json/JSONObject;
    .end local v14    # "index":I
    .end local v17    # "$i$a$-repeat-BreathOfFireIIIMapCatalog$maps$1$1$1":I
    .end local v33    # "file":Ljava/lang/String;
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v2, p1

    move-object/from16 v7, v16

    move/from16 v4, v18

    move-object/from16 v3, v20

    move-object/from16 v6, v21

    const/4 v5, 0x0

    goto/16 :goto_1

    .line 76
    .restart local v2    # "asset":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;
    .restart local v12    # "entry":Lorg/json/JSONObject;
    .restart local v14    # "index":I
    .restart local v17    # "$i$a$-repeat-BreathOfFireIIIMapCatalog$maps$1$1$1":I
    .restart local v33    # "file":Ljava/lang/String;
    :cond_9
    const/4 v0, 0x0

    .line 56
    .local v0, "$i$a$-require-BreathOfFireIIIMapCatalog$maps$1$1$1$1":I
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;->getAreaId()I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Duplicate AREA"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .end local v0    # "$i$a$-require-BreathOfFireIIIMapCatalog$maps$1$1$1$1":I
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p1    # "context":Landroid/content/Context;
    throw v0

    .line 49
    .restart local p1    # "context":Landroid/content/Context;
    :cond_a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v15}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p1    # "context":Landroid/content/Context;
    throw v0

    .line 35
    .end local v2    # "asset":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;
    .end local v33    # "file":Ljava/lang/String;
    .restart local v5    # "file":Ljava/lang/String;
    .restart local p1    # "context":Landroid/content/Context;
    :cond_b
    move-object/from16 v33, v5

    .end local v5    # "file":Ljava/lang/String;
    .restart local v33    # "file":Ljava/lang/String;
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v15}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p1    # "context":Landroid/content/Context;
    throw v0

    .line 58
    .end local v12    # "entry":Lorg/json/JSONObject;
    .end local v14    # "index":I
    .end local v16    # "entries":Lorg/json/JSONArray;
    .end local v17    # "$i$a$-repeat-BreathOfFireIIIMapCatalog$maps$1$1$1":I
    .end local v18    # "$i$a$-runCatching-BreathOfFireIIIMapCatalog$maps$1":I
    .end local v20    # "$this$maps_u24lambda_u245":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapCatalog;
    .end local v21    # "root":Lorg/json/JSONObject;
    .end local v33    # "file":Ljava/lang/String;
    .restart local v3    # "$this$maps_u24lambda_u245":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapCatalog;
    .restart local v4    # "$i$a$-runCatching-BreathOfFireIIIMapCatalog$maps$1":I
    .restart local v6    # "root":Lorg/json/JSONObject;
    .restart local v7    # "entries":Lorg/json/JSONArray;
    .restart local p1    # "context":Landroid/content/Context;
    :cond_c
    move-object/from16 v20, v3

    move/from16 v18, v4

    move-object/from16 v21, v6

    move-object/from16 v16, v7

    .line 29
    .end local v3    # "$this$maps_u24lambda_u245":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapCatalog;
    .end local v4    # "$i$a$-runCatching-BreathOfFireIIIMapCatalog$maps$1":I
    .end local v6    # "root":Lorg/json/JSONObject;
    .end local v7    # "entries":Lorg/json/JSONArray;
    .end local v9    # "$this$maps_u24lambda_u245_u24lambda_u243":Ljava/util/Map;
    .end local v10    # "$i$a$-buildMap-BreathOfFireIIIMapCatalog$maps$1$1":I
    .restart local v16    # "entries":Lorg/json/JSONArray;
    .restart local v18    # "$i$a$-runCatching-BreathOfFireIIIMapCatalog$maps$1":I
    .restart local v20    # "$this$maps_u24lambda_u245":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapCatalog;
    .restart local v21    # "root":Lorg/json/JSONObject;
    invoke-static {v8}, Lkotlin/collections/MapsKt;->build(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    .line 58
    move-object v2, v0

    .line 76
    .local v2, "parsed":Ljava/util/Map;
    const/4 v3, 0x0

    .line 58
    .local v3, "$i$a$-also-BreathOfFireIIIMapCatalog$maps$1$2":I
    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v4

    const/16 v5, 0xc8

    const/4 v6, 0x0

    invoke-static {v6, v5}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v5

    check-cast v5, Ljava/lang/Iterable;

    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->toSet(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v5

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_d

    .line 24
    .end local v2    # "parsed":Ljava/util/Map;
    .end local v3    # "$i$a$-also-BreathOfFireIIIMapCatalog$maps$1$2":I
    .end local v16    # "entries":Lorg/json/JSONArray;
    .end local v18    # "$i$a$-runCatching-BreathOfFireIIIMapCatalog$maps$1":I
    .end local v20    # "$this$maps_u24lambda_u245":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapCatalog;
    .end local v21    # "root":Lorg/json/JSONObject;
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_9

    .line 58
    .restart local v2    # "parsed":Ljava/util/Map;
    .restart local v3    # "$i$a$-also-BreathOfFireIIIMapCatalog$maps$1$2":I
    .restart local v16    # "entries":Lorg/json/JSONArray;
    .restart local v18    # "$i$a$-runCatching-BreathOfFireIIIMapCatalog$maps$1":I
    .restart local v20    # "$this$maps_u24lambda_u245":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapCatalog;
    .restart local v21    # "root":Lorg/json/JSONObject;
    :cond_d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v15}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p1    # "context":Landroid/content/Context;
    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 25
    .end local v2    # "parsed":Ljava/util/Map;
    .end local v16    # "entries":Lorg/json/JSONArray;
    .end local v18    # "$i$a$-runCatching-BreathOfFireIIIMapCatalog$maps$1":I
    .end local v20    # "$this$maps_u24lambda_u245":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapCatalog;
    .end local v21    # "root":Lorg/json/JSONObject;
    .local v3, "$this$maps_u24lambda_u245":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapCatalog;
    .restart local v4    # "$i$a$-runCatching-BreathOfFireIIIMapCatalog$maps$1":I
    .restart local p1    # "context":Landroid/content/Context;
    :catchall_0
    move-exception v0

    move-object/from16 v20, v3

    move/from16 v18, v4

    move-object v2, v0

    .end local v3    # "$this$maps_u24lambda_u245":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapCatalog;
    .end local v4    # "$i$a$-runCatching-BreathOfFireIIIMapCatalog$maps$1":I
    .end local p1    # "context":Landroid/content/Context;
    :try_start_4
    throw v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .restart local v18    # "$i$a$-runCatching-BreathOfFireIIIMapCatalog$maps$1":I
    .restart local v20    # "$this$maps_u24lambda_u245":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapCatalog;
    .restart local p1    # "context":Landroid/content/Context;
    :catchall_1
    move-exception v0

    move-object v3, v0

    :try_start_5
    invoke-static {v7, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local p1    # "context":Landroid/content/Context;
    throw v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 24
    .end local v18    # "$i$a$-runCatching-BreathOfFireIIIMapCatalog$maps$1":I
    .end local v20    # "$this$maps_u24lambda_u245":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapCatalog;
    .restart local p1    # "context":Landroid/content/Context;
    :catchall_2
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 59
    :goto_9
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v2

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e

    move-object v0, v2

    :cond_e
    check-cast v0, Ljava/util/Map;

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapCatalog;->maps:Ljava/util/Map;

    .line 23
    return-void
.end method


# virtual methods
.method public final decode(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;)Landroid/graphics/Bitmap;
    .locals 8
    .param p1, "asset"    # Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;

    const-string v0, "asset"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 63
    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapCatalog;

    .local v1, "$this$decode_u24lambda_u247":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapCatalog;
    const/4 v2, 0x0

    .line 65
    .local v2, "$i$a$-runCatching-BreathOfFireIIIMapCatalog$decode$1":I
    nop

    .line 64
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapCatalog;->context:Landroid/content/Context;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3MapPack;->open(Landroid/content/Context;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3

    check-cast v3, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    move-object v4, v3

    check-cast v4, Ljava/io/InputStream;

    .line 76
    .local v4, "p0":Ljava/io/InputStream;
    const/4 v5, 0x0

    .local v5, "$i$a$-use-BreathOfFireIIIMapCatalog$decode$1$1":I
    const/4 v6, 0x0

    .line 64
    .local v6, "$i$f$decode$lambda$7$stub_for_inlining":I
    invoke-static {v4}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .end local v4    # "p0":Ljava/io/InputStream;
    .end local v5    # "$i$a$-use-BreathOfFireIIIMapCatalog$decode$1$1":I
    .end local v6    # "$i$f$decode$lambda$7$stub_for_inlining":I
    :try_start_2
    invoke-static {v3, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 65
    if-eqz v7, :cond_1

    .line 64
    nop

    .line 65
    move-object v3, v7

    .line 76
    .local v3, "it":Landroid/graphics/Bitmap;
    const/4 v4, 0x0

    .line 65
    .local v4, "$i$a$-takeIf-BreathOfFireIIIMapCatalog$decode$1$2":I
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;->getWidth()I

    move-result v6

    if-ne v5, v6, :cond_0

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;->getHeight()I

    move-result v6

    if-ne v5, v6, :cond_0

    const/4 v5, 0x1

    goto :goto_0

    :cond_0
    const/4 v5, 0x0

    .end local v3    # "it":Landroid/graphics/Bitmap;
    .end local v4    # "$i$a$-takeIf-BreathOfFireIIIMapCatalog$decode$1$2":I
    :goto_0
    if-eqz v5, :cond_1

    goto :goto_1

    :cond_1
    move-object v7, v0

    .line 63
    .end local v1    # "$this$decode_u24lambda_u247":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapCatalog;
    .end local v2    # "$i$a$-runCatching-BreathOfFireIIIMapCatalog$decode$1":I
    :goto_1
    invoke-static {v7}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    .line 64
    .restart local v1    # "$this$decode_u24lambda_u247":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapCatalog;
    .restart local v2    # "$i$a$-runCatching-BreathOfFireIIIMapCatalog$decode$1":I
    :catchall_0
    move-exception v4

    .end local v1    # "$this$decode_u24lambda_u247":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapCatalog;
    .end local v2    # "$i$a$-runCatching-BreathOfFireIIIMapCatalog$decode$1":I
    .end local p1    # "asset":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;
    :try_start_3
    throw v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .restart local v1    # "$this$decode_u24lambda_u247":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapCatalog;
    .restart local v2    # "$i$a$-runCatching-BreathOfFireIIIMapCatalog$decode$1":I
    .restart local p1    # "asset":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;
    :catchall_1
    move-exception v5

    :try_start_4
    invoke-static {v3, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local p1    # "asset":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;
    throw v5
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 63
    .end local v1    # "$this$decode_u24lambda_u247":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapCatalog;
    .end local v2    # "$i$a$-runCatching-BreathOfFireIIIMapCatalog$decode$1":I
    .restart local p1    # "asset":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;
    :catchall_2
    move-exception v1

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 66
    :goto_2
    invoke-static {v1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_3

    :cond_2
    move-object v0, v1

    :goto_3
    check-cast v0, Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public final find(I)Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;
    .locals 2
    .param p1, "areaId"    # I

    .line 61
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapCatalog;->maps:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;

    return-object v0
.end method
