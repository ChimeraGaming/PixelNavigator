.class public final Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;
.super Ljava/lang/Object;
.source "GoldenSunBattlePanel.java"


# instance fields
.field private background:Landroid/graphics/Bitmap;

.field private backgroundSignature:I

.field private downX:F

.field private downY:F

.field private enemies:Lorg/json/JSONObject;

.field private final frames:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "[B>;"
        }
    .end annotation
.end field

.field private identity:J

.field private items:Lorg/json/JSONObject;

.field private lastPalette:[B

.field private left:F

.field private final paint:Landroid/graphics/Paint;

.field private final partyArt:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private final pictures:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private scale:F

.field private selected:I

.field private sprites:Lorg/json/JSONObject;

.field private swaps:[B

.field private final targets:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation
.end field

.field private top:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 37
    const-string v0, "catalog.json"

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    new-instance v1, Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->paint:Landroid/graphics/Paint;

    .line 26
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->frames:Ljava/util/Map;

    .line 27
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->pictures:Ljava/util/Map;

    .line 28
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->partyArt:Ljava/util/Map;

    .line 29
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->targets:Ljava/util/List;

    .line 36
    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->scale:F

    .line 38
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-static {v3, v2}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 39
    const-string v1, "garet"

    const-string v4, "jenna"

    const-string v5, "isaac"

    filled-new-array {v5, v1, v4}, [Ljava/lang/String;

    move-result-object v1

    move v4, v3

    :goto_0
    const/4 v5, 0x3

    if-ge v4, v5, :cond_3

    aget-object v5, v1, v4

    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "games/golden_sun/party_"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ".png"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v6
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 40
    :try_start_1
    invoke-static {v6}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v7

    if-eqz v7, :cond_0

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->partyArt:Ljava/util/Map;

    invoke-interface {v8, v5, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 41
    :cond_0
    if-eqz v6, :cond_2

    :try_start_2
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_2

    .line 39
    :catchall_0
    move-exception v5

    if-eqz v6, :cond_1

    :try_start_3
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v6

    :try_start_4
    invoke-virtual {v5, v6}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_1
    throw v5
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 41
    :catch_0
    move-exception v5

    .line 39
    :cond_2
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 42
    :cond_3
    new-instance v1, Ljava/util/zip/ZipInputStream;

    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    const-string v4, "games/golden_sun/battle.zip"

    invoke-virtual {p1, v4}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V

    .line 43
    :goto_3
    :try_start_5
    invoke-virtual {v1}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object p1

    if-eqz p1, :cond_8

    .line 44
    invoke-virtual {p1}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object p1

    .line 45
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    const-string v5, "colorswaps.bin"

    if-nez v4, :cond_4

    :try_start_6
    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4

    const-string v4, "/0.bin"

    invoke-virtual {p1, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_4

    goto :goto_3

    .line 46
    :cond_4
    new-instance v4, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v4}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v6, 0x2000

    new-array v6, v6, [B

    :goto_4
    invoke-virtual {v1, v6}, Ljava/util/zip/ZipInputStream;->read([B)I

    move-result v7

    const/4 v8, -0x1

    if-eq v7, v8, :cond_5

    invoke-virtual {v4, v6, v3, v7}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_4

    .line 47
    :cond_5
    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    .line 48
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6

    new-instance p1, Lorg/json/JSONObject;

    new-instance v5, Ljava/lang/String;

    const-string v6, "UTF-8"

    invoke-direct {v5, v4, v6}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {p1, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v4, "enemies"

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    iput-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->enemies:Lorg/json/JSONObject;

    const-string v4, "sprites"

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    iput-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->sprites:Lorg/json/JSONObject;

    const-string v4, "items"

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->items:Lorg/json/JSONObject;

    goto :goto_5

    .line 49
    :cond_6
    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_7

    iput-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->swaps:[B

    goto :goto_5

    .line 50
    :cond_7
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->frames:Ljava/util/Map;

    const-string v6, "/"

    invoke-virtual {p1, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    aget-object p1, p1, v2

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v5, p1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 51
    :goto_5
    goto/16 :goto_3

    .line 52
    :cond_8
    invoke-virtual {v1}, Ljava/util/zip/ZipInputStream;->close()V

    .line 53
    return-void

    .line 42
    :catchall_2
    move-exception p1

    :try_start_7
    invoke-virtual {v1}, Ljava/util/zip/ZipInputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_6

    :catchall_3
    move-exception v0

    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_6
    throw p1
.end method

.method private arena(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;)Landroid/graphics/Bitmap;
    .locals 3

    .line 102
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;->arena:[B

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;->backgroundPalette:[B

    if-nez v0, :cond_0

    goto :goto_0

    .line 103
    :cond_0
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;->arena:[B

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([B)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;->backgroundPalette:[B

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([B)I

    move-result v2

    add-int/2addr v0, v2

    .line 104
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->background:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_1

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->backgroundSignature:I

    if-ne v2, v0, :cond_1

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->background:Landroid/graphics/Bitmap;

    return-object p1

    .line 105
    :cond_1
    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;->arena:[B

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;->backgroundPalette:[B

    invoke-static {v2, p1}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunArena;->pixels([B[B)[I

    move-result-object p1

    .line 106
    if-nez p1, :cond_2

    return-object v1

    .line 107
    :cond_2
    const/16 v1, 0xf0

    const/16 v2, 0x70

    invoke-static {p1, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->upscale([III)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->background:Landroid/graphics/Bitmap;

    .line 108
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->backgroundSignature:I

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->background:Landroid/graphics/Bitmap;

    return-object p1

    .line 102
    :cond_3
    :goto_0
    return-object v1
.end method

.method private art(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;)V
    .locals 5

    .line 84
    if-nez p2, :cond_0

    return-void

    :cond_0
    invoke-virtual {p3}, Landroid/graphics/RectF;->width()F

    move-result v0

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-virtual {p3}, Landroid/graphics/RectF;->height()F

    move-result v1

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 85
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v0

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v0

    .line 86
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->paint:Landroid/graphics/Paint;

    const/4 v3, -0x1

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->paint:Landroid/graphics/Paint;

    const/16 v3, 0xff

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    new-instance v0, Landroid/graphics/RectF;

    invoke-virtual {p3}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v1, v4

    sub-float/2addr v3, v1

    iget v4, p3, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v4, v2

    invoke-virtual {p3}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    add-float/2addr v2, v1

    iget p3, p3, Landroid/graphics/RectF;->bottom:F

    invoke-direct {v0, v3, v4, v2, p3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {p1, p2, v1, v0, p3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->paint:Landroid/graphics/Paint;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 87
    return-void
.end method

.method private frame(Landroid/graphics/Canvas;Landroid/graphics/RectF;Z)V
    .locals 3

    .line 80
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->paint:Landroid/graphics/Paint;

    const v1, -0x25e7e2e1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {p1, p2, v1, v1, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 81
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->paint:Landroid/graphics/Paint;

    if-eqz p3, :cond_0

    const/high16 v2, 0x40400000    # 3.0f

    goto :goto_0

    :cond_0
    const/high16 v2, 0x40000000    # 2.0f

    :goto_0
    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->paint:Landroid/graphics/Paint;

    if-eqz p3, :cond_1

    const/16 p3, -0x2a8e

    goto :goto_1

    :cond_1
    const p3, -0x4b3d39

    :goto_1
    invoke-virtual {v0, p3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v1, v1, p3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->paint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 82
    return-void
.end method

.method private static join(Ljava/util/List;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 151
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_0

    const-string v2, ", "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private picture(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Unit;[B)Landroid/graphics/Bitmap;
    .locals 11

    .line 57
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->lastPalette:[B

    invoke-static {v0, p2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->pictures:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    invoke-virtual {p2}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->lastPalette:[B

    .line 58
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->pictures:Ljava/util/Map;

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Unit;->id:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    return-object v0

    .line 60
    :cond_1
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->enemies:Lorg/json/JSONObject;

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Unit;->id:I

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "sprite"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    const-string v3, "swap"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 61
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->sprites:Lorg/json/JSONObject;

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "width"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    const-string v5, "height"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->frames:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v5, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    .line 62
    if-eqz v2, :cond_8

    array-length v5, v2

    mul-int v6, v4, v3

    if-eq v5, v6, :cond_2

    goto :goto_2

    .line 63
    :cond_2
    new-array v5, v6, [I

    .line 64
    const/4 v7, 0x0

    :goto_0
    if-ge v7, v6, :cond_7

    .line 65
    aget-byte v8, v2, v7

    and-int/lit16 v8, v8, 0xff

    if-nez v8, :cond_3

    goto :goto_1

    .line 68
    :cond_3
    if-lez v1, :cond_5

    const/16 v9, 0xdf

    if-gt v8, v9, :cond_5

    const/4 v9, 0x1

    if-lt v1, v9, :cond_4

    const/4 v10, 0x5

    if-gt v1, v10, :cond_4

    move v9, v1

    :cond_4
    mul-int/lit16 v9, v9, 0x100

    add-int/2addr v9, v8

    iget-object v10, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->swaps:[B

    array-length v10, v10

    if-ge v9, v10, :cond_5

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->swaps:[B

    aget-byte v8, v8, v9

    and-int/lit16 v8, v8, 0xff

    .line 69
    :cond_5
    if-eqz v8, :cond_6

    mul-int/lit8 v8, v8, 0x2

    invoke-static {p2, v8}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->half([BI)I

    move-result v8

    invoke-static {v8}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBlend;->argb(I)I

    move-result v8

    aput v8, v5, v7

    .line 64
    :cond_6
    :goto_1
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 71
    :cond_7
    invoke-static {v5, v4, v3}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->upscale([III)Landroid/graphics/Bitmap;

    move-result-object p2

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->pictures:Ljava/util/Map;

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Unit;->id:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v1, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p2

    .line 62
    :cond_8
    :goto_2
    return-object v0

    .line 72
    :catch_0
    move-exception p1

    return-object v0
.end method

.method private text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIF)V
    .locals 2

    .line 75
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p6}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->paint:Landroid/graphics/Paint;

    invoke-virtual {p6, p5}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->paint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {p6, v0}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 76
    iget-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->paint:Landroid/graphics/Paint;

    invoke-virtual {p6, p2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p6

    cmpl-float v0, p6, p7

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->paint:Landroid/graphics/Paint;

    mul-float/2addr p5, p7

    div-float/2addr p5, p6

    invoke-virtual {v0, p5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 77
    :cond_0
    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, p5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 78
    return-void
.end method

.method private static upscale([III)Landroid/graphics/Bitmap;
    .locals 13

    .line 89
    mul-int/lit8 v0, p1, 0x2

    mul-int v1, v0, p2

    mul-int/lit8 v1, v1, 0x2

    new-array v1, v1, [I

    .line 90
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, p2, :cond_5

    move v4, v2

    :goto_1
    if-ge v4, p1, :cond_4

    .line 91
    mul-int v5, v3, p1

    add-int v6, v5, v4

    aget v6, p0, v6

    add-int/lit8 v7, v3, -0x1

    invoke-static {v2, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    mul-int/2addr v7, p1

    add-int/2addr v7, v4

    aget v7, p0, v7

    add-int/lit8 v8, v4, -0x1

    invoke-static {v2, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    add-int/2addr v8, v5

    aget v8, p0, v8

    .line 92
    add-int/lit8 v9, p1, -0x1

    add-int/lit8 v10, v4, 0x1

    invoke-static {v9, v10}, Ljava/lang/Math;->min(II)I

    move-result v9

    add-int/2addr v5, v9

    aget v5, p0, v5

    add-int/lit8 v9, p2, -0x1

    add-int/lit8 v11, v3, 0x1

    invoke-static {v9, v11}, Ljava/lang/Math;->min(II)I

    move-result v9

    mul-int/2addr v9, p1

    add-int/2addr v9, v4

    aget v9, p0, v9

    .line 93
    mul-int/lit8 v11, v3, 0x2

    mul-int/2addr v11, v0

    mul-int/lit8 v4, v4, 0x2

    add-int/2addr v11, v4

    .line 94
    if-eq v7, v9, :cond_0

    if-eq v8, v5, :cond_0

    if-ne v8, v7, :cond_0

    move v4, v8

    goto :goto_2

    :cond_0
    move v4, v6

    :goto_2
    aput v4, v1, v11

    .line 95
    add-int/lit8 v4, v11, 0x1

    if-eq v7, v9, :cond_1

    if-eq v8, v5, :cond_1

    if-ne v7, v5, :cond_1

    move v12, v5

    goto :goto_3

    :cond_1
    move v12, v6

    :goto_3
    aput v12, v1, v4

    .line 96
    add-int/2addr v11, v0

    if-eq v7, v9, :cond_2

    if-eq v8, v5, :cond_2

    if-ne v8, v9, :cond_2

    move v4, v8

    goto :goto_4

    :cond_2
    move v4, v6

    :goto_4
    aput v4, v1, v11

    .line 97
    add-int/lit8 v11, v11, 0x1

    if-eq v7, v9, :cond_3

    if-eq v8, v5, :cond_3

    if-ne v9, v5, :cond_3

    move v6, v5

    :cond_3
    aput v6, v1, v11

    .line 90
    move v4, v10

    goto :goto_1

    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 99
    :cond_5
    mul-int/lit8 p2, p2, 0x2

    sget-object p0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v0, p2, p0}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;IILcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;)V
    .locals 21

    .line 111
    move-object/from16 v8, p0

    move-object/from16 v9, p1

    move-object/from16 v10, p4

    iget-wide v0, v8, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->identity:J

    iget-wide v2, v10, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;->identity:J

    cmp-long v0, v0, v2

    const/4 v11, 0x0

    if-eqz v0, :cond_0

    iget-wide v0, v10, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;->identity:J

    iput-wide v0, v8, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->identity:J

    iput v11, v8, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->selected:I

    .line 112
    :cond_0
    iget v0, v8, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->selected:I

    iget-object v1, v10, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;->enemies:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v6, 0x1

    sub-int/2addr v1, v6

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v11, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v8, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->selected:I

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->targets:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 113
    move/from16 v0, p2

    int-to-float v0, v0

    const/high16 v1, 0x44700000    # 960.0f

    div-float v2, v0, v1

    move/from16 v3, p3

    int-to-float v3, v3

    const/high16 v4, 0x44070000    # 540.0f

    div-float v5, v3, v4

    invoke-static {v2, v5}, Ljava/lang/Math;->min(FF)F

    move-result v2

    iput v2, v8, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->scale:F

    iget v2, v8, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->scale:F

    mul-float/2addr v2, v1

    sub-float/2addr v0, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v0, v2

    iput v0, v8, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->left:F

    iget v0, v8, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->scale:F

    mul-float/2addr v0, v4

    sub-float/2addr v3, v0

    div-float/2addr v3, v2

    iput v3, v8, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->top:F

    .line 114
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    iget v0, v8, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->left:F

    iget v2, v8, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->top:F

    invoke-virtual {v9, v0, v2}, Landroid/graphics/Canvas;->translate(FF)V

    iget v0, v8, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->scale:F

    iget v2, v8, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->scale:F

    invoke-virtual {v9, v0, v2}, Landroid/graphics/Canvas;->scale(FF)V

    .line 115
    invoke-direct {v8, v10}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->arena(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 116
    if-eqz v0, :cond_1

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->paint:Landroid/graphics/Paint;

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->paint:Landroid/graphics/Paint;

    const/16 v3, 0xff

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    new-instance v2, Landroid/graphics/RectF;

    const/high16 v3, 0x42380000    # 46.0f

    const/high16 v4, 0x43f70000    # 494.0f

    const/4 v5, 0x0

    invoke-direct {v2, v5, v3, v1, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v9, v0, v3, v2, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v11}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    goto :goto_0

    .line 117
    :cond_1
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->paint:Landroid/graphics/Paint;

    const v1, -0xefdbcf

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v4, 0x44070000    # 540.0f

    iget-object v5, v8, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/high16 v3, 0x44700000    # 960.0f

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 118
    :goto_0
    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;->enemies:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v12

    invoke-static {v6, v12}, Ljava/lang/Math;->max(II)I

    move-result v0

    const/4 v13, 0x4

    invoke-static {v13, v0}, Ljava/lang/Math;->min(II)I

    move-result v14

    if-le v12, v13, :cond_2

    move v15, v6

    goto :goto_1

    :cond_2
    move v15, v11

    .line 119
    :goto_1
    move v7, v11

    :goto_2
    const/high16 v0, 0x41400000    # 12.0f

    if-ge v7, v12, :cond_7

    .line 120
    iget-object v1, v10, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;->enemies:Ljava/util/List;

    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Unit;

    .line 121
    rem-int v1, v7, v14

    div-int v2, v7, v14

    .line 122
    if-eqz v15, :cond_3

    const/high16 v3, 0x43110000    # 145.0f

    goto :goto_3

    :cond_3
    const v3, 0x44138000    # 590.0f

    int-to-float v4, v14

    div-float/2addr v3, v4

    const/high16 v4, 0x431b0000    # 155.0f

    invoke-static {v4, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 123
    :goto_3
    int-to-float v1, v1

    mul-float/2addr v1, v3

    const/high16 v4, 0x41a00000    # 20.0f

    add-float v5, v1, v4

    if-eqz v15, :cond_4

    mul-int/lit16 v2, v2, 0x87

    add-int/lit16 v2, v2, 0xbe

    int-to-float v1, v2

    goto :goto_4

    :cond_4
    const/high16 v1, 0x43970000    # 302.0f

    :goto_4
    move v4, v1

    .line 124
    if-eqz v15, :cond_5

    const/high16 v0, 0x42d20000    # 105.0f

    goto :goto_5

    :cond_5
    const/high16 v1, 0x430e0000    # 142.0f

    sub-float/2addr v3, v0

    invoke-static {v1, v3}, Ljava/lang/Math;->min(FF)F

    move-result v0

    :goto_5
    move/from16 v16, v0

    .line 125
    new-instance v3, Landroid/graphics/RectF;

    add-float v0, v5, v16

    add-float v1, v4, v16

    invoke-direct {v3, v5, v4, v0, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->targets:Ljava/util/List;

    new-instance v13, Landroid/graphics/RectF;

    const/high16 v17, 0x41000000    # 8.0f

    sub-float v11, v5, v17

    const/high16 v19, 0x42080000    # 34.0f

    move-object/from16 p3, v3

    sub-float v3, v4, v19

    add-float v0, v0, v17

    move/from16 v19, v4

    add-float v4, v1, v17

    invoke-direct {v13, v11, v3, v0, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-interface {v2, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 126
    iget v0, v8, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->selected:I

    if-ne v7, v0, :cond_6

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->paint:Landroid/graphics/Paint;

    const/16 v2, -0x2a8e

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x40400000    # 3.0f

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const v0, 0x3e4ccccd    # 0.2f

    mul-float v0, v0, v16

    add-float v2, v5, v0

    const/high16 v0, 0x41100000    # 9.0f

    sub-float v3, v1, v0

    const v0, 0x3f4ccccd    # 0.8f

    mul-float v0, v0, v16

    add-float v4, v5, v0

    const/high16 v0, 0x3f800000    # 1.0f

    add-float v11, v1, v0

    iget-object v13, v8, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move v1, v2

    move v2, v3

    move/from16 v20, v7

    move-object/from16 v7, p3

    move v3, v4

    move v4, v11

    move v11, v5

    move-object v5, v13

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawOval(FFFFLandroid/graphics/Paint;)V

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    goto :goto_6

    :cond_6
    move v11, v5

    move/from16 v20, v7

    move-object/from16 v7, p3

    .line 127
    :goto_6
    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;->palette:[B

    invoke-direct {v8, v6, v0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->picture(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Unit;[B)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-direct {v8, v9, v0, v7}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->art(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;)V

    .line 128
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Lv "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Unit;->level:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/high16 v0, 0x40a00000    # 5.0f

    add-float v3, v11, v0

    sub-float v4, v19, v17

    const/high16 v0, 0x41200000    # 10.0f

    sub-float v7, v16, v0

    const/high16 v5, 0x41900000    # 18.0f

    const/4 v6, -0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v11, v20

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIF)V

    .line 119
    add-int/lit8 v7, v11, 0x1

    const/4 v11, 0x0

    const/4 v13, 0x4

    goto/16 :goto_2

    .line 130
    :cond_7
    if-nez v12, :cond_8

    const/4 v6, -0x1

    const/high16 v7, 0x440c0000    # 560.0f

    const-string v2, "Waiting for enemies"

    const/high16 v3, 0x41d00000    # 26.0f

    const/high16 v4, 0x42dc0000    # 110.0f

    const/high16 v5, 0x41b00000    # 22.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIF)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    return-void

    .line 131
    :cond_8
    iget-object v1, v10, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;->enemies:Ljava/util/List;

    iget v2, v8, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->selected:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v11, v1

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Unit;

    .line 132
    new-instance v1, Landroid/graphics/RectF;

    const/high16 v2, 0x446d0000    # 948.0f

    const/high16 v3, 0x44040000    # 528.0f

    const/high16 v4, 0x441d0000    # 628.0f

    invoke-direct {v1, v4, v0, v2, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v12, 0x0

    invoke-direct {v8, v9, v1, v12}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->frame(Landroid/graphics/Canvas;Landroid/graphics/RectF;Z)V

    .line 133
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, v11, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Unit;->name:Ljava/lang/String;

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "  |  LVL "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v11, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Unit;->level:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v6, -0x1

    const/high16 v7, 0x438c0000    # 280.0f

    const v3, 0x44228000    # 650.0f

    const/high16 v4, 0x424c0000    # 51.0f

    const/high16 v5, 0x41b80000    # 23.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIF)V

    .line 134
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HP  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v11, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Unit;->hp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v13, " / "

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v11, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Unit;->maxHP:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/high16 v7, 0x430a0000    # 138.0f

    const/high16 v4, 0x42ba0000    # 93.0f

    const/high16 v5, 0x41900000    # 18.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIF)V

    .line 135
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "PP  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v11, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Unit;->pp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v11, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Unit;->maxPP:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/high16 v7, 0x43040000    # 132.0f

    const v3, 0x44478000    # 798.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIF)V

    .line 136
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->paint:Landroid/graphics/Paint;

    const v1, -0x17101b

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v4, 0x42de0000    # 111.0f

    iget-object v5, v8, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->paint:Landroid/graphics/Paint;

    const v1, 0x44228000    # 650.0f

    const/high16 v2, 0x42d80000    # 108.0f

    const v3, 0x44688000    # 930.0f

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 137
    const-string v0, "AGI"

    const-string v1, "LCK"

    const-string v2, "ATK"

    const-string v3, "DEF"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v13

    iget v0, v11, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Unit;->attack:I

    iget v1, v11, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Unit;->defense:I

    iget v2, v11, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Unit;->agility:I

    iget v3, v11, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Unit;->luck:I

    filled-new-array {v0, v1, v2, v3}, [I

    move-result-object v14

    .line 138
    move v15, v12

    :goto_7
    const/4 v0, 0x4

    if-ge v15, v0, :cond_9

    mul-int/lit8 v0, v15, 0x46

    add-int/lit16 v0, v0, 0x28a

    int-to-float v7, v0

    aget-object v2, v13, v15

    const/4 v6, -0x1

    const/high16 v16, 0x42840000    # 66.0f

    const/high16 v4, 0x43110000    # 145.0f

    const/high16 v5, 0x41800000    # 16.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v7

    move/from16 v17, v7

    move/from16 v7, v16

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIF)V

    aget v0, v14, v15

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    const/high16 v7, 0x42840000    # 66.0f

    const/high16 v4, 0x432f0000    # 175.0f

    const/high16 v5, 0x41980000    # 19.0f

    move-object/from16 v0, p0

    move/from16 v3, v17

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIF)V

    add-int/lit8 v15, v15, 0x1

    goto :goto_7

    .line 139
    :cond_9
    const/4 v6, -0x1

    const/high16 v7, 0x438c0000    # 280.0f

    const-string v2, "RESISTANCE"

    const v3, 0x44228000    # 650.0f

    const/high16 v4, 0x43620000    # 226.0f

    const/high16 v5, 0x41880000    # 17.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIF)V

    .line 140
    const-string v0, "Fire"

    const-string v1, "Wind"

    const-string v2, "Earth"

    const-string v3, "Water"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v13

    const/16 v0, -0x5e8f

    const v1, -0x2a5805

    const v2, -0x1d428b

    const v3, -0x804201

    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v14

    .line 141
    move v15, v12

    :goto_8
    const/4 v0, 0x4

    if-ge v15, v0, :cond_a

    rem-int/lit8 v0, v15, 0x2

    mul-int/lit16 v0, v0, 0x8e

    add-int/lit16 v0, v0, 0x28a

    int-to-float v7, v0

    div-int/lit8 v0, v15, 0x2

    mul-int/lit8 v0, v0, 0x48

    add-int/lit16 v0, v0, 0x109

    int-to-float v6, v0

    aget-object v0, v13, v15

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    aget v16, v14, v15

    const/high16 v17, 0x43040000    # 132.0f

    const/high16 v5, 0x41800000    # 16.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v7

    move v4, v6

    move/from16 v18, v6

    move/from16 v6, v16

    move/from16 v16, v7

    move/from16 v7, v17

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIF)V

    iget-object v0, v11, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Unit;->resistance:[I

    aget v0, v0, v15

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    const/high16 v0, 0x41e00000    # 28.0f

    add-float v4, v18, v0

    const/4 v6, -0x1

    const/high16 v7, 0x43040000    # 132.0f

    const/high16 v5, 0x41980000    # 19.0f

    move-object/from16 v0, p0

    move/from16 v3, v16

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIF)V

    add-int/lit8 v15, v15, 0x1

    goto :goto_8

    .line 142
    :cond_a
    const/4 v6, -0x1

    const/high16 v7, 0x438c0000    # 280.0f

    const-string v2, "STATUS"

    const v3, 0x44228000    # 650.0f

    const/high16 v4, 0x43cc0000    # 408.0f

    const/high16 v5, 0x41880000    # 17.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIF)V

    .line 143
    iget-object v0, v11, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Unit;->status:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b

    const-string v0, "Normal"

    goto :goto_9

    :cond_b
    iget-object v0, v11, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Unit;->status:Ljava/util/List;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->join(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    :goto_9
    move-object v2, v0

    const/4 v6, -0x1

    const/high16 v7, 0x438c0000    # 280.0f

    const v3, 0x44228000    # 650.0f

    const v4, 0x43de8000    # 445.0f

    const/high16 v5, 0x41900000    # 18.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIF)V

    .line 144
    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;->party:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x4

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    if-lt v0, v1, :cond_c

    const/high16 v2, 0x43c70000    # 398.0f

    goto :goto_a

    :cond_c
    const/high16 v2, 0x43dc0000    # 440.0f

    :goto_a
    if-lt v0, v1, :cond_d

    const/high16 v1, 0x425c0000    # 55.0f

    goto :goto_b

    :cond_d
    const/high16 v1, 0x42780000    # 62.0f

    .line 145
    :goto_b
    move v11, v12

    :goto_c
    if-ge v11, v0, :cond_f

    .line 146
    iget-object v3, v10, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;->party:Ljava/util/List;

    invoke-interface {v3, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Unit;

    iget-object v4, v8, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->partyArt:Ljava/util/Map;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Unit;->name:Ljava/lang/String;

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/Bitmap;

    .line 147
    if-eqz v3, :cond_e

    int-to-float v4, v11

    mul-float/2addr v4, v1

    add-float/2addr v4, v2

    new-instance v5, Landroid/graphics/RectF;

    const/high16 v6, 0x42700000    # 60.0f

    add-float/2addr v6, v4

    const/high16 v7, 0x43eb0000    # 470.0f

    const/high16 v12, 0x43b00000    # 352.0f

    invoke-direct {v5, v4, v12, v6, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-direct {v8, v9, v3, v5}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->art(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;)V

    .line 145
    :cond_e
    add-int/lit8 v11, v11, 0x1

    goto :goto_c

    .line 149
    :cond_f
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 150
    return-void
.end method

.method public enter()V
    .locals 2

    .line 55
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->identity:J

    const/4 v0, 0x0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->selected:I

    return-void
.end method

.method public itemName(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;)Ljava/lang/String;
    .locals 4

    .line 54
    iget-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;->coins:Z

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;->id:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;->id:I

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    const-string p1, " coin"

    goto :goto_0

    :cond_0
    const-string p1, " coins"

    :goto_0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->items:Lorg/json/JSONObject;

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;->id:I

    and-int/lit16 v1, v1, 0x1ff

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Item #"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;->id:I

    and-int/lit16 p1, p1, 0x1ff

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_1
    return-object p1
.end method

.method public touch(Landroid/view/MotionEvent;)Z
    .locals 6

    .line 153
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->downX:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->downY:F

    return v1

    .line 154
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-ne v0, v1, :cond_2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->downX:F

    sub-float/2addr v0, v2

    float-to-double v2, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->downY:F

    sub-float/2addr v0, v4

    float-to-double v4, v0

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v2

    const/high16 v0, 0x41a00000    # 20.0f

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->scale:F

    mul-float/2addr v4, v0

    float-to-double v4, v4

    cmpg-double v0, v2, v4

    if-gez v0, :cond_2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->left:F

    sub-float/2addr v0, v2

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->scale:F

    div-float/2addr v0, v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->top:F

    sub-float/2addr p1, v2

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->scale:F

    div-float/2addr p1, v2

    const/4 v2, 0x0

    :goto_0
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->targets:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->targets:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/RectF;

    invoke-virtual {v3, v0, p1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v3

    if-eqz v3, :cond_1

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->selected:I

    return v1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 155
    :cond_2
    return v1
.end method
