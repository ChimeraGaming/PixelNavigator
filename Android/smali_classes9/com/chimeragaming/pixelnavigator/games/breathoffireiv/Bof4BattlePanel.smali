.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;
.super Ljava/lang/Object;
.source "Bof4BattlePanel.java"


# instance fields
.field private final context:Landroid/content/Context;

.field private final entries:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field

.field private final sprites:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private final switchTarget:Landroid/graphics/RectF;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 5

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->entries:Ljava/util/Map;

    .line 14
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->sprites:Ljava/util/Map;

    .line 15
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->switchTarget:Landroid/graphics/RectF;

    .line 17
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->context:Landroid/content/Context;

    .line 18
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    const-string v0, "games/breath_of_fire_iv/battle_dex/enemies.json"

    invoke-virtual {p1, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 19
    :try_start_1
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 20
    :goto_0
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, 0x0

    if-lez v2, :cond_0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 21
    :cond_0
    new-instance v1, Lorg/json/JSONObject;

    const-string v2, "UTF-8"

    invoke-virtual {v0, v2}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v0, "enemies"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 22
    nop

    :goto_1
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v3, v1, :cond_1

    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->entries:Ljava/util/Map;

    const-string v4, "name"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 23
    :cond_1
    if-eqz p1, :cond_3

    :try_start_2
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_3

    .line 18
    :catchall_0
    move-exception v0

    if-eqz p1, :cond_2

    :try_start_3
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_2
    throw v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 23
    :catch_0
    move-exception p1

    .line 24
    :cond_3
    :goto_3
    return-void
.end method

.method private static art(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Bitmap;Landroid/graphics/RectF;)V
    .locals 5

    .line 45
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

    .line 46
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v0

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v0

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 47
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

    const/4 p3, 0x0

    invoke-virtual {p0, p2, p3, v0, p1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 48
    return-void
.end method

.method private static bar(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFFII)V
    .locals 7

    .line 41
    const/16 v0, 0x3e

    const/16 v1, 0x4a

    const/16 v2, 0x39

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    add-float v3, p2, p4

    add-float v6, p3, p5

    move-object v0, p0

    move v1, p2

    move v2, p3

    move v4, v6

    move-object v5, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 42
    const/16 v0, 0xcc

    const/16 v1, 0x74

    const/16 v2, 0x4b

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float v0, p6

    const/4 v1, 0x1

    invoke-static {v1, p7}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    mul-float/2addr v0, p4

    add-float v3, p2, v0

    move-object v0, p0

    move v1, p2

    move v2, p3

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 43
    return-void
.end method

.method private static get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 3

    .line 27
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "get"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, p1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v0, v1, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    const/4 p0, 0x0

    return-object p0
.end method

.method private static key(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 25
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "[^a-z0-9]"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static name(Ljava/lang/Object;)Ljava/lang/String;
    .locals 1

    .line 29
    const-string v0, "Name"

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static number(Ljava/lang/Object;Ljava/lang/String;)I
    .locals 0

    .line 30
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    instance-of p1, p0, Ljava/lang/Number;

    if-eqz p1, :cond_0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static reward(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;Ljava/lang/String;FFFF)V
    .locals 11

    .line 53
    move/from16 v7, p7

    const/high16 v0, 0x40000000    # 2.0f

    mul-float/2addr v0, v7

    move-object v8, p1

    move-object v9, p3

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    add-float/2addr v1, v7

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v10

    .line 54
    sub-float v0, p6, v10

    invoke-static {v7, v0}, Ljava/lang/Math;->max(FF)F

    move-result v6

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p4

    move/from16 v4, p5

    move/from16 v5, p7

    invoke-static/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFF)V

    .line 55
    add-float v0, p4, p6

    sub-float/2addr v0, v10

    add-float v3, v0, v7

    sub-float v6, v10, v7

    move-object v0, p0

    move-object v2, p3

    invoke-static/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFF)V

    .line 56
    return-void
.end method

.method private static section(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFF)V
    .locals 1

    .line 50
    invoke-static/range {p0 .. p6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFF)V

    const/16 p5, 0xe0

    const/16 p6, 0xe5

    const/16 v0, 0xcd

    invoke-static {v0, p5, p6}, Landroid/graphics/Color;->rgb(III)I

    move-result p5

    invoke-virtual {p1, p5}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p0, p2, p3, p4, p1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 51
    return-void
.end method

.method private sprite(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 3

    .line 32
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->sprites:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    :try_start_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "games/breath_of_fire_iv/battle_dex/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->sprites:Ljava/util/Map;

    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-interface {v1, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_1

    :try_start_2
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    :catchall_0
    move-exception v1

    if-eqz v0, :cond_0

    :try_start_3
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    throw v1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception v0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->sprites:Ljava/util/Map;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 33
    :cond_1
    :goto_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->sprites:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;

    return-object p1
.end method

.method private static text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFF)V
    .locals 2

    .line 36
    invoke-virtual {p1, p5}, Landroid/graphics/Paint;->setTextSize(F)V

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v0, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 37
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    cmpl-float v1, v0, p6

    if-lez v1, :cond_0

    mul-float/2addr p5, p6

    div-float/2addr p5, v0

    invoke-virtual {p1, p5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 38
    :cond_0
    invoke-virtual {p0, p2, p3, p4, p1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 39
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/Object;I)V
    .locals 30

    .line 58
    move-object/from16 v0, p0

    move-object/from16 v9, p1

    move-object/from16 v1, p3

    new-instance v10, Landroid/graphics/Paint;

    const/4 v11, 0x1

    invoke-direct {v10, v11}, Landroid/graphics/Paint;-><init>(I)V

    sget-object v2, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-static {v2, v11}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v10, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 59
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v2

    int-to-float v8, v2

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v2

    int-to-float v12, v2

    const/high16 v2, 0x449b0000    # 1240.0f

    div-float v2, v8, v2

    const/high16 v3, 0x447a0000    # 1000.0f

    div-float v3, v12, v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v13

    .line 60
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->context:Landroid/content/Context;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4MapAssets;->arena(Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 61
    const/4 v3, 0x7

    const/16 v4, 0x11

    const/4 v5, 0x2

    invoke-static {v5, v3, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-virtual {v9, v3}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 62
    const/high16 v14, 0x40000000    # 2.0f

    const/4 v15, 0x0

    if-eqz v2, :cond_0

    .line 63
    div-float v3, v8, v12

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4MapAssets;->arenaCrop(Landroid/graphics/Bitmap;F)Landroid/graphics/Rect;

    move-result-object v3

    .line 64
    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v4

    int-to-float v4, v4

    div-float v4, v8, v4

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v6

    int-to-float v6, v6

    div-float v6, v12, v6

    invoke-static {v4, v6}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, v4

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v7, v4

    .line 65
    invoke-virtual {v10, v15}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    new-instance v4, Landroid/graphics/RectF;

    sub-float v16, v8, v6

    div-float v5, v16, v14

    sub-float v16, v12, v7

    div-float v15, v16, v14

    add-float/2addr v6, v8

    div-float/2addr v6, v14

    add-float/2addr v7, v12

    div-float/2addr v7, v14

    invoke-direct {v4, v5, v15, v6, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v9, v2, v3, v4, v10}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 67
    :cond_0
    const-string v2, "Enemies"

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    move-object v15, v2

    check-cast v15, Ljava/util/List;

    const-string v2, "Party"

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Ljava/util/List;

    .line 68
    if-eqz v15, :cond_1d

    invoke-interface {v15}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto/16 :goto_18

    .line 69
    :cond_1
    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v1, v11

    move/from16 v2, p4

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 70
    invoke-interface {v15, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->entries:Ljava/util/Map;

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->name(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Lorg/json/JSONObject;

    .line 71
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "enemies/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v16, ""

    if-nez v4, :cond_2

    move-object/from16 v2, v16

    goto :goto_0

    :cond_2
    const-string v2, "sprite"

    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->sprite(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 72
    const/4 v2, 0x2

    new-array v3, v2, [F

    fill-array-data v3, :array_0

    new-array v14, v2, [F

    fill-array-data v14, :array_1

    new-array v11, v2, [F

    fill-array-data v11, :array_2

    move-object/from16 p3, v4

    new-array v4, v2, [F

    fill-array-data v4, :array_3

    move/from16 p4, v6

    new-array v6, v2, [F

    fill-array-data v6, :array_4

    new-array v2, v2, [F

    fill-array-data v2, :array_5

    move-object/from16 v18, v3

    move-object/from16 v19, v14

    move-object/from16 v20, v11

    move-object/from16 v21, v4

    move-object/from16 v22, v6

    move-object/from16 v23, v2

    filled-new-array/range {v18 .. v23}, [[F

    move-result-object v2

    .line 73
    const/4 v3, 0x0

    :goto_1
    const-string v11, "Quantity"

    invoke-static {v5, v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->number(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v4

    const/4 v6, 0x1

    invoke-static {v6, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    const/4 v14, 0x6

    invoke-static {v14, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    if-ge v3, v4, :cond_3

    .line 74
    aget-object v4, v2, v3

    const/4 v11, 0x0

    aget v4, v4, v11

    mul-float/2addr v4, v8

    aget-object v11, v2, v3

    aget v11, v11, v6

    mul-float/2addr v11, v12

    .line 75
    new-instance v6, Landroid/graphics/RectF;

    const v14, 0x3d6b851f    # 0.0575f

    mul-float/2addr v14, v8

    move-object/from16 v18, v2

    sub-float v2, v4, v14

    const v19, 0x3de147ae    # 0.11f

    mul-float v19, v19, v12

    move-object/from16 v20, v5

    sub-float v5, v11, v19

    add-float/2addr v4, v14

    add-float v11, v11, v19

    invoke-direct {v6, v2, v5, v4, v11}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-static {v9, v10, v1, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->art(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Bitmap;Landroid/graphics/RectF;)V

    .line 73
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v2, v18

    move-object/from16 v5, v20

    goto :goto_1

    .line 77
    :cond_3
    move-object/from16 v20, v5

    if-nez v7, :cond_4

    const/4 v14, 0x0

    goto :goto_2

    :cond_4
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {v14, v1}, Ljava/lang/Math;->min(II)I

    move-result v2

    move v14, v2

    .line 79
    :goto_2
    const/4 v6, 0x0

    :goto_3
    const/4 v1, 0x3

    invoke-static {v1, v14}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/high16 v18, 0x41880000    # 17.0f

    const-string v3, "Level"

    if-ge v6, v1, :cond_5

    .line 80
    invoke-interface {v7, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    int-to-float v4, v6

    const v5, 0x3df5c28f    # 0.12f

    mul-float/2addr v4, v5

    const v5, 0x3e9eb852    # 0.31f

    add-float/2addr v4, v5

    mul-float/2addr v4, v8

    const v5, 0x3f3851ec    # 0.72f

    mul-float/2addr v5, v12

    const v19, 0x3e23d70a    # 0.16f

    mul-float v19, v19, v12

    .line 81
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v22, v6

    const-string v6, "party/"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->name(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    move-object/from16 v23, v7

    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0x2d

    move/from16 v24, v14

    const/16 v14, 0x5f

    invoke-virtual {v6, v7, v14}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, ".png"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->sprite(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 82
    new-instance v6, Landroid/graphics/RectF;

    const/high16 v7, 0x40000000    # 2.0f

    div-float v14, v19, v7

    sub-float v7, v4, v14

    add-float/2addr v14, v4

    move-object/from16 v25, v15

    add-float v15, v5, v19

    invoke-direct {v6, v7, v5, v14, v15}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-static {v9, v10, v2, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->art(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Bitmap;Landroid/graphics/RectF;)V

    .line 83
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->name(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, "  LVL "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v1, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->number(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 84
    const v1, 0x3deb851f    # 0.115f

    mul-float v7, v8, v1

    .line 85
    const/high16 v1, 0x40000000    # 2.0f

    div-float v2, v7, v1

    sub-float/2addr v4, v2

    const/high16 v1, 0x41000000    # 8.0f

    mul-float v2, v13, v1

    sub-float/2addr v5, v2

    mul-float v6, v13, v18

    move-object/from16 v1, p1

    move-object v2, v10

    move-object/from16 v14, p3

    move-object/from16 v15, v20

    move/from16 v19, p4

    move/from16 v18, v22

    move-object/from16 v20, v23

    invoke-static/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFF)V

    .line 79
    add-int/lit8 v6, v18, 0x1

    move-object/from16 v7, v20

    move/from16 v14, v24

    move-object/from16 v20, v15

    move-object/from16 v15, v25

    goto/16 :goto_3

    .line 87
    :cond_5
    move/from16 v19, p4

    move/from16 v24, v14

    move-object/from16 v25, v15

    move-object/from16 v15, v20

    move-object/from16 v14, p3

    const v1, 0x3c75c28f    # 0.015f

    mul-float/2addr v1, v8

    const/high16 v2, 0x41400000    # 12.0f

    mul-float v7, v13, v2

    invoke-static {v1, v7}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 88
    new-instance v6, Landroid/graphics/RectF;

    const v2, 0x3f27ae14    # 0.655f

    mul-float/2addr v2, v8

    sub-float v4, v8, v1

    sub-float v5, v12, v1

    invoke-direct {v6, v2, v1, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 89
    const/16 v1, 0x1d

    const/16 v2, 0x1f

    const/16 v4, 0xda

    const/16 v5, 0x18

    invoke-static {v4, v5, v1, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 90
    const/high16 v1, 0x41600000    # 14.0f

    mul-float/2addr v1, v13

    invoke-virtual {v9, v6, v1, v1, v10}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 91
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v10, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v2, 0x40000000    # 2.0f

    mul-float v4, v13, v2

    invoke-virtual {v10, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/16 v2, 0xa5

    const/16 v4, 0xd2

    invoke-static {v2, v4, v4, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    invoke-virtual {v10, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 92
    invoke-virtual {v9, v6, v1, v1, v10}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 93
    iget v1, v6, Landroid/graphics/RectF;->left:F

    const v2, 0x3c449ba6    # 0.012f

    mul-float v20, v8, v2

    add-float v22, v1, v20

    iget v1, v6, Landroid/graphics/RectF;->right:F

    sub-float v8, v1, v20

    sub-float v23, v8, v22

    iget v1, v6, Landroid/graphics/RectF;->top:F

    const v2, 0x3d6147ae    # 0.055f

    mul-float/2addr v2, v12

    add-float v26, v1, v2

    const v1, 0x3d71a9fc    # 0.059f

    mul-float v5, v12, v1

    .line 94
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->name(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v2, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "  |  LVL "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v15, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->number(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v15, v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->number(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x1

    if-le v2, v3, :cond_6

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "  x"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v15, v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->number(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v16

    :cond_6
    move-object/from16 v2, v16

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v16

    .line 95
    nop

    .line 96
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->switchTarget:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->setEmpty()V

    .line 97
    invoke-interface/range {v25 .. v25}, Ljava/util/List;->size()I

    move-result v1

    const/high16 v27, 0x41980000    # 19.0f

    const/4 v2, 0x1

    if-le v1, v2, :cond_7

    .line 98
    const v1, 0x3e3851ec    # 0.18f

    mul-float v28, v23, v1

    const/high16 v1, 0x41000000    # 8.0f

    mul-float v2, v13, v1

    add-float v2, v28, v2

    sub-float v21, v23, v2

    .line 99
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->switchTarget:Landroid/graphics/RectF;

    sub-float v4, v8, v28

    iget v2, v6, Landroid/graphics/RectF;->top:F

    iget v3, v6, Landroid/graphics/RectF;->top:F

    const v29, 0x3e0f5c29    # 0.14f

    mul-float v12, v12, v29

    add-float/2addr v3, v12

    invoke-virtual {v1, v4, v2, v8, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 100
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x1

    add-int/lit8 v3, v19, 0x1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface/range {v25 .. v25}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    mul-float v12, v13, v27

    move-object/from16 v1, p1

    move-object v2, v10

    move v0, v5

    move/from16 v5, v26

    move-object v9, v6

    move v6, v12

    move v12, v7

    move/from16 v7, v28

    invoke-static/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFF)V

    move/from16 v7, v21

    goto :goto_4

    .line 97
    :cond_7
    move v0, v5

    move-object v9, v6

    move v12, v7

    move/from16 v7, v23

    .line 102
    :goto_4
    const/high16 v1, 0x41d00000    # 26.0f

    mul-float v6, v13, v1

    move-object/from16 v1, p1

    move-object v2, v10

    move-object/from16 v3, v16

    move/from16 v4, v22

    move/from16 v5, v26

    invoke-static/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFF)V

    .line 103
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "HP  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "CurrentHp"

    invoke-static {v15, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->number(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v7, " / "

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "MaxHp"

    invoke-static {v15, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->number(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const v1, 0x3f99999a    # 1.2f

    mul-float v5, v0, v1

    add-float v16, v26, v5

    mul-float v27, v27, v13

    const v1, 0x3f07ae14    # 0.53f

    mul-float v19, v23, v1

    move-object/from16 v1, p1

    move-object v2, v10

    move/from16 v5, v16

    move/from16 v6, v27

    move-object/from16 v21, v9

    move-object v9, v7

    move/from16 v7, v19

    invoke-static/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFF)V

    .line 104
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AP  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "CurrentAp"

    invoke-static {v15, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->number(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "MaxAp"

    invoke-static {v15, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->number(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const v1, 0x3f0f5c29    # 0.56f

    mul-float v1, v1, v23

    add-float v4, v22, v1

    const v1, 0x3ee147ae    # 0.44f

    mul-float v7, v23, v1

    move-object/from16 v1, p1

    move-object v2, v10

    invoke-static/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFF)V

    .line 105
    const/16 v1, 0xef

    const/16 v2, 0xe5

    const/16 v3, 0xe8

    invoke-static {v3, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setColor(I)V

    const v1, 0x3fc8f5c3    # 1.57f

    mul-float v5, v0, v1

    add-float v3, v26, v5

    const v1, 0x3fd33333    # 1.65f

    mul-float v5, v0, v1

    add-float v5, v26, v5

    move-object/from16 v1, p1

    move/from16 v2, v22

    move v4, v8

    move-object v6, v10

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 106
    const-string v1, "Agility"

    const-string v2, "Intelligence"

    const-string v3, "Power"

    const-string v4, "Defense"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v8

    const-string v1, "AGI"

    const-string v2, "INT"

    const-string v3, "PWR"

    const-string v4, "DEF"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v9

    .line 107
    const/4 v7, 0x0

    :goto_5
    const/4 v1, 0x4

    if-ge v7, v1, :cond_8

    .line 108
    int-to-float v1, v7

    mul-float v1, v1, v23

    const/high16 v2, 0x40800000    # 4.0f

    div-float/2addr v1, v2

    add-float v16, v22, v1

    .line 109
    aget-object v3, v9, v7

    const v1, 0x40233333    # 2.55f

    mul-float v5, v0, v1

    add-float v5, v26, v5

    const/high16 v1, 0x41800000    # 16.0f

    mul-float v6, v13, v1

    div-float v19, v23, v2

    move-object/from16 v1, p1

    move-object v2, v10

    move/from16 v4, v16

    move/from16 v25, v7

    move/from16 v7, v19

    invoke-static/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->section(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFF)V

    .line 110
    aget-object v1, v8, v25

    invoke-static {v15, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->number(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    const v1, 0x40466666    # 3.1f

    mul-float v5, v0, v1

    add-float v5, v26, v5

    move-object/from16 v1, p1

    move/from16 v6, v27

    invoke-static/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFF)V

    .line 107
    add-int/lit8 v7, v25, 0x1

    goto :goto_5

    .line 112
    :cond_8
    const/high16 v1, 0x40900000    # 4.5f

    mul-float v5, v0, v1

    add-float v8, v26, v5

    .line 113
    mul-float v9, v13, v18

    const-string v3, "DROPS"

    move-object/from16 v1, p1

    move-object v2, v10

    move/from16 v4, v22

    move v5, v8

    move v6, v9

    move/from16 v7, v23

    invoke-static/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->section(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFF)V

    add-float v16, v8, v0

    .line 114
    const/16 v18, 0x0

    if-nez v14, :cond_9

    move-object/from16 v1, v18

    goto :goto_6

    :cond_9
    const-string v1, "drops"

    invoke-virtual {v14, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 115
    :goto_6
    if-eqz v1, :cond_b

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    const/4 v8, 0x0

    if-nez v2, :cond_a

    goto :goto_7

    :cond_a
    invoke-virtual {v1, v8}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    goto :goto_8

    :cond_b
    const/4 v8, 0x0

    :goto_7
    move-object/from16 v1, v18

    .line 116
    :goto_8
    const-string v7, "name"

    const-string v17, "Not mapped"

    const-string v19, "None"

    if-nez v1, :cond_d

    if-nez v14, :cond_c

    move-object/from16 v3, v17

    goto :goto_9

    :cond_c
    move-object/from16 v3, v19

    goto :goto_9

    :cond_d
    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object v3, v2

    :goto_9
    const-string v6, "rateRank"

    const-string v5, "R"

    if-nez v1, :cond_e

    const-string v1, "-"

    goto :goto_a

    :cond_e
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_a
    move-object v4, v1

    move-object/from16 v1, p1

    move-object v2, v10

    move/from16 v25, v13

    move-object v13, v5

    move/from16 v5, v22

    move/from16 p3, v12

    move-object v12, v6

    move/from16 v6, v16

    move-object/from16 v27, v12

    move-object v12, v7

    move/from16 v7, v23

    move/from16 v28, v8

    move v8, v9

    invoke-static/range {v1 .. v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->reward(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;Ljava/lang/String;FFFF)V

    add-float v16, v16, v0

    .line 117
    invoke-static {v15, v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->number(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v11

    .line 118
    if-nez v14, :cond_f

    const-string v1, "Unknown"

    goto :goto_b

    :cond_f
    const-string v1, "zenny"

    invoke-virtual {v14, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    mul-int/2addr v1, v11

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    :goto_b
    move-object v4, v1

    const-string v3, "Zenny"

    move-object/from16 v1, p1

    move-object v2, v10

    move/from16 v5, v22

    move/from16 v6, v16

    move/from16 v7, v23

    move v8, v9

    invoke-static/range {v1 .. v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->reward(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;Ljava/lang/String;FFFF)V

    add-float v6, v16, v0

    .line 119
    if-nez v14, :cond_10

    move/from16 v2, v28

    goto :goto_c

    :cond_10
    const-string v1, "experience"

    invoke-virtual {v14, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    mul-int v2, v1, v11

    .line 120
    :goto_c
    if-lez v24, :cond_11

    const-string v1, "EXP EACH"

    goto :goto_d

    :cond_11
    const-string v1, "EXP POOL"

    :goto_d
    move-object v3, v1

    if-nez v14, :cond_12

    const-string v1, "Unknown"

    :goto_e
    move-object v4, v1

    goto :goto_f

    :cond_12
    if-lez v24, :cond_13

    div-int v2, v2, v24

    :cond_13
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_e

    :goto_f
    move-object/from16 v1, p1

    move-object v2, v10

    move/from16 v5, v22

    move/from16 v7, v23

    move v8, v9

    invoke-static/range {v1 .. v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->reward(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;Ljava/lang/String;FFFF)V

    .line 121
    const v1, 0x4110cccd    # 9.05f

    mul-float v5, v0, v1

    add-float v11, v26, v5

    sub-float v23, v23, v20

    const/high16 v1, 0x40000000    # 2.0f

    div-float v15, v23, v1

    add-float v1, v22, v15

    add-float v16, v1, v20

    .line 122
    const-string v3, "STEAL"

    move-object/from16 v1, p1

    move/from16 v4, v22

    move v5, v11

    move v6, v9

    move v7, v15

    invoke-static/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->section(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFF)V

    .line 123
    if-nez v14, :cond_14

    move-object/from16 v1, v18

    goto :goto_10

    :cond_14
    const-string v1, "steal"

    invoke-virtual {v14, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 124
    :goto_10
    if-nez v1, :cond_16

    if-nez v14, :cond_15

    move-object/from16 v3, v17

    goto :goto_11

    :cond_15
    move-object/from16 v3, v19

    goto :goto_11

    :cond_16
    invoke-virtual {v1, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object v3, v2

    :goto_11
    if-nez v1, :cond_17

    const-string v1, "-"

    goto :goto_12

    :cond_17
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v4, v27

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_12
    move-object v4, v1

    add-float v12, v11, v0

    move-object/from16 v1, p1

    move-object v2, v10

    move/from16 v5, v22

    move v6, v12

    move v7, v15

    move v8, v9

    invoke-static/range {v1 .. v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->reward(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;Ljava/lang/String;FFFF)V

    .line 125
    const/16 v1, 0xa0

    const/16 v2, 0xcd

    invoke-static {v1, v2, v2, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v1, 0x40000000    # 2.0f

    div-float v20, v20, v1

    sub-float v2, v16, v20

    sub-float v3, v11, p3

    add-float v4, v2, v25

    move-object/from16 v8, v21

    iget v1, v8, Landroid/graphics/RectF;->bottom:F

    sub-float v5, v1, p3

    move-object/from16 v1, p1

    move-object v6, v10

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 126
    const-string v3, "LEARNABLE SKILLS"

    move-object v2, v10

    move/from16 v4, v16

    move v5, v11

    move v6, v9

    invoke-static/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->section(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFF)V

    .line 127
    if-nez v14, :cond_18

    goto :goto_13

    :cond_18
    const-string v1, "learnableSkills"

    invoke-virtual {v14, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v18

    :goto_13
    move-object/from16 v11, v18

    if-nez v11, :cond_19

    move/from16 v13, v28

    goto :goto_14

    :cond_19
    invoke-virtual {v11}, Lorg/json/JSONArray;->length()I

    move-result v2

    move v13, v2

    .line 128
    :goto_14
    iget v1, v8, Landroid/graphics/RectF;->bottom:F

    const/high16 v2, 0x41200000    # 10.0f

    mul-float v2, v2, v25

    sub-float/2addr v1, v2

    sub-float/2addr v1, v12

    const/4 v2, 0x1

    invoke-static {v2, v13}, Ljava/lang/Math;->max(II)I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v1, v3

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 129
    if-nez v13, :cond_1b

    if-eqz v14, :cond_1a

    const-string v0, "skillsVerified"

    invoke-virtual {v14, v0, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1a

    move-object/from16 v3, v19

    goto :goto_15

    :cond_1a
    move-object/from16 v3, v17

    :goto_15
    move-object/from16 v1, p1

    move-object v2, v10

    move/from16 v4, v16

    move v5, v12

    move v6, v9

    move v7, v15

    invoke-static/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFF)V

    goto :goto_17

    .line 130
    :cond_1b
    move/from16 v8, v28

    :goto_16
    if-ge v8, v13, :cond_1c

    invoke-virtual {v11, v8}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v3

    const/high16 v1, 0x41900000    # 18.0f

    mul-float v1, v1, v25

    const v2, 0x3f4ccccd    # 0.8f

    mul-float/2addr v2, v0

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v6

    move-object/from16 v1, p1

    move-object v2, v10

    move/from16 v4, v16

    move v5, v12

    move v7, v15

    invoke-static/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->text(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFF)V

    add-float/2addr v12, v0

    add-int/lit8 v8, v8, 0x1

    goto :goto_16

    .line 131
    :cond_1c
    :goto_17
    return-void

    .line 68
    :cond_1d
    :goto_18
    return-void

    nop

    :array_0
    .array-data 4
        0x3df5c28f    # 0.12f
        0x3ecccccd    # 0.4f
    .end array-data

    :array_1
    .array-data 4
        0x3df5c28f    # 0.12f
        0x3f147ae1    # 0.58f
    .end array-data

    :array_2
    .array-data 4
        0x3df5c28f    # 0.12f
        0x3f428f5c    # 0.76f
    .end array-data

    :array_3
    .array-data 4
        0x3e851eb8    # 0.26f
        0x3f28f5c3    # 0.66f
    .end array-data

    :array_4
    .array-data 4
        0x3e4ccccd    # 0.2f
        0x3e800000    # 0.25f
    .end array-data

    :array_5
    .array-data 4
        0x3e8f5c29    # 0.28f
        0x3ef0a3d7    # 0.47f
    .end array-data
.end method

.method public handles(Landroid/view/MotionEvent;I)Z
    .locals 2

    .line 132
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    if-le p2, v1, :cond_0

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->switchTarget:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {p2, v0, p1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method
