.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;
.super Ljava/lang/Object;
.source "Bof3NativeMap.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;,
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;,
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Prepared;,
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Request;,
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Figure;,
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Layer;
    }
.end annotation


# static fields
.field private static final ROOT:Ljava/lang/String; = "games/breath_of_fire_iii/maps/"

.field private static volatile area:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;

.field private static catalog:Lorg/json/JSONObject;

.field private static volatile failedRequest:Ljava/lang/String;

.field private static volatile failure:Ljava/lang/String;

.field private static loadingMarkers:Z

.field private static volatile markers:Lorg/json/JSONObject;

.field private static partySprites:Lorg/json/JSONObject;

.field private static pending:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Request;

.field private static volatile picture:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;

.field private static final pictures:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile prepared:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Prepared;

.field private static running:Z

.field private static final sprites:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private static final worker:Ljava/util/concurrent/ExecutorService;


# direct methods
.method public static synthetic $r8$lambda$Rw3k3CZ7xVVJCPpMEVNNqPWN4B4()V
    .locals 0

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->drain()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 15
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->worker:Ljava/util/concurrent/ExecutorService;

    .line 26
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$1;

    const/4 v1, 0x4

    const/high16 v2, 0x3f400000    # 0.75f

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$1;-><init>(IFZ)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->pictures:Ljava/util/Map;

    .line 41
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$2;

    const/16 v1, 0x100

    invoke-direct {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$2;-><init>(IFZ)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->sprites:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static cell(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;FF)I
    .locals 2

    .line 57
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;->cols:I

    add-int/lit8 v0, v0, -0x1

    float-to-int p1, p1

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;->rows:I

    add-int/lit8 v1, v1, -0x1

    float-to-int p2, p2

    invoke-static {v1, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;->cols:I

    mul-int/2addr p2, p0

    add-int/2addr p2, p1

    return p2
.end method

.method public static collisionNavigation(Ljava/lang/Object;Landroid/graphics/Canvas;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 17

    .line 255
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p0

    check-cast v3, Landroid/view/View;

    .line 256
    sget-object v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->markers:Lorg/json/JSONObject;

    const/4 v5, 0x1

    if-nez v4, :cond_1

    .line 257
    const-class v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;

    monitor-enter v4

    .line 258
    :try_start_0
    sget-boolean v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->loadingMarkers:Z

    if-eqz v0, :cond_0

    monitor-exit v4

    return-void

    :cond_0
    sput-boolean v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->loadingMarkers:Z

    .line 259
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$$ExternalSyntheticLambda0;

    invoke-direct {v1, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$$ExternalSyntheticLambda0;-><init>(Landroid/view/View;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 263
    monitor-exit v4

    .line 264
    return-void

    .line 263
    :catchall_0
    move-exception v0

    monitor-exit v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    .line 267
    :cond_1
    :try_start_1
    const-string v4, "AreaId"

    invoke-static {v1, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    .line 268
    sget-object v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->markers:Lorg/json/JSONObject;

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    if-nez v6, :cond_2

    return-void

    .line 269
    :cond_2
    const-string v7, "OriginX"

    invoke-static {v1, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->number(Ljava/lang/Object;Ljava/lang/String;)F

    move-result v7

    const-string v8, "OriginY"

    invoke-static {v1, v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->number(Ljava/lang/Object;Ljava/lang/String;)F

    move-result v8

    const-string v9, "PixelsPerCell"

    invoke-static {v1, v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->number(Ljava/lang/Object;Ljava/lang/String;)F

    move-result v1

    const-string v9, "Scale"

    invoke-static {v2, v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->number(Ljava/lang/Object;Ljava/lang/String;)F

    move-result v9

    mul-float/2addr v1, v9

    .line 270
    const-string v9, "Left"

    invoke-static {v2, v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->number(Ljava/lang/Object;Ljava/lang/String;)F

    move-result v9

    const-string v10, "Top"

    invoke-static {v2, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->number(Ljava/lang/Object;Ljava/lang/String;)F

    move-result v2

    invoke-virtual {v3}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    invoke-virtual {v10}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v10

    iget v10, v10, Landroid/util/DisplayMetrics;->density:F

    .line 271
    new-instance v11, Landroid/graphics/Paint;

    invoke-direct {v11, v5}, Landroid/graphics/Paint;-><init>(I)V

    sget-object v12, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-static {v12, v5}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v11, v5}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 v5, 0x41300000    # 11.0f

    mul-float/2addr v5, v10

    invoke-virtual {v11, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    sget-object v5, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v11, v5}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 272
    const/4 v5, 0x0

    :goto_0
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v12

    if-ge v5, v12, :cond_5

    .line 273
    invoke-virtual {v6, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v12

    const-string v13, "x"

    invoke-virtual {v12, v13}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v13

    double-to-float v13, v13

    sub-float/2addr v13, v7

    mul-float/2addr v13, v1

    add-float/2addr v13, v9

    const-string v14, "y"

    invoke-virtual {v12, v14}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v14

    double-to-float v14, v14

    sub-float/2addr v14, v8

    mul-float/2addr v14, v1

    add-float/2addr v14, v2

    .line 274
    const-string v15, "kind"

    invoke-virtual {v12, v15}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const-string v15, "entrance"

    invoke-virtual {v15, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_3

    const-string v12, "D"

    goto :goto_1

    :cond_3
    const-string v15, "stairs"

    invoke-virtual {v15, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_4

    const-string v12, "S"

    goto :goto_1

    :cond_4
    const-string v12, "L"

    .line 275
    :goto_1
    const/high16 v15, -0x1000000

    invoke-virtual {v11, v15}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v15, 0x40800000    # 4.0f

    mul-float/2addr v15, v10

    sub-float v15, v14, v15

    const/high16 v16, 0x40e00000    # 7.0f

    move/from16 p0, v1

    mul-float v1, v10, v16

    invoke-virtual {v0, v13, v15, v1, v11}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 276
    const/16 v1, 0xdc

    const/16 v15, 0xe7

    move/from16 p2, v2

    const/16 v2, 0x54

    invoke-static {v2, v1, v15}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v11, v1}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {v0, v12, v13, v14, v11}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 272
    add-int/lit8 v5, v5, 0x1

    move/from16 v1, p0

    move/from16 v2, p2

    goto :goto_0

    .line 278
    :cond_5
    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3MapStyle;->rendering(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_6

    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->failure:Ljava/lang/String;

    if-eqz v1, :cond_6

    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->failedRequest:Ljava/lang/String;

    if-eqz v1, :cond_6

    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->failedRequest:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 279
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->getClipBounds()Landroid/graphics/Rect;

    move-result-object v7

    const/4 v1, 0x7

    const/16 v2, 0x11

    const/4 v3, 0x2

    invoke-static {v3, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v11, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 280
    iget v1, v7, Landroid/graphics/Rect;->left:I

    int-to-float v2, v1

    iget v1, v7, Landroid/graphics/Rect;->bottom:I

    int-to-float v1, v1

    const/high16 v3, 0x41b00000    # 22.0f

    mul-float/2addr v3, v10

    sub-float v3, v1, v3

    iget v1, v7, Landroid/graphics/Rect;->right:I

    int-to-float v4, v1

    iget v1, v7, Landroid/graphics/Rect;->bottom:I

    int-to-float v5, v1

    move-object/from16 v1, p1

    move-object v6, v11

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 281
    const v1, -0x333334

    invoke-virtual {v11, v1}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v11, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 v1, 0x41200000    # 10.0f

    mul-float/2addr v1, v10

    invoke-virtual {v11, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    sget-object v1, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v11, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 282
    const-string v1, "Collision fallback - original geometry unavailable"

    iget v2, v7, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    const/high16 v3, 0x40c00000    # 6.0f

    mul-float/2addr v3, v10

    add-float/2addr v2, v3

    iget v3, v7, Landroid/graphics/Rect;->bottom:I

    int-to-float v3, v3

    const/high16 v4, 0x40a00000    # 5.0f

    mul-float/2addr v10, v4

    sub-float/2addr v3, v10

    invoke-virtual {v0, v1, v2, v3, v11}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 284
    :cond_6
    goto :goto_2

    :catch_0
    move-exception v0

    const-string v1, "Bof3NativeMap"

    const-string v2, "Navigation failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 285
    :goto_2
    return-void
.end method

.method private static drain()V
    .locals 26

    .line 88
    nop

    :goto_0
    const-class v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;

    monitor-enter v1

    :try_start_0
    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->pending:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Request;

    const/4 v0, 0x0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->pending:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Request;

    const/4 v3, 0x0

    if-nez v2, :cond_0

    sput-boolean v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->running:Z

    monitor-exit v1

    return-void

    :cond_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 90
    :try_start_1
    iget-object v1, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Request;->view:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    sget-object v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->area:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;

    .line 91
    const/16 v5, 0x8

    const/4 v6, 0x7

    if-eqz v4, :cond_1

    iget v7, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;->id:I

    iget v8, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Request;->id:I

    if-eq v7, v8, :cond_9

    .line 92
    :cond_1
    sget-object v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->catalog:Lorg/json/JSONObject;

    if-nez v4, :cond_2

    new-instance v4, Lorg/json/JSONObject;

    new-instance v7, Ljava/lang/String;

    const-string v8, "rendering/catalog.json"

    invoke-static {v1, v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->read(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v8

    const-string v9, "UTF-8"

    invoke-direct {v7, v8, v9}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v4, v7}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    sput-object v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->catalog:Lorg/json/JSONObject;

    .line 93
    :cond_2
    sget-object v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->markers:Lorg/json/JSONObject;

    if-nez v4, :cond_3

    new-instance v4, Lorg/json/JSONObject;

    new-instance v7, Ljava/lang/String;

    const-string v8, "rendering/markers.json"

    invoke-static {v1, v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->read(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v8

    const-string v9, "UTF-8"

    invoke-direct {v7, v8, v9}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v4, v7}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    sput-object v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->markers:Lorg/json/JSONObject;

    .line 94
    :cond_3
    sget-object v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->partySprites:Lorg/json/JSONObject;

    if-nez v4, :cond_4

    new-instance v4, Lorg/json/JSONObject;

    new-instance v7, Ljava/lang/String;

    const-string v8, "rendering/sprites/party/catalog.json"

    invoke-static {v1, v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->read(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v8

    const-string v9, "UTF-8"

    invoke-direct {v7, v8, v9}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v4, v7}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    sput-object v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->partySprites:Lorg/json/JSONObject;

    .line 95
    :cond_4
    sget-object v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->catalog:Lorg/json/JSONObject;

    const-string v7, "areas"

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    .line 96
    move v7, v3

    :goto_1
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v7, v8, :cond_6

    invoke-virtual {v4, v7}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    const-string v9, "id"

    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v8

    iget v9, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Request;->id:I

    if-ne v8, v9, :cond_5

    invoke-virtual {v4, v7}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    goto :goto_2

    :cond_5
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_6
    move-object v4, v0

    .line 97
    :goto_2
    if-eqz v4, :cond_29

    .line 98
    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;

    invoke-direct {v7, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$1;)V

    iget v8, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Request;->id:I

    iput v8, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;->id:I

    const-string v8, "cols"

    invoke-virtual {v4, v8}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v8

    iput v8, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;->cols:I

    const-string v8, "rows"

    invoke-virtual {v4, v8}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v8

    iput v8, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;->rows:I

    .line 99
    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v9, "rendering/%03d.bin"

    iget v10, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Request;->id:I

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    filled-new-array {v10}, [Ljava/lang/Object;

    move-result-object v10

    invoke-static {v8, v9, v10}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v1, v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->read(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v8

    iput-object v8, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;->grid:[B

    .line 100
    new-instance v8, Lorg/json/JSONObject;

    new-instance v9, Ljava/lang/String;

    sget-object v10, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v11, "rendering/sprites/%03d.json"

    iget v12, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Request;->id:I

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    filled-new-array {v12}, [Ljava/lang/Object;

    move-result-object v12

    invoke-static {v10, v11, v12}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v1, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->read(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v10

    const-string v11, "UTF-8"

    invoke-direct {v9, v10, v11}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v8, v9}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iput-object v8, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;->sprites:Lorg/json/JSONObject;

    .line 101
    iget-object v8, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;->grid:[B

    array-length v8, v8

    iget v9, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;->cols:I

    iget v10, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;->rows:I

    mul-int/2addr v9, v10

    mul-int/2addr v9, v6

    add-int/2addr v9, v5

    if-ne v8, v9, :cond_28

    .line 102
    const-string v8, "rooms"

    invoke-virtual {v4, v8}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    .line 103
    move v8, v3

    move v9, v8

    :goto_3
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v10

    if-ge v8, v10, :cond_8

    .line 104
    invoke-virtual {v4, v8}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    const-string v11, "id"

    invoke-virtual {v10, v11}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v11

    iget-object v12, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;->rooms:Ljava/util/Map;

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-interface {v12, v13, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 105
    const-string v12, "width"

    invoke-virtual {v10, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v12

    const-string v13, "height"

    invoke-virtual {v10, v13}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v10

    mul-int/2addr v12, v10

    if-le v12, v9, :cond_7

    iput v11, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;->mainRoom:I

    move v9, v12

    .line 103
    :cond_7
    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    .line 107
    :cond_8
    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Request;->id:I

    invoke-static {v1, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry;->load(Landroid/content/Context;I)Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;

    move-result-object v4

    iput-object v4, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;->mesh:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;

    sput-object v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->area:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;

    move-object v4, v7

    .line 109
    :cond_9
    sget-object v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState;->frame:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;

    if-eqz v7, :cond_a

    iget v8, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->area:I

    iget v9, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Request;->id:I

    if-eq v8, v9, :cond_a

    move-object v7, v0

    .line 110
    :cond_a
    iget v8, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Request;->x:F

    iget v9, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Request;->y:F

    invoke-static {v4, v8, v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->room(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;FF)I

    move-result v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget v10, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Request;->id:I

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ":"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-object v10, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;->mesh:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;

    invoke-static {v10, v8, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry;->signature(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;ILcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 112
    const-class v10, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;

    monitor-enter v10
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :try_start_2
    sget-object v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->pictures:Ljava/util/Map;

    invoke-interface {v11, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;

    monitor-exit v10
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 113
    const/high16 v10, 0x41800000    # 16.0f

    if-nez v11, :cond_c

    .line 114
    :try_start_3
    iget-object v11, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;->rooms:Ljava/util/Map;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v11, v12}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_b

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->failure:Ljava/lang/String;

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->failedRequest:Ljava/lang/String;

    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Request;->view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->postInvalidate()V

    goto/16 :goto_0

    .line 115
    :cond_b
    new-instance v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;

    invoke-direct {v11, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$1;)V

    iput-object v4, v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;->area:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;

    iput v8, v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;->room:I

    .line 116
    iget-object v12, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;->mesh:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;

    invoke-static {v12, v8, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry;->render(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;ILcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Rendered;

    move-result-object v12

    iput-object v12, v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;->rendered:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Rendered;

    iget-object v12, v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;->rendered:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Rendered;

    iget-object v12, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Rendered;->image:Landroid/graphics/Bitmap;

    iput-object v12, v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;->image:Landroid/graphics/Bitmap;

    .line 117
    iget-object v12, v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;->rendered:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Rendered;

    iget v12, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Rendered;->minX:F

    iput v12, v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;->minX:F

    iget-object v12, v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;->rendered:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Rendered;

    iget v12, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Rendered;->minY:F

    iput v12, v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;->minY:F

    iget-object v12, v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;->rendered:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Rendered;

    iget v12, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Rendered;->scale:F

    iput v12, v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;->scale:F

    iput v10, v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;->margin:F

    .line 118
    const-class v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;

    monitor-enter v12
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    :try_start_4
    sget-object v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->pictures:Ljava/util/Map;

    invoke-interface {v13, v9, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v12

    goto :goto_4

    :catchall_0
    move-exception v0

    monitor-exit v12
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :try_start_5
    throw v0

    .line 120
    :cond_c
    :goto_4
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 121
    const/4 v12, 0x0

    const/high16 v13, 0x47800000    # 65536.0f

    const/4 v14, 0x1

    if-eqz v7, :cond_1b

    iget v15, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->area:I

    iget v5, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Request;->id:I

    if-ne v15, v5, :cond_1b

    move v5, v3

    :goto_5
    iget-object v15, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->objects:[B

    array-length v15, v15

    if-ge v5, v15, :cond_1b

    .line 122
    iget-object v15, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->objects:[B

    .line 123
    aget-byte v16, v15, v5

    and-int/lit8 v16, v16, 0x1

    if-nez v16, :cond_d

    move-object/from16 v18, v11

    goto/16 :goto_e

    .line 124
    :cond_d
    add-int/lit8 v6, v5, 0x2c

    invoke-static {v15, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->half([BI)I

    move-result v6

    add-int/lit8 v14, v5, 0x54

    invoke-static {v15, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState;->word([BI)I

    move-result v14

    add-int/lit8 v10, v5, 0x5a

    invoke-static {v15, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->half([BI)I

    move-result v10

    add-int/2addr v14, v10

    const v10, -0x7ff2c800

    sub-int/2addr v14, v10

    .line 125
    iget-object v10, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;->sprites:Lorg/json/JSONObject;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ":"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_e

    invoke-static {v1, v7, v15, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldPartySprites;->find(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;[BI)Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldPartySprites$Sprite;

    move-result-object v6

    goto :goto_6

    :cond_e
    const/4 v6, 0x0

    :goto_6
    if-nez v0, :cond_f

    if-nez v6, :cond_f

    move-object/from16 v18, v11

    goto/16 :goto_e

    .line 126
    :cond_f
    add-int/lit8 v10, v5, 0x34

    invoke-static {v15, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState;->word([BI)I

    move-result v10

    int-to-float v10, v10

    div-float/2addr v10, v13

    add-int/lit8 v14, v5, 0x38

    invoke-static {v15, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState;->word([BI)I

    move-result v14

    int-to-float v14, v14

    div-float/2addr v14, v13

    .line 127
    cmpg-float v17, v10, v12

    if-ltz v17, :cond_1a

    cmpg-float v17, v14, v12

    if-ltz v17, :cond_1a

    iget v12, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;->cols:I

    int-to-float v12, v12

    cmpl-float v12, v10, v12

    if-gez v12, :cond_1a

    iget v12, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;->rows:I

    int-to-float v12, v12

    cmpl-float v12, v14, v12

    if-gez v12, :cond_1a

    invoke-static {v4, v10, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->room(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;FF)I

    move-result v12

    if-eq v12, v8, :cond_10

    move-object/from16 v18, v11

    goto/16 :goto_e

    .line 128
    :cond_10
    if-nez v6, :cond_11

    const-string v12, "file"

    invoke-virtual {v0, v12}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    goto :goto_7

    :cond_11
    iget-object v12, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldPartySprites$Sprite;->file:Ljava/lang/String;

    :goto_7
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    if-eqz v6, :cond_12

    iget-boolean v3, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldPartySprites$Sprite;->flip:Z

    if-eqz v3, :cond_12

    const-string v3, ":mirror"

    goto :goto_8

    :cond_12
    const-string v3, ""

    :goto_8
    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    sget-object v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->sprites:Ljava/util/Map;

    invoke-interface {v13, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/graphics/Bitmap;

    .line 129
    if-nez v13, :cond_15

    invoke-static {v1, v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->read(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v12

    array-length v13, v12

    move-object/from16 v18, v11

    const/4 v11, 0x0

    invoke-static {v12, v11, v13}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v19

    if-nez v19, :cond_13

    goto/16 :goto_e

    :cond_13
    if-eqz v6, :cond_14

    iget-boolean v11, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldPartySprites$Sprite;->flip:Z

    if-eqz v11, :cond_14

    new-instance v11, Landroid/graphics/Matrix;

    invoke-direct {v11}, Landroid/graphics/Matrix;-><init>()V

    const/high16 v12, -0x40800000    # -1.0f

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-virtual {v11, v12, v13}, Landroid/graphics/Matrix;->setScale(FF)V

    invoke-virtual/range {v19 .. v19}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v22

    invoke-virtual/range {v19 .. v19}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v23

    const/16 v25, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    move-object/from16 v24, v11

    invoke-static/range {v19 .. v25}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object v11

    move-object v13, v11

    goto :goto_9

    :cond_14
    move-object/from16 v13, v19

    :goto_9
    sget-object v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->sprites:Ljava/util/Map;

    invoke-interface {v11, v3, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_a

    :cond_15
    move-object/from16 v18, v11

    .line 130
    :goto_a
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Figure;

    const/4 v11, 0x0

    invoke-direct {v3, v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Figure;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$1;)V

    iput-object v13, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Figure;->image:Landroid/graphics/Bitmap;

    iput v10, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Figure;->x:F

    iput v14, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Figure;->y:F

    .line 131
    if-eqz v0, :cond_16

    const-string v10, "key"

    invoke-virtual {v0, v10}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v10

    const/16 v11, 0x4f

    if-ne v10, v11, :cond_16

    const/4 v10, 0x1

    goto :goto_b

    :cond_16
    const/4 v10, 0x0

    :goto_b
    iput-boolean v10, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Figure;->bag:Z

    div-int/lit16 v10, v5, 0x98

    iput v10, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Figure;->slot:I

    .line 132
    add-int/lit8 v10, v5, 0x3c

    invoke-static {v15, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState;->word([BI)I

    move-result v10

    int-to-float v10, v10

    const/high16 v11, 0x47800000    # 65536.0f

    div-float/2addr v10, v11

    const/high16 v11, 0x41800000    # 16.0f

    div-float/2addr v10, v11

    iput v10, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Figure;->height:F

    .line 133
    if-nez v6, :cond_17

    const-string v10, "originX"

    invoke-virtual {v0, v10}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v10

    double-to-float v10, v10

    goto :goto_c

    :cond_17
    iget-boolean v10, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldPartySprites$Sprite;->flip:Z

    if-eqz v10, :cond_18

    invoke-virtual {v13}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    int-to-float v10, v10

    iget v11, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldPartySprites$Sprite;->originX:F

    sub-float/2addr v10, v11

    goto :goto_c

    :cond_18
    iget v10, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldPartySprites$Sprite;->originX:F

    :goto_c
    iput v10, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Figure;->originX:F

    if-nez v6, :cond_19

    const-string v6, "originY"

    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v10

    double-to-float v0, v10

    goto :goto_d

    :cond_19
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldPartySprites$Sprite;->originY:F

    :goto_d
    iput v0, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Figure;->originY:F

    invoke-interface {v9, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_e

    .line 127
    :cond_1a
    move-object/from16 v18, v11

    .line 121
    :goto_e
    add-int/lit16 v5, v5, 0x98

    move-object/from16 v11, v18

    const/4 v0, 0x0

    const/4 v3, 0x0

    const/4 v6, 0x7

    const/high16 v10, 0x41800000    # 16.0f

    const/4 v12, 0x0

    const/high16 v13, 0x47800000    # 65536.0f

    const/4 v14, 0x1

    goto/16 :goto_5

    :cond_1b
    move-object/from16 v18, v11

    .line 135
    if-eqz v7, :cond_27

    iget v0, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->area:I

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Request;->id:I

    if-ne v0, v3, :cond_27

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->actors:[B

    if-eqz v0, :cond_27

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->actors:[B

    array-length v0, v0

    const/16 v3, 0x3c0

    if-ne v0, v3, :cond_27

    .line 136
    const-string v19, "ryu"

    const-string v20, "nina"

    const-string v21, "garr"

    const-string v22, "teepo"

    const-string v23, "rei"

    const-string v24, "momo"

    const-string v25, "peco"

    filled-new-array/range {v19 .. v25}, [Ljava/lang/String;

    move-result-object v0

    .line 137
    const/4 v11, 0x0

    :goto_f
    if-ge v11, v3, :cond_27

    .line 138
    iget-object v5, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->actors:[B

    add-int/lit8 v6, v11, 0x79

    aget-byte v6, v5, v6

    and-int/lit16 v6, v6, 0xff

    .line 139
    aget-byte v10, v5, v11

    and-int/lit8 v10, v10, 0x41

    const/4 v12, 0x1

    if-ne v10, v12, :cond_26

    const/4 v10, 0x7

    if-lt v6, v10, :cond_1c

    const/high16 v5, 0x47800000    # 65536.0f

    const/high16 v10, 0x41800000    # 16.0f

    const/4 v15, 0x0

    goto/16 :goto_14

    .line 140
    :cond_1c
    aget-object v10, v0, v6

    iget v12, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->phase:I

    const/16 v13, 0x8

    if-lt v12, v13, :cond_1e

    if-eqz v6, :cond_1d

    const/4 v12, 0x1

    if-ne v6, v12, :cond_1f

    goto :goto_10

    :cond_1d
    const/4 v12, 0x1

    :goto_10
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v10, "_adult"

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    goto :goto_11

    :cond_1e
    const/4 v12, 0x1

    .line 141
    :cond_1f
    :goto_11
    sget-object v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->partySprites:Lorg/json/JSONObject;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v14, ":"

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    add-int/lit8 v14, v11, 0x8

    aget-byte v14, v5, v14

    const/4 v15, 0x7

    and-int/2addr v14, v15

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v6, v10}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    if-nez v6, :cond_20

    const/high16 v5, 0x47800000    # 65536.0f

    const/high16 v10, 0x41800000    # 16.0f

    const/4 v15, 0x0

    goto/16 :goto_14

    .line 142
    :cond_20
    add-int/lit8 v10, v11, 0x34

    invoke-static {v5, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState;->word([BI)I

    move-result v10

    int-to-float v10, v10

    const/high16 v14, 0x47800000    # 65536.0f

    div-float/2addr v10, v14

    add-int/lit8 v3, v11, 0x38

    invoke-static {v5, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState;->word([BI)I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v14

    .line 143
    const/4 v14, 0x0

    cmpg-float v16, v10, v14

    if-ltz v16, :cond_25

    cmpg-float v16, v3, v14

    if-ltz v16, :cond_25

    iget v12, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;->cols:I

    int-to-float v12, v12

    cmpl-float v12, v10, v12

    if-gez v12, :cond_25

    iget v12, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;->rows:I

    int-to-float v12, v12

    cmpl-float v12, v3, v12

    if-gez v12, :cond_25

    invoke-static {v4, v10, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->room(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;FF)I

    move-result v12

    if-eq v12, v8, :cond_21

    const/high16 v5, 0x47800000    # 65536.0f

    const/high16 v10, 0x41800000    # 16.0f

    const/4 v15, 0x0

    goto :goto_14

    .line 144
    :cond_21
    const-string v12, "file"

    invoke-virtual {v6, v12}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    sget-object v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->sprites:Ljava/util/Map;

    invoke-interface {v13, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/graphics/Bitmap;

    .line 145
    if-nez v13, :cond_23

    invoke-static {v1, v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->read(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v13

    array-length v14, v13

    const/4 v15, 0x0

    invoke-static {v13, v15, v14}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v13

    if-nez v13, :cond_22

    const/high16 v5, 0x47800000    # 65536.0f

    const/high16 v10, 0x41800000    # 16.0f

    goto :goto_14

    :cond_22
    sget-object v14, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->sprites:Ljava/util/Map;

    invoke-interface {v14, v12, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_12

    :cond_23
    const/4 v15, 0x0

    .line 146
    :goto_12
    new-instance v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Figure;

    const/4 v14, 0x0

    invoke-direct {v12, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Figure;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$1;)V

    iput-object v13, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Figure;->image:Landroid/graphics/Bitmap;

    iput v10, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Figure;->x:F

    iput v3, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Figure;->y:F

    add-int/lit8 v3, v11, 0x3c

    invoke-static {v5, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState;->word([BI)I

    move-result v3

    int-to-float v3, v3

    const/high16 v5, 0x47800000    # 65536.0f

    div-float/2addr v3, v5

    const/high16 v10, 0x41800000    # 16.0f

    div-float/2addr v3, v10

    iput v3, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Figure;->height:F

    if-nez v11, :cond_24

    const/4 v3, 0x1

    goto :goto_13

    :cond_24
    move v3, v15

    :goto_13
    iput-boolean v3, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Figure;->player:Z

    .line 147
    const-string v3, "originX"

    invoke-virtual {v6, v3}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v13

    double-to-float v3, v13

    iput v3, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Figure;->originX:F

    const-string v3, "originY"

    invoke-virtual {v6, v3}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v13

    double-to-float v3, v13

    iput v3, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Figure;->originY:F

    invoke-interface {v9, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_14

    .line 143
    :cond_25
    const/high16 v5, 0x47800000    # 65536.0f

    const/high16 v10, 0x41800000    # 16.0f

    const/4 v15, 0x0

    goto :goto_14

    .line 139
    :cond_26
    const/high16 v5, 0x47800000    # 65536.0f

    const/high16 v10, 0x41800000    # 16.0f

    const/4 v15, 0x0

    .line 137
    :goto_14
    add-int/lit16 v11, v11, 0x140

    const/16 v3, 0x3c0

    goto/16 :goto_f

    .line 152
    :cond_27
    nop

    .line 153
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$$ExternalSyntheticLambda1;

    move-object/from16 v11, v18

    invoke-direct {v0, v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;)V

    invoke-static {v0}, Ljava/util/Comparator;->comparingDouble(Ljava/util/function/ToDoubleFunction;)Ljava/util/Comparator;

    move-result-object v0

    invoke-interface {v9, v0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Prepared;

    invoke-direct {v0, v11, v7, v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Prepared;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;Ljava/util/List;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->prepared:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Prepared;

    .line 154
    sput-object v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->picture:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;

    const/4 v0, 0x0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->failure:Ljava/lang/String;

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->failedRequest:Ljava/lang/String;

    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Request;->view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->postInvalidate()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    .line 159
    goto/16 :goto_16

    .line 112
    :catchall_1
    move-exception v0

    :try_start_6
    monitor-exit v10
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :try_start_7
    throw v0

    .line 101
    :cond_28
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid room grid length"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 97
    :cond_29
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "No original rendering for area "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Request;->id:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0

    .line 155
    :catch_0
    move-exception v0

    .line 156
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->area:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Request;->id:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-eqz v1, :cond_2a

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;->id:I

    iget v5, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Request;->id:I

    if-ne v4, v5, :cond_2a

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Request;->x:F

    iget v5, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Request;->y:F

    invoke-static {v1, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->room(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;FF)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_15

    :cond_2a
    const-string v1, "*"

    :goto_15
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->failedRequest:Ljava/lang/String;

    .line 157
    const-string v1, "Original map unavailable. Select Collision Map in Settings."

    sput-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->failure:Ljava/lang/String;

    .line 158
    const-string v1, "Bof3NativeMap"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Area "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Request;->id:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Request;->view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->postInvalidate()V

    .line 160
    :goto_16
    goto/16 :goto_0

    .line 88
    :catchall_2
    move-exception v0

    :try_start_8
    monitor-exit v1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    throw v0
.end method

.method public static draw(Ljava/lang/Object;Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/Object;Ljava/lang/Object;Ljava/util/List;)Z
    .locals 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Landroid/graphics/Canvas;",
            "Landroid/graphics/RectF;",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            "Ljava/util/List<",
            "*>;)Z"
        }
    .end annotation

    .line 163
    move-object/from16 v0, p1

    move-object/from16 v8, p2

    move-object/from16 v1, p4

    const-string v9, "Y"

    const-string v10, "X"

    move-object/from16 v11, p0

    check-cast v11, Landroid/view/View;

    .line 164
    invoke-virtual {v11}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3MapStyle;->rendering(Landroid/content/Context;)Z

    move-result v2

    const/4 v12, 0x0

    if-nez v2, :cond_0

    return v12

    .line 166
    :cond_0
    :try_start_0
    const-string v2, "AreaId"

    move-object/from16 v3, p3

    invoke-static {v3, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-static {v1, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->number(Ljava/lang/Object;Ljava/lang/String;)F

    move-result v3

    invoke-static {v1, v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->number(Ljava/lang/Object;Ljava/lang/String;)F

    move-result v1

    .line 167
    sget-object v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->area:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;

    .line 168
    if-eqz v4, :cond_1

    iget v5, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;->id:I

    if-ne v5, v2, :cond_1

    iget-object v5, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;->rooms:Ljava/util/Map;

    invoke-static {v4, v3, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->room(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;FF)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v5, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    return v12

    .line 169
    :cond_1
    invoke-static {v11, v2, v3, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->request(Landroid/view/View;IFF)V

    sget-object v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->prepared:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Prepared;

    if-nez v4, :cond_2

    sget-object v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->picture:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;

    goto :goto_0

    :cond_2
    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Prepared;->picture:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;

    :goto_0
    move-object v13, v4

    .line 170
    sget-object v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->area:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;

    .line 171
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ":"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    if-eqz v4, :cond_3

    iget v6, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;->id:I

    if-ne v6, v2, :cond_3

    invoke-static {v4, v3, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->room(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;FF)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    goto :goto_1

    :cond_3
    const-string v4, "*"

    :goto_1
    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->failedRequest:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    return v12

    .line 172
    :cond_4
    new-instance v14, Landroid/graphics/Paint;

    const/4 v15, 0x1

    invoke-direct {v14, v15}, Landroid/graphics/Paint;-><init>(I)V

    const/4 v4, 0x7

    const/16 v5, 0x11

    const/4 v6, 0x2

    invoke-static {v6, v4, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-virtual {v14, v4}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {v0, v8, v14}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 173
    if-eqz v13, :cond_13

    iget-object v4, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;->area:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;->id:I

    if-ne v4, v2, :cond_13

    iget v4, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;->room:I

    iget-object v5, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;->area:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;

    invoke-static {v5, v3, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->room(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;FF)I

    move-result v5

    if-eq v4, v5, :cond_5

    move-object v2, v8

    goto/16 :goto_b

    .line 177
    :cond_5
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "zoom"

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    invoke-virtual {v4, v15}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v4, v11}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v4

    .line 178
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->width()F

    move-result v5

    iget-object v6, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v5, v6

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->height()F

    move-result v6

    iget-object v7, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    int-to-float v7, v7

    div-float/2addr v6, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->min(FF)F

    move-result v5

    mul-float v16, v5, v4

    .line 179
    invoke-static {v13, v3, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->point(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;FF)Landroid/graphics/PointF;

    move-result-object v1

    iget-object v3, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float v3, v3, v16

    iget-object v4, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    mul-float v4, v4, v16

    .line 180
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    iget v6, v1, Landroid/graphics/PointF;->x:F

    mul-float v6, v6, v16

    sub-float/2addr v5, v6

    iget v6, v8, Landroid/graphics/RectF;->left:F

    iget v7, v8, Landroid/graphics/RectF;->right:F

    invoke-static {v5, v3, v6, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->offset(FFFF)F

    move-result v7

    .line 181
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    iget v1, v1, Landroid/graphics/PointF;->y:F

    mul-float v1, v1, v16

    sub-float/2addr v5, v1

    iget v1, v8, Landroid/graphics/RectF;->top:F

    iget v6, v8, Landroid/graphics/RectF;->bottom:F

    invoke-static {v5, v4, v1, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->offset(FFFF)F

    move-result v6

    .line 182
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual/range {p1 .. p2}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    .line 183
    invoke-virtual {v14, v12}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    iget-object v1, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;->image:Landroid/graphics/Bitmap;

    new-instance v5, Landroid/graphics/RectF;

    add-float/2addr v3, v7

    add-float/2addr v4, v6

    invoke-direct {v5, v7, v6, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v5, v14}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 184
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState;->frame:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;

    .line 185
    if-eqz v1, :cond_6

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->area:I

    if-eq v4, v2, :cond_6

    move-object v5, v3

    goto :goto_2

    .line 186
    :cond_6
    move-object v5, v1

    :goto_2
    iget-object v1, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;->layers:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_8

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Ljava/lang/Integer;

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Integer;->intValue()I

    move-result v15

    invoke-static {v15, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState;->visible(ILcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;)Z

    move-result v15

    if-eqz v15, :cond_7

    .line 187
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Layer;

    iget v15, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Layer;->x:F

    mul-float v15, v15, v16

    add-float/2addr v15, v7

    iget v12, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Layer;->y:F

    mul-float v12, v12, v16

    add-float/2addr v12, v6

    .line 188
    iget-object v3, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Layer;->image:Landroid/graphics/Bitmap;

    move-object/from16 p4, v1

    new-instance v1, Landroid/graphics/RectF;

    iget-object v8, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Layer;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    int-to-float v8, v8

    mul-float v8, v8, v16

    add-float/2addr v8, v15

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Layer;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    mul-float v4, v4, v16

    add-float/2addr v4, v12

    invoke-direct {v1, v15, v12, v8, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4, v1, v14}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_4

    .line 186
    :cond_7
    move-object/from16 p4, v1

    :goto_4
    move-object/from16 v8, p2

    move-object/from16 v1, p4

    const/4 v3, 0x0

    const/4 v12, 0x0

    const/4 v15, 0x1

    goto :goto_3

    .line 190
    :cond_8
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->prepared:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Prepared;

    .line 191
    if-eqz v1, :cond_b

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Prepared;->picture:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;

    if-ne v3, v13, :cond_b

    if-eqz v5, :cond_b

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Prepared;->field:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;

    if-eqz v3, :cond_b

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Prepared;->field:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->area:I

    if-ne v3, v2, :cond_b

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Prepared;->field:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->entry:I

    iget v3, v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->entry:I

    if-ne v2, v3, :cond_b

    .line 192
    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Prepared;->figures:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Figure;

    .line 193
    iget-boolean v3, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Figure;->bag:Z

    if-eqz v3, :cond_9

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Figure;->slot:I

    invoke-static {v5, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;->at(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;I)Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Pickup;

    move-result-object v3

    if-nez v3, :cond_9

    goto :goto_5

    .line 194
    :cond_9
    iget-object v3, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;->rendered:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Rendered;

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Figure;->x:F

    iget v8, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Figure;->y:F

    iget v12, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Figure;->height:F

    invoke-virtual {v3, v4, v8, v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Rendered;->point(FFF)Landroid/graphics/PointF;

    move-result-object v3

    .line 195
    iget v4, v3, Landroid/graphics/PointF;->x:F

    iget v3, v3, Landroid/graphics/PointF;->y:F

    .line 196
    iget v8, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;->scale:F

    mul-float v8, v8, v16

    .line 197
    mul-float v4, v4, v16

    add-float/2addr v4, v7

    iget v12, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Figure;->originX:F

    mul-float/2addr v12, v8

    sub-float/2addr v4, v12

    mul-float v3, v3, v16

    add-float/2addr v3, v6

    iget v12, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Figure;->originY:F

    mul-float/2addr v12, v8

    sub-float/2addr v3, v12

    .line 198
    new-instance v12, Landroid/graphics/RectF;

    iget-object v15, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Figure;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v15}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v15

    int-to-float v15, v15

    mul-float/2addr v15, v8

    add-float/2addr v15, v4

    move-object/from16 p4, v1

    iget-object v1, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Figure;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v8

    add-float/2addr v1, v3

    invoke-direct {v12, v4, v3, v15, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 199
    iget-boolean v1, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Figure;->player:Z

    if-eqz v1, :cond_a

    invoke-static {v11, v0, v14, v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->playerPulse(Landroid/view/View;Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;)V

    .line 200
    :cond_a
    iget-object v1, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Figure;->image:Landroid/graphics/Bitmap;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v12, v14}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 201
    move-object/from16 v1, p4

    goto :goto_5

    .line 202
    :cond_b
    invoke-virtual {v11}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v8, v1, Landroid/util/DisplayMetrics;->density:F

    move-object/from16 v1, p1

    move-object v2, v14

    move-object v3, v13

    move v4, v7

    move-object v12, v5

    move v5, v6

    move v15, v6

    move/from16 v6, v16

    move/from16 v18, v7

    move v7, v8

    invoke-static/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->navigation(Landroid/graphics/Canvas;Landroid/graphics/Paint;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;FFFF)V

    .line 203
    const/16 v8, 0x45

    const/16 v7, 0xd1

    const/16 v6, 0xff

    invoke-static {v6, v7, v8}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v14, v1}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v14, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    invoke-virtual {v11}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v1, v2

    invoke-virtual {v14, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 204
    invoke-virtual {v11}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "pixelnavigator_settings"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "show_pickup_items"

    const/4 v3, 0x1

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_12

    invoke-interface/range {p5 .. p5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v19

    :goto_6
    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_12

    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 205
    invoke-static {v1, v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;->locate(Ljava/lang/Object;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Pickup;

    move-result-object v2

    .line 206
    const-string v3, "live_sack"

    const-string v4, "Container"

    invoke-static {v1, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c

    if-nez v2, :cond_c

    goto :goto_6

    .line 207
    :cond_c
    if-nez v2, :cond_d

    invoke-static {v1, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->number(Ljava/lang/Object;Ljava/lang/String;)F

    move-result v3

    goto :goto_7

    :cond_d
    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Pickup;->x:F

    :goto_7
    if-nez v2, :cond_e

    invoke-static {v1, v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->number(Ljava/lang/Object;Ljava/lang/String;)F

    move-result v4

    goto :goto_8

    :cond_e
    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Pickup;->y:F

    .line 208
    :goto_8
    iget-object v5, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;->area:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;

    invoke-static {v5, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->room(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;FF)I

    move-result v5

    iget v6, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;->room:I

    if-eq v5, v6, :cond_f

    const/16 v6, 0xff

    goto :goto_6

    .line 209
    :cond_f
    if-nez v2, :cond_10

    invoke-static {v13, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->point(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;FF)Landroid/graphics/PointF;

    move-result-object v2

    goto :goto_9

    :cond_10
    iget-object v5, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;->rendered:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Rendered;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Pickup;->height:F

    invoke-virtual {v5, v3, v4, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Rendered;->point(FFF)Landroid/graphics/PointF;

    move-result-object v2

    .line 210
    :goto_9
    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;->isBag(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_11

    .line 211
    iget v3, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;->scale:F

    mul-float v20, v3, v16

    .line 212
    iget v3, v2, Landroid/graphics/PointF;->x:F

    mul-float v3, v3, v16

    add-float v5, v18, v3

    iget v2, v2, Landroid/graphics/PointF;->y:F

    mul-float v2, v2, v16

    add-float v6, v15, v2

    move-object v2, v11

    move-object/from16 v3, p1

    move-object v4, v14

    move-object/from16 v21, v9

    const/16 v9, 0xff

    move-object/from16 v22, v10

    move v10, v7

    move/from16 v7, v20

    invoke-static/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;->pulseRendered(Ljava/lang/Object;Landroid/view/View;Landroid/graphics/Canvas;Landroid/graphics/Paint;FFF)V

    .line 213
    goto :goto_a

    .line 214
    :cond_11
    move-object/from16 v21, v9

    move-object/from16 v22, v10

    const/16 v9, 0xff

    move v10, v7

    invoke-static {v9, v10, v8}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v14, v1}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v14, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 215
    iget v1, v2, Landroid/graphics/PointF;->x:F

    mul-float v1, v1, v16

    add-float v7, v18, v1

    iget v1, v2, Landroid/graphics/PointF;->y:F

    mul-float v1, v1, v16

    add-float v6, v15, v1

    invoke-virtual {v11}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x40e00000    # 7.0f

    mul-float/2addr v1, v2

    invoke-virtual {v0, v7, v6, v1, v14}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 217
    :goto_a
    move v6, v9

    move v7, v10

    move-object/from16 v9, v21

    move-object/from16 v10, v22

    goto/16 :goto_6

    .line 218
    :cond_12
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v14, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 219
    invoke-virtual {v11}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    move-object/from16 v2, p2

    invoke-static {v0, v2, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->legend(Landroid/graphics/Canvas;Landroid/graphics/RectF;F)V

    .line 220
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    const/4 v0, 0x1

    return v0

    .line 173
    :cond_13
    move-object v2, v8

    .line 174
    :goto_b
    const v1, -0x333334

    invoke-virtual {v14, v1}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {v11}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->scaledDensity:F

    const/high16 v3, 0x41600000    # 14.0f

    mul-float/2addr v1, v3

    invoke-virtual {v14, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v14, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 175
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->failure:Ljava/lang/String;

    if-nez v1, :cond_14

    const-string v1, "Loading original map..."

    goto :goto_c

    :cond_14
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->failure:Ljava/lang/String;

    :goto_c
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    invoke-virtual {v0, v1, v3, v2, v14}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x1

    return v0

    .line 221
    :catch_0
    move-exception v0

    const-string v1, "Bof3NativeMap"

    const-string v2, "Map rendering failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v1, 0x0

    return v1
.end method

.method public static drawArena(Landroid/view/View;Landroid/graphics/Canvas;IFF)Z
    .locals 3

    .line 233
    invoke-static {p0, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->request(Landroid/view/View;IFF)V

    sget-object p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->picture:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;

    .line 234
    if-eqz p0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;->area:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;->id:I

    if-ne v0, p2, :cond_1

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;->room:I

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;->area:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;

    invoke-static {v0, p3, p4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->room(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;FF)I

    move-result p3

    if-eq p2, p3, :cond_0

    goto :goto_0

    .line 235
    :cond_0
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2}, Landroid/graphics/Paint;-><init>()V

    const/4 p3, 0x7

    const/16 p4, 0x11

    const/4 v0, 0x2

    invoke-static {v0, p3, p4}, Landroid/graphics/Color;->rgb(III)I

    move-result p3

    invoke-virtual {p1, p3}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 236
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result p3

    int-to-float p3, p3

    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;->image:Landroid/graphics/Bitmap;

    invoke-virtual {p4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p4

    int-to-float p4, p4

    div-float/2addr p3, p4

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getHeight()I

    move-result p4

    int-to-float p4, p4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr p4, v0

    invoke-static {p3, p4}, Ljava/lang/Math;->max(FF)F

    move-result p3

    .line 237
    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;->image:Landroid/graphics/Bitmap;

    invoke-virtual {p4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p4

    int-to-float p4, p4

    mul-float/2addr p4, p3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, p3

    .line 238
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result p3

    int-to-float p3, p3

    sub-float/2addr p3, p4

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr p3, v1

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v2, v0

    mul-float/2addr v2, v1

    .line 239
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;->image:Landroid/graphics/Bitmap;

    new-instance v1, Landroid/graphics/RectF;

    add-float/2addr p4, p3

    add-float/2addr v0, v2

    invoke-direct {v1, p3, v2, p4, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 p3, 0x0

    invoke-virtual {p1, p0, p3, v1, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    const/4 p0, 0x1

    return p0

    .line 234
    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method private static get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 47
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

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    new-array v0, v1, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static half([BI)I
    .locals 1

    .line 55
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method private static height(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;FF)F
    .locals 6

    .line 61
    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->cell(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;FF)I

    move-result v0

    mul-int/lit8 v0, v0, 0x4

    add-int/lit8 v0, v0, 0x8

    float-to-double v1, p1

    invoke-static {v1, v2}, Ljava/lang/Math;->floor(D)D

    move-result-wide v1

    double-to-float v1, v1

    sub-float/2addr p1, v1

    float-to-double v1, p2

    invoke-static {v1, v2}, Ljava/lang/Math;->floor(D)D

    move-result-wide v1

    double-to-float v1, v1

    sub-float/2addr p2, v1

    .line 62
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;->grid:[B

    aget-byte v1, v1, v0

    int-to-float v1, v1

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float v3, v2, p1

    mul-float/2addr v1, v3

    sub-float/2addr v2, p2

    mul-float/2addr v1, v2

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;->grid:[B

    add-int/lit8 v5, v0, 0x1

    aget-byte v4, v4, v5

    int-to-float v4, v4

    mul-float/2addr v4, p1

    mul-float/2addr v4, v2

    add-float/2addr v1, v4

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;->grid:[B

    add-int/lit8 v4, v0, 0x2

    aget-byte v2, v2, v4

    int-to-float v2, v2

    mul-float/2addr v2, v3

    mul-float/2addr v2, p2

    add-float/2addr v1, v2

    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;->grid:[B

    add-int/lit8 v0, v0, 0x3

    aget-byte p0, p0, v0

    int-to-float p0, p0

    mul-float/2addr p0, p1

    mul-float/2addr p0, p2

    add-float/2addr v1, p0

    const/high16 p0, 0x40000000    # 2.0f

    mul-float/2addr v1, p0

    return v1
.end method

.method static synthetic lambda$collisionNavigation$1(Landroid/view/View;)V
    .locals 4

    .line 260
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    new-instance v1, Ljava/lang/String;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "rendering/markers.json"

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->read(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v2

    const-string v3, "UTF-8"

    invoke-direct {v1, v2, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->markers:Lorg/json/JSONObject;

    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 261
    goto :goto_0

    :catch_0
    move-exception p0

    const-string v0, "Bof3NativeMap"

    const-string v1, "Navigation unavailable"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 262
    :goto_0
    return-void
.end method

.method static synthetic lambda$drain$0(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Figure;)D
    .locals 2

    .line 153
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;->rendered:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Rendered;

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Figure;->x:F

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Figure;->y:F

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Figure;->height:F

    invoke-virtual {p0, v0, v1, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Rendered;->depth(FFF)F

    move-result p0

    float-to-double p0, p0

    return-wide p0
.end method

.method private static legend(Landroid/graphics/Canvas;Landroid/graphics/RectF;F)V
    .locals 7

    .line 287
    new-instance v6, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {v6, v0}, Landroid/graphics/Paint;-><init>(I)V

    const/4 v0, 0x7

    const/16 v1, 0x11

    const/4 v2, 0x2

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {v6, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 288
    iget v1, p1, Landroid/graphics/RectF;->left:F

    iget v0, p1, Landroid/graphics/RectF;->bottom:F

    const/high16 v2, 0x41900000    # 18.0f

    mul-float/2addr v2, p2

    sub-float v2, v0, v2

    iget v3, p1, Landroid/graphics/RectF;->right:F

    iget v4, p1, Landroid/graphics/RectF;->bottom:F

    move-object v0, p0

    move-object v5, v6

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 289
    const/16 v0, 0xdc

    const/16 v1, 0xe7

    const/16 v2, 0x54

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {v6, v0}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v0, 0x41200000    # 10.0f

    mul-float/2addr v0, p2

    invoke-virtual {v6, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 290
    iget v0, p1, Landroid/graphics/RectF;->left:F

    const/high16 v1, 0x40c00000    # 6.0f

    mul-float/2addr v1, p2

    add-float/2addr v0, v1

    iget p1, p1, Landroid/graphics/RectF;->bottom:F

    const/high16 v1, 0x40800000    # 4.0f

    mul-float/2addr p2, v1

    sub-float/2addr p1, p2

    const-string p2, "D Door/Exit   S Stairs   L Ladder"

    invoke-virtual {p0, p2, v0, p1, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 291
    return-void
.end method

.method private static navigation(Landroid/graphics/Canvas;Landroid/graphics/Paint;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;FFFF)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 242
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->markers:Lorg/json/JSONObject;

    if-nez v0, :cond_0

    return-void

    .line 243
    :cond_0
    iget-object v1, p2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;->area:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;->id:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 244
    :cond_1
    sget-object v1, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 v1, 0x41300000    # 11.0f

    mul-float/2addr p6, v1

    invoke-virtual {p1, p6}, Landroid/graphics/Paint;->setTextSize(F)V

    sget-object p6, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, p6}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 245
    const/4 p6, 0x0

    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge p6, v1, :cond_5

    .line 246
    invoke-virtual {v0, p6}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "x"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v2

    double-to-float v2, v2

    const-string v3, "y"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v3

    double-to-float v3, v3

    .line 247
    iget-object v4, p2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;->area:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;

    invoke-static {v4, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->room(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;FF)I

    move-result v4

    iget v5, p2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;->room:I

    if-eq v4, v5, :cond_2

    goto :goto_2

    .line 248
    :cond_2
    invoke-static {p2, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->point(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;FF)Landroid/graphics/PointF;

    move-result-object v2

    const-string v3, "kind"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 249
    const/16 v3, 0xdc

    const/16 v4, 0xe7

    const/16 v5, 0x54

    invoke-static {v5, v3, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-virtual {p1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 250
    const-string v3, "entrance"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    const-string v1, "D"

    goto :goto_1

    :cond_3
    const-string v3, "stairs"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const-string v1, "S"

    goto :goto_1

    :cond_4
    const-string v1, "L"

    .line 251
    :goto_1
    iget v3, v2, Landroid/graphics/PointF;->x:F

    mul-float/2addr v3, p5

    add-float/2addr v3, p3

    iget v2, v2, Landroid/graphics/PointF;->y:F

    mul-float/2addr v2, p5

    add-float/2addr v2, p4

    invoke-virtual {p0, v1, v3, v2, p1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 245
    :goto_2
    add-int/lit8 p6, p6, 0x1

    goto :goto_0

    .line 253
    :cond_5
    return-void
.end method

.method private static number(Ljava/lang/Object;Ljava/lang/String;)F
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 49
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    return p0
.end method

.method private static offset(FFFF)F
    .locals 2

    .line 293
    sub-float v0, p3, p2

    cmpg-float v1, p1, v0

    if-gtz v1, :cond_0

    sub-float/2addr v0, p1

    const/high16 p0, 0x3f000000    # 0.5f

    mul-float/2addr v0, p0

    add-float/2addr p2, v0

    goto :goto_0

    :cond_0
    sub-float/2addr p3, p1

    invoke-static {p2, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    invoke-static {p3, p0}, Ljava/lang/Math;->max(FF)F

    move-result p2

    :goto_0
    return p2
.end method

.method private static playerPulse(Landroid/view/View;Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;)V
    .locals 5

    .line 224
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 225
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    const-wide/16 v3, 0x578

    rem-long/2addr v1, v3

    long-to-float v1, v1

    const/high16 v2, 0x44af0000    # 1400.0f

    div-float/2addr v1, v2

    .line 226
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v2, 0x3fc00000    # 1.5f

    mul-float/2addr v2, v0

    invoke-virtual {p2, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 227
    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v2, v1

    const/high16 v3, 0x433e0000    # 190.0f

    mul-float/2addr v2, v3

    float-to-int v2, v2

    const/16 v3, 0xff

    const/16 v4, 0x46

    invoke-static {v2, v3, v4, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    invoke-virtual {p2, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 228
    invoke-virtual {p3}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    invoke-virtual {p3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    invoke-virtual {p3}, Landroid/graphics/RectF;->width()F

    move-result v4

    invoke-virtual {p3}, Landroid/graphics/RectF;->height()F

    move-result p3

    invoke-static {v4, p3}, Ljava/lang/Math;->max(FF)F

    move-result p3

    const v4, 0x3f0ccccd    # 0.55f

    mul-float/2addr p3, v4

    const/high16 v4, 0x41200000    # 10.0f

    mul-float/2addr v0, v4

    mul-float/2addr v0, v1

    add-float/2addr p3, v0

    invoke-virtual {p1, v2, v3, p3, p2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 229
    sget-object p1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 p1, -0x1

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 230
    invoke-virtual {p0}, Landroid/view/View;->postInvalidateOnAnimation()V

    .line 231
    return-void
.end method

.method private static point(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;FF)Landroid/graphics/PointF;
    .locals 4

    .line 65
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;->rendered:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Rendered;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;->rendered:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Rendered;

    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;->area:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;

    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->height(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;FF)F

    move-result p0

    invoke-virtual {v0, p1, p2, p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Rendered;->point(FFF)Landroid/graphics/PointF;

    move-result-object p0

    return-object p0

    .line 66
    :cond_0
    new-instance v0, Landroid/graphics/PointF;

    sub-float v1, p1, p2

    const/high16 v2, 0x41800000    # 16.0f

    mul-float/2addr v1, v2

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;->minX:F

    sub-float/2addr v1, v2

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;->scale:F

    mul-float/2addr v1, v2

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;->margin:F

    add-float/2addr v1, v2

    add-float v2, p1, p2

    const v3, 0x41333333    # 11.2f

    mul-float/2addr v2, v3

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;->area:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;

    .line 67
    invoke-static {v3, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->height(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;FF)F

    move-result p1

    sub-float/2addr v2, p1

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;->minY:F

    sub-float/2addr v2, p1

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;->scale:F

    mul-float/2addr v2, p1

    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;->margin:F

    add-float/2addr v2, p0

    invoke-direct {v0, v1, v2}, Landroid/graphics/PointF;-><init>(FF)V

    .line 66
    return-object v0
.end method

.method private static read(Landroid/content/Context;Ljava/lang/String;)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 51
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "games/breath_of_fire_iii/maps/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3MapPack;->open(Landroid/content/Context;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    :try_start_0
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 52
    const/16 v0, 0x2000

    :try_start_1
    new-array v0, v0, [B

    :goto_0
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-ltz v1, :cond_0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 53
    :try_start_2
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 52
    :cond_1
    return-object v0

    .line 51
    :catchall_0
    move-exception v0

    :try_start_3
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p1

    if-eqz p0, :cond_2

    :try_start_5
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_2
    throw p1
.end method

.method private static declared-synchronized request(Landroid/view/View;IFF)V
    .locals 7

    const-class v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;

    monitor-enter v0

    .line 70
    :try_start_0
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->area:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;

    .line 71
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-eqz v1, :cond_0

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;->id:I

    if-ne v3, p1, :cond_0

    invoke-static {v1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->room(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;FF)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    goto :goto_0

    :cond_0
    const-string v3, "*"

    :goto_0
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 72
    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->failedRequest:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v3, :cond_1

    monitor-exit v0

    return-void

    .line 73
    :cond_1
    :try_start_1
    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->failedRequest:Ljava/lang/String;

    const/4 v4, 0x0

    if-eqz v3, :cond_2

    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->failedRequest:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    sput-object v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->failure:Ljava/lang/String;

    .line 74
    :cond_2
    if-eqz v1, :cond_4

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;->id:I

    if-ne v2, p1, :cond_4

    .line 75
    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState;->frame:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;

    if-eqz v2, :cond_3

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->area:I

    if-eq v3, p1, :cond_3

    move-object v2, v4

    .line 76
    :cond_3
    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->pictures:Ljava/util/Map;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ":"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;->mesh:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;

    invoke-static {v1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->room(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;FF)I

    move-result v1

    invoke-static {v6, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry;->signature(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Mesh;ILcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;

    .line 77
    if-eqz v1, :cond_4

    .line 78
    sput-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->picture:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;

    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->prepared:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Prepared;

    .line 79
    if-eqz v2, :cond_4

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Prepared;->picture:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;

    if-ne v3, v1, :cond_4

    iget-object v1, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Prepared;->field:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;

    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState;->frame:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ne v1, v2, :cond_4

    monitor-exit v0

    return-void

    .line 82
    :cond_4
    :try_start_2
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Request;

    invoke-direct {v1, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Request;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$1;)V

    iput-object p0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Request;->view:Landroid/view/View;

    iput p1, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Request;->id:I

    iput p2, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Request;->x:F

    iput p3, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Request;->y:F

    sput-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->pending:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Request;

    .line 83
    sget-boolean p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->running:Z

    if-nez p0, :cond_5

    const/4 p0, 0x1

    sput-boolean p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->running:Z

    sget-object p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$$ExternalSyntheticLambda2;

    invoke-direct {p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$$ExternalSyntheticLambda2;-><init>()V

    invoke-interface {p0, p1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 84
    :cond_5
    monitor-exit v0

    return-void

    .line 69
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static room(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;FF)I
    .locals 3

    .line 59
    const/high16 v0, -0x40800000    # -1.0f

    cmpl-float v1, p1, v0

    if-nez v1, :cond_0

    cmpl-float v0, p2, v0

    if-nez v0, :cond_0

    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;->mainRoom:I

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;->grid:[B

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;->cols:I

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;->rows:I

    mul-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x4

    add-int/lit8 v1, v1, 0x8

    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->cell(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;FF)I

    move-result p0

    mul-int/lit8 p0, p0, 0x2

    add-int/2addr v1, p0

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->half([BI)I

    move-result p0

    :goto_0
    return p0
.end method
