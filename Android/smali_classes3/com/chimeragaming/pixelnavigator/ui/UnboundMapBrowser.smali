.class public final Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;
.super Ljava/lang/Object;
.source "UnboundMapBrowser.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;,
        Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$Target;
    }
.end annotation


# static fields
.field private static final ROOT:Ljava/lang/String; = "com.chimeragaming.pixelnavigator.games.pokemonunbound."

.field private static final states:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/view/View;",
            "Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 14
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->states:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 34
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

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

.method public static cancel(Landroid/view/View;)V
    .locals 1

    .line 41
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->states:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;

    if-eqz p0, :cond_0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->reset(Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;)V

    :cond_0
    return-void
.end method

.method private static clamp(Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;)V
    .locals 5

    .line 160
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->preview:Ljava/lang/Object;

    if-nez v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->preview:Ljava/lang/Object;

    const-string v1, "getBitmap"

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->viewport:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->viewport:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v1

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->zoom:F

    mul-float/2addr v2, v3

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->viewport:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    sub-float/2addr v2, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    const/4 v4, 0x0

    invoke-static {v4, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, v1

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->zoom:F

    mul-float/2addr v0, v1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->viewport:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    sub-float/2addr v0, v1

    div-float/2addr v0, v3

    invoke-static {v4, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    neg-float v1, v2

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->panX:F

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->panX:F

    neg-float v1, v0

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->panY:F

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->panY:F
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 161
    :goto_0
    return-void
.end method

.method private static distance(Landroid/view/MotionEvent;)F
    .locals 5

    .line 158
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v3

    sub-float/2addr v1, v3

    float-to-double v3, v1

    invoke-virtual {p0, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    invoke-virtual {p0, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result p0

    sub-float/2addr v0, p0

    float-to-double v0, v0

    invoke-static {v3, v4, v0, v1}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v0

    double-to-float p0, v0

    :goto_0
    return p0
.end method

.method public static draw(Landroid/view/View;Landroid/graphics/Canvas;Ljava/lang/Object;)Z
    .locals 19

    .line 70
    move-object/from16 v0, p0

    move-object/from16 v8, p1

    move-object/from16 v1, p2

    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->state(Landroid/view/View;)Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;

    move-result-object v9

    if-eqz v1, :cond_0

    iput-object v1, v9, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->live:Ljava/lang/Object;

    .line 71
    :cond_0
    iget-object v2, v9, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->current:Ljava/lang/String;

    const/4 v10, 0x0

    if-nez v2, :cond_1

    return v10

    .line 73
    :cond_1
    const-string v11, "UnboundMapBrowser"

    if-eqz v1, :cond_2

    :try_start_0
    invoke-static/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->position(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, v9, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->baseline:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v0, "Return to live map after character position changed"

    invoke-static {v11, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v9}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->reset(Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;)V

    return v10

    .line 74
    :cond_2
    const-string v1, "possibleCatchesPanel"

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->hide()V

    .line 75
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v12, v1, Landroid/util/DisplayMetrics;->density:F

    .line 76
    iget-object v1, v9, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->viewport:Landroid/graphics/RectF;

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getHeight()I

    move-result v3

    int-to-float v3, v3

    const/4 v13, 0x0

    invoke-virtual {v1, v13, v13, v2, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 77
    iget-object v1, v9, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->targets:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    new-instance v14, Landroid/graphics/Paint;

    invoke-direct {v14}, Landroid/graphics/Paint;-><init>()V

    invoke-virtual {v14, v10}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 78
    iget-object v1, v9, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->preview:Ljava/lang/Object;

    const/high16 v15, 0x40000000    # 2.0f

    if-eqz v1, :cond_4

    .line 79
    iget-object v1, v9, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->preview:Ljava/lang/Object;

    const-string v2, "getBitmap"

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    .line 80
    iget-object v2, v9, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->viewport:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    iget-object v3, v9, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->viewport:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    iget v3, v9, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->zoom:F

    mul-float v16, v2, v3

    .line 81
    iget-object v2, v9, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->viewport:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float v3, v3, v16

    div-float/2addr v3, v15

    sub-float/2addr v2, v3

    iget v3, v9, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->panX:F

    add-float v7, v2, v3

    iget-object v2, v9, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->viewport:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float v3, v3, v16

    div-float/2addr v3, v15

    sub-float/2addr v2, v3

    iget v3, v9, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->panY:F

    add-float v6, v2, v3

    .line 82
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    iget-object v2, v9, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->viewport:Landroid/graphics/RectF;

    invoke-virtual {v8, v2}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    .line 83
    new-instance v2, Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float v3, v3, v16

    add-float/2addr v3, v7

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    mul-float v4, v4, v16

    add-float/2addr v4, v6

    invoke-direct {v2, v7, v6, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v3, 0x0

    invoke-virtual {v8, v1, v3, v2, v14}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 84
    iget-object v4, v9, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->preview:Ljava/lang/Object;

    move-object/from16 v1, p0

    move-object v2, v9

    move-object/from16 v3, p1

    move v5, v7

    move/from16 v17, v6

    move/from16 v18, v7

    move/from16 v7, v16

    invoke-static/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->mapChanges(Landroid/view/View;Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;Landroid/graphics/Canvas;Ljava/lang/Object;FFF)V

    .line 85
    iget-object v1, v9, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->preview:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    .line 86
    const-string v2, "drawAuthoredObjects"

    const-string v3, "drawHiddenItems"

    const-string v4, "drawItemPulses"

    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    move v3, v10

    :goto_0
    const/4 v4, 0x3

    if-ge v3, v4, :cond_3

    aget-object v4, v2, v3

    .line 87
    const-class v5, Landroid/graphics/Canvas;

    sget-object v6, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    sget-object v7, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    sget-object v10, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    filled-new-array {v5, v1, v6, v7, v10}, [Ljava/lang/Class;

    move-result-object v5

    invoke-static {v0, v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->method(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    iget-object v5, v9, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->preview:Ljava/lang/Object;

    invoke-static/range {v18 .. v18}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    invoke-static/range {v17 .. v17}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    invoke-static/range {v16 .. v16}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10

    filled-new-array {v8, v5, v6, v7, v10}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v0, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    add-int/lit8 v3, v3, 0x1

    const/4 v10, 0x0

    goto :goto_0

    .line 88
    :cond_3
    iget-object v3, v9, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->preview:Ljava/lang/Object;

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v4, v18

    move/from16 v5, v17

    move/from16 v6, v16

    invoke-static/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels;->update(Landroid/view/View;Landroid/graphics/Canvas;Ljava/lang/Object;FFF)V

    .line 89
    iget-object v3, v9, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->current:Ljava/lang/String;

    move-object v1, v9

    move-object/from16 v2, p1

    move/from16 v4, v18

    move/from16 v5, v17

    move/from16 v6, v16

    move v7, v12

    invoke-static/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->targets(Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;Landroid/graphics/Canvas;Ljava/lang/String;FFFF)V

    .line 90
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 91
    invoke-static/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels;->draw(Landroid/view/View;Landroid/graphics/Canvas;)V

    .line 93
    :cond_4
    const/high16 v0, 0x41600000    # 14.0f

    mul-float/2addr v0, v12

    invoke-virtual {v14, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    sget-object v0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v14, v0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/4 v0, -0x1

    invoke-virtual {v14, v0}, Landroid/graphics/Paint;->setColor(I)V

    mul-float/2addr v15, v12

    const/high16 v0, -0x1000000

    invoke-virtual {v14, v15, v13, v13, v0}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 94
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, v9, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->preview:Ljava/lang/Object;

    if-nez v1, :cond_5

    const-string v1, "Loading map "

    goto :goto_1

    :cond_5
    const-string v1, "Browsing map "

    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, v9, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->current:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " - tap HUD Map to return"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x41200000    # 10.0f

    mul-float/2addr v1, v12

    const/high16 v2, 0x41b00000    # 22.0f

    mul-float/2addr v12, v2

    invoke-virtual {v8, v0, v1, v12, v14}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 95
    const/4 v0, 0x1

    return v0

    .line 96
    :catch_0
    move-exception v0

    const-string v1, "Could not render map preview"

    invoke-static {v11, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    invoke-static {v9}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->reset(Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;)V

    const/4 v1, 0x0

    return v1
.end method

.method private static field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 33
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static key(Ljava/lang/Object;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 37
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getMapGroup"

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->number(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "getMapNumber"

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->number(Ljava/lang/Object;Ljava/lang/String;)I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$open$0(Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;ILjava/lang/Object;Landroid/view/View;)V
    .locals 1

    .line 186
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->generation:I

    if-eq v0, p1, :cond_0

    return-void

    :cond_0
    if-nez p2, :cond_1

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->reset(Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;)V

    invoke-virtual {p3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string p1, "Map picture unavailable."

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    goto :goto_0

    :cond_1
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->preview:Ljava/lang/Object;

    :goto_0
    invoke-virtual {p3}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method static synthetic lambda$open$1(Landroid/view/View;Lorg/json/JSONObject;Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$Target;Ljava/lang/Object;Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;I)V
    .locals 17

    .line 172
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    const-string v4, "layout"

    .line 174
    :try_start_0
    const-string v5, "loadMapBitmap"

    const-class v6, Ljava/lang/String;

    filled-new-array {v6}, [Ljava/lang/Class;

    move-result-object v6

    invoke-static {v1, v5, v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->method(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v7, "games/pokemon_unbound/maps/layout_%06x.png"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    invoke-static {v6, v7, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v1, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    move-object v7, v5

    check-cast v7, Landroid/graphics/Bitmap;

    .line 175
    if-eqz v7, :cond_1

    .line 176
    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$Target;->destination:Ljava/lang/String;

    const-string v6, ":"

    invoke-virtual {v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    const-string v6, "com.chimeragaming.pixelnavigator.games.pokemonunbound.UnboundLocation"

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    .line 177
    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v11, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v13, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array/range {v8 .. v13}, [Ljava/lang/Class;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v8

    const/4 v9, 0x0

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    aget-object v12, v5, v9

    invoke-static {v12}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const/4 v15, 0x1

    aget-object v5, v5, v15

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    const-string v4, "events"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move v4, v15

    move-object v15, v0

    filled-new-array/range {v10 .. v15}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v8, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 178
    const-string v5, "mapItemCatalog"

    invoke-static {v1, v5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    const-string v8, "mapObjectCatalog"

    invoke-static {v1, v8}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    const-string v10, "getFlagSnapshot"

    invoke-static {v3, v10}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v14

    .line 179
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v10

    const-string v11, "items"

    filled-new-array {v6}, [Ljava/lang/Class;

    move-result-object v12

    invoke-virtual {v10, v11, v12}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v10

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v10, v5, v11}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 180
    if-eqz v14, :cond_0

    const-string v10, "flagReader"

    invoke-static {v1, v10}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v11

    const-string v12, "unclaimed"

    const-class v13, Ljava/util/List;

    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v15

    filled-new-array {v13, v15}, [Ljava/lang/Class;

    move-result-object v13

    invoke-virtual {v11, v12, v13}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v11

    filled-new-array {v5, v14}, [Ljava/lang/Object;

    move-result-object v12

    invoke-virtual {v11, v10, v12}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    goto :goto_0

    :cond_0
    move-object v10, v5

    .line 181
    :goto_0
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v11

    const-string v12, "objects"

    filled-new-array {v6}, [Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v11, v12, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v6, v8, v11}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    .line 182
    invoke-virtual/range {p3 .. p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Class;->getDeclaredConstructors()[Ljava/lang/reflect/Constructor;

    move-result-object v6

    aget-object v15, v6, v9

    invoke-virtual {v15, v4}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    .line 183
    const-string v4, "getPlayerBitmap"

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v12

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v13

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v4

    const-string v6, "getEncounterSurface"

    invoke-static {v3, v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v16

    move-object v6, v0

    move-object v9, v5

    move-object v0, v15

    move-object v15, v4

    filled-new-array/range {v6 .. v16}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 184
    goto :goto_1

    .line 175
    :cond_1
    new-instance v0, Ljava/io/IOException;

    const-string v3, "Map unavailable"

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 184
    :catch_0
    move-exception v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Could not load destination "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$Target;->destination:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "UnboundMapBrowser"

    invoke-static {v3, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    .line 185
    :goto_1
    nop

    .line 186
    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$$ExternalSyntheticLambda1;

    move-object/from16 v3, p4

    move/from16 v4, p5

    invoke-direct {v2, v3, v4, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;ILjava/lang/Object;Landroid/view/View;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 187
    return-void
.end method

.method private static mapChanges(Landroid/view/View;Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;Landroid/graphics/Canvas;Ljava/lang/Object;FFF)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 60
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->caveProgress:I

    const/4 v1, 0x3

    if-lt v0, v1, :cond_5

    const-string v0, "getLocation"

    invoke-static {p3, v0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p3

    invoke-static {p3}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->key(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    const-string v0, "43:0"

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_0

    goto :goto_2

    .line 61
    :cond_0
    iget-boolean p3, p1, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->passageLoaded:Z

    if-nez p3, :cond_3

    .line 62
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string p3, "games/pokemon_unbound/hud/native/map_changes/icicle_passage.png"

    invoke-static {p0, p3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonBundleInput;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    :try_start_0
    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object p3

    iput-object p3, p1, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->passage:Landroid/graphics/Bitmap;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 63
    :cond_1
    const/4 p0, 0x1

    iput-boolean p0, p1, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->passageLoaded:Z

    goto :goto_1

    .line 62
    :catchall_0
    move-exception p1

    if-eqz p0, :cond_2

    :try_start_1
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_0
    throw p1

    .line 65
    :cond_3
    :goto_1
    iget-object p0, p1, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->passage:Landroid/graphics/Bitmap;

    if-eqz p0, :cond_4

    new-instance p0, Landroid/graphics/Paint;

    invoke-direct {p0}, Landroid/graphics/Paint;-><init>()V

    const/4 p3, 0x0

    invoke-virtual {p0, p3}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->passage:Landroid/graphics/Bitmap;

    new-instance p3, Landroid/graphics/RectF;

    const/high16 v0, 0x41800000    # 16.0f

    mul-float/2addr v0, p6

    add-float/2addr v0, p4

    const/high16 v1, 0x42c00000    # 96.0f

    mul-float/2addr v1, p6

    add-float/2addr v1, p5

    const/high16 v2, 0x42800000    # 64.0f

    mul-float/2addr v2, p6

    add-float/2addr p4, v2

    const/high16 v2, 0x43100000    # 144.0f

    mul-float/2addr p6, v2

    add-float/2addr p5, p6

    invoke-direct {p3, v0, v1, p4, p5}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 p4, 0x0

    invoke-virtual {p2, p1, p4, p3, p0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 66
    :cond_4
    return-void

    .line 60
    :cond_5
    :goto_2
    return-void
.end method

.method private static varargs method(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 36
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    return-object p0
.end method

.method private static number(Ljava/lang/Object;Ljava/lang/String;)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 35
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method private static open(Landroid/view/View;Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$Target;)V
    .locals 9

    .line 163
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->maps:Lorg/json/JSONObject;

    iget-object v1, p2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$Target;->destination:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    .line 164
    if-nez v4, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string p1, "This exit\'s destination depends on the game event."

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 166
    :cond_0
    :try_start_0
    iget-object v6, p1, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->live:Ljava/lang/Object;

    if-nez v6, :cond_1

    return-void

    .line 167
    :cond_1
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->current:Ljava/lang/String;

    if-nez v0, :cond_2

    const-string v0, "getLocation"

    invoke-static {v6, v0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->key(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_2
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->current:Ljava/lang/String;

    .line 168
    :goto_0
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->current:Ljava/lang/String;

    if-nez v1, :cond_3

    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->position(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->baseline:Ljava/lang/String;

    .line 169
    :cond_3
    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->returnMap:Ljava/lang/String;

    iget-object v0, p2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$Target;->destination:Ljava/lang/String;

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->current:Ljava/lang/String;

    const/4 v0, 0x0

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->preview:Ljava/lang/Object;

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p1, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->zoom:F

    const/4 v0, 0x0

    iput v0, p1, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->panY:F

    iput v0, p1, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->panX:F

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->targets:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 170
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->generation:I

    add-int/lit8 v8, v0, 0x1

    iput v8, p1, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->generation:I

    .line 171
    const-string v0, "worker"

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/Executor;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$$ExternalSyntheticLambda0;

    move-object v2, v1

    move-object v3, p0

    move-object v5, p2

    move-object v7, p1

    invoke-direct/range {v2 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$$ExternalSyntheticLambda0;-><init>(Landroid/view/View;Lorg/json/JSONObject;Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$Target;Ljava/lang/Object;Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;I)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 188
    goto :goto_1

    :catch_0
    move-exception p0

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->reset(Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;)V

    .line 189
    :goto_1
    return-void
.end method

.method private static position(Ljava/lang/Object;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 38
    const-string v0, "getLocation"

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->key(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "getX"

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->number(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "getY"

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->number(Ljava/lang/Object;Ljava/lang/String;)I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static readMapChanges(Landroid/view/View;)V
    .locals 6

    .line 50
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->states:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;

    if-nez v0, :cond_0

    return-void

    .line 52
    :cond_0
    :try_start_0
    const-string v1, "client"

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    const-wide/32 v2, 0x203b3a6

    const/4 v4, 0x2

    invoke-static {v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame;->read(Ljava/lang/Object;JI)[B

    move-result-object v1

    .line 53
    if-eqz v1, :cond_6

    array-length v2, v1

    if-eq v2, v4, :cond_1

    goto :goto_2

    .line 54
    :cond_1
    const/4 v2, 0x0

    aget-byte v3, v1, v2

    and-int/lit16 v3, v3, 0xff

    const/4 v4, 0x1

    aget-byte v1, v1, v4

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v1, v3

    .line 55
    iget v3, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->caveProgress:I

    const/4 v5, 0x3

    if-lt v3, v5, :cond_2

    move v3, v4

    goto :goto_0

    :cond_2
    move v3, v2

    :goto_0
    if-lt v1, v5, :cond_3

    move v5, v4

    goto :goto_1

    :cond_3
    move v5, v2

    :goto_1
    if-eq v3, v5, :cond_4

    move v2, v4

    :cond_4
    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->caveProgress:I

    .line 56
    if-eqz v2, :cond_5

    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 57
    :cond_5
    goto :goto_3

    .line 53
    :cond_6
    :goto_2
    return-void

    .line 57
    :catch_0
    move-exception p0

    const-string v0, "UnboundMapBrowser"

    const-string v1, "Could not read cave story state"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 58
    :goto_3
    return-void
.end method

.method private static reset(Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;)V
    .locals 1

    .line 40
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->generation:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->generation:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->current:Ljava/lang/String;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->preview:Ljava/lang/Object;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->baseline:Ljava/lang/String;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->returnMap:Ljava/lang/String;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->targets:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->captured:Z

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->itemGesture:Z

    return-void
.end method

.method public static returnToLive(Landroid/view/View;)V
    .locals 2

    .line 43
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->states:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;

    .line 44
    if-eqz v0, :cond_0

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->reset(Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;)V

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels;->clear(Landroid/view/View;)V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    .line 45
    :cond_0
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    check-cast p0, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->returnToLive(Landroid/view/View;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 46
    :cond_1
    return-void
.end method

.method private static state(Landroid/view/View;)Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;
    .locals 2

    .line 39
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->states:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;

    if-nez v0, :cond_0

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;

    invoke-direct {v0, p0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;-><init>(Landroid/view/View;)V

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->states:Ljava/util/Map;

    invoke-interface {v1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-object v0
.end method

.method private static targets(Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;Landroid/graphics/Canvas;Ljava/lang/String;FFFF)V
    .locals 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 104
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->maps:Lorg/json/JSONObject;

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-nez v2, :cond_0

    return-void

    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->getClipBounds()Landroid/graphics/Rect;

    move-result-object v3

    .line 105
    const-string v4, "warps"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    .line 106
    const/high16 v5, 0x41200000    # 10.0f

    mul-float v5, v5, p6

    const/high16 v6, 0x41800000    # 16.0f

    mul-float v7, p5, v6

    invoke-static {v5, v7}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 107
    const/4 v9, 0x0

    :goto_0
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v10

    const-string v11, "target"

    const/4 v12, 0x3

    const/high16 v13, 0x3f000000    # 0.5f

    if-ge v9, v10, :cond_4

    .line 108
    invoke-virtual {v4, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    invoke-virtual {v10, v11}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 109
    const-string v14, "127:127"

    invoke-virtual {v11, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_1

    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->returnMap:Ljava/lang/String;

    if-eqz v14, :cond_1

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->returnMap:Ljava/lang/String;

    .line 110
    :cond_1
    const-string v14, "x"

    invoke-virtual {v10, v14}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v14

    int-to-float v14, v14

    add-float/2addr v14, v13

    mul-float/2addr v14, v6

    mul-float v14, v14, p5

    add-float v14, p3, v14

    const-string v15, "y"

    invoke-virtual {v10, v15}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v15

    int-to-float v15, v15

    add-float/2addr v15, v13

    mul-float/2addr v15, v6

    mul-float v15, v15, p5

    add-float v13, p4, v15

    .line 111
    new-instance v15, Landroid/graphics/RectF;

    sub-float v6, v14, v5

    sub-float v8, v13, v5

    add-float/2addr v14, v5

    add-float/2addr v13, v5

    invoke-direct {v15, v6, v8, v14, v13}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 112
    iget v6, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->caveProgress:I

    if-lt v6, v12, :cond_2

    const-string v6, "43:0"

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    const-string v6, "warp"

    invoke-virtual {v10, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    if-ne v6, v12, :cond_2

    .line 113
    new-instance v6, Landroid/graphics/RectF;

    add-float v8, p3, v7

    const/high16 v12, 0x42c00000    # 96.0f

    mul-float v12, v12, p5

    add-float v12, p4, v12

    const/high16 v13, 0x42800000    # 64.0f

    mul-float v13, v13, p5

    add-float v13, p3, v13

    const/high16 v14, 0x43100000    # 144.0f

    mul-float v14, v14, p5

    add-float v14, p4, v14

    invoke-direct {v6, v8, v12, v13, v14}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v15, v6}, Landroid/graphics/RectF;->union(Landroid/graphics/RectF;)V

    .line 114
    :cond_2
    new-instance v6, Landroid/graphics/RectF;

    invoke-direct {v6, v3}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    invoke-virtual {v15, v6}, Landroid/graphics/RectF;->intersect(Landroid/graphics/RectF;)Z

    move-result v6

    if-eqz v6, :cond_3

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->targets:Ljava/util/List;

    new-instance v8, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$Target;

    const-string v12, "targetWarp"

    invoke-virtual {v10, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v10

    invoke-direct {v8, v15, v11, v10}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$Target;-><init>(Landroid/graphics/RectF;Ljava/lang/String;I)V

    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 107
    :cond_3
    add-int/lit8 v9, v9, 0x1

    const/high16 v6, 0x41800000    # 16.0f

    goto/16 :goto_0

    .line 116
    :cond_4
    const-string v1, "connections"

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    const-string v4, "width"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    const-string v7, "height"

    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    .line 117
    const/4 v8, 0x0

    :goto_1
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v8, v9, :cond_f

    .line 118
    invoke-virtual {v1, v8}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->maps:Lorg/json/JSONObject;

    invoke-virtual {v9, v11}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v10, v14}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v10

    if-nez v10, :cond_5

    const/high16 v16, 0x41800000    # 16.0f

    goto/16 :goto_7

    .line 119
    :cond_5
    const-string v14, "direction"

    invoke-virtual {v9, v14}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v14

    const-string v15, "shift"

    invoke-virtual {v9, v15}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v15

    .line 120
    const/4 v13, 0x1

    if-eq v14, v13, :cond_b

    const/4 v13, 0x2

    if-ne v14, v13, :cond_6

    goto :goto_4

    .line 123
    :cond_6
    if-eq v14, v12, :cond_8

    const/4 v13, 0x4

    if-ne v14, v13, :cond_7

    goto :goto_2

    :cond_7
    const/high16 v16, 0x41800000    # 16.0f

    goto/16 :goto_7

    .line 124
    :cond_8
    :goto_2
    const/4 v13, 0x0

    invoke-static {v13, v15}, Ljava/lang/Math;->max(II)I

    move-result v17

    mul-int/lit8 v13, v17, 0x10

    int-to-float v13, v13

    mul-float v13, v13, p5

    invoke-virtual {v10, v7}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v10

    add-int/2addr v15, v10

    invoke-static {v2, v15}, Ljava/lang/Math;->min(II)I

    move-result v10

    mul-int/lit8 v10, v10, 0x10

    int-to-float v10, v10

    mul-float v10, v10, p5

    if-ne v14, v12, :cond_9

    const/high16 v15, 0x3f000000    # 0.5f

    goto :goto_3

    :cond_9
    int-to-float v14, v6

    const/high16 v15, 0x3f000000    # 0.5f

    sub-float/2addr v14, v15

    move v15, v14

    :goto_3
    const/high16 v14, 0x41800000    # 16.0f

    mul-float/2addr v15, v14

    mul-float v15, v15, p5

    add-float v14, p3, v15

    .line 125
    cmpg-float v15, v10, v13

    if-gtz v15, :cond_a

    const/high16 v16, 0x41800000    # 16.0f

    goto :goto_7

    :cond_a
    new-instance v15, Landroid/graphics/RectF;

    sub-float v12, v14, v5

    add-float v13, p4, v13

    add-float/2addr v14, v5

    add-float v10, p4, v10

    invoke-direct {v15, v12, v13, v14, v10}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v16, 0x41800000    # 16.0f

    goto :goto_6

    .line 121
    :cond_b
    :goto_4
    const/4 v12, 0x0

    invoke-static {v12, v15}, Ljava/lang/Math;->max(II)I

    move-result v13

    mul-int/lit8 v13, v13, 0x10

    int-to-float v13, v13

    mul-float v13, v13, p5

    invoke-virtual {v10, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v10

    add-int/2addr v15, v10

    invoke-static {v6, v15}, Ljava/lang/Math;->min(II)I

    move-result v10

    mul-int/lit8 v10, v10, 0x10

    int-to-float v10, v10

    mul-float v10, v10, p5

    const/4 v15, 0x1

    if-ne v14, v15, :cond_c

    int-to-float v14, v2

    const/high16 v15, 0x3f000000    # 0.5f

    sub-float/2addr v14, v15

    goto :goto_5

    :cond_c
    const/high16 v15, 0x3f000000    # 0.5f

    move v14, v15

    :goto_5
    const/high16 v16, 0x41800000    # 16.0f

    mul-float v14, v14, v16

    mul-float v14, v14, p5

    add-float v14, p4, v14

    .line 122
    cmpg-float v18, v10, v13

    if-gtz v18, :cond_d

    goto :goto_7

    :cond_d
    new-instance v12, Landroid/graphics/RectF;

    add-float v13, p3, v13

    sub-float v15, v14, v5

    add-float v10, p3, v10

    add-float/2addr v14, v5

    invoke-direct {v12, v13, v15, v10, v14}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 123
    move-object v15, v12

    .line 127
    :goto_6
    new-instance v10, Landroid/graphics/RectF;

    invoke-direct {v10, v3}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    invoke-virtual {v15, v10}, Landroid/graphics/RectF;->intersect(Landroid/graphics/RectF;)Z

    move-result v10

    if-eqz v10, :cond_e

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->targets:Ljava/util/List;

    new-instance v12, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$Target;

    invoke-virtual {v9, v11}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const/4 v13, -0x1

    invoke-direct {v12, v15, v9, v13}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$Target;-><init>(Landroid/graphics/RectF;Ljava/lang/String;I)V

    invoke-interface {v10, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 117
    :cond_e
    :goto_7
    add-int/lit8 v8, v8, 0x1

    const/4 v12, 0x3

    const/high16 v13, 0x3f000000    # 0.5f

    goto/16 :goto_1

    .line 129
    :cond_f
    return-void
.end method

.method public static touch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 16

    .line 131
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->states:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;

    const/4 v3, 0x0

    if-nez v2, :cond_0

    return v3

    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v6

    .line 132
    const/4 v7, 0x0

    const/4 v8, 0x0

    if-nez v6, :cond_7

    .line 133
    iput-object v8, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->down:Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$Target;

    .line 134
    iget-object v10, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->targets:Ljava/util/List;

    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    const v11, 0x7f7fffff    # Float.MAX_VALUE

    :goto_0
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_2

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$Target;

    iget-object v13, v12, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$Target;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v13, v4, v5}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v13

    if-eqz v13, :cond_1

    iget-object v13, v12, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$Target;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v13}, Landroid/graphics/RectF;->centerX()F

    move-result v13

    sub-float v13, v4, v13

    float-to-double v13, v13

    iget-object v15, v12, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$Target;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v15}, Landroid/graphics/RectF;->centerY()F

    move-result v15

    sub-float v15, v5, v15

    float-to-double v8, v15

    invoke-static {v13, v14, v8, v9}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v8

    double-to-float v8, v8

    cmpg-float v9, v8, v11

    if-gez v9, :cond_1

    iput-object v12, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->down:Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$Target;

    move v11, v8

    :cond_1
    const/4 v8, 0x0

    goto :goto_0

    .line 135
    :cond_2
    iput-boolean v3, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->itemGesture:Z

    .line 136
    iget-object v8, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->current:Ljava/lang/String;

    if-eqz v8, :cond_3

    iget-object v8, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->down:Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$Target;

    if-nez v8, :cond_3

    invoke-static/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels;->touch(Landroid/view/View;Landroid/view/MotionEvent;)Z

    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels;->isTracking(Landroid/view/View;)Z

    move-result v8

    iput-boolean v8, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->itemGesture:Z

    .line 137
    :cond_3
    iget-object v8, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->current:Ljava/lang/String;

    if-eqz v8, :cond_4

    iget-object v8, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->viewport:Landroid/graphics/RectF;

    invoke-virtual {v8, v4, v5}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v8

    if-nez v8, :cond_5

    :cond_4
    iget-object v8, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->down:Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$Target;

    if-eqz v8, :cond_6

    :cond_5
    const/4 v8, 0x1

    goto :goto_1

    :cond_6
    move v8, v3

    :goto_1
    iput-boolean v8, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->captured:Z

    .line 138
    iput v4, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->lastX:F

    iput v4, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->downX:F

    iput v5, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->lastY:F

    iput v5, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->downY:F

    iput-boolean v3, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->moved:Z

    iput v7, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->span:F

    .line 140
    :cond_7
    iget-boolean v8, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->captured:Z

    if-nez v8, :cond_8

    return v3

    .line 141
    :cond_8
    iget-boolean v8, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->itemGesture:Z

    if-eqz v8, :cond_9

    if-eqz v6, :cond_9

    invoke-static/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels;->touch(Landroid/view/View;Landroid/view/MotionEvent;)Z

    .line 142
    :cond_9
    const/4 v8, 0x5

    if-ne v6, v8, :cond_a

    const/4 v0, 0x1

    iput-boolean v0, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->moved:Z

    const/4 v0, 0x0

    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->down:Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$Target;

    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->distance(Landroid/view/MotionEvent;)F

    move-result v0

    iput v0, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->span:F

    goto/16 :goto_5

    .line 143
    :cond_a
    const/4 v8, 0x2

    if-ne v6, v8, :cond_10

    .line 144
    iget v6, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->downX:F

    sub-float v6, v4, v6

    float-to-double v8, v6

    iget v6, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->downY:F

    sub-float v6, v5, v6

    float-to-double v10, v6

    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v8

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v6

    int-to-double v10, v6

    cmpl-double v6, v8, v10

    if-lez v6, :cond_b

    const/4 v6, 0x1

    iput-boolean v6, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->moved:Z

    goto :goto_2

    :cond_b
    const/4 v6, 0x1

    .line 145
    :goto_2
    iget-object v8, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->current:Ljava/lang/String;

    if-eqz v8, :cond_f

    .line 146
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v8

    if-le v8, v6, :cond_d

    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->distance(Landroid/view/MotionEvent;)F

    move-result v6

    iget v8, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->span:F

    cmpl-float v7, v8, v7

    if-lez v7, :cond_c

    iget v7, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->zoom:F

    iget v8, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->zoom:F

    mul-float/2addr v8, v6

    iget v9, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->span:F

    div-float/2addr v8, v9

    const/high16 v9, 0x41000000    # 8.0f

    invoke-static {v9, v8}, Ljava/lang/Math;->min(FF)F

    move-result v8

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-static {v9, v8}, Ljava/lang/Math;->max(FF)F

    move-result v8

    iput v8, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->zoom:F

    iget v8, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->zoom:F

    div-float/2addr v8, v7

    invoke-virtual {v1, v3}, Landroid/view/MotionEvent;->getX(I)F

    move-result v7

    const/4 v9, 0x1

    invoke-virtual {v1, v9}, Landroid/view/MotionEvent;->getX(I)F

    move-result v10

    add-float/2addr v7, v10

    const/high16 v10, 0x40000000    # 2.0f

    div-float/2addr v7, v10

    invoke-virtual {v1, v3}, Landroid/view/MotionEvent;->getY(I)F

    move-result v3

    invoke-virtual {v1, v9}, Landroid/view/MotionEvent;->getY(I)F

    move-result v1

    add-float/2addr v3, v1

    div-float/2addr v3, v10

    iget v1, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->panX:F

    iget-object v9, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->viewport:Landroid/graphics/RectF;

    invoke-virtual {v9}, Landroid/graphics/RectF;->centerX()F

    move-result v9

    sub-float v9, v7, v9

    sub-float/2addr v1, v9

    mul-float/2addr v1, v8

    add-float/2addr v1, v7

    iget-object v7, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->viewport:Landroid/graphics/RectF;

    invoke-virtual {v7}, Landroid/graphics/RectF;->centerX()F

    move-result v7

    sub-float/2addr v1, v7

    iput v1, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->panX:F

    iget v1, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->panY:F

    iget-object v7, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->viewport:Landroid/graphics/RectF;

    invoke-virtual {v7}, Landroid/graphics/RectF;->centerY()F

    move-result v7

    sub-float v7, v3, v7

    sub-float/2addr v1, v7

    mul-float/2addr v1, v8

    add-float/2addr v1, v3

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->viewport:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    sub-float/2addr v1, v3

    iput v1, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->panY:F

    :cond_c
    iput v6, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->span:F

    goto :goto_3

    .line 147
    :cond_d
    iget-boolean v1, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->moved:Z

    if-eqz v1, :cond_e

    iget v1, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->panX:F

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->lastX:F

    sub-float v3, v4, v3

    add-float/2addr v1, v3

    iput v1, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->panX:F

    iget v1, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->panY:F

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->lastY:F

    sub-float v3, v5, v3

    add-float/2addr v1, v3

    iput v1, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->panY:F

    .line 148
    :cond_e
    :goto_3
    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->clamp(Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;)V

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->invalidate()V

    .line 150
    :cond_f
    iput v4, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->lastX:F

    iput v5, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->lastY:F

    goto :goto_5

    .line 151
    :cond_10
    const/4 v4, 0x6

    if-ne v6, v4, :cond_13

    iput v7, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->span:F

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v0

    if-nez v0, :cond_11

    const/4 v0, 0x1

    goto :goto_4

    :cond_11
    move v0, v3

    :goto_4
    invoke-virtual {v1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    iput v0, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->lastX:F

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v0

    if-nez v0, :cond_12

    const/4 v3, 0x1

    :cond_12
    invoke-virtual {v1, v3}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    iput v0, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->lastY:F

    goto :goto_5

    .line 152
    :cond_13
    const/4 v1, 0x1

    if-ne v6, v1, :cond_16

    .line 153
    iget-boolean v1, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->moved:Z

    if-nez v1, :cond_15

    iget-boolean v1, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->itemGesture:Z

    if-nez v1, :cond_15

    iget-object v1, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->down:Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$Target;

    if-eqz v1, :cond_14

    iget-object v1, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->down:Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$Target;

    invoke-static {v0, v2, v1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->open(Landroid/view/View;Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$Target;)V

    :cond_14
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->performClick()Z

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->invalidate()V

    .line 154
    :cond_15
    iput-boolean v3, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->captured:Z

    const/4 v0, 0x0

    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->down:Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$Target;

    iput-boolean v3, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->itemGesture:Z

    goto :goto_5

    .line 155
    :cond_16
    const/4 v0, 0x0

    const/4 v1, 0x3

    if-ne v6, v1, :cond_17

    iput-boolean v3, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->captured:Z

    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->down:Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$Target;

    iput-boolean v3, v2, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->itemGesture:Z

    .line 156
    :cond_17
    :goto_5
    const/4 v0, 0x1

    return v0
.end method

.method public static update(Landroid/view/View;Landroid/graphics/Canvas;Ljava/lang/Object;FFF)V
    .locals 8

    .line 100
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->state(Landroid/view/View;)Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;

    move-result-object v7

    iput-object p2, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->live:Ljava/lang/Object;

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->viewport:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getClipBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/Rect;)V

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->targets:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 101
    move-object v0, p0

    move-object v1, v7

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    :try_start_0
    invoke-static/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->mapChanges(Landroid/view/View;Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;Landroid/graphics/Canvas;Ljava/lang/Object;FFF)V

    const-string v0, "getLocation"

    invoke-static {p2, v0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    invoke-static {p2}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->key(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget v6, p0, Landroid/util/DisplayMetrics;->density:F

    move-object v0, v7

    move-object v1, p1

    move v3, p3

    move v4, p4

    move v5, p5

    invoke-static/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->targets(Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;Landroid/graphics/Canvas;Ljava/lang/String;FFFF)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    iget-object p0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->targets:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    .line 102
    :goto_0
    return-void
.end method
