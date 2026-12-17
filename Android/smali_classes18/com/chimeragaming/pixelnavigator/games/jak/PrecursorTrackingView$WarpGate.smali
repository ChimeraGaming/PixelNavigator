.class final Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$WarpGate;
.super Ljava/lang/Object;
.source "PrecursorTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "WarpGate"
.end annotation


# instance fields
.field final center:[F

.field final defaultOpen:Z

.field final frame:Landroid/graphics/Bitmap;

.field final glow:Landroid/graphics/Bitmap;

.field final height:F

.field final ringAspect:F

.field final ringBounds:Landroid/graphics/RectF;

.field final spark:Landroid/graphics/Bitmap;

.field final switchClosed:Landroid/graphics/Bitmap;

.field final switchId:I

.field final switchOpen:Landroid/graphics/Bitmap;

.field final switchPosition:[F


# direct methods
.method constructor <init>(Lorg/json/JSONObject;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2033
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2034
    const-string v0, "switchId"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$WarpGate;->switchId:I

    .line 2035
    const-string v0, "defaultOpen"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$WarpGate;->defaultOpen:Z

    .line 2036
    const-string v0, "center"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$WarpGate;->position(Lorg/json/JSONArray;)[F

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$WarpGate;->center:[F

    .line 2037
    const-string v0, "switchPosition"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$WarpGate;->position(Lorg/json/JSONArray;)[F

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$WarpGate;->switchPosition:[F

    .line 2038
    const-string v0, "height"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v0

    double-to-float v0, v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$WarpGate;->height:F

    .line 2039
    const-string v0, "ringBounds"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 2040
    new-instance v0, Landroid/graphics/RectF;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v1

    double-to-float v1, v1

    const/4 v2, 0x1

    invoke-virtual {p1, v2}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v2

    double-to-float v2, v2

    .line 2041
    const/4 v3, 0x2

    invoke-virtual {p1, v3}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v3

    double-to-float v3, v3

    const/4 v4, 0x3

    invoke-virtual {p1, v4}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v4

    double-to-float p1, v4

    invoke-direct {v0, v1, v2, v3, p1}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$WarpGate;->ringBounds:Landroid/graphics/RectF;

    .line 2042
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    int-to-float p1, p1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$WarpGate;->ringBounds:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    mul-float/2addr p1, v0

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$WarpGate;->ringBounds:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    mul-float/2addr v0, v1

    div-float/2addr p1, v0

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$WarpGate;->ringAspect:F

    .line 2043
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$WarpGate;->frame:Landroid/graphics/Bitmap;

    .line 2044
    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$WarpGate;->switchClosed:Landroid/graphics/Bitmap;

    .line 2045
    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$WarpGate;->switchOpen:Landroid/graphics/Bitmap;

    .line 2046
    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$WarpGate;->spark:Landroid/graphics/Bitmap;

    .line 2047
    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$WarpGate;->glow:Landroid/graphics/Bitmap;

    .line 2048
    return-void
.end method

.method private static position(Lorg/json/JSONArray;)[F
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2063
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v1

    double-to-float v1, v1

    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v3

    double-to-float v3, v3

    const/4 v4, 0x2

    invoke-virtual {p0, v4}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v5

    double-to-float p0, v5

    const/4 v5, 0x3

    new-array v5, v5, [F

    aput v1, v5, v0

    aput v3, v5, v2

    aput p0, v5, v4

    return-object v5
.end method


# virtual methods
.method open(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;)Z
    .locals 1

    .line 2059
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$WarpGate;->defaultOpen:Z

    if-nez v0, :cond_1

    if-eqz p1, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$WarpGate;->switchId:I

    invoke-virtual {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;->actorComplete(I)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method

.method placeFrame(Landroid/graphics/RectF;)V
    .locals 5

    .line 2051
    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$WarpGate;->ringBounds:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    div-float/2addr v0, v1

    .line 2052
    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$WarpGate;->ringBounds:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    div-float/2addr v1, v2

    .line 2053
    iget v2, p1, Landroid/graphics/RectF;->left:F

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$WarpGate;->ringBounds:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    mul-float/2addr v3, v0

    sub-float/2addr v2, v3

    .line 2054
    iget v3, p1, Landroid/graphics/RectF;->top:F

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$WarpGate;->ringBounds:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    mul-float/2addr v4, v1

    sub-float/2addr v3, v4

    .line 2055
    add-float/2addr v0, v2

    add-float/2addr v1, v3

    invoke-virtual {p1, v2, v3, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2056
    return-void
.end method
