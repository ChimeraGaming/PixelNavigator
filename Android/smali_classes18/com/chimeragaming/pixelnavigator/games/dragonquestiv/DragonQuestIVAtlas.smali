.class final Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;
.super Ljava/lang/Object;
.source "DragonQuestIVAtlas.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Tile;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$TileDrawing;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Sprite;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Drawing;
    }
.end annotation


# static fields
.field static final BASE:Ljava/lang/String; = "games/dragon_quest_iv/"

.field static final GAME:Ljava/lang/String; = "dragon_quest_iv"


# instance fields
.field final bitmaps:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field final context:Landroid/content/Context;

.field final fields:Lorg/json/JSONObject;

.field final global:Lorg/json/JSONObject;

.field final resolved:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Sprite;",
            ">;"
        }
    .end annotation
.end field

.field retained:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;

.field final sprites:Lorg/json/JSONObject;

.field final terrain:Lorg/json/JSONObject;

.field final worldScenes:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$1;

    const/16 v1, 0x20

    const/high16 v2, 0x3f400000    # 0.75f

    const/4 v3, 0x1

    invoke-direct {v0, p0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;IFZ)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;->bitmaps:Ljava/util/Map;

    .line 35
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$2;

    invoke-direct {v0, p0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$2;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;IFZ)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;->resolved:Ljava/util/Map;

    .line 40
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;->context:Landroid/content/Context;

    const-string p1, "maps/catalog.json"

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;->json(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "fields"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;->fields:Lorg/json/JSONObject;

    .line 41
    :try_start_0
    const-string p1, "maps/terrain/catalog.json"

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;->json(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    :goto_0
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;->terrain:Lorg/json/JSONObject;

    const-string p1, "sprites/catalog.json"

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;->json(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 42
    const-string v1, "sprites"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    iput-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;->sprites:Lorg/json/JSONObject;

    const-string v2, "global"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;->global:Lorg/json/JSONObject;

    .line 43
    :try_start_1
    const-string p1, "maps/world/catalog.json"

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;->json(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception p1

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 44
    :goto_1
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;->fields:Lorg/json/JSONObject;

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;->merge(Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;->sprites:Lorg/json/JSONObject;

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;->merge(Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    const-string v0, "scenes"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-nez v1, :cond_0

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    goto :goto_2

    :cond_0
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    :goto_2
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;->worldScenes:Lorg/json/JSONObject;

    .line 45
    return-void
.end method

.method static synthetic lambda$drawings$0(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Drawing;Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Drawing;)I
    .locals 0

    .line 110
    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Drawing;->depth:F

    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Drawing;->depth:F

    invoke-static {p1, p0}, Ljava/lang/Float;->compare(FF)I

    move-result p0

    return p0
.end method

.method static merge(Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 46
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Duplicate native atlas key"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    return-void
.end method


# virtual methods
.method bitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 53
    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;->bitmap(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method bitmap(Ljava/lang/String;I)Landroid/graphics/Bitmap;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 55
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "@"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;->bitmaps:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    if-eqz v1, :cond_0

    return-object v1

    .line 56
    :cond_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "games/dragon_quest_iv/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetOpener;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    .line 57
    :try_start_0
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v2, 0x0

    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    iput p2, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    sget-object p2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    iput-object p2, v1, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 58
    const/4 p2, 0x0

    invoke-static {p1, p2, v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p2

    if-eqz p2, :cond_2

    .line 59
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;->bitmaps:Ljava/util/Map;

    invoke-interface {v1, v0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 60
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 59
    :cond_1
    return-object p2

    .line 58
    :cond_2
    :try_start_1
    new-instance p2, Ljava/io/IOException;

    const-string v0, "Invalid native image"

    invoke-direct {p2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 56
    :catchall_0
    move-exception p2

    if-eqz p1, :cond_3

    :try_start_2
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_0
    throw p2
.end method

.method drawings(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;)Ljava/util/List;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Drawing;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 98
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 99
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->actors:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;

    .line 100
    iget-boolean v3, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->hidden:Z

    if-eqz v3, :cond_1

    goto :goto_0

    .line 101
    :cond_1
    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->fieldKey:Ljava/lang/String;

    invoke-virtual {p0, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;->sprite(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Sprite;

    move-result-object v3

    if-nez v3, :cond_2

    goto :goto_0

    .line 102
    :cond_2
    iget v4, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Sprite;->directions:I

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-ne v4, v6, :cond_3

    move v4, v5

    goto :goto_1

    :cond_3
    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->angle:I

    neg-int v4, v4

    const/16 v7, 0x800

    iget v8, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Sprite;->directions:I

    div-int/2addr v7, v8

    add-int/2addr v4, v7

    const/16 v7, 0x1000

    invoke-static {v4, v7}, Ljava/lang/Math;->floorMod(II)I

    move-result v4

    iget v8, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Sprite;->directions:I

    div-int/2addr v7, v8

    div-int/2addr v4, v7

    .line 103
    :goto_1
    const/4 v7, 0x4

    mul-int/2addr v4, v7

    iget v8, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->phase:I

    add-int/2addr v4, v8

    iget-object v8, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Sprite;->frames:[[I

    aget-object v4, v8, v4

    .line 104
    iget v8, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->scaleX:I

    int-to-float v8, v8

    const/high16 v9, 0x45800000    # 4096.0f

    div-float/2addr v8, v9

    iget v10, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->scaleY:I

    int-to-float v10, v10

    div-float/2addr v10, v9

    .line 105
    iget v9, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->x:I

    int-to-float v9, v9

    aget v7, v4, v7

    int-to-float v7, v7

    mul-float/2addr v7, v8

    add-float/2addr v9, v7

    invoke-virtual {p2, v9}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;->x(F)F

    move-result v7

    iget v9, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->y:I

    int-to-float v9, v9

    const/4 v11, 0x5

    aget v11, v4, v11

    int-to-float v11, v11

    mul-float/2addr v11, v10

    add-float/2addr v9, v11

    iget v11, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->z:I

    int-to-float v11, v11

    invoke-virtual {p2, v9, v11}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;->y(FF)F

    move-result v9

    .line 106
    new-instance v11, Landroid/graphics/RectF;

    const/4 v12, 0x6

    aget v12, v4, v12

    int-to-float v12, v12

    mul-float/2addr v12, v8

    iget v8, p2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;->scale:F

    mul-float/2addr v12, v8

    add-float/2addr v12, v7

    const/4 v8, 0x7

    aget v8, v4, v8

    int-to-float v8, v8

    mul-float/2addr v8, v10

    const/high16 v10, 0x3f400000    # 0.75f

    mul-float/2addr v8, v10

    iget v10, p2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;->scale:F

    mul-float/2addr v8, v10

    add-float/2addr v8, v9

    invoke-direct {v11, v7, v9, v12, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 107
    iget v7, v11, Landroid/graphics/RectF;->right:F

    const/4 v8, 0x0

    cmpg-float v7, v7, v8

    if-ltz v7, :cond_0

    iget v7, v11, Landroid/graphics/RectF;->left:F

    iget v9, p2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;->width:I

    int-to-float v9, v9

    cmpl-float v7, v7, v9

    if-gtz v7, :cond_0

    iget v7, v11, Landroid/graphics/RectF;->bottom:F

    cmpg-float v7, v7, v8

    if-ltz v7, :cond_0

    iget v7, v11, Landroid/graphics/RectF;->top:F

    iget v8, p2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;->height:I

    int-to-float v8, v8

    cmpl-float v7, v7, v8

    if-lez v7, :cond_4

    goto/16 :goto_0

    .line 108
    :cond_4
    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Drawing;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Sprite;->image:Landroid/graphics/Bitmap;

    new-instance v8, Landroid/graphics/Rect;

    aget v9, v4, v5

    aget v10, v4, v6

    aget v5, v4, v5

    const/4 v12, 0x2

    aget v12, v4, v12

    add-int/2addr v5, v12

    aget v6, v4, v6

    const/4 v12, 0x3

    aget v4, v4, v12

    add-int/2addr v6, v4

    invoke-direct {v8, v9, v10, v5, v6}, Landroid/graphics/Rect;-><init>(IIII)V

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->z:I

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->y:I

    add-int/2addr v4, v2

    int-to-float v2, v4

    invoke-direct {v7, v3, v8, v11, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Drawing;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;F)V

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 109
    goto/16 :goto_0

    .line 110
    :cond_5
    new-instance p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$$ExternalSyntheticLambda0;

    invoke-direct {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v0, p1}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    return-object v0
.end method

.method json(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 48
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "games/dragon_quest_iv/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetOpener;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 49
    const/16 v1, 0x4000

    :try_start_1
    new-array v1, v1, [B

    :goto_0
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 50
    :cond_0
    new-instance v1, Lorg/json/JSONObject;

    new-instance v2, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v3, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 51
    :try_start_2
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 50
    :cond_1
    return-object v1

    .line 48
    :catchall_0
    move-exception v1

    :try_start_3
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception v0

    if-eqz p1, :cond_2

    :try_start_5
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p1

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_2
    throw v0
.end method

.method map(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 63
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;->fields:Lorg/json/JSONObject;

    move-object/from16 v2, p1

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->fieldKey:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return-object v2

    .line 64
    :cond_0
    const-string v3, "geometry"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;->retained:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;

    if-eqz v1, :cond_1

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;->retained:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;->key:Ljava/lang/String;

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;->retained:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;

    return-object v1

    .line 65
    :cond_1
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;->terrain:Lorg/json/JSONObject;

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-nez v1, :cond_2

    return-object v2

    .line 66
    :cond_2
    const-string v2, "pixels"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    const-string v3, "origin"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    .line 67
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    const-string v4, "tiles"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    .line 68
    const-string v6, "file"

    const/4 v8, 0x0

    if-eqz v4, :cond_3

    move v9, v8

    :goto_0
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v10

    if-ge v9, v10, :cond_4

    invoke-virtual {v4, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    new-instance v15, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Tile;

    invoke-virtual {v10, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const-string v12, "x"

    invoke-virtual {v10, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v14

    const-string v12, "y"

    invoke-virtual {v10, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v16

    const-string v12, "width"

    invoke-virtual {v10, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v17

    const-string v12, "height"

    invoke-virtual {v10, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v10

    move-object v12, v15

    move-object v7, v15

    move/from16 v15, v16

    move/from16 v16, v17

    move/from16 v17, v10

    invoke-direct/range {v12 .. v17}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Tile;-><init>(Ljava/lang/String;IIII)V

    invoke-interface {v11, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    .line 69
    :cond_3
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Tile;

    invoke-virtual {v1, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v2, v8}, Lorg/json/JSONArray;->getInt(I)I

    move-result v16

    const/4 v6, 0x1

    invoke-virtual {v2, v6}, Lorg/json/JSONArray;->getInt(I)I

    move-result v17

    const/4 v14, 0x0

    const/4 v15, 0x0

    move-object v12, v4

    invoke-direct/range {v12 .. v17}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Tile;-><init>(Ljava/lang/String;IIII)V

    invoke-interface {v11, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 70
    :cond_4
    new-instance v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;

    invoke-virtual {v2, v8}, Lorg/json/JSONArray;->getInt(I)I

    move-result v6

    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->getInt(I)I

    move-result v7

    invoke-virtual {v3, v8}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v8

    double-to-float v8, v8

    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v2

    double-to-float v9, v2

    const-string v2, "projectionScale"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v1

    double-to-float v10, v1

    move-object v4, v12

    invoke-direct/range {v4 .. v11}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;-><init>(Ljava/lang/String;IIFFFLjava/util/List;)V

    iput-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;->retained:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;

    .line 71
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;->retained:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;

    return-object v1
.end method

.method prepareViewport(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;Landroid/graphics/RectF;F)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 74
    const/4 v0, 0x1

    :goto_0
    const/16 v1, 0x40

    if-ge v0, v1, :cond_0

    mul-int/lit8 v1, v0, 0x2

    int-to-float v2, v1

    mul-float/2addr v2, p3

    const/high16 v3, 0x3f800000    # 1.0f

    cmpg-float v2, v2, v3

    if-gtz v2, :cond_0

    move v0, v1

    goto :goto_0

    .line 75
    :cond_0
    new-instance p3, Landroid/graphics/RectF;

    invoke-direct {p3, p2}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    const/high16 p2, -0x3b800000    # -1024.0f

    invoke-virtual {p3, p2, p2}, Landroid/graphics/RectF;->inset(FF)V

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 76
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;->tiles:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Tile;

    new-instance v3, Landroid/graphics/RectF;

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Tile;->x:I

    int-to-float v4, v4

    iget v5, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Tile;->y:I

    int-to-float v5, v5

    iget v6, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Tile;->x:I

    iget v7, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Tile;->width:I

    add-int/2addr v6, v7

    int-to-float v6, v6

    iget v7, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Tile;->y:I

    iget v8, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Tile;->height:I

    add-int/2addr v7, v8

    int-to-float v7, v7

    invoke-direct {v3, v4, v5, v6, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 77
    invoke-static {p3, v3}, Landroid/graphics/RectF;->intersects(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    move-result v4

    if-nez v4, :cond_1

    goto :goto_1

    :cond_1
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$TileDrawing;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Tile;->file:Ljava/lang/String;

    invoke-virtual {p0, v2, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;->bitmap(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-direct {v4, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$TileDrawing;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/RectF;)V

    invoke-interface {p2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 78
    :cond_2
    iput-object p2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;->visible:Ljava/util/List;

    .line 79
    return-void
.end method

.method sprite(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Sprite;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 81
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->source:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$SpriteSource;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 82
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ":"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->graphic:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->source:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$SpriteSource;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$SpriteSource;->paletteSha256:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->source:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$SpriteSource;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$SpriteSource;->frameFingerprintSha256:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 83
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;->resolved:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Sprite;

    if-eqz v2, :cond_1

    return-object v2

    .line 84
    :cond_1
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;->fields:Lorg/json/JSONObject;

    invoke-virtual {v2, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    if-nez p2, :cond_2

    move-object p2, v1

    goto :goto_0

    :cond_2
    const-string v2, "sprites"

    invoke-virtual {p2, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->graphic:I

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p2

    .line 85
    :goto_0
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const/4 v3, 0x0

    if-eqz p2, :cond_3

    move v4, v3

    :goto_1
    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_3

    invoke-virtual {p2, v4}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 86
    :cond_3
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;->global:Lorg/json/JSONObject;

    iget v4, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->graphic:I

    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, ""

    invoke-virtual {p2, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_4

    invoke-interface {v2, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4

    invoke-interface {v2, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 87
    :cond_4
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_2
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 88
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;->sprites:Lorg/json/JSONObject;

    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v4, "paletteSha256"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->source:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$SpriteSource;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$SpriteSource;->paletteSha256:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    goto :goto_2

    .line 89
    :cond_5
    const-string v4, "frameFingerprints"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    .line 90
    move v5, v3

    :goto_3
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_7

    invoke-virtual {v4, v5}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v6

    iget-object v7, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->source:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$SpriteSource;

    iget-object v7, v7, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$SpriteSource;->frameFingerprintSha256:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6

    const/4 v4, 0x1

    goto :goto_4

    :cond_6
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    :cond_7
    move v4, v3

    .line 91
    :goto_4
    if-nez v4, :cond_8

    goto :goto_2

    .line 92
    :cond_8
    new-instance p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Sprite;

    const-string p2, "file"

    invoke-virtual {v2, p2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;->bitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p2

    const-string v1, "directions"

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v1

    const-string v3, "frames"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    invoke-direct {p1, p2, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Sprite;-><init>(Landroid/graphics/Bitmap;ILorg/json/JSONArray;)V

    .line 93
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;->resolved:Ljava/util/Map;

    invoke-interface {p2, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1

    .line 95
    :cond_9
    return-object v1
.end method
