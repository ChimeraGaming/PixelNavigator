.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;
.super Ljava/lang/Object;
.source "Bof3Pickups.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Sprite;,
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Pickup;
    }
.end annotation


# static fields
.field private static volatile banks:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private static volatile itemSprites:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Sprite;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sack:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Sprite;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 13
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;->banks:Ljava/util/Map;

    .line 14
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;->itemSprites:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static active(I)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Pickup;",
            ">;"
        }
    .end annotation

    .line 69
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState;->frame:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 70
    if-eqz v0, :cond_1

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->area:I

    if-ne v2, p0, :cond_1

    const/4 p0, 0x0

    :goto_0
    const/16 v2, 0x22

    if-ge p0, v2, :cond_1

    invoke-static {v0, p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;->at(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;I)Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Pickup;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    .line 71
    :cond_1
    return-object v1
.end method

.method public static at(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;I)Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Pickup;
    .locals 7

    .line 58
    const/4 v0, 0x0

    if-eqz p0, :cond_6

    if-ltz p1, :cond_6

    const/16 v1, 0x22

    if-lt p1, v1, :cond_0

    goto/16 :goto_2

    .line 59
    :cond_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->objects:[B

    mul-int/lit16 v2, p1, 0x98

    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;->banks:Ljava/util/Map;

    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->area:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v3, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Set;

    .line 60
    array-length v3, v1

    add-int/lit16 v4, v2, 0x98

    if-lt v3, v4, :cond_5

    aget-byte v3, v1, v2

    and-int/lit8 v3, v3, 0x41

    const/4 v4, 0x1

    if-ne v3, v4, :cond_5

    if-nez p0, :cond_1

    goto :goto_1

    .line 61
    :cond_1
    add-int/lit8 v3, v2, 0x2c

    invoke-static {v1, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState;->half([BI)I

    move-result v3

    .line 62
    add-int/lit8 v4, v2, 0x54

    invoke-static {v1, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState;->word([BI)I

    move-result v4

    add-int/lit8 v5, v2, 0x5a

    invoke-static {v1, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState;->half([BI)I

    move-result v5

    add-int/2addr v4, v5

    const v5, -0x7ff2c800

    sub-int/2addr v4, v5

    .line 63
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, ":"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p0, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    return-object v0

    .line 64
    :cond_2
    add-int/lit8 p0, v2, 0x34

    invoke-static {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState;->word([BI)I

    move-result p0

    int-to-float p0, p0

    const/high16 v3, 0x47800000    # 65536.0f

    div-float/2addr p0, v3

    add-int/lit8 v4, v2, 0x38

    invoke-static {v1, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState;->word([BI)I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v3

    .line 65
    const/4 v5, 0x0

    cmpg-float v6, p0, v5

    if-ltz v6, :cond_4

    cmpg-float v5, v4, v5

    if-ltz v5, :cond_4

    const/high16 v5, 0x43800000    # 256.0f

    cmpl-float v6, p0, v5

    if-gez v6, :cond_4

    cmpl-float v5, v4, v5

    if-ltz v5, :cond_3

    goto :goto_0

    .line 66
    :cond_3
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Pickup;

    add-int/lit8 v2, v2, 0x3c

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState;->word([BI)I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v3

    const/high16 v2, 0x41800000    # 16.0f

    div-float/2addr v1, v2

    invoke-direct {v0, p1, p0, v4, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Pickup;-><init>(IFFF)V

    return-object v0

    .line 65
    :cond_4
    :goto_0
    return-object v0

    .line 60
    :cond_5
    :goto_1
    return-object v0

    .line 58
    :cond_6
    :goto_2
    return-object v0
.end method

.method public static drawCollision(Ljava/lang/Object;Landroid/graphics/Canvas;Ljava/lang/Object;Ljava/lang/Object;Ljava/util/List;)V
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Landroid/graphics/Canvas;",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            "Ljava/util/List<",
            "*>;)V"
        }
    .end annotation

    .line 106
    move-object/from16 v0, p2

    move-object/from16 v1, p3

    move-object/from16 v6, p0

    check-cast v6, Landroid/view/View;

    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;->sack:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Sprite;

    if-eqz v2, :cond_8

    invoke-virtual {v6}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "pixelnavigator_settings"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "show_pickup_items"

    const/4 v5, 0x1

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_0

    goto/16 :goto_6

    .line 108
    :cond_0
    :try_start_0
    const-string v2, "AreaId"

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;->number(Ljava/lang/Object;Ljava/lang/String;)F

    move-result v2

    float-to-int v2, v2

    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState;->frame:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;

    if-eqz v3, :cond_1

    iget v8, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->area:I

    if-eq v8, v2, :cond_1

    const/4 v8, 0x0

    goto :goto_0

    .line 109
    :cond_1
    move-object v8, v3

    :goto_0
    const-string v2, "PixelsPerCell"

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;->number(Ljava/lang/Object;Ljava/lang/String;)F

    move-result v2

    const-string v3, "Scale"

    invoke-static {v1, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;->number(Ljava/lang/Object;Ljava/lang/String;)F

    move-result v3

    mul-float v9, v2, v3

    invoke-virtual {v6}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v10, v2, Landroid/util/DisplayMetrics;->density:F

    .line 110
    const-string v2, "Left"

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;->number(Ljava/lang/Object;Ljava/lang/String;)F

    move-result v11

    const-string v2, "Top"

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;->number(Ljava/lang/Object;Ljava/lang/String;)F

    move-result v12

    const-string v1, "OriginX"

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;->number(Ljava/lang/Object;Ljava/lang/String;)F

    move-result v13

    const-string v1, "OriginY"

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;->number(Ljava/lang/Object;Ljava/lang/String;)F

    move-result v14

    .line 111
    new-instance v15, Landroid/graphics/Paint;

    invoke-direct {v15, v5}, Landroid/graphics/Paint;-><init>(I)V

    invoke-virtual {v15, v4}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 112
    invoke-interface/range {p4 .. p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_1
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 113
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;->isBag(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    :goto_2
    goto :goto_1

    :cond_2
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;->sprite(Ljava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Sprite;

    move-result-object v5

    if-nez v5, :cond_3

    goto :goto_2

    :cond_3
    invoke-static {v0, v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;->locate(Ljava/lang/Object;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Pickup;

    move-result-object v1

    .line 114
    const-string v2, "live_sack"

    const-string v3, "Container"

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    if-nez v1, :cond_4

    goto :goto_1

    .line 115
    :cond_4
    if-nez v1, :cond_5

    const-string v2, "X"

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;->number(Ljava/lang/Object;Ljava/lang/String;)F

    move-result v2

    goto :goto_3

    :cond_5
    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Pickup;->x:F

    :goto_3
    if-nez v1, :cond_6

    const-string v1, "Y"

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;->number(Ljava/lang/Object;Ljava/lang/String;)F

    move-result v0

    goto :goto_4

    :cond_6
    iget v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Pickup;->y:F

    .line 116
    :goto_4
    sub-float/2addr v2, v13

    mul-float/2addr v2, v9

    add-float/2addr v2, v11

    sub-float/2addr v0, v14

    mul-float/2addr v0, v9

    add-float/2addr v0, v12

    .line 117
    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr v1, v10

    const/high16 v3, 0x41000000    # 8.0f

    div-float v3, v9, v3

    invoke-static {v1, v3}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v10, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 118
    new-instance v4, Landroid/graphics/RectF;

    iget v3, v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Sprite;->originX:F

    mul-float/2addr v3, v1

    sub-float v3, v2, v3

    iget v7, v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Sprite;->originY:F

    mul-float/2addr v7, v1

    sub-float v7, v0, v7

    move-object/from16 v17, v8

    iget-object v8, v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Sprite;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    int-to-float v8, v8

    move/from16 v18, v9

    iget v9, v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Sprite;->originX:F

    sub-float/2addr v8, v9

    mul-float/2addr v8, v1

    add-float/2addr v2, v8

    iget-object v8, v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Sprite;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    int-to-float v8, v8

    iget v9, v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Sprite;->originY:F

    sub-float/2addr v8, v9

    mul-float/2addr v8, v1

    add-float/2addr v0, v8

    invoke-direct {v4, v3, v7, v2, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 119
    invoke-virtual {v4}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v7

    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v0

    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const v1, 0x3f19999a    # 0.6f

    mul-float v8, v0, v1

    move-object v0, v6

    move-object/from16 v1, p1

    move-object v2, v15

    move-object v9, v4

    move v4, v7

    move-object v7, v5

    move v5, v8

    invoke-static/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;->pulse(Landroid/view/View;Landroid/graphics/Canvas;Landroid/graphics/Paint;FFF)V

    .line 120
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Sprite;->image:Landroid/graphics/Bitmap;

    move-object/from16 v1, p1

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2, v9, v15}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 121
    move-object/from16 v8, v17

    move/from16 v9, v18

    goto/16 :goto_1

    .line 122
    :cond_7
    goto :goto_5

    :catch_0
    move-exception v0

    const-string v1, "Bof3Pickups"

    const-string v2, "Collision item sprites failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 123
    :goto_5
    return-void

    .line 106
    :cond_8
    :goto_6
    return-void
.end method

.method private static get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 50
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

.method public static isBag(Ljava/lang/Object;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 74
    const-string v0, "Container"

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    const-string v0, "sack"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "live_sack"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public static isSack(Ljava/lang/Object;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 41
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;->sprite(Ljava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Sprite;

    move-result-object p0

    if-eqz p0, :cond_0

    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Sprite;->key:I

    const/16 v0, 0x4f

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static load(Landroid/content/Context;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 20
    new-instance v0, Lorg/json/JSONObject;

    new-instance v1, Ljava/lang/String;

    const-string v2, "items/live_pickups.json"

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;->read(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v2

    const-string v3, "UTF-8"

    invoke-direct {v1, v2, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 21
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    const-string v2, "areas"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 22
    const/4 v3, 0x0

    move v4, v3

    :goto_0
    const/16 v5, 0xc8

    if-ge v4, v5, :cond_1

    .line 23
    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    .line 24
    move v7, v3

    :goto_1
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v7, v8, :cond_0

    invoke-virtual {v6, v7}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v5, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_0
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v1, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 22
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 26
    :cond_1
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    const-string v4, "items"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-virtual {v4}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v5

    .line 27
    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    invoke-static {p0, v7, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;->sprite(Landroid/content/Context;Lorg/json/JSONObject;Ljava/util/Map;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Sprite;

    move-result-object v7

    invoke-interface {v3, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    .line 28
    :cond_2
    const-string v4, "sprite"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {p0, v0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;->sprite(Landroid/content/Context;Lorg/json/JSONObject;Ljava/util/Map;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Sprite;

    move-result-object p0

    sput-object p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;->sack:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Sprite;

    invoke-static {v3}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p0

    sput-object p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;->itemSprites:Ljava/util/Map;

    invoke-static {v1}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p0

    sput-object p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;->banks:Ljava/util/Map;

    .line 29
    return-void
.end method

.method public static locate(Ljava/lang/Object;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Pickup;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 82
    const/4 v0, 0x0

    if-eqz p1, :cond_6

    const-string v1, "AreaId"

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;->number(Ljava/lang/Object;Ljava/lang/String;)F

    move-result v1

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->area:I

    int-to-float v2, v2

    cmpl-float v1, v1, v2

    if-eqz v1, :cond_0

    goto :goto_1

    .line 83
    :cond_0
    const-string v1, "sack"

    const-string v2, "Container"

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/16 v3, 0x22

    if-eqz v1, :cond_3

    .line 84
    const/4 v1, 0x0

    :goto_0
    if-ge v1, v3, :cond_2

    .line 85
    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;->at(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;I)Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Pickup;

    move-result-object v2

    .line 86
    if-eqz v2, :cond_1

    const-string v4, "X"

    invoke-static {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;->number(Ljava/lang/Object;Ljava/lang/String;)F

    move-result v4

    iget v5, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Pickup;->x:F

    sub-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const/high16 v5, 0x3f800000    # 1.0f

    cmpg-float v4, v4, v5

    if-gez v4, :cond_1

    const-string v4, "Y"

    invoke-static {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;->number(Ljava/lang/Object;Ljava/lang/String;)F

    move-result v4

    iget v6, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Pickup;->y:F

    sub-float/2addr v4, v6

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    cmpg-float v4, v4, v5

    if-gez v4, :cond_1

    return-object v2

    .line 84
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 88
    :cond_2
    return-object v0

    .line 90
    :cond_3
    const-string v1, "live_sack"

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return-object v0

    .line 92
    :cond_4
    const-string v1, "StateIndex"

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    neg-int p0, p0

    add-int/lit8 p0, p0, -0x2

    .line 93
    if-ltz p0, :cond_5

    div-int/lit8 v1, p0, 0x22

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->entry:I

    if-ne v1, v2, :cond_5

    rem-int/2addr p0, v3

    invoke-static {p1, p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;->at(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;I)Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Pickup;

    move-result-object v0

    :cond_5
    return-object v0

    .line 82
    :cond_6
    :goto_1
    return-object v0
.end method

.method private static number(Ljava/lang/Object;Ljava/lang/String;)F
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 52
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    return p0
.end method

.method public static pulse(Landroid/view/View;Landroid/graphics/Canvas;Landroid/graphics/Paint;FFF)V
    .locals 6

    .line 96
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    const-wide/16 v3, 0x4b0

    rem-long/2addr v1, v3

    long-to-float v1, v1

    const/high16 v2, 0x44960000    # 1200.0f

    div-float/2addr v1, v2

    .line 97
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v2, v0

    invoke-virtual {p2, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v2, v1

    const/high16 v3, 0x435c0000    # 220.0f

    mul-float/2addr v2, v3

    float-to-int v2, v2

    const/16 v3, 0xc4

    const/16 v4, 0x26

    const/16 v5, 0xff

    invoke-static {v2, v5, v3, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    invoke-virtual {p2, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 98
    const/high16 v2, 0x41000000    # 8.0f

    mul-float/2addr v0, v2

    mul-float/2addr v0, v1

    add-float/2addr p5, v0

    invoke-virtual {p1, p3, p4, p5, p2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    sget-object p1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 p1, -0x1

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p0}, Landroid/view/View;->postInvalidateOnAnimation()V

    .line 99
    return-void
.end method

.method public static pulseRendered(Ljava/lang/Object;Landroid/view/View;Landroid/graphics/Canvas;Landroid/graphics/Paint;FFF)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 101
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;->sprite(Ljava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Sprite;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    .line 102
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Sprite;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v0, v1

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Sprite;->originX:F

    sub-float/2addr v0, v2

    mul-float/2addr v0, p6

    add-float v5, p4, v0

    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Sprite;->image:Landroid/graphics/Bitmap;

    invoke-virtual {p4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p4

    int-to-float p4, p4

    mul-float/2addr p4, v1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Sprite;->originY:F

    sub-float/2addr p4, v0

    mul-float/2addr p4, p6

    add-float v6, p5, p4

    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Sprite;->image:Landroid/graphics/Bitmap;

    .line 103
    invoke-virtual {p4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p4

    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Sprite;->image:Landroid/graphics/Bitmap;

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p0

    invoke-static {p4, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    int-to-float p0, p0

    const p4, 0x3f19999a    # 0.6f

    mul-float/2addr p0, p4

    mul-float/2addr p0, p6

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p4

    invoke-virtual {p4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p4

    iget p4, p4, Landroid/util/DisplayMetrics;->density:F

    const/high16 p5, 0x40e00000    # 7.0f

    mul-float/2addr p4, p5

    invoke-static {p0, p4}, Ljava/lang/Math;->max(FF)F

    move-result v7

    .line 102
    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    invoke-static/range {v2 .. v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;->pulse(Landroid/view/View;Landroid/graphics/Canvas;Landroid/graphics/Paint;FFF)V

    .line 104
    return-void
.end method

.method private static read(Landroid/content/Context;Ljava/lang/String;)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 44
    const-string v0, "maps/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3MapPack;->open(Landroid/content/Context;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "games/breath_of_fire_iii/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 45
    :goto_0
    :try_start_0
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 46
    const/16 v0, 0x2000

    :try_start_1
    new-array v0, v0, [B

    :goto_1
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_1

    :cond_1
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 47
    :try_start_2
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 46
    :cond_2
    return-object v0

    .line 44
    :catchall_0
    move-exception v0

    :try_start_3
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p1

    if-eqz p0, :cond_3

    :try_start_5
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_3
    throw p1
.end method

.method private static sprite(Landroid/content/Context;Lorg/json/JSONObject;Ljava/util/Map;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Sprite;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lorg/json/JSONObject;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Sprite;",
            ">;)",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Sprite;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 31
    const-string v0, "file"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Sprite;

    if-eqz v1, :cond_0

    return-object v1

    .line 32
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "maps/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;->read(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object p0

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Sprite;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Sprite;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$1;)V

    const/4 v2, 0x0

    array-length v3, p0

    invoke-static {p0, v2, v3}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object p0

    iput-object p0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Sprite;->image:Landroid/graphics/Bitmap;

    .line 33
    iget-object p0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Sprite;->image:Landroid/graphics/Bitmap;

    if-eqz p0, :cond_1

    .line 34
    const-string p0, "originX"

    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v2

    double-to-float p0, v2

    iput p0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Sprite;->originX:F

    const-string p0, "originY"

    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v2

    double-to-float p0, v2

    iput p0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Sprite;->originY:F

    const-string p0, "key"

    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p0

    iput p0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Sprite;->key:I

    invoke-interface {p2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v1

    .line 33
    :cond_1
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Original item sprite unavailable"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static sprite(Ljava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Sprite;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 37
    const-string v0, "Container"

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "live_sack"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;->sack:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Sprite;

    return-object p0

    .line 38
    :cond_0
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;->itemSprites:Ljava/util/Map;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AreaId"

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "X"

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "Y"

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "Name"

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Sprite;

    return-object p0
.end method

.method public static withoutBags(Ljava/util/List;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "*>;)",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 77
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 78
    :try_start_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;->isBag(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 79
    :cond_1
    return-object v0

    :catch_0
    move-exception p0

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method
