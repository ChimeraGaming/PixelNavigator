.class final Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;
.super Landroid/view/View;
.source "PrecursorTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "MapCanvas"
.end annotation


# instance fields
.field private final animationCell:Landroid/graphics/Rect;

.field private currentLight:Landroid/graphics/LightingColorFilter;

.field private final iconBounds:Landroid/graphics/RectF;

.field private lastLight:I

.field private left:F

.field private final mapRotation:Landroid/graphics/Matrix;

.field private pinchX:F

.field private pinchY:F

.field private pixels:F

.field private final projected:[F

.field private final scale:Landroid/view/ScaleGestureDetector;

.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

.field private top:F

.field private final touch:Landroid/view/GestureDetector;

.field private worldPinch:Z

.field private worldPinchStart:F


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;Landroid/content/Context;)V
    .locals 2

    .line 898
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    .line 899
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 894
    const/4 v0, 0x2

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->projected:[F

    .line 895
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->iconBounds:Landroid/graphics/RectF;

    .line 896
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->mapRotation:Landroid/graphics/Matrix;

    .line 1433
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->animationCell:Landroid/graphics/Rect;

    .line 1434
    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->lastLight:I

    .line 900
    const-string v0, "Precursor Legacy map"

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 901
    new-instance v0, Landroid/view/ScaleGestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas$1;

    invoke-direct {v1, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)V

    invoke-direct {v0, p2, v1}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->scale:Landroid/view/ScaleGestureDetector;

    .line 930
    new-instance v0, Landroid/view/GestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas$2;

    invoke-direct {v1, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas$2;-><init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)V

    invoke-direct {v0, p2, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->touch:Landroid/view/GestureDetector;

    .line 962
    return-void
.end method

.method static synthetic access$1000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;F)F
    .locals 0

    .line 888
    invoke-direct {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->mapScale(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;F)F

    move-result p0

    return p0
.end method

.method static synthetic access$1400(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;)Landroid/view/ScaleGestureDetector;
    .locals 0

    .line 888
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->scale:Landroid/view/ScaleGestureDetector;

    return-object p0
.end method

.method static synthetic access$200(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;FF)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;
    .locals 0

    .line 888
    invoke-direct {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->hit(FF)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$500(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;)F
    .locals 0

    .line 888
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->pinchX:F

    return p0
.end method

.method static synthetic access$502(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;F)F
    .locals 0

    .line 888
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->pinchX:F

    return p1
.end method

.method static synthetic access$600(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;)F
    .locals 0

    .line 888
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->pinchY:F

    return p0
.end method

.method static synthetic access$602(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;F)F
    .locals 0

    .line 888
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->pinchY:F

    return p1
.end method

.method private activeZoom()F
    .locals 1

    .line 1512
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$1800(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$1900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->markerZoom()F

    move-result v0

    return v0

    .line 1513
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$1300(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$1500(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->zoom()F

    move-result v0

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$800(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)F

    move-result v0

    :goto_0
    return v0
.end method

.method private atOverviewZoom()Z
    .locals 4

    .line 1038
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$1300(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$1500(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->zoom()F

    move-result v0

    const v3, 0x3ef6a123

    cmpg-float v0, v0, v3

    if-gtz v0, :cond_0

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    return v1

    .line 1039
    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$800(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)F

    move-result v0

    const v3, 0x3f028f5c    # 0.51f

    cmpg-float v0, v0, v3

    if-gtz v0, :cond_2

    goto :goto_1

    :cond_2
    move v1, v2

    :goto_1
    return v1
.end method

.method private blueVentOpen(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;)Z
    .locals 3

    .line 1162
    iget-object v0, p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->blueVentStates:Ljava/util/Map;

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->id:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    .line 1163
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1

    .line 1164
    :cond_0
    iget-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->blueVentValve:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    iget-object p1, p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    const/4 p2, 0x2

    invoke-virtual {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->cell(I)I

    move-result p1

    if-ne p1, v2, :cond_1

    move v1, v2

    :cond_1
    return v1

    .line 1165
    :cond_2
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->blueVentBlocker:I

    if-eqz v0, :cond_4

    .line 1166
    iget-object v0, p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->claimed:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;

    if-eqz v0, :cond_3

    iget-object p2, p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->claimed:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->blueVentBlocker:I

    invoke-virtual {p2, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;->actorComplete(I)Z

    move-result p1

    if-eqz p1, :cond_3

    move v1, v2

    :cond_3
    return v1

    .line 1167
    :cond_4
    iget-boolean p1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->blueVentBlocked:Z

    xor-int/2addr p1, v2

    return p1
.end method

.method private drawActor(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;)V
    .locals 16

    .line 1385
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->actorArt:Ljava/util/Map;

    iget v5, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;->id:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$ActorArt;

    .line 1386
    if-eqz v4, :cond_e

    iget-boolean v5, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$ActorArt;->hideWhenComplete:Z

    if-eqz v5, :cond_0

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->claimed:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;

    if-eqz v5, :cond_0

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->claimed:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;

    iget v6, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;->id:I

    invoke-virtual {v5, v6}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;->actorComplete(I)Z

    move-result v5

    if-nez v5, :cond_e

    :cond_0
    iget-boolean v5, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$ActorArt;->practiceDummy:Z

    if-eqz v5, :cond_1

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    .line 1387
    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$1300(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Z

    move-result v5

    if-eqz v5, :cond_1

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$1500(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    move-result-object v5

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->projection()Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;

    move-result-object v5

    if-nez v5, :cond_e

    :cond_1
    iget-boolean v5, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$ActorArt;->scenery:Z

    if-nez v5, :cond_3

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    .line 1388
    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$3900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)I

    move-result v5

    iget-boolean v6, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$ActorArt;->enemy:Z

    if-eqz v6, :cond_2

    const/16 v6, 0x10

    goto :goto_0

    :cond_2
    const/16 v6, 0x8

    :goto_0
    and-int/2addr v5, v6

    if-eqz v5, :cond_e

    :cond_3
    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

    iget v6, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;->x:F

    iget v7, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;->y:F

    iget v8, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;->z:F

    .line 1389
    invoke-direct {v0, v5, v6, v7, v8}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->position(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;FFF)Z

    move-result v5

    if-nez v5, :cond_4

    goto/16 :goto_4

    .line 1390
    :cond_4
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->projected:[F

    const/4 v6, 0x0

    aget v5, v5, v6

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->projected:[F

    const/4 v8, 0x1

    aget v7, v7, v8

    .line 1391
    const/4 v9, 0x0

    cmpg-float v10, v5, v9

    if-ltz v10, :cond_d

    cmpg-float v9, v7, v9

    if-ltz v9, :cond_d

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->getWidth()I

    move-result v9

    int-to-float v9, v9

    cmpl-float v9, v5, v9

    if-gtz v9, :cond_d

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->getHeight()I

    move-result v9

    int-to-float v9, v9

    cmpl-float v9, v7, v9

    if-lez v9, :cond_5

    goto/16 :goto_3

    .line 1392
    :cond_5
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    iget-boolean v10, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$ActorArt;->boss:Z

    if-eqz v10, :cond_6

    const/high16 v10, 0x41600000    # 14.0f

    goto :goto_1

    :cond_6
    const/high16 v10, 0x41000000    # 8.0f

    :goto_1
    invoke-static {v9, v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;F)I

    move-result v9

    int-to-float v9, v9

    iget-object v10, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$ActorArt;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    int-to-float v10, v10

    iget-object v12, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$ActorArt;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v12

    int-to-float v12, v12

    div-float/2addr v10, v12

    .line 1393
    iget-boolean v12, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$ActorArt;->scenery:Z

    if-eqz v12, :cond_a

    .line 1394
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v9}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$1300(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Z

    move-result v9

    if-eqz v9, :cond_7

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v9}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$1500(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    move-result-object v9

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->projection()Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;

    move-result-object v9

    goto :goto_2

    :cond_7
    const/4 v9, 0x0

    .line 1395
    :goto_2
    iget v12, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$ActorArt;->height:F

    iget v15, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->pixels:F

    mul-float/2addr v12, v15

    iget-object v15, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

    iget v15, v15, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->scaleZ:F

    mul-float/2addr v12, v15

    .line 1396
    if-eqz v9, :cond_8

    iget v15, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;->x:F

    iget v14, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;->y:F

    iget v13, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;->z:F

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->projected:[F

    invoke-virtual {v9, v15, v14, v13, v11}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;->point(FFF[F)Z

    move-result v11

    if-eqz v11, :cond_8

    .line 1397
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->projected:[F

    aget v5, v5, v6

    .line 1398
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->projected:[F

    aget v7, v6, v8

    .line 1399
    iget v6, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;->x:F

    iget v11, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;->y:F

    iget v13, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$ActorArt;->height:F

    add-float/2addr v11, v13

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;->z:F

    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->projected:[F

    invoke-virtual {v9, v6, v11, v3, v13}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;->point(FFF[F)Z

    move-result v3

    if-eqz v3, :cond_8

    .line 1400
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-static {v3, v6}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;F)I

    move-result v3

    int-to-float v3, v3

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->projected:[F

    aget v6, v6, v8

    sub-float v6, v7, v6

    invoke-static {v3, v6}, Ljava/lang/Math;->max(FF)F

    move-result v12

    .line 1402
    :cond_8
    iget-boolean v3, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$ActorArt;->steelCrate:Z

    if-eqz v3, :cond_9

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    const/high16 v6, 0x41000000    # 8.0f

    invoke-static {v3, v6}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;F)I

    move-result v3

    int-to-float v3, v3

    invoke-static {v3, v12}, Ljava/lang/Math;->max(FF)F

    move-result v12

    .line 1403
    :cond_9
    mul-float/2addr v10, v12

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v10, v3

    .line 1404
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->iconBounds:Landroid/graphics/RectF;

    sub-float v6, v5, v10

    sub-float v8, v7, v12

    add-float/2addr v5, v10

    invoke-virtual {v3, v6, v8, v5, v7}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1405
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v3

    const/4 v5, -0x1

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 1406
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v3

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->light:I

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->lightFilter(I)Landroid/graphics/LightingColorFilter;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 1407
    iget-object v2, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$ActorArt;->image:Landroid/graphics/Bitmap;

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->iconBounds:Landroid/graphics/RectF;

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v1, v2, v5, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1408
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 1409
    return-void

    .line 1411
    :cond_a
    iget-boolean v2, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$ActorArt;->enemy:Z

    const/high16 v3, 0x3f800000    # 1.0f

    if-nez v2, :cond_c

    .line 1412
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->activeZoom()F

    move-result v2

    .line 1413
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    const/high16 v8, 0x41a00000    # 20.0f

    invoke-static {v6, v8}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;F)I

    move-result v6

    int-to-float v6, v6

    float-to-double v8, v2

    invoke-static {v8, v9}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v8

    double-to-float v2, v8

    const v8, 0x3fe66666    # 1.8f

    invoke-static {v8, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    mul-float/2addr v6, v2

    .line 1414
    iget-boolean v2, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$ActorArt;->steelCrate:Z

    if-eqz v2, :cond_b

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;F)I

    move-result v2

    int-to-float v2, v2

    invoke-static {v2, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    .line 1415
    :cond_b
    mul-float/2addr v10, v6

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v10, v2

    .line 1416
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->iconBounds:Landroid/graphics/RectF;

    sub-float v3, v5, v10

    sub-float v6, v7, v6

    add-float/2addr v5, v10

    invoke-virtual {v2, v3, v6, v5, v7}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1417
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v2

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1418
    iget-object v2, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$ActorArt;->image:Landroid/graphics/Bitmap;

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->iconBounds:Landroid/graphics/RectF;

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v1, v2, v5, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1419
    return-void

    .line 1421
    :cond_c
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v2

    const v6, -0x17fdf8ef

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 1422
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;F)I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v2, v9

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v6

    invoke-virtual {v1, v5, v7, v2, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1423
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v2

    const v6, -0x187688

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 1424
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v2

    sget-object v6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1425
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v2

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v6, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;F)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1426
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;F)I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v2, v9

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v3

    invoke-virtual {v1, v5, v7, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1427
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v2

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1428
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v2

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1429
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->iconBounds:Landroid/graphics/RectF;

    mul-float/2addr v10, v9

    sub-float v3, v5, v10

    sub-float v6, v7, v9

    add-float/2addr v5, v10

    add-float/2addr v7, v9

    invoke-virtual {v2, v3, v6, v5, v7}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1430
    iget-object v2, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$ActorArt;->image:Landroid/graphics/Bitmap;

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->iconBounds:Landroid/graphics/RectF;

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v1, v2, v5, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1431
    return-void

    .line 1391
    :cond_d
    :goto_3
    return-void

    .line 1389
    :cond_e
    :goto_4
    return-void
.end method

.method private drawActors(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;)V
    .locals 4

    .line 1375
    iget-object v0, p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->claimed:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;

    if-eqz v0, :cond_1

    .line 1376
    iget-object v0, p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->crates:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;

    .line 1377
    iget-object v2, p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->claimed:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;->id:I

    invoke-virtual {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;->crateIntact(I)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->brokenCrates:Ljava/util/Set;

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;->id:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 1378
    invoke-direct {p0, p1, p2, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->drawActor(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;)V

    .line 1379
    :cond_0
    goto :goto_0

    .line 1381
    :cond_1
    iget-object v0, p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->actors:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;

    invoke-direct {p0, p1, p2, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->drawActor(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;)V

    goto :goto_1

    .line 1382
    :cond_2
    return-void
.end method

.method private drawBlueVent(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;FFF)V
    .locals 21

    .line 1171
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$700(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    move-result-object v3

    .line 1172
    if-eqz v3, :cond_e

    iget-object v4, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->particleTicks:I

    if-ltz v4, :cond_e

    invoke-direct {v0, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->blueVentOpen(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;)Z

    move-result v4

    if-nez v4, :cond_0

    goto/16 :goto_a

    .line 1173
    :cond_0
    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->tint:I

    const/16 v5, 0x9

    const/4 v6, 0x0

    if-ne v4, v5, :cond_1

    const/4 v4, 0x1

    goto :goto_0

    :cond_1
    move v4, v6

    .line 1174
    :goto_0
    iget-object v5, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

    if-eqz v4, :cond_2

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->greenVentArt:[Landroid/graphics/Bitmap;

    goto :goto_1

    :cond_2
    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->blueVentArt:[Landroid/graphics/Bitmap;

    .line 1175
    :goto_1
    if-nez v5, :cond_3

    return-void

    .line 1176
    :cond_3
    if-eqz v4, :cond_4

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$3300()Landroid/graphics/PorterDuffColorFilter;

    move-result-object v8

    goto :goto_2

    :cond_4
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$3400()Landroid/graphics/PorterDuffColorFilter;

    move-result-object v8

    .line 1177
    :goto_2
    if-eqz v4, :cond_5

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$3500()Landroid/graphics/PorterDuffColorFilter;

    move-result-object v9

    goto :goto_3

    :cond_5
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$3600()Landroid/graphics/PorterDuffColorFilter;

    move-result-object v9

    .line 1178
    :goto_3
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$1300(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Z

    move-result v10

    if-eqz v10, :cond_6

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$1500(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    move-result-object v10

    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->projection()Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;

    move-result-object v10

    goto :goto_4

    :cond_6
    const/4 v10, 0x0

    .line 1179
    :goto_4
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->activeZoom()F

    move-result v12

    .line 1180
    float-to-double v12, v12

    invoke-static {v12, v13}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v12

    double-to-float v12, v12

    const v13, 0x4019999a    # 2.4f

    invoke-static {v13, v12}, Ljava/lang/Math;->min(FF)F

    move-result v12

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-static {v13, v12}, Ljava/lang/Math;->max(FF)F

    move-result v12

    const v14, 0x3f4ccccd    # 0.8f

    mul-float/2addr v12, v14

    mul-float v12, v12, p5

    .line 1181
    const v15, 0x3ff33333    # 1.9f

    mul-float/2addr v15, v12

    .line 1182
    if-eqz v10, :cond_a

    iget v14, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->x:F

    iget v13, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->y:F

    iget v11, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->z:F

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->projected:[F

    invoke-virtual {v10, v14, v13, v11, v7}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;->point(FFF[F)Z

    move-result v7

    if-eqz v7, :cond_a

    .line 1183
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->projected:[F

    aget v7, v7, v6

    .line 1184
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->projected:[F

    const/4 v13, 0x1

    aget v11, v11, v13

    .line 1186
    iget v13, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->x:F

    iget v14, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->y:F

    if-eqz v4, :cond_7

    const/high16 v18, 0x40400000    # 3.0f

    goto :goto_5

    :cond_7
    const/high16 v18, 0x40200000    # 2.5f

    :goto_5
    add-float v14, v14, v18

    iget v6, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->z:F

    move/from16 p5, v12

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->projected:[F

    invoke-virtual {v10, v13, v14, v6, v12}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;->point(FFF[F)Z

    move-result v6

    if-eqz v6, :cond_8

    .line 1187
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    const/high16 v12, 0x40a00000    # 5.0f

    invoke-static {v6, v12}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;F)I

    move-result v6

    int-to-float v6, v6

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->projected:[F

    const/4 v13, 0x1

    aget v12, v12, v13

    sub-float v12, v11, v12

    invoke-static {v6, v12}, Ljava/lang/Math;->max(FF)F

    move-result v15

    .line 1188
    :cond_8
    iget v6, v10, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;->heading:F

    float-to-double v12, v6

    invoke-static {v12, v13}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v12

    .line 1189
    move/from16 p4, v15

    invoke-static {v12, v13}, Ljava/lang/Math;->cos(D)D

    move-result-wide v14

    double-to-float v6, v14

    const/high16 v14, 0x3fa00000    # 1.25f

    mul-float/2addr v6, v14

    .line 1190
    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    neg-double v12, v12

    double-to-float v12, v12

    mul-float/2addr v12, v14

    .line 1191
    iget v13, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->x:F

    add-float/2addr v13, v6

    iget v6, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->y:F

    iget v14, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->z:F

    add-float/2addr v14, v12

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->projected:[F

    invoke-virtual {v10, v13, v6, v14, v12}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;->point(FFF[F)Z

    move-result v6

    if-eqz v6, :cond_9

    .line 1192
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    const/high16 v10, 0x40400000    # 3.0f

    invoke-static {v6, v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;F)I

    move-result v6

    int-to-float v6, v6

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->projected:[F

    const/4 v12, 0x0

    aget v10, v10, v12

    sub-float/2addr v10, v7

    invoke-static {v10}, Ljava/lang/Math;->abs(F)F

    move-result v10

    invoke-static {v6, v10}, Ljava/lang/Math;->max(FF)F

    move-result v12

    move/from16 v15, p4

    goto :goto_6

    .line 1191
    :cond_9
    move/from16 v15, p4

    move/from16 v12, p5

    goto :goto_6

    .line 1182
    :cond_a
    move/from16 p5, v12

    .line 1194
    move/from16 v7, p3

    move/from16 v11, p4

    move/from16 v12, p5

    :goto_6
    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->particleTicks:I

    .line 1195
    if-eqz v4, :cond_b

    const/16 v4, 0x258

    goto :goto_7

    :cond_b
    const/16 v4, 0x12c

    .line 1196
    :goto_7
    rem-int v6, v3, v4

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->id:I

    rem-int/2addr v2, v4

    add-int/2addr v6, v2

    rem-int/2addr v6, v4

    .line 1197
    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v2, v15

    .line 1198
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v10

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$3700()Landroid/graphics/PorterDuffXfermode;

    move-result-object v13

    invoke-virtual {v10, v13}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 1199
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v10

    invoke-virtual {v10, v8}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 1200
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v10

    const/16 v13, 0xe6

    invoke-virtual {v10, v13}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1201
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->iconBounds:Landroid/graphics/RectF;

    sub-float v13, v7, v12

    const/high16 v14, 0x3f000000    # 0.5f

    mul-float/2addr v14, v12

    move/from16 v18, v3

    sub-float v3, v11, v14

    move/from16 p3, v15

    add-float v15, v7, v12

    add-float/2addr v14, v11

    invoke-virtual {v10, v13, v3, v15, v14}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1202
    const/4 v3, 0x0

    aget-object v10, v5, v3

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->iconBounds:Landroid/graphics/RectF;

    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v13}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v13

    const/4 v14, 0x0

    invoke-virtual {v1, v10, v14, v3, v13}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1203
    const/4 v3, 0x0

    :goto_8
    const v10, 0x3e3851ec    # 0.18f

    const/16 v13, 0x8

    if-ge v3, v13, :cond_c

    .line 1204
    div-int/lit8 v13, v4, 0x8

    mul-int/2addr v13, v3

    add-int/2addr v13, v6

    rem-int/2addr v13, v4

    int-to-float v13, v13

    int-to-float v14, v4

    div-float/2addr v13, v14

    .line 1205
    const v14, 0x400ccccd    # 2.2f

    int-to-float v15, v3

    mul-float/2addr v15, v14

    const/high16 v14, 0x40800000    # 4.0f

    mul-float/2addr v14, v13

    add-float/2addr v15, v14

    float-to-double v14, v15

    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v14

    double-to-float v14, v14

    mul-float/2addr v14, v12

    const v15, 0x3e4ccccd    # 0.2f

    mul-float/2addr v15, v13

    add-float/2addr v15, v10

    mul-float/2addr v14, v15

    add-float/2addr v14, v7

    .line 1206
    const v10, 0x3f733333    # 0.95f

    mul-float/2addr v10, v13

    const v15, 0x3d4ccccd    # 0.05f

    add-float/2addr v10, v15

    mul-float/2addr v10, v2

    sub-float v10, v11, v10

    .line 1207
    const v15, 0x3ed70a3d    # 0.42f

    mul-float/2addr v15, v13

    const v19, 0x3f051eb8    # 0.52f

    add-float v15, v15, v19

    mul-float/2addr v15, v12

    .line 1208
    move/from16 p4, v4

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v4

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 1209
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v4

    const v19, 0x3f266666    # 0.65f

    mul-float v19, v19, v13

    const/high16 v17, 0x3f800000    # 1.0f

    sub-float v19, v17, v19

    const/high16 v20, 0x43570000    # 215.0f

    mul-float v19, v19, v20

    move-object/from16 v20, v8

    invoke-static/range {v19 .. v19}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1210
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->iconBounds:Landroid/graphics/RectF;

    sub-float v8, v14, v15

    move/from16 p5, v11

    sub-float v11, v10, v15

    move/from16 p2, v2

    add-float v2, v14, v15

    move/from16 v19, v7

    add-float v7, v10, v15

    invoke-virtual {v4, v8, v11, v2, v7}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1211
    const/4 v2, 0x1

    aget-object v4, v5, v2

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->iconBounds:Landroid/graphics/RectF;

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v8}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v8

    const/4 v11, 0x0

    invoke-virtual {v1, v4, v11, v7, v8}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1212
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v4

    invoke-virtual {v4, v9}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 1213
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v4

    const/high16 v7, 0x43700000    # 240.0f

    const/high16 v8, 0x3f800000    # 1.0f

    sub-float v13, v8, v13

    mul-float/2addr v13, v7

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-virtual {v4, v7}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1214
    const v4, 0x3f28f5c3    # 0.66f

    mul-float/2addr v15, v4

    .line 1215
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->iconBounds:Landroid/graphics/RectF;

    sub-float v7, v14, v15

    sub-float v8, v10, v15

    add-float/2addr v14, v15

    add-float/2addr v10, v15

    invoke-virtual {v4, v7, v8, v14, v10}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1216
    const/4 v4, 0x0

    aget-object v7, v5, v4

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->iconBounds:Landroid/graphics/RectF;

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v10

    const/4 v11, 0x0

    invoke-virtual {v1, v7, v11, v8, v10}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1203
    add-int/lit8 v3, v3, 0x1

    move/from16 v2, p2

    move/from16 v4, p4

    move/from16 v11, p5

    move/from16 v7, v19

    move-object/from16 v8, v20

    goto/16 :goto_8

    .line 1218
    :cond_c
    move/from16 p2, v2

    move/from16 v19, v7

    move/from16 p5, v11

    const/4 v2, 0x2

    move v3, v2

    :goto_9
    array-length v4, v5

    if-ge v3, v4, :cond_d

    .line 1219
    add-int/lit8 v4, v3, -0x2

    .line 1220
    mul-int/lit8 v7, v4, 0x1f

    add-int/2addr v7, v6

    rem-int/lit8 v7, v7, 0x5b

    .line 1221
    int-to-float v7, v7

    const/high16 v8, 0x42b60000    # 91.0f

    div-float/2addr v7, v8

    .line 1222
    add-int/lit8 v8, v4, -0x1

    int-to-float v8, v8

    mul-float/2addr v8, v12

    const v9, 0x3e75c28f    # 0.24f

    mul-float/2addr v8, v9

    add-float v8, v19, v8

    .line 1223
    int-to-float v9, v4

    const v11, 0x3e6b851f    # 0.23f

    mul-float/2addr v9, v11

    add-float/2addr v9, v10

    const v11, 0x3dcccccd    # 0.1f

    mul-float/2addr v11, v7

    add-float/2addr v9, v11

    mul-float v9, v9, p2

    sub-float v11, p5, v9

    .line 1224
    const v9, 0x3f866666    # 1.05f

    mul-float/2addr v9, v12

    const v13, 0x3e8f5c29    # 0.28f

    mul-float v15, p3, v13

    invoke-static {v9, v15}, Ljava/lang/Math;->max(FF)F

    move-result v9

    const v13, 0x3e99999a    # 0.3f

    mul-float/2addr v13, v7

    const/high16 v14, 0x3f800000    # 1.0f

    sub-float v13, v14, v13

    mul-float/2addr v9, v13

    .line 1225
    div-int/lit8 v13, v18, 0x5b

    mul-int/2addr v4, v2

    add-int/2addr v13, v4

    rem-int/lit8 v13, v13, 0x5

    mul-int/lit8 v13, v13, 0x12

    add-int/lit8 v13, v13, 0x36

    int-to-float v4, v13

    .line 1226
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v13

    .line 1227
    invoke-virtual {v1, v4, v8, v11}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 1228
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v4

    const v14, 0x3f4ccccd    # 0.8f

    mul-float/2addr v7, v14

    const/high16 v15, 0x3f800000    # 1.0f

    sub-float v7, v15, v7

    const/high16 v16, 0x437f0000    # 255.0f

    mul-float v7, v7, v16

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-virtual {v4, v7}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1229
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->iconBounds:Landroid/graphics/RectF;

    sub-float v7, v8, v9

    const/high16 v16, 0x3e800000    # 0.25f

    mul-float v16, v16, v9

    sub-float v2, v11, v16

    add-float/2addr v8, v9

    add-float v11, v11, v16

    invoke-virtual {v4, v7, v2, v8, v11}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1230
    aget-object v2, v5, v3

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->iconBounds:Landroid/graphics/RectF;

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v7}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v7

    const/4 v8, 0x0

    invoke-virtual {v1, v2, v8, v4, v7}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1231
    invoke-virtual {v1, v13}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 1218
    add-int/lit8 v3, v3, 0x1

    const/4 v2, 0x2

    goto/16 :goto_9

    .line 1233
    :cond_d
    const/4 v8, 0x0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {v1, v8}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 1234
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {v1, v8}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 1235
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v1

    const/16 v2, 0xff

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1236
    return-void

    .line 1172
    :cond_e
    :goto_a
    return-void
.end method

.method private drawGeysers(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;)V
    .locals 18

    .line 1239
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->geyserSprite:Landroid/graphics/Bitmap;

    .line 1240
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->particleTicks:I

    .line 1241
    if-eqz v2, :cond_c

    if-gez v3, :cond_0

    goto/16 :goto_5

    .line 1242
    :cond_0
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$1300(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Z

    move-result v4

    if-eqz v4, :cond_1

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$1500(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    move-result-object v4

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->projection()Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;

    move-result-object v4

    goto :goto_0

    :cond_1
    const/4 v4, 0x0

    .line 1243
    :goto_0
    if-nez v4, :cond_2

    const-wide/16 v6, 0x0

    goto :goto_1

    :cond_2
    iget v6, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;->heading:F

    float-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v6

    .line 1244
    :goto_1
    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    double-to-float v8, v8

    const/high16 v9, 0x40800000    # 4.0f

    mul-float/2addr v8, v9

    .line 1245
    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    neg-double v6, v6

    double-to-float v6, v6

    mul-float/2addr v6, v9

    .line 1246
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$3800()[Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Geyser;

    move-result-object v7

    array-length v10, v7

    const/4 v11, 0x0

    move v12, v11

    :goto_2
    if-ge v12, v10, :cond_b

    aget-object v13, v7, v12

    .line 1247
    invoke-virtual {v13, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Geyser;->phase(I)I

    move-result v14

    .line 1248
    const/16 v15, 0x79e

    if-lt v14, v15, :cond_3

    move-object/from16 v5, p1

    move/from16 v17, v3

    move v14, v11

    const/4 v9, 0x0

    goto/16 :goto_4

    .line 1249
    :cond_3
    int-to-float v15, v14

    const/high16 v16, 0x43160000    # 150.0f

    div-float v15, v15, v16

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v5, v15}, Ljava/lang/Math;->min(FF)F

    move-result v5

    .line 1250
    const/16 v15, 0x546

    if-le v14, v15, :cond_4

    rsub-int v14, v14, 0x79e

    int-to-float v14, v14

    const/high16 v15, 0x44160000    # 600.0f

    div-float/2addr v14, v15

    mul-float/2addr v5, v14

    .line 1251
    :cond_4
    if-nez v4, :cond_6

    .line 1252
    iget-object v15, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

    iget v9, v13, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Geyser;->x:F

    iget v14, v13, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Geyser;->y:F

    iget v13, v13, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Geyser;->z:F

    invoke-direct {v0, v15, v9, v14, v13}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->position(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;FFF)Z

    move-result v9

    if-nez v9, :cond_5

    move-object/from16 v5, p1

    move/from16 v17, v3

    move v14, v11

    const/4 v9, 0x0

    goto/16 :goto_4

    .line 1253
    :cond_5
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->projected:[F

    aget v9, v9, v11

    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->projected:[F

    const/4 v14, 0x1

    aget v13, v13, v14

    .line 1254
    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    const/high16 v15, 0x40400000    # 3.0f

    invoke-static {v14, v15}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;F)I

    move-result v14

    int-to-float v14, v14

    iget v15, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->pixels:F

    iget-object v11, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

    iget v11, v11, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->scaleX:F

    mul-float/2addr v15, v11

    const/high16 v11, 0x40800000    # 4.0f

    mul-float/2addr v15, v11

    invoke-static {v14, v15}, Ljava/lang/Math;->max(FF)F

    move-result v14

    .line 1255
    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->iconBounds:Landroid/graphics/RectF;

    sub-float v11, v9, v14

    sub-float v1, v13, v14

    add-float/2addr v9, v14

    add-float/2addr v13, v14

    invoke-virtual {v15, v11, v1, v9, v13}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1256
    move/from16 v17, v3

    const/4 v14, 0x0

    goto/16 :goto_3

    .line 1257
    :cond_6
    iget v1, v13, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Geyser;->x:F

    iget v9, v13, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Geyser;->y:F

    iget v11, v13, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Geyser;->z:F

    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->projected:[F

    invoke-virtual {v4, v1, v9, v11, v14}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;->point(FFF[F)Z

    move-result v1

    if-nez v1, :cond_7

    move-object/from16 v5, p1

    move/from16 v17, v3

    const/4 v9, 0x0

    const/4 v14, 0x0

    goto/16 :goto_4

    .line 1258
    :cond_7
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->projected:[F

    const/4 v9, 0x0

    aget v1, v1, v9

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->projected:[F

    const/4 v11, 0x1

    aget v9, v9, v11

    .line 1259
    iget v11, v13, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Geyser;->x:F

    iget v14, v13, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Geyser;->y:F

    const/high16 v15, 0x41800000    # 16.0f

    add-float/2addr v14, v15

    iget v15, v13, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Geyser;->z:F

    move/from16 v17, v3

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->projected:[F

    invoke-virtual {v4, v11, v14, v15, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;->point(FFF[F)Z

    move-result v3

    if-nez v3, :cond_8

    move-object/from16 v5, p1

    const/4 v9, 0x0

    const/4 v14, 0x0

    goto :goto_4

    .line 1260
    :cond_8
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->projected:[F

    const/4 v11, 0x1

    aget v3, v3, v11

    .line 1261
    cmpg-float v11, v9, v3

    if-lez v11, :cond_a

    iget v11, v13, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Geyser;->x:F

    add-float/2addr v11, v8

    iget v14, v13, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Geyser;->y:F

    iget v13, v13, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Geyser;->z:F

    add-float/2addr v13, v6

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->projected:[F

    invoke-virtual {v4, v11, v14, v13, v15}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;->point(FFF[F)Z

    move-result v11

    if-nez v11, :cond_9

    .line 1262
    move-object/from16 v5, p1

    const/4 v9, 0x0

    const/4 v14, 0x0

    goto :goto_4

    .line 1263
    :cond_9
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    const/high16 v13, 0x40000000    # 2.0f

    invoke-static {v11, v13}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;F)I

    move-result v11

    int-to-float v11, v11

    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->projected:[F

    const/4 v14, 0x0

    aget v13, v13, v14

    sub-float/2addr v13, v1

    invoke-static {v13}, Ljava/lang/Math;->abs(F)F

    move-result v13

    invoke-static {v11, v13}, Ljava/lang/Math;->max(FF)F

    move-result v11

    .line 1264
    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->iconBounds:Landroid/graphics/RectF;

    sub-float v15, v1, v11

    add-float/2addr v1, v11

    invoke-virtual {v13, v15, v3, v1, v9}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1266
    :goto_3
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v1

    const/high16 v3, 0x43600000    # 224.0f

    mul-float/2addr v5, v3

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1267
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->iconBounds:Landroid/graphics/RectF;

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v3

    move-object/from16 v5, p1

    const/4 v9, 0x0

    invoke-virtual {v5, v2, v9, v1, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_4

    .line 1261
    :cond_a
    move-object/from16 v5, p1

    const/4 v9, 0x0

    const/4 v14, 0x0

    .line 1246
    :goto_4
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v1, p2

    move v11, v14

    move/from16 v3, v17

    const/high16 v9, 0x40800000    # 4.0f

    goto/16 :goto_2

    .line 1269
    :cond_b
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v1

    const/16 v2, 0xff

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1270
    return-void

    .line 1241
    :cond_c
    :goto_5
    return-void
.end method

.method private drawLiveOverlays(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;F)V
    .locals 22

    .line 1517
    move-object/from16 v8, p0

    move-object/from16 v9, p1

    move-object/from16 v10, p2

    iget-object v11, v10, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

    .line 1518
    invoke-direct/range {p0 .. p2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->drawGeysers(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;)V

    .line 1519
    invoke-direct/range {p0 .. p2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->drawWaterfalls(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;)V

    .line 1520
    invoke-direct/range {p0 .. p2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->drawWarpGate(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;)V

    .line 1521
    invoke-direct/range {p0 .. p2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->drawActors(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;)V

    .line 1522
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->activeZoom()F

    move-result v12

    .line 1523
    iget-object v0, v11, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->points:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :cond_0
    :goto_0
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/high16 v15, 0x40400000    # 3.0f

    if-eqz v0, :cond_7

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;

    .line 1524
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2100(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {v8, v10, v7}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->pointPosition(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 1525
    :cond_1
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->projected:[F

    aget v16, v0, v2

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->projected:[F

    aget v17, v0, v1

    .line 1526
    const/16 v18, 0x0

    cmpg-float v0, v16, v18

    if-ltz v0, :cond_0

    cmpg-float v0, v17, v18

    if-ltz v0, :cond_0

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->getWidth()I

    move-result v0

    int-to-float v0, v0

    cmpl-float v0, v16, v0

    if-gtz v0, :cond_0

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->getHeight()I

    move-result v0

    int-to-float v0, v0

    cmpl-float v0, v17, v0

    if-lez v0, :cond_2

    goto :goto_0

    .line 1527
    :cond_2
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2200(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;)I

    move-result v6

    .line 1528
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0, v7, v6}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$4200(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;I)Z

    move-result v19

    .line 1529
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0, v7, v6}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2300(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;I)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    .line 1530
    :cond_3
    invoke-direct {v8, v7, v12}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->pickupRadius(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;F)F

    move-result v20

    .line 1531
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v7

    move/from16 v3, v16

    move/from16 v4, v17

    move/from16 v5, v20

    move/from16 v21, v6

    move/from16 v6, v19

    move-object v14, v7

    move/from16 v7, v21

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->pickup(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;FFFZI)V

    .line 1532
    iget-object v0, v14, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->rewardTasks:[I

    if-eqz v0, :cond_4

    add-float v0, v17, v20

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    const/high16 v2, 0x41300000    # 11.0f

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;F)I

    move-result v1

    int-to-float v1, v1

    add-float v4, v0, v1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v14

    move/from16 v3, v16

    move/from16 v5, v19

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->drawRewardLabel(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;FFZ)V

    .line 1533
    :cond_4
    iget v0, v14, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->y:F

    iget-object v1, v10, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->y:F

    sub-float/2addr v0, v1

    .line 1534
    iget-object v1, v14, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->rewardTasks:[I

    if-nez v1, :cond_6

    if-nez v19, :cond_6

    const/high16 v1, 0x3fa00000    # 1.25f

    cmpl-float v1, v12, v1

    if-lez v1, :cond_6

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpl-float v1, v1, v15

    if-ltz v1, :cond_6

    .line 1535
    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v1

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$3000()[I

    move-result-object v2

    iget v3, v14, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->tint:I

    aget v2, v2, v3

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1536
    cmpl-float v0, v0, v18

    if-lez v0, :cond_5

    const/high16 v0, -0x40800000    # -1.0f

    goto :goto_1

    :cond_5
    const/high16 v0, 0x3f800000    # 1.0f

    .line 1537
    :goto_1
    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    const/high16 v2, 0x40800000    # 4.0f

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;F)I

    move-result v1

    int-to-float v1, v1

    add-float v1, v20, v1

    mul-float/2addr v1, v0

    add-float v6, v17, v1

    .line 1538
    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;F)I

    move-result v1

    int-to-float v1, v1

    add-float v20, v20, v1

    mul-float v0, v0, v20

    add-float v7, v17, v0

    .line 1539
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v0

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    const v2, 0x3f8ccccd    # 1.1f

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1540
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0, v15}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;F)I

    move-result v0

    int-to-float v0, v0

    sub-float v1, v16, v0

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v5

    move-object/from16 v0, p1

    move v2, v7

    move/from16 v3, v16

    move v4, v6

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1541
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0, v15}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;F)I

    move-result v0

    int-to-float v0, v0

    add-float v1, v16, v0

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v5

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1543
    :cond_6
    goto/16 :goto_0

    .line 1544
    :cond_7
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    const/4 v3, 0x5

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$4300(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;I)Z

    move-result v0

    if-nez v0, :cond_8

    return-void

    .line 1545
    :cond_8
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$1300(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Z

    move-result v0

    const/4 v3, 0x0

    if-eqz v0, :cond_9

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$1500(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->projection()Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;

    move-result-object v0

    goto :goto_2

    :cond_9
    move-object v0, v3

    .line 1546
    :goto_2
    if-nez v0, :cond_a

    iget-object v4, v10, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->x:F

    iget-object v5, v10, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->y:F

    iget-object v6, v10, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget v6, v6, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->z:F

    invoke-direct {v8, v11, v4, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->position(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;FFF)Z

    move-result v4

    goto :goto_3

    .line 1547
    :cond_a
    iget-object v4, v10, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->x:F

    iget-object v5, v10, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->y:F

    const/high16 v6, 0x3f800000    # 1.0f

    add-float/2addr v5, v6

    iget-object v6, v10, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget v6, v6, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->z:F

    iget-object v7, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->projected:[F

    invoke-virtual {v0, v4, v5, v6, v7}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;->player(FFF[F)Z

    move-result v4

    .line 1548
    :goto_3
    if-nez v4, :cond_b

    return-void

    .line 1549
    :cond_b
    iget-object v4, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->projected:[F

    aget v4, v4, v2

    iget-object v5, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->projected:[F

    aget v5, v5, v1

    .line 1550
    iget-object v6, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$4400(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v6, v15

    .line 1551
    iget-object v7, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v7}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$4500(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Z

    move-result v7

    const/4 v12, -0x1

    if-eqz v7, :cond_c

    .line 1552
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v0

    const v1, -0xfdf8ef

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1553
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    const/high16 v1, 0x40e00000    # 7.0f

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;F)I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, v6

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {v9, v4, v5, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1554
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v0

    invoke-virtual {v0, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 1555
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    const/high16 v1, 0x40b00000    # 5.5f

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;F)I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, v6

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {v9, v4, v5, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1556
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v0

    const v1, -0xbb1c60

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1557
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    const/high16 v1, 0x40600000    # 3.5f

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;F)I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, v6

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {v9, v4, v5, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto/16 :goto_6

    .line 1558
    :cond_c
    iget-object v7, v10, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->animation:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Animation;

    const/high16 v13, 0x42280000    # 42.0f

    if-eqz v7, :cond_f

    .line 1559
    iget-object v3, v10, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->animation:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Animation;

    .line 1560
    if-nez v0, :cond_d

    move/from16 v0, p3

    goto :goto_4

    :cond_d
    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;->heading:F

    .line 1561
    :goto_4
    iget-object v7, v10, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget v7, v7, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->facingYaw:F

    invoke-static {v7, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Animation;->direction(FF)I

    move-result v0

    .line 1562
    iget-object v7, v10, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget-object v7, v7, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->pose:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Pose;

    if-eqz v7, :cond_e

    iget-object v7, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Animation;->name:Ljava/lang/String;

    iget-object v11, v10, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget-object v11, v11, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->pose:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Pose;

    iget-object v11, v11, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Pose;->name:Ljava/lang/String;

    invoke-virtual {v7, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_e

    .line 1563
    iget-object v2, v10, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->pose:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Pose;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Pose;->frame:I

    iget v7, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Animation;->frames:I

    sub-int/2addr v7, v1

    invoke-static {v2, v7}, Ljava/lang/Math;->min(II)I

    move-result v2

    goto :goto_5

    :cond_e
    nop

    .line 1564
    :goto_5
    mul-int/lit8 v2, v2, 0x8

    add-int/2addr v2, v0

    .line 1565
    iget v0, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Animation;->columns:I

    rem-int v0, v2, v0

    iget v1, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Animation;->width:I

    mul-int/2addr v0, v1

    .line 1566
    iget v1, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Animation;->columns:I

    div-int/2addr v2, v1

    iget v1, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Animation;->height:I

    mul-int/2addr v2, v1

    .line 1567
    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->animationCell:Landroid/graphics/Rect;

    iget v7, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Animation;->width:I

    add-int/2addr v7, v0

    iget v10, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Animation;->height:I

    add-int/2addr v10, v2

    invoke-virtual {v1, v0, v2, v7, v10}, Landroid/graphics/Rect;->set(IIII)V

    .line 1568
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0, v13}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;F)I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, v6

    const/high16 v1, 0x423c0000    # 47.0f

    div-float/2addr v0, v1

    .line 1569
    iget v1, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Animation;->left:I

    int-to-float v1, v1

    mul-float/2addr v1, v0

    add-float/2addr v4, v1

    iget v1, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Animation;->top:I

    int-to-float v1, v1

    mul-float/2addr v1, v0

    add-float/2addr v5, v1

    .line 1570
    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->iconBounds:Landroid/graphics/RectF;

    iget v2, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Animation;->width:I

    int-to-float v2, v2

    mul-float/2addr v2, v0

    add-float/2addr v2, v4

    iget v6, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Animation;->height:I

    int-to-float v6, v6

    mul-float/2addr v6, v0

    add-float/2addr v6, v5

    invoke-virtual {v1, v4, v5, v2, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1571
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v0

    invoke-virtual {v0, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 1572
    iget-object v0, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Animation;->image:Landroid/graphics/Bitmap;

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->animationCell:Landroid/graphics/Rect;

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->iconBounds:Landroid/graphics/RectF;

    iget-object v3, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v3

    invoke-virtual {v9, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1573
    goto :goto_6

    .line 1574
    :cond_f
    iget-object v0, v11, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->playerSprite:Landroid/graphics/Bitmap;

    .line 1575
    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v1, v13}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;F)I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v6

    .line 1576
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v2, v6

    const/high16 v6, 0x3f000000    # 0.5f

    mul-float/2addr v2, v6

    .line 1577
    iget-object v6, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->iconBounds:Landroid/graphics/RectF;

    sub-float v7, v4, v2

    sub-float v1, v5, v1

    add-float/2addr v4, v2

    invoke-virtual {v6, v7, v1, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1578
    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {v1, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 1579
    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->iconBounds:Landroid/graphics/RectF;

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v2

    invoke-virtual {v9, v0, v3, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1581
    :goto_6
    return-void
.end method

.method private drawLocation(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;FFF)V
    .locals 7

    .line 1129
    iget v0, p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->category:I

    const/16 v1, 0xa

    if-ne v0, v1, :cond_1

    iget v0, p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->tint:I

    const/16 v2, 0x8

    if-eq v0, v2, :cond_0

    iget v0, p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->tint:I

    const/16 v2, 0x9

    if-ne v0, v2, :cond_1

    .line 1130
    :cond_0
    invoke-direct/range {p0 .. p5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->drawBlueVent(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;FFF)V

    .line 1131
    return-void

    .line 1133
    :cond_1
    iget v0, p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->category:I

    const/4 v2, -0x1

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    if-ne v0, v1, :cond_3

    .line 1134
    invoke-direct {p0, p2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->ventSprite(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 1135
    if-eqz v0, :cond_2

    .line 1136
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->activeZoom()F

    move-result v1

    .line 1137
    float-to-double v5, v1

    invoke-static {v5, v6}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v5

    double-to-float v1, v5

    const v5, 0x4019999a    # 2.4f

    invoke-static {v5, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v3, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    mul-float/2addr p5, v1

    invoke-direct {p0, v0, p3, p4, p5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->ventBounds(Landroid/graphics/Bitmap;FFF)V

    .line 1138
    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {p3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object p3

    invoke-virtual {p3, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1139
    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {p3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object p3

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$3200()[Landroid/graphics/PorterDuffColorFilter;

    move-result-object p4

    iget p2, p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->tint:I

    add-int/lit8 p2, p2, -0x6

    aget-object p2, p4, p2

    invoke-virtual {p3, p2}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 1140
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->iconBounds:Landroid/graphics/RectF;

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {p3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object p3

    invoke-virtual {p1, v0, v4, p2, p3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1141
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object p1

    invoke-virtual {p1, v4}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 1143
    :cond_2
    return-void

    .line 1145
    :cond_3
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v0

    const v1, -0x10fdf8ef

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1146
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    const/high16 v1, 0x3fc00000    # 1.5f

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;F)I

    move-result v0

    int-to-float v0, v0

    add-float/2addr v0, p5

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v5

    invoke-virtual {p1, p3, p4, v0, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1147
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v0

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$3000()[I

    move-result-object v5

    iget v6, p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->tint:I

    aget v5, v5, v6

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 1148
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v0

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    const v6, 0x3fb33333    # 1.4f

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1149
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v0

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1150
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;F)I

    move-result v0

    int-to-float v0, v0

    add-float/2addr v0, p5

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {p1, p3, p4, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1151
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v0

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1152
    iget-object v0, p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->artwork:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_4

    .line 1153
    iget-object v0, p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->artwork:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->artwork:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    .line 1154
    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v1

    div-float/2addr p5, v1

    .line 1155
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->iconBounds:Landroid/graphics/RectF;

    mul-float/2addr v0, p5

    sub-float v3, p3, v0

    sub-float v5, p4, p5

    add-float/2addr p3, v0

    add-float/2addr p4, p5

    invoke-virtual {v1, v3, v5, p3, p4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1156
    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {p3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object p3

    invoke-virtual {p3, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1157
    iget-object p2, p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->artwork:Landroid/graphics/Bitmap;

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->iconBounds:Landroid/graphics/RectF;

    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {p4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object p4

    invoke-virtual {p1, p2, v4, p3, p4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1159
    :cond_4
    return-void
.end method

.method private drawRewardLabel(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;FFZ)V
    .locals 3

    .line 1104
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v0

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 1105
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1106
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v0

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1107
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    const/high16 v2, 0x40200000    # 2.5f

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1108
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v0

    const v1, -0xfdf8ef

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1109
    iget-object v0, p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->event:Ljava/lang/String;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {p1, v0, p3, p4, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1110
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v0

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1111
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v0

    if-eqz p5, :cond_0

    const p5, -0x524b43

    goto :goto_0

    :cond_0
    const p5, -0x1e0801

    :goto_0
    invoke-virtual {v0, p5}, Landroid/graphics/Paint;->setColor(I)V

    .line 1112
    iget-object p2, p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->event:Ljava/lang/String;

    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {p5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object p5

    invoke-virtual {p1, p2, p3, p4, p5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1113
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object p1

    sget-object p2, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 1114
    return-void
.end method

.method private drawWarpGate(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;)V
    .locals 18

    .line 1311
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->warpGate:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$WarpGate;

    .line 1312
    if-nez v3, :cond_0

    return-void

    .line 1313
    :cond_0
    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->claimed:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;

    invoke-virtual {v3, v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$WarpGate;->open(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;)Z

    move-result v4

    .line 1314
    if-eqz v4, :cond_1

    iget-object v5, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$WarpGate;->switchOpen:Landroid/graphics/Bitmap;

    goto :goto_0

    :cond_1
    iget-object v5, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$WarpGate;->switchClosed:Landroid/graphics/Bitmap;

    .line 1315
    :goto_0
    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

    iget-object v7, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$WarpGate;->switchPosition:[F

    .line 1316
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    int-to-float v9, v9

    div-float/2addr v8, v9

    .line 1315
    const/high16 v9, 0x3fc00000    # 1.5f

    invoke-direct {v0, v6, v7, v9, v8}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->placeWarpSprite(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;[FFF)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 1316
    invoke-direct {v0, v1, v5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->drawWarpSprite(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;)Z

    .line 1317
    :cond_2
    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

    iget-object v6, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$WarpGate;->center:[F

    iget v7, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$WarpGate;->height:F

    const/high16 v8, 0x40000000    # 2.0f

    mul-float/2addr v7, v8

    iget v8, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$WarpGate;->ringAspect:F

    invoke-direct {v0, v5, v6, v7, v8}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->placeWarpSprite(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;[FFF)Z

    move-result v5

    if-nez v5, :cond_3

    return-void

    .line 1318
    :cond_3
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->iconBounds:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->iconBounds:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerY()F

    move-result v6

    .line 1319
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->iconBounds:Landroid/graphics/RectF;

    invoke-virtual {v7}, Landroid/graphics/RectF;->width()F

    move-result v7

    const v8, 0x3ed1eb85    # 0.41f

    mul-float/2addr v7, v8

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->iconBounds:Landroid/graphics/RectF;

    invoke-virtual {v9}, Landroid/graphics/RectF;->height()F

    move-result v9

    mul-float/2addr v9, v8

    .line 1320
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->iconBounds:Landroid/graphics/RectF;

    invoke-virtual {v3, v8}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$WarpGate;->placeFrame(Landroid/graphics/RectF;)V

    .line 1321
    iget-object v8, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$WarpGate;->frame:Landroid/graphics/Bitmap;

    invoke-direct {v0, v1, v8}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->drawWarpSprite(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;)Z

    move-result v8

    if-eqz v8, :cond_6

    if-nez v4, :cond_4

    goto/16 :goto_2

    .line 1322
    :cond_4
    invoke-static {v7, v9}, Ljava/lang/Math;->min(FF)F

    move-result v4

    const v8, 0x3e428f5c    # 0.19f

    mul-float/2addr v4, v8

    .line 1323
    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->particleTicks:I

    const/4 v8, 0x0

    invoke-static {v8, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 1324
    rem-int/lit16 v2, v2, 0x1c2

    int-to-float v2, v2

    const/high16 v10, 0x43e10000    # 450.0f

    div-float/2addr v2, v10

    const v10, 0x40c90fdb

    mul-float/2addr v2, v10

    .line 1325
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v10

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$3700()Landroid/graphics/PorterDuffXfermode;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 1326
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v10

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$3400()Landroid/graphics/PorterDuffColorFilter;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 1327
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v10

    const/16 v11, 0xeb

    invoke-virtual {v10, v11}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1328
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->iconBounds:Landroid/graphics/RectF;

    sub-float v11, v5, v7

    sub-float v12, v6, v9

    add-float v13, v5, v7

    add-float v14, v6, v9

    invoke-virtual {v10, v11, v12, v13, v14}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1329
    iget-object v10, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$WarpGate;->glow:Landroid/graphics/Bitmap;

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->iconBounds:Landroid/graphics/RectF;

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v12}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v12

    const/4 v13, 0x0

    invoke-virtual {v1, v10, v13, v11, v12}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1330
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v10

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$3600()Landroid/graphics/PorterDuffColorFilter;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 1331
    const/high16 v10, 0x40200000    # 2.5f

    mul-float/2addr v10, v4

    .line 1332
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->iconBounds:Landroid/graphics/RectF;

    sub-float v12, v5, v10

    sub-float v14, v6, v10

    add-float v15, v5, v10

    add-float/2addr v10, v6

    invoke-virtual {v11, v12, v14, v15, v10}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1333
    iget-object v10, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$WarpGate;->spark:Landroid/graphics/Bitmap;

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->iconBounds:Landroid/graphics/RectF;

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v12}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v12

    invoke-virtual {v1, v10, v13, v11, v12}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1334
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v10

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$3400()Landroid/graphics/PorterDuffColorFilter;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 1335
    nop

    :goto_1
    const/16 v10, 0xc

    if-ge v8, v10, :cond_5

    .line 1336
    float-to-double v10, v2

    int-to-double v14, v8

    const-wide v16, 0x3fe0c152382d7365L    # 0.5235987755982988

    mul-double v14, v14, v16

    add-double/2addr v10, v14

    .line 1337
    invoke-static {v10, v11}, Ljava/lang/Math;->cos(D)D

    move-result-wide v14

    double-to-float v12, v14

    mul-float/2addr v12, v7

    add-float/2addr v12, v5

    .line 1338
    invoke-static {v10, v11}, Ljava/lang/Math;->sin(D)D

    move-result-wide v10

    double-to-float v10, v10

    mul-float/2addr v10, v9

    add-float/2addr v10, v6

    .line 1339
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->iconBounds:Landroid/graphics/RectF;

    sub-float v14, v12, v4

    sub-float v15, v10, v4

    add-float/2addr v12, v4

    add-float/2addr v10, v4

    invoke-virtual {v11, v14, v15, v12, v10}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1340
    iget-object v10, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$WarpGate;->spark:Landroid/graphics/Bitmap;

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->iconBounds:Landroid/graphics/RectF;

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v12}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v12

    invoke-virtual {v1, v10, v13, v11, v12}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1335
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 1342
    :cond_5
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {v1, v13}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 1343
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {v1, v13}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 1344
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v1

    const/16 v2, 0xff

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1345
    return-void

    .line 1321
    :cond_6
    :goto_2
    return-void
.end method

.method private drawWarpSprite(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;)Z
    .locals 3

    .line 1367
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->iconBounds:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->right:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-ltz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->iconBounds:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    cmpg-float v0, v0, v1

    if-ltz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->iconBounds:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->getWidth()I

    move-result v1

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->iconBounds:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    .line 1368
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->getHeight()I

    move-result v1

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    goto :goto_0

    .line 1369
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v0

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1370
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->iconBounds:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {p1, p2, v2, v0, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1371
    const/4 p1, 0x1

    return p1

    .line 1368
    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method private drawWaterfalls(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;)V
    .locals 21

    .line 1273
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->particleTicks:I

    .line 1274
    if-gez v3, :cond_0

    return-void

    .line 1275
    :cond_0
    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->waterfalls:[Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Waterfall;

    array-length v5, v4

    const/4 v6, 0x0

    move v7, v6

    :goto_0
    if-ge v7, v5, :cond_6

    aget-object v8, v4, v7

    .line 1276
    iget-object v9, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

    iget-object v10, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Waterfall;->top:[F

    aget v10, v10, v6

    iget-object v11, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Waterfall;->top:[F

    const/4 v12, 0x1

    aget v11, v11, v12

    iget-object v13, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Waterfall;->top:[F

    const/4 v14, 0x2

    aget v13, v13, v14

    invoke-direct {v0, v9, v10, v11, v13}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->position(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;FFF)Z

    move-result v9

    if-nez v9, :cond_1

    move-object/from16 v18, v4

    move/from16 v19, v5

    move/from16 v17, v7

    goto/16 :goto_3

    .line 1277
    :cond_1
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->projected:[F

    aget v9, v9, v6

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->projected:[F

    aget v10, v10, v12

    .line 1278
    iget-object v11, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

    iget-object v13, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Waterfall;->bottom:[F

    aget v13, v13, v6

    iget-object v15, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Waterfall;->bottom:[F

    aget v15, v15, v12

    iget-object v12, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Waterfall;->bottom:[F

    aget v12, v12, v14

    invoke-direct {v0, v11, v13, v15, v12}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->position(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;FFF)Z

    move-result v11

    if-nez v11, :cond_2

    move-object/from16 v18, v4

    move/from16 v19, v5

    move/from16 v17, v7

    goto/16 :goto_3

    .line 1279
    :cond_2
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->projected:[F

    aget v11, v11, v6

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->projected:[F

    const/4 v13, 0x1

    aget v12, v12, v13

    .line 1280
    sub-float v13, v11, v9

    sub-float v14, v12, v10

    .line 1281
    move/from16 v17, v7

    float-to-double v6, v13

    move-object/from16 v18, v4

    move/from16 v19, v5

    float-to-double v4, v14

    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v6

    double-to-float v6, v6

    .line 1282
    const/high16 v7, 0x3f800000    # 1.0f

    cmpg-float v14, v6, v7

    if-gez v14, :cond_3

    goto/16 :goto_3

    .line 1283
    :cond_3
    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    const/high16 v15, 0x40000000    # 2.0f

    invoke-static {v14, v15}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;F)I

    move-result v14

    int-to-float v14, v14

    iget v7, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Waterfall;->width:F

    mul-float/2addr v7, v6

    iget-object v15, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Waterfall;->top:[F

    const/16 v16, 0x1

    aget v15, v15, v16

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Waterfall;->bottom:[F

    aget v2, v2, v16

    sub-float/2addr v15, v2

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v15, v2

    div-float/2addr v7, v15

    invoke-static {v14, v7}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 1284
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v7

    .line 1285
    invoke-virtual {v1, v9, v10}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1286
    neg-float v9, v13

    float-to-double v9, v9

    invoke-static {v9, v10, v4, v5}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v4

    double-to-float v4, v4

    invoke-virtual {v1, v4}, Landroid/graphics/Canvas;->rotate(F)V

    .line 1287
    const/4 v4, 0x0

    :goto_1
    const/16 v5, 0xe

    if-ge v4, v5, :cond_4

    .line 1288
    rem-int/lit16 v5, v3, 0x1ef

    mul-int/lit8 v10, v4, 0x23

    add-int/2addr v5, v10

    rem-int/lit16 v5, v5, 0x1ef

    int-to-float v5, v5

    const v10, 0x43f78000    # 495.0f

    div-float/2addr v5, v10

    .line 1289
    mul-float v10, v6, v5

    .line 1290
    const v13, 0x3ed70a3d    # 0.42f

    mul-float/2addr v13, v5

    const v14, 0x3f2e147b    # 0.68f

    add-float/2addr v13, v14

    mul-float/2addr v13, v2

    .line 1291
    rem-int/lit8 v14, v4, 0x3

    const/4 v15, 0x1

    sub-int/2addr v14, v15

    int-to-float v14, v14

    mul-float/2addr v14, v13

    const v16, 0x3e6147ae    # 0.22f

    mul-float v14, v14, v16

    .line 1292
    const v16, 0x3e23d70a    # 0.16f

    mul-float v16, v16, v6

    .line 1293
    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->iconBounds:Landroid/graphics/RectF;

    sub-float v9, v14, v13

    move/from16 v20, v6

    sub-float v6, v10, v16

    add-float/2addr v14, v13

    add-float v10, v10, v16

    invoke-virtual {v15, v9, v6, v14, v10}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1294
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v6

    const v9, 0x3eeb851f    # 0.46f

    mul-float/2addr v5, v9

    const/high16 v9, 0x3f800000    # 1.0f

    sub-float v5, v9, v5

    const/high16 v9, 0x43000000    # 128.0f

    mul-float/2addr v5, v9

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {v6, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1295
    iget-object v5, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Waterfall;->stream:Landroid/graphics/Bitmap;

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->iconBounds:Landroid/graphics/RectF;

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v9}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v9

    const/4 v10, 0x0

    invoke-virtual {v1, v5, v10, v6, v9}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1287
    add-int/lit8 v4, v4, 0x1

    move/from16 v6, v20

    goto :goto_1

    .line 1297
    :cond_4
    invoke-virtual {v1, v7}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 1298
    const/4 v4, 0x0

    :goto_2
    const/4 v5, 0x3

    if-ge v4, v5, :cond_5

    .line 1299
    rem-int/lit16 v5, v3, 0x41a

    mul-int/lit16 v6, v4, 0x15e

    add-int/2addr v5, v6

    rem-int/lit16 v5, v5, 0x41a

    int-to-float v5, v5

    const v6, 0x44834000    # 1050.0f

    div-float/2addr v5, v6

    .line 1300
    const v6, 0x3f866666    # 1.05f

    add-float/2addr v6, v5

    mul-float/2addr v6, v2

    .line 1301
    mul-float v7, v5, v2

    const v9, 0x3f266666    # 0.65f

    mul-float/2addr v7, v9

    sub-float v7, v12, v7

    .line 1302
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->iconBounds:Landroid/graphics/RectF;

    sub-float v10, v11, v6

    sub-float v13, v7, v6

    add-float v14, v11, v6

    add-float/2addr v7, v6

    invoke-virtual {v9, v10, v13, v14, v7}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1303
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v6

    const/high16 v7, 0x42b40000    # 90.0f

    const/high16 v9, 0x3f800000    # 1.0f

    sub-float v5, v9, v5

    mul-float/2addr v5, v7

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {v6, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1304
    iget-object v5, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Waterfall;->mist:Landroid/graphics/Bitmap;

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->iconBounds:Landroid/graphics/RectF;

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v7}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v7

    const/4 v10, 0x0

    invoke-virtual {v1, v5, v10, v6, v7}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1298
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 1275
    :cond_5
    :goto_3
    add-int/lit8 v7, v17, 0x1

    move-object/from16 v2, p2

    move-object/from16 v4, v18

    move/from16 v5, v19

    const/4 v6, 0x0

    goto/16 :goto_0

    .line 1307
    :cond_6
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v1

    const/16 v2, 0xff

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1308
    return-void
.end method

.method private fingerSpan(Landroid/view/MotionEvent;)F
    .locals 5

    .line 1034
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v3

    sub-float/2addr v1, v3

    float-to-double v3, v1

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    sub-float/2addr v0, p1

    float-to-double v0, v0

    invoke-static {v3, v4, v0, v1}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v0

    double-to-float p1, v0

    return p1
.end method

.method private hit(FF)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;
    .locals 10

    .line 970
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$700(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$1300(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Z

    move-result v0

    if-nez v0, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->pixels:F

    const/4 v2, 0x0

    cmpg-float v0, v0, v2

    if-gtz v0, :cond_0

    goto/16 :goto_2

    .line 971
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$1800(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$1900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    move-result-object v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$700(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    move-result-object v2

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->id:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->showsLiveDetail(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    return-object v1

    .line 972
    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    const/high16 v2, 0x41a00000    # 20.0f

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;F)I

    move-result v0

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v3, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;F)I

    move-result v2

    mul-int/2addr v0, v2

    int-to-float v0, v0

    .line 973
    nop

    .line 974
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$700(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    move-result-object v2

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->points:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    :goto_0
    if-ltz v2, :cond_8

    .line 975
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$700(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    move-result-object v4

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->points:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;

    .line 976
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v5, v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2100(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;)Z

    move-result v5

    if-nez v5, :cond_2

    goto/16 :goto_1

    .line 977
    :cond_2
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$700(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    move-result-object v5

    invoke-direct {p0, v5, v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->pointPosition(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;)Z

    move-result v5

    if-nez v5, :cond_3

    goto/16 :goto_1

    .line 978
    :cond_3
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->projected:[F

    const/4 v6, 0x0

    aget v5, v5, v6

    sub-float v5, p1, v5

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->projected:[F

    aget v7, v7, v3

    sub-float v7, p2, v7

    .line 979
    iget v8, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->category:I

    const/16 v9, 0xa

    if-ne v8, v9, :cond_6

    iget v8, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->tint:I

    const/16 v9, 0x8

    if-eq v8, v9, :cond_6

    iget v8, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->tint:I

    const/16 v9, 0x9

    if-eq v8, v9, :cond_6

    .line 980
    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->ventSprite(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;)Landroid/graphics/Bitmap;

    move-result-object v5

    .line 981
    if-nez v5, :cond_4

    goto :goto_1

    .line 982
    :cond_4
    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->projected:[F

    aget v6, v7, v6

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->projected:[F

    aget v7, v7, v3

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    const/high16 v9, 0x41200000    # 10.0f

    invoke-static {v8, v9}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;F)I

    move-result v8

    int-to-float v8, v8

    invoke-direct {p0, v5, v6, v7, v8}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->ventBounds(Landroid/graphics/Bitmap;FFF)V

    .line 983
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->iconBounds:Landroid/graphics/RectF;

    invoke-virtual {v5, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v5

    if-nez v5, :cond_5

    goto :goto_1

    .line 984
    :cond_5
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->iconBounds:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    sub-float v5, p1, v5

    .line 985
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->iconBounds:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerY()F

    move-result v6

    sub-float v6, p2, v6

    const v7, 0x3f4ccccd    # 0.8f

    mul-float/2addr v7, v6

    .line 987
    :cond_6
    mul-float/2addr v5, v5

    mul-float/2addr v7, v7

    add-float/2addr v5, v7

    .line 988
    cmpg-float v6, v5, v0

    if-gez v6, :cond_7

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v7, v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2200(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;)I

    move-result v7

    invoke-static {v6, v4, v7}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2300(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;I)Z

    move-result v6

    if-eqz v6, :cond_7

    .line 989
    nop

    .line 990
    move-object v1, v4

    move v0, v5

    .line 974
    :cond_7
    :goto_1
    add-int/lit8 v2, v2, -0x1

    goto/16 :goto_0

    .line 993
    :cond_8
    return-object v1

    .line 970
    :cond_9
    :goto_2
    return-object v1
.end method

.method private lightFilter(I)Landroid/graphics/LightingColorFilter;
    .locals 2

    .line 1438
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->lastLight:I

    if-eq p1, v0, :cond_1

    .line 1439
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->lastLight:I

    .line 1440
    const v0, 0xffffff

    if-ne p1, v0, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    new-instance v0, Landroid/graphics/LightingColorFilter;

    const/high16 v1, -0x1000000

    or-int/2addr p1, v1

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Landroid/graphics/LightingColorFilter;-><init>(II)V

    move-object p1, v0

    :goto_0
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->currentLight:Landroid/graphics/LightingColorFilter;

    .line 1442
    :cond_1
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->currentLight:Landroid/graphics/LightingColorFilter;

    return-object p1
.end method

.method private mapScale(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;F)F
    .locals 7

    .line 1446
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->width:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->height:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 1447
    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v2, p2, v1

    if-ltz v2, :cond_0

    mul-float/2addr p2, v0

    return p2

    .line 1449
    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->getWidth()I

    move-result v2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->getHeight()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    int-to-float v2, v2

    iget v3, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->width:I

    int-to-double v3, v3

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->height:I

    int-to-double v5, p1

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v3

    double-to-float p1, v3

    div-float/2addr v2, p1

    .line 1450
    sub-float/2addr v1, p2

    const/high16 p1, 0x3f000000    # 0.5f

    div-float/2addr v1, p1

    .line 1451
    sub-float/2addr v2, v0

    mul-float/2addr v2, v1

    add-float/2addr v0, v2

    return v0
.end method

.method private pickup(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;FFFZI)V
    .locals 6

    .line 1067
    iget v0, p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->category:I

    const/16 v1, 0xa

    if-lt v0, v1, :cond_0

    .line 1068
    invoke-direct/range {p0 .. p5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->drawLocation(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;FFF)V

    .line 1069
    return-void

    .line 1071
    :cond_0
    const-string v0, "orb_crate"

    iget-object v1, p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->kind:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$700(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    move-result-object v0

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->claimed:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;

    if-eqz v0, :cond_1

    .line 1072
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$700(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    move-result-object v0

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->actorArt:Ljava/util/Map;

    iget v1, p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->id:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$ActorArt;

    .line 1073
    if-eqz v0, :cond_1

    iget-boolean v0, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$ActorArt;->steelCrate:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$700(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    move-result-object v0

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->claimed:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;

    iget v1, p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->id:I

    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;->crateIntact(I)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    .line 1074
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$700(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    move-result-object v0

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->brokenCrates:Ljava/util/Set;

    iget v1, p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->id:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 1076
    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2800(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)[Landroid/graphics/Bitmap;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget v0, p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->category:I

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2800(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)[Landroid/graphics/Bitmap;

    move-result-object v2

    array-length v2, v2

    if-ge v0, v2, :cond_2

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2800(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)[Landroid/graphics/Bitmap;

    move-result-object v0

    iget v2, p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->category:I

    aget-object v0, v0, v2

    goto :goto_0

    :cond_2
    move-object v0, v1

    .line 1077
    :goto_0
    iget v2, p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->category:I

    const/4 v3, 0x1

    const v4, -0x77fdf8ef

    const/high16 v5, 0x3f800000    # 1.0f

    if-ne v2, v3, :cond_4

    .line 1078
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v2

    if-eqz p6, :cond_3

    move v3, v4

    goto :goto_1

    :cond_3
    const v3, -0x26fdf8ef

    :goto_1
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1079
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v2, v5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;F)I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v2, p5

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v3

    invoke-virtual {p1, p3, p4, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1081
    :cond_4
    const/16 v2, 0x64

    if-eqz v0, :cond_6

    .line 1082
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p7

    int-to-float p7, p7

    div-float/2addr p2, p7

    .line 1083
    invoke-static {v5, p2}, Ljava/lang/Math;->max(FF)F

    move-result p7

    div-float/2addr p5, p7

    .line 1084
    iget-object p7, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->iconBounds:Landroid/graphics/RectF;

    mul-float/2addr p2, p5

    sub-float v3, p3, p2

    sub-float v4, p4, p5

    add-float/2addr p3, p2

    add-float/2addr p4, p5

    invoke-virtual {p7, v3, v4, p3, p4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1085
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {p2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object p2

    const/4 p3, -0x1

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1086
    if-eqz p6, :cond_5

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {p2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object p2

    invoke-virtual {p2, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1087
    :cond_5
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->iconBounds:Landroid/graphics/RectF;

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {p3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object p3

    invoke-virtual {p1, v0, v1, p2, p3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1088
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object p1

    const/16 p2, 0xff

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1089
    goto :goto_3

    .line 1090
    :cond_6
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v0

    if-eqz p6, :cond_7

    goto :goto_2

    :cond_7
    const v4, -0x11fdf8ef

    :goto_2
    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 1091
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    const v1, 0x3fb33333    # 1.4f

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;F)I

    move-result v0

    int-to-float v0, v0

    add-float/2addr v0, p5

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {p1, p3, p4, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1092
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v0

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$3000()[I

    move-result-object v1

    iget p2, p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->tint:I

    aget p2, v1, p2

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1093
    if-eqz p6, :cond_8

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {p2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object p2

    invoke-virtual {p2, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1094
    :cond_8
    if-gez p7, :cond_9

    if-nez p6, :cond_9

    .line 1095
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {p2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object p2

    sget-object p6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, p6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1096
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {p2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object p2

    iget-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    const p7, 0x3f99999a    # 1.2f

    invoke-static {p6, p7}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;F)I

    move-result p6

    int-to-float p6, p6

    invoke-virtual {p2, p6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1098
    :cond_9
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {p2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object p2

    invoke-virtual {p1, p3, p4, p5, p2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1099
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object p1

    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1101
    :goto_3
    return-void
.end method

.method private pickupRadius(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;F)F
    .locals 3

    .line 1061
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->category:I

    const/16 v1, 0xa

    if-lt v0, v1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    const/high16 p2, 0x41200000    # 10.0f

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;F)I

    move-result p1

    int-to-float p1, p1

    return p1

    .line 1062
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->category:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    const/high16 p1, 0x41100000    # 9.0f

    goto :goto_1

    :cond_1
    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->category:I

    if-eqz v1, :cond_3

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->category:I

    const/4 v1, 0x6

    if-lt p1, v1, :cond_2

    goto :goto_0

    :cond_2
    const/high16 p1, 0x40c00000    # 6.0f

    goto :goto_1

    :cond_3
    :goto_0
    const/high16 p1, 0x40a00000    # 5.0f

    :goto_1
    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;F)I

    move-result p1

    int-to-float p1, p1

    .line 1063
    float-to-double v0, p2

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float p2, v0

    const v0, 0x4019999a    # 2.4f

    invoke-static {v0, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    mul-float/2addr p1, p2

    return p1
.end method

.method private placeWarpSprite(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;[FFF)Z
    .locals 10

    .line 1348
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$1300(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$1500(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->projection()Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 1349
    :goto_0
    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_1

    .line 1350
    aget v4, p2, v3

    aget v5, p2, v2

    aget v6, p2, v1

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->projected:[F

    invoke-virtual {v0, v4, v5, v6, v7}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;->point(FFF[F)Z

    move-result v4

    if-nez v4, :cond_2

    return v3

    .line 1351
    :cond_1
    aget v4, p2, v3

    aget v5, p2, v2

    aget v6, p2, v1

    invoke-direct {p0, p1, v4, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->position(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;FFF)Z

    move-result v4

    if-nez v4, :cond_2

    return v3

    .line 1352
    :cond_2
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->projected:[F

    aget v4, v4, v3

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->projected:[F

    aget v5, v5, v2

    .line 1353
    iget v6, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->pixels:F

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->scaleZ:F

    mul-float/2addr v6, p1

    mul-float/2addr v6, p3

    const/high16 p1, 0x3f000000    # 0.5f

    mul-float/2addr v6, p1

    .line 1354
    if-eqz v0, :cond_4

    .line 1355
    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;->heading:F

    float-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v6

    .line 1356
    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    double-to-float v8, v8

    mul-float/2addr v8, p3

    mul-float/2addr v8, p1

    .line 1357
    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    neg-double v6, v6

    double-to-float v6, v6

    mul-float/2addr v6, p3

    mul-float/2addr v6, p1

    .line 1358
    aget p1, p2, v3

    add-float/2addr p1, v8

    aget p3, p2, v2

    aget p2, p2, v1

    add-float/2addr p2, v6

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->projected:[F

    invoke-virtual {v0, p1, p3, p2, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;->point(FFF[F)Z

    move-result p1

    if-nez p1, :cond_3

    return v3

    .line 1359
    :cond_3
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->projected:[F

    aget p1, p1, v3

    sub-float/2addr p1, v4

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v6

    .line 1361
    :cond_4
    mul-float/2addr p4, v6

    .line 1362
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->iconBounds:Landroid/graphics/RectF;

    sub-float p2, v4, p4

    sub-float p3, v5, v6

    add-float/2addr v4, p4

    add-float/2addr v5, v6

    invoke-virtual {p1, p2, p3, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1363
    return v2
.end method

.method private pointPosition(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;)Z
    .locals 2

    .line 1055
    iget-object v0, p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->rewardTasks:[I

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->rewardPositions:Ljava/util/Map;

    iget v1, p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->task:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;

    .line 1056
    :goto_0
    if-nez v0, :cond_1

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

    iget v0, p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->x:F

    iget v1, p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->y:F

    iget p2, p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->z:F

    invoke-direct {p0, p1, v0, v1, p2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->position(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;FFF)Z

    move-result p1

    goto :goto_1

    .line 1057
    :cond_1
    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

    iget p2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;->x:F

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;->y:F

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;->z:F

    invoke-direct {p0, p1, p2, v1, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->position(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;FFF)Z

    move-result p1

    .line 1056
    :goto_1
    return p1
.end method

.method private position(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;FFF)Z
    .locals 4

    .line 1043
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$1800(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {p3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$1900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    move-result-object p3

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->id:Ljava/lang/String;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->projected:[F

    invoke-virtual {p3, p1, p2, p4, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->project(Ljava/lang/String;FF[F)Z

    move-result p1

    return p1

    .line 1044
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$1300(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    .line 1045
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$1500(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->projection()Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;

    move-result-object p1

    .line 1046
    if-eqz p1, :cond_1

    const/high16 v0, 0x3f800000    # 1.0f

    add-float/2addr p3, v0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->projected:[F

    invoke-virtual {p1, p2, p3, p4, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;->point(FFF[F)Z

    move-result p1

    if-eqz p1, :cond_1

    move v1, v2

    :cond_1
    return v1

    .line 1048
    :cond_2
    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->projected:[F

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->left:F

    invoke-virtual {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->px(F)F

    move-result p2

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->pixels:F

    mul-float/2addr p2, v3

    add-float/2addr v0, p2

    aput v0, p3, v1

    .line 1049
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->projected:[F

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->top:F

    invoke-virtual {p1, p4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->pz(F)F

    move-result p1

    iget p4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->pixels:F

    mul-float/2addr p1, p4

    add-float/2addr p3, p1

    aput p3, p2, v2

    .line 1050
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->mapRotation:Landroid/graphics/Matrix;

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->projected:[F

    invoke-virtual {p1, p2}, Landroid/graphics/Matrix;->mapPoints([F)V

    .line 1051
    return v2
.end method

.method private ventBounds(Landroid/graphics/Bitmap;FFF)V
    .locals 2

    .line 1121
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    int-to-float p1, p1

    div-float/2addr v0, p1

    .line 1122
    const p1, 0x4093d70a    # 4.62f

    mul-float/2addr p1, p4

    const v1, 0x40828f5c    # 4.08f

    mul-float/2addr v1, p4

    div-float/2addr v1, v0

    invoke-static {p1, v1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    .line 1123
    mul-float/2addr v0, p1

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v0, v1

    .line 1124
    const v1, 0x3f0a3d71    # 0.54f

    mul-float/2addr p4, v1

    add-float/2addr p3, p4

    .line 1125
    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->iconBounds:Landroid/graphics/RectF;

    sub-float v1, p2, v0

    sub-float p1, p3, p1

    add-float/2addr p2, v0

    invoke-virtual {p4, v1, p1, p2, p3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1126
    return-void
.end method

.method private ventSprite(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;)Landroid/graphics/Bitmap;
    .locals 1

    .line 1117
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$3100(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)[Landroid/graphics/Bitmap;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$3100(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)[Landroid/graphics/Bitmap;

    move-result-object v0

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->tint:I

    add-int/lit8 p1, p1, -0x6

    aget-object p1, v0, p1

    :goto_0
    return-object p1
.end method


# virtual methods
.method drawWorldOverlays(Landroid/graphics/Canvas;)V
    .locals 3

    .line 1505
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$700(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    move-result-object v0

    .line 1506
    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$1900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    move-result-object v1

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->id:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->showsLiveDetail(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 1507
    :cond_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$1900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->pixelsPerUnit()F

    move-result v1

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->scaleX:F

    div-float/2addr v1, v2

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->pixels:F

    .line 1508
    const/4 v1, 0x0

    invoke-direct {p0, p1, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->drawLiveOverlays(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;F)V

    .line 1509
    return-void

    .line 1506
    :cond_1
    :goto_0
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 965
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$1702(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;Z)Z

    .line 966
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 967
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 17

    .line 1455
    move-object/from16 v0, p0

    move-object/from16 v7, p1

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 1456
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$700(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    move-result-object v8

    .line 1457
    if-nez v8, :cond_0

    return-void

    .line 1458
    :cond_0
    iget-object v9, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

    .line 1459
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->getWidth()I

    move-result v1

    if-lez v1, :cond_d

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->getHeight()I

    move-result v1

    if-gtz v1, :cond_1

    goto/16 :goto_5

    .line 1460
    :cond_1
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$4000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)F

    move-result v1

    .line 1461
    invoke-static {v1}, Ljava/lang/Float;->isFinite(F)Z

    move-result v2

    if-nez v2, :cond_2

    const/4 v1, 0x0

    :cond_2
    move v10, v1

    .line 1462
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v1, v2

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$1100(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)F

    move-result v3

    add-float v11, v1, v3

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->getHeight()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v2

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$1200(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)F

    move-result v3

    add-float v12, v1, v3

    .line 1463
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$800(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)F

    move-result v1

    invoke-direct {v0, v9, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->mapScale(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;F)F

    move-result v1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->pixels:F

    .line 1464
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$800(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)F

    move-result v1

    const/high16 v3, 0x3f800000    # 1.0f

    cmpl-float v1, v1, v3

    if-lez v1, :cond_3

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->x:F

    invoke-virtual {v9, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->px(F)F

    move-result v1

    goto :goto_0

    :cond_3
    iget v1, v9, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->width:I

    int-to-float v1, v1

    mul-float/2addr v1, v2

    .line 1465
    :goto_0
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$800(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)F

    move-result v4

    cmpl-float v3, v4, v3

    if-lez v3, :cond_4

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->z:F

    invoke-virtual {v9, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->pz(F)F

    move-result v2

    goto :goto_1

    :cond_4
    iget v3, v9, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->height:I

    int-to-float v3, v3

    mul-float/2addr v2, v3

    .line 1466
    :goto_1
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/PointF;

    move-result-object v3

    if-eqz v3, :cond_5

    .line 1467
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/PointF;

    move-result-object v1

    iget v1, v1, Landroid/graphics/PointF;->x:F

    .line 1468
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/PointF;

    move-result-object v2

    iget v2, v2, Landroid/graphics/PointF;->y:F

    .line 1470
    :cond_5
    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->pixels:F

    mul-float/2addr v1, v3

    sub-float v1, v11, v1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->left:F

    .line 1471
    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->pixels:F

    mul-float/2addr v2, v1

    sub-float v1, v12, v2

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->top:F

    .line 1472
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->mapRotation:Landroid/graphics/Matrix;

    invoke-virtual {v1, v10, v11, v12}, Landroid/graphics/Matrix;->setRotate(FFF)V

    .line 1473
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$1300(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Z

    move-result v1

    if-eqz v1, :cond_6

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$1500(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->projection()Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;

    move-result-object v1

    if-nez v1, :cond_c

    .line 1474
    :cond_6
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$4100(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/RectF;

    move-result-object v1

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->left:F

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->top:F

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->left:F

    iget v5, v9, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->width:I

    int-to-float v5, v5

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->pixels:F

    mul-float/2addr v5, v6

    add-float/2addr v4, v5

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->top:F

    iget v6, v9, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->height:I

    int-to-float v6, v6

    iget v13, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->pixels:F

    mul-float/2addr v6, v13

    add-float/2addr v5, v6

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1475
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v1

    const/4 v13, -0x1

    invoke-virtual {v1, v13}, Landroid/graphics/Paint;->setColor(I)V

    .line 1476
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v14

    .line 1477
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v1

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->light:I

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->lightFilter(I)Landroid/graphics/LightingColorFilter;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 1478
    iget v1, v9, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->oceanColor:I

    if-eqz v1, :cond_7

    .line 1479
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v1

    iget v2, v9, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->oceanColor:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1480
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->getWidth()I

    move-result v1

    int-to-float v4, v1

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->getHeight()I

    move-result v1

    int-to-float v5, v1

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v6

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1481
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {v1, v13}, Landroid/graphics/Paint;->setColor(I)V

    .line 1483
    :cond_7
    invoke-virtual {v7, v10, v11, v12}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 1484
    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->bitmap:Landroid/graphics/Bitmap;

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$4100(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/RectF;

    move-result-object v2

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v7, v1, v4, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1485
    iget-object v1, v9, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->transitionRoutes:[Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_2
    if-ge v3, v2, :cond_a

    aget-object v5, v1, v3

    .line 1486
    iget-object v6, v5, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;->art:Landroid/graphics/Bitmap;

    if-eqz v6, :cond_9

    iget-object v6, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget v6, v6, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->x:F

    iget-object v11, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget v11, v11, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->y:F

    iget-object v12, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget v12, v12, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->z:F

    invoke-virtual {v5, v6, v11, v12}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;->near(FFF)Z

    move-result v6

    if-nez v6, :cond_8

    move-object/from16 v16, v1

    goto :goto_3

    .line 1487
    :cond_8
    iget-object v6, v5, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;->placement:Landroid/graphics/Rect;

    .line 1488
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v11}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$4100(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/RectF;

    move-result-object v11

    iget v12, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->left:F

    iget v13, v6, Landroid/graphics/Rect;->left:I

    int-to-float v13, v13

    iget v15, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->pixels:F

    mul-float/2addr v13, v15

    add-float/2addr v12, v13

    iget v13, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->top:F

    iget v15, v6, Landroid/graphics/Rect;->top:I

    int-to-float v15, v15

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->pixels:F

    mul-float/2addr v15, v4

    add-float/2addr v13, v15

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->left:F

    iget v15, v6, Landroid/graphics/Rect;->right:I

    int-to-float v15, v15

    move-object/from16 v16, v1

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->pixels:F

    mul-float/2addr v15, v1

    add-float/2addr v4, v15

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->top:F

    iget v6, v6, Landroid/graphics/Rect;->bottom:I

    int-to-float v6, v6

    iget v15, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->pixels:F

    mul-float/2addr v6, v15

    add-float/2addr v1, v6

    invoke-virtual {v11, v12, v13, v4, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1490
    iget-object v1, v5, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;->art:Landroid/graphics/Bitmap;

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$4100(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/RectF;

    move-result-object v4

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v5

    const/4 v6, 0x0

    invoke-virtual {v7, v1, v6, v4, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_3

    .line 1486
    :cond_9
    move-object/from16 v16, v1

    .line 1485
    :goto_3
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v1, v16

    const/4 v4, 0x0

    goto :goto_2

    .line 1492
    :cond_a
    iget-object v1, v9, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->transitionArt:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_b

    .line 1493
    iget-object v1, v9, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->transitionOverlay:Landroid/graphics/Rect;

    .line 1494
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$4100(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/RectF;

    move-result-object v2

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->left:F

    iget v4, v1, Landroid/graphics/Rect;->left:I

    int-to-float v4, v4

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->pixels:F

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->top:F

    iget v5, v1, Landroid/graphics/Rect;->top:I

    int-to-float v5, v5

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->pixels:F

    mul-float/2addr v5, v6

    add-float/2addr v4, v5

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->left:F

    iget v6, v1, Landroid/graphics/Rect;->right:I

    int-to-float v6, v6

    iget v11, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->pixels:F

    mul-float/2addr v6, v11

    add-float/2addr v5, v6

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->top:F

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    int-to-float v1, v1

    iget v11, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->pixels:F

    mul-float/2addr v1, v11

    add-float/2addr v6, v1

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1496
    iget-object v1, v9, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->transitionArt:Landroid/graphics/Bitmap;

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$4100(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/RectF;

    move-result-object v2

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v7, v1, v4, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_4

    .line 1492
    :cond_b
    const/4 v4, 0x0

    .line 1498
    :goto_4
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 1499
    invoke-virtual {v7, v14}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 1501
    :cond_c
    invoke-direct {v0, v7, v8, v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->drawLiveOverlays(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;F)V

    .line 1502
    return-void

    .line 1459
    :cond_d
    :goto_5
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6

    .line 997
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 998
    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x1

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto :goto_1

    .line 1009
    :pswitch_1
    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->worldPinchStart:F

    cmpl-float v2, v5, v2

    if-lez v2, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v2

    if-ne v2, v1, :cond_0

    .line 1010
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->fingerSpan(Landroid/view/MotionEvent;)F

    move-result v1

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->worldPinchStart:F

    const/high16 v5, 0x3f400000    # 0.75f

    mul-float/2addr v2, v5

    cmpg-float v1, v1, v2

    if-gez v1, :cond_0

    move v3, v4

    goto :goto_0

    :cond_0
    nop

    :goto_0
    iput-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->worldPinch:Z

    .line 1011
    goto :goto_1

    .line 1005
    :pswitch_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v5

    if-ne v5, v1, :cond_1

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->fingerSpan(Landroid/view/MotionEvent;)F

    move-result v2

    :cond_1
    iput v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->worldPinchStart:F

    .line 1006
    iput-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->worldPinch:Z

    .line 1007
    goto :goto_1

    .line 1014
    :pswitch_3
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v1, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$1702(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;Z)Z

    .line 1015
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$700(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 1016
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$700(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    move-result-object v2

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2402(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    .line 1017
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    invoke-static {v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2502(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;J)J

    goto :goto_1

    .line 1000
    :pswitch_4
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v1, v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$1702(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;Z)Z

    .line 1001
    iput-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->worldPinch:Z

    .line 1002
    iput v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->worldPinchStart:F

    .line 1003
    nop

    .line 1021
    :cond_2
    :goto_1
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$1300(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$1500(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    move-result-object v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$1500(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->gesture(Landroid/view/MotionEvent;)V

    goto :goto_2

    .line 1022
    :cond_3
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->scale:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v1, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 1023
    :goto_2
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->touch:Landroid/view/GestureDetector;

    invoke-virtual {v1, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 1024
    if-ne v0, v4, :cond_4

    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->worldPinch:Z

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2600(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->atOverviewZoom()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 1025
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$1900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->resetCamera()V

    .line 1026
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$2700(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)V

    goto :goto_3

    .line 1027
    :cond_4
    if-eq v0, v4, :cond_5

    const/4 p1, 0x3

    if-ne v0, p1, :cond_6

    .line 1028
    :cond_5
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$1600(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)V

    .line 1030
    :cond_6
    :goto_3
    return v4

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_3
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method
