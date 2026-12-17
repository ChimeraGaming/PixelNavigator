.class public final Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;
.super Landroid/view/View;
.source "ClassicMetroidTrackingView.java"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;,
        Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Image;,
        Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;
    }
.end annotation


# instance fields
.field volatile active:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;

.field current:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;

.field detected:Z

.field embedded:Z

.field following:Z

.field final gestures:Landroid/view/GestureDetector;

.field message:Ljava/lang/String;

.field overview:Z

.field final paint:Landroid/graphics/Paint;

.field panX:F

.field panY:F

.field final pinch:Landroid/view/ScaleGestureDetector;

.field referenceHeight:F

.field referenceWidth:F

.field zoom:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 22
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 13
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->paint:Landroid/graphics/Paint;

    .line 18
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->zoom:F

    .line 19
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->following:Z

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->overview:Z

    .line 20
    const-string v0, "Waiting for gameplay"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->message:Ljava/lang/String;

    .line 22
    const/16 v0, 0xf

    const/16 v1, 0x17

    const/4 v2, 0x2

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->setBackgroundColor(I)V

    .line 23
    new-instance v0, Landroid/view/ScaleGestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$1;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    .line 27
    new-instance v0, Landroid/view/GestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$2;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$2;-><init>(Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->gestures:Landroid/view/GestureDetector;

    .line 32
    return-void
.end method


# virtual methods
.method apply(Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;)V
    .locals 6

    .line 64
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    .line 65
    :goto_0
    if-nez v0, :cond_2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->x:I

    iget-object v4, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->x:I

    if-ne v3, v4, :cond_2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->y:I

    iget-object v4, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->y:I

    if-ne v3, v4, :cond_2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->region:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;

    iget-object v4, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->region:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;

    if-eq v3, v4, :cond_1

    goto :goto_1

    :cond_1
    move v3, v1

    goto :goto_2

    :cond_2
    :goto_1
    move v3, v2

    .line 66
    :goto_2
    if-nez v0, :cond_4

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->left:F

    iget v5, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->left:F

    cmpl-float v4, v4, v5

    if-nez v4, :cond_3

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->top:F

    iget v5, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->top:F

    cmpl-float v4, v4, v5

    if-nez v4, :cond_3

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->width:F

    iget v5, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->width:F

    cmpl-float v4, v4, v5

    if-nez v4, :cond_3

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->height:F

    iget v5, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->height:F

    cmpl-float v4, v4, v5

    if-nez v4, :cond_3

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->region:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;

    iget-object v5, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->region:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;

    if-eq v4, v5, :cond_4

    :cond_3
    move v4, v2

    goto :goto_3

    :cond_4
    move v4, v1

    .line 67
    :goto_3
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;

    const-string p1, "Live"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->message:Ljava/lang/String;

    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->detected:Z

    if-eqz v0, :cond_5

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->fit()V

    goto :goto_4

    :cond_5
    if-eqz v4, :cond_6

    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->overview:Z

    :cond_6
    if-eqz v3, :cond_7

    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->following:Z

    :cond_7
    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->following:Z

    if-eqz p1, :cond_8

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->center()V

    :cond_8
    :goto_4
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->invalidate()V

    return-void
.end method

.method bitmap(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFF)V
    .locals 5

    .line 74
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->scale()F

    move-result v0

    new-instance v1, Landroid/graphics/RectF;

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->panX:F

    mul-float v3, p3, v0

    add-float/2addr v2, v3

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->panY:F

    mul-float v4, p4, v0

    add-float/2addr v3, v4

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->panX:F

    add-float/2addr p3, p5

    mul-float/2addr p3, v0

    add-float/2addr v4, p3

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->panY:F

    add-float/2addr p4, p6

    mul-float/2addr p4, v0

    add-float/2addr p3, p4

    invoke-direct {v1, v2, v3, v4, p3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->paint:Landroid/graphics/Paint;

    const/4 p4, 0x0

    invoke-virtual {p1, p2, p4, v1, p3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void
.end method

.method center()V
    .locals 4

    .line 71
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->scale()F

    move-result v0

    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->overview:Z

    const/high16 v2, 0x40000000    # 2.0f

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->width:F

    mul-float/2addr v3, v0

    sub-float/2addr v1, v3

    div-float/2addr v1, v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->left:F

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->x:I

    int-to-float v3, v3

    :goto_0
    mul-float/2addr v3, v0

    sub-float/2addr v1, v3

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->panX:F

    .line 72
    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->overview:Z

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->height:F

    mul-float/2addr v3, v0

    sub-float/2addr v1, v3

    div-float/2addr v1, v2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->top:F

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->y:I

    int-to-float v2, v2

    :goto_1
    mul-float/2addr v2, v0

    sub-float/2addr v1, v2

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->panY:F

    return-void
.end method

.method dp(F)F
    .locals 1

    .line 69
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    return p1
.end method

.method fit()V
    .locals 1

    .line 68
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->width:F

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->referenceWidth:F

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->height:F

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->referenceHeight:F

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->zoom:F

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->overview:Z

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->following:Z

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->center()V

    return-void
.end method

.method public hasDetectedGame()Z
    .locals 1

    .line 104
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->detected:Z

    return v0
.end method

.method public hudTelemetry()Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;
    .locals 10

    .line 107
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->message:Ljava/lang/String;

    new-array v6, v1, [Z

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v7

    const-string v4, ""

    const-string v5, ""

    move-object v2, v0

    invoke-direct/range {v2 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[ZLjava/util/List;)V

    return-object v0

    .line 108
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->actors:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v2, v1

    move v3, v2

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Actor;

    iget-boolean v4, v4, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Actor;->item:Z

    if-eqz v4, :cond_1

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 109
    :cond_2
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->message:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->region:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->name:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " | Items "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " / Enemies "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "X "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->x:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "  Y "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->y:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    new-array v8, v1, [Z

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v9

    move-object v4, v0

    invoke-direct/range {v4 .. v9}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[ZLjava/util/List;)V

    return-object v0
.end method

.method synthetic lambda$onAttachedToWindow$0$com-chimeragaming-pixelnavigator-games-metroidclassic-ClassicMetroidTrackingView(Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;)V
    .locals 0

    .line 38
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->poll(Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;)V

    return-void
.end method

.method synthetic lambda$onAttachedToWindow$1$com-chimeragaming-pixelnavigator-games-metroidclassic-ClassicMetroidTrackingView(Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;)V
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;

    if-ne v0, p1, :cond_0

    const-string p1, "Waiting for gameplay"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->invalidate()V

    :cond_0
    return-void
.end method

.method synthetic lambda$onAttachedToWindow$2$com-chimeragaming-pixelnavigator-games-metroidclassic-ClassicMetroidTrackingView(Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;)V
    .locals 8

    .line 35
    :try_start_0
    const-string v0, "com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;->client:Ljava/lang/Object;

    .line 36
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;->client:Ljava/lang/Object;

    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;-><init>(Landroid/content/Context;Ljava/lang/Object;)V

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;

    .line 37
    const/16 v0, 0xa

    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    .line 38
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$$ExternalSyntheticLambda3;-><init>(Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;)V

    sget-object v7, Ljava/util/concurrent/TimeUnit;->MICROSECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x411b

    invoke-interface/range {v1 .. v7}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleAtFixedRate(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 39
    goto :goto_0

    :catch_0
    move-exception v0

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$$ExternalSyntheticLambda4;-><init>(Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->post(Ljava/lang/Runnable;)Z

    :goto_0
    return-void
.end method

.method synthetic lambda$poll$3$com-chimeragaming-pixelnavigator-games-metroidclassic-ClassicMetroidTrackingView(Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;Ljava/lang/String;)V
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;

    if-ne v0, p1, :cond_3

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->message:Ljava/lang/String;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;

    if-eqz p1, :cond_1

    const-string p1, "Paused"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    const-string p1, "Changing rooms"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    :cond_0
    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->detected:Z

    const-string p1, "Different game"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;

    :cond_2
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->invalidate()V

    :cond_3
    return-void
.end method

.method synthetic lambda$poll$4$com-chimeragaming-pixelnavigator-games-metroidclassic-ClassicMetroidTrackingView(Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;)V
    .locals 3

    .line 60
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;->queued:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;

    if-ne v1, p1, :cond_0

    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->apply(Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;)V

    :cond_0
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 3

    .line 33
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;

    .line 34
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 40
    return-void
.end method

.method public onCompanionSettingsChanged()V
    .locals 0

    .line 106
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->invalidate()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 103
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;->close()V

    :cond_0
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 19

    .line 75
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;

    const/high16 v9, 0x40000000    # 2.0f

    if-nez v0, :cond_1

    iget-boolean v0, v7, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->embedded:Z

    if-nez v0, :cond_0

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->paint:Landroid/graphics/Paint;

    const v1, -0x333334

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x41800000    # 16.0f

    invoke-virtual {v7, v1}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->dp(F)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->message:Ljava/lang/String;

    const/high16 v1, 0x41a00000    # 20.0f

    invoke-virtual {v7, v1}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->dp(F)F

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v9

    iget-object v3, v7, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v8, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_0
    return-void

    .line 76
    :cond_1
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->scale()F

    move-result v11

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v12, 0xff

    invoke-virtual {v0, v12}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v13, 0x0

    invoke-virtual {v0, v13}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 77
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->minY:I

    move v14, v0

    :goto_0
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->maxY:I

    const/4 v15, 0x1

    if-gt v14, v0, :cond_6

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->minX:I

    move v6, v0

    :goto_1
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->maxX:I

    if-gt v6, v0, :cond_5

    .line 78
    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->wram:[B

    mul-int/lit8 v1, v14, 0x20

    add-int/lit16 v1, v1, 0x1000

    add-int/2addr v1, v6

    aget-byte v0, v0, v1

    and-int/2addr v0, v12

    .line 79
    iget-object v1, v10, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->region:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->rooms:[[B

    array-length v1, v1

    if-lt v0, v1, :cond_2

    move v12, v6

    goto :goto_2

    .line 80
    :cond_2
    iget-object v1, v10, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->a:[I

    aget v1, v1, v13

    if-ne v6, v1, :cond_3

    iget-object v1, v10, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->a:[I

    aget v1, v1, v15

    if-ne v14, v1, :cond_3

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->a:Landroid/graphics/Bitmap;

    mul-int/lit16 v0, v6, 0x100

    int-to-float v3, v0

    mul-int/lit16 v0, v14, 0xf0

    int-to-float v4, v0

    const/high16 v5, 0x43800000    # 256.0f

    const/high16 v16, 0x43700000    # 240.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v12, v6

    move/from16 v6, v16

    invoke-virtual/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->bitmap(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFF)V

    goto :goto_2

    :cond_3
    move v12, v6

    .line 81
    iget-object v1, v10, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->b:[I

    aget v1, v1, v13

    if-ne v12, v1, :cond_4

    iget-object v1, v10, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->b:[I

    aget v1, v1, v15

    if-ne v14, v1, :cond_4

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->b:Landroid/graphics/Bitmap;

    mul-int/lit16 v6, v12, 0x100

    int-to-float v3, v6

    mul-int/lit16 v0, v14, 0xf0

    int-to-float v4, v0

    const/high16 v5, 0x43800000    # 256.0f

    const/high16 v6, 0x43700000    # 240.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->bitmap(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFF)V

    goto :goto_2

    .line 82
    :cond_4
    iget-object v1, v10, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->region:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;

    invoke-virtual {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->room(I)Landroid/graphics/Bitmap;

    move-result-object v2

    mul-int/lit16 v6, v12, 0x100

    int-to-float v3, v6

    mul-int/lit16 v0, v14, 0xf0

    int-to-float v4, v0

    const/high16 v5, 0x43800000    # 256.0f

    const/high16 v6, 0x43700000    # 240.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->bitmap(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFF)V

    .line 77
    :goto_2
    add-int/lit8 v6, v12, 0x1

    const/16 v12, 0xff

    goto :goto_1

    :cond_5
    add-int/lit8 v14, v14, 0x1

    const/16 v12, 0xff

    goto/16 :goto_0

    .line 85
    :cond_6
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;

    iget-object v1, v10, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->a:[I

    aget v1, v1, v13

    iget-object v2, v10, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->a:[I

    aget v2, v2, v15

    invoke-virtual {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->contains(II)Z

    move-result v0

    if-nez v0, :cond_7

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->a:Landroid/graphics/Bitmap;

    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->a:[I

    aget v0, v0, v13

    mul-int/lit16 v0, v0, 0x100

    int-to-float v3, v0

    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->a:[I

    aget v0, v0, v15

    mul-int/lit16 v0, v0, 0xf0

    int-to-float v4, v0

    const/high16 v5, 0x43800000    # 256.0f

    const/high16 v6, 0x43700000    # 240.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->bitmap(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFF)V

    .line 86
    :cond_7
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;

    iget-object v1, v10, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->b:[I

    aget v1, v1, v13

    iget-object v2, v10, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->b:[I

    aget v2, v2, v15

    invoke-virtual {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->contains(II)Z

    move-result v0

    if-nez v0, :cond_8

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->b:Landroid/graphics/Bitmap;

    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->b:[I

    aget v0, v0, v13

    mul-int/lit16 v0, v0, 0x100

    int-to-float v3, v0

    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->b:[I

    aget v0, v0, v15

    mul-int/lit16 v0, v0, 0xf0

    int-to-float v4, v0

    const/high16 v5, 0x43800000    # 256.0f

    const/high16 v6, 0x43700000    # 240.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->bitmap(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFF)V

    .line 87
    :cond_8
    iget v0, v10, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->x:I

    int-to-float v0, v0

    iget v1, v10, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->y:I

    add-int/lit8 v1, v1, 0xe

    int-to-float v1, v1

    invoke-virtual {v7, v8, v0, v1, v15}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->pulse(Landroid/graphics/Canvas;FFZ)V

    .line 88
    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->actors:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_9
    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Actor;

    iget-boolean v2, v1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Actor;->item:Z

    if-eqz v2, :cond_9

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Actor;->x:I

    int-to-float v2, v2

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Actor;->y:I

    int-to-float v1, v1

    invoke-virtual {v7, v8, v2, v1, v13}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->pulse(Landroid/graphics/Canvas;FFZ)V

    goto :goto_3

    .line 89
    :cond_a
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->images:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, v15

    move v12, v0

    :goto_4
    if-ltz v12, :cond_b

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->images:Ljava/util/List;

    invoke-interface {v0, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Image;

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Image;->bitmap:Landroid/graphics/Bitmap;

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Image;->x:I

    int-to-float v3, v1

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Image;->y:F

    const/high16 v5, 0x41000000    # 8.0f

    const/high16 v6, 0x41000000    # 8.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->bitmap(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFF)V

    add-int/lit8 v12, v12, -0x1

    goto :goto_4

    .line 90
    :cond_b
    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->actors:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_5
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Actor;

    iget v0, v10, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Actor;->hp:I

    if-lez v0, :cond_c

    .line 91
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->panX:F

    iget v1, v10, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Actor;->x:I

    int-to-float v1, v1

    mul-float/2addr v1, v11

    add-float/2addr v0, v1

    iget v1, v7, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->panY:F

    iget v2, v10, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Actor;->y:I

    iget v3, v10, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Actor;->radius:I

    sub-int/2addr v2, v3

    int-to-float v2, v2

    mul-float/2addr v2, v11

    add-float/2addr v1, v2

    const/high16 v2, 0x41000000    # 8.0f

    invoke-virtual {v7, v2}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->dp(F)F

    move-result v2

    sub-float v12, v1, v2

    const/high16 v1, 0x41f00000    # 30.0f

    invoke-virtual {v7, v1}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->dp(F)F

    move-result v13

    const/high16 v1, 0x40800000    # 4.0f

    invoke-virtual {v7, v1}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->dp(F)F

    move-result v1

    .line 92
    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v3, 0xd

    const/16 v4, 0x8

    invoke-static {v4, v4, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    div-float v2, v13, v9

    sub-float v14, v0, v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v7, v3}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->dp(F)F

    move-result v4

    sub-float v4, v14, v4

    invoke-virtual {v7, v3}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->dp(F)F

    move-result v5

    sub-float v5, v12, v5

    add-float v15, v0, v2

    invoke-virtual {v7, v3}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->dp(F)F

    move-result v0

    add-float v16, v15, v0

    add-float v17, v12, v1

    invoke-virtual {v7, v3}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->dp(F)F

    move-result v0

    add-float v18, v17, v0

    iget-object v3, v7, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move v1, v4

    move v2, v5

    move-object v5, v3

    move/from16 v3, v16

    move/from16 v4, v18

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 93
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v1, 0x1c

    const/16 v2, 0x1e

    const/16 v5, 0x4b

    invoke-static {v5, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v4, v7, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move v1, v14

    move v2, v12

    move v3, v15

    move-object v15, v4

    move/from16 v4, v17

    move v9, v5

    move-object v5, v15

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 94
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v1, 0xf5

    const/16 v2, 0x36

    invoke-static {v1, v9, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget v0, v10, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Actor;->hp:I

    int-to-float v0, v0

    mul-float/2addr v13, v0

    iget v0, v10, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Actor;->max:I

    int-to-float v0, v0

    div-float/2addr v13, v0

    add-float v3, v14, v13

    iget-object v5, v7, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move v1, v14

    move v2, v12

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 90
    :cond_c
    const/high16 v9, 0x40000000    # 2.0f

    goto/16 :goto_5

    .line 96
    :cond_d
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->isShown()Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->postInvalidateOnAnimation()V

    .line 97
    :cond_e
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 73
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->following:Z

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->center()V

    :cond_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 101
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->gestures:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->performClick()Z

    :cond_0
    return v0
.end method

.method public performClick()Z
    .locals 1

    .line 102
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    const/4 v0, 0x1

    return v0
.end method

.method poll(Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;)V
    .locals 8

    .line 42
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;

    if-ne v2, p1, :cond_c

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->isShown()Z

    move-result v2

    if-eqz v2, :cond_c

    iget-wide v2, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;->next:J

    cmp-long v2, v0, v2

    if-gez v2, :cond_0

    goto/16 :goto_4

    .line 43
    :cond_0
    const-wide/16 v2, 0x10

    add-long/2addr v0, v2

    iput-wide v0, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;->next:J

    .line 45
    :try_start_0
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->read()Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;

    move-result-object v0

    .line 46
    if-nez v0, :cond_1

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->status:Ljava/lang/String;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 47
    :cond_1
    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;->bank:I

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->region:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->bank:I

    if-eq v1, v2, :cond_2

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->region:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->bank:I

    iput v1, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;->bank:I

    const/4 v1, 0x0

    iput-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;->oldA:[B

    iput-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;->oldB:[B

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;->sprites:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->clear()V

    iput-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;->palette:[B

    .line 48
    :cond_2
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->wram:[B

    const/4 v2, 0x0

    const/16 v3, 0x400

    invoke-static {v1, v2, v3}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v1

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->wram:[B

    const/16 v5, 0x800

    invoke-static {v4, v3, v5}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v4

    .line 49
    iget-object v5, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;->oldA:[B

    invoke-static {v1, v5}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v5

    if-nez v5, :cond_3

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->region:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;

    invoke-virtual {v5, v1}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->render([B)Landroid/graphics/Bitmap;

    move-result-object v5

    iput-object v5, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;->mapA:Landroid/graphics/Bitmap;

    iput-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;->oldA:[B

    .line 50
    :cond_3
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;->oldB:[B

    invoke-static {v4, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-nez v1, :cond_4

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->region:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;

    invoke-virtual {v1, v4}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->render([B)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;->mapB:Landroid/graphics/Bitmap;

    iput-object v4, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;->oldB:[B

    .line 51
    :cond_4
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->palette:[B

    const/16 v4, 0x200

    invoke-static {v1, v4, v3}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v1

    .line 52
    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;->palette:[B

    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-nez v3, :cond_5

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;->sprites:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->clear()V

    iput-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;->palette:[B

    .line 53
    :cond_5
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 54
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->drawings:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Drawing;

    iget v5, v4, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Drawing;->tile:I

    iget v6, v4, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Drawing;->attr:I

    shl-int/lit8 v6, v6, 0x8

    or-int/2addr v5, v6

    iget-object v6, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;->sprites:Ljava/util/Map;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/graphics/Bitmap;

    .line 55
    if-nez v6, :cond_6

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->region:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->palette:[B

    invoke-virtual {v6, v4, v7}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->sprite(Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Drawing;[B)Landroid/graphics/Bitmap;

    move-result-object v6

    iget-object v7, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;->sprites:Ljava/util/Map;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v7, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_6
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Image;

    iget v7, v4, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Drawing;->x:I

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Drawing;->renderY:F

    invoke-direct {v5, v7, v4, v6}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Image;-><init>(IFLandroid/graphics/Bitmap;)V

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 56
    :cond_7
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;

    iget-object v4, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;->mapA:Landroid/graphics/Bitmap;

    iget-object v5, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;->mapB:Landroid/graphics/Bitmap;

    invoke-direct {v3, v0, v4, v5, v1}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;-><init>(Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Ljava/util/List;)V

    .line 57
    iget v1, v3, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->minY:I

    :goto_1
    iget v4, v3, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->maxY:I

    if-gt v1, v4, :cond_a

    iget v4, v3, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->minX:I

    :goto_2
    iget v5, v3, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;->maxX:I

    if-gt v4, v5, :cond_9

    .line 58
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->wram:[B

    mul-int/lit8 v6, v1, 0x20

    add-int/lit16 v6, v6, 0x1000

    add-int/2addr v6, v4

    aget-byte v5, v5, v6

    and-int/lit16 v5, v5, 0xff

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->region:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->rooms:[[B

    array-length v6, v6

    if-ge v5, v6, :cond_8

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->region:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;

    invoke-virtual {v6, v5}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->room(I)Landroid/graphics/Bitmap;

    .line 57
    :cond_8
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_9
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 59
    :cond_a
    iput-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;

    .line 60
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;->queued:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_b

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$$ExternalSyntheticLambda2;-><init>(Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->postOnAnimation(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    .line 61
    :catch_0
    move-exception v0

    :cond_b
    :goto_3
    nop

    .line 62
    iget-wide v0, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;->next:J

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    iput-wide v0, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Session;->next:J

    .line 63
    return-void

    .line 42
    :cond_c
    :goto_4
    return-void
.end method

.method pulse(Landroid/graphics/Canvas;FFZ)V
    .locals 5

    .line 98
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    long-to-double v0, v0

    const-wide v2, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v0, v2

    const-wide v2, 0x407c200000000000L    # 450.0

    div-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v0, v2

    add-double/2addr v0, v2

    double-to-float v0, v0

    .line 99
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x3fc00000    # 1.5f

    invoke-virtual {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->dp(F)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v2, 0xff

    if-eqz p4, :cond_0

    const/16 p4, 0xe0

    const/16 v3, 0xf5

    const/16 v4, 0x56

    invoke-static {v4, p4, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result p4

    goto :goto_0

    :cond_0
    const/16 p4, 0xd2

    const/16 v3, 0x46

    invoke-static {v2, p4, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result p4

    :goto_0
    invoke-virtual {v1, p4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float/2addr v1, v0

    const/high16 v3, 0x42b40000    # 90.0f

    add-float/2addr v1, v3

    float-to-int v1, v1

    invoke-virtual {p4, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 100
    iget p4, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->panX:F

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->scale()F

    move-result v1

    mul-float/2addr p2, v1

    add-float/2addr p4, p2

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->panY:F

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->scale()F

    move-result v1

    mul-float/2addr p3, v1

    add-float/2addr p2, p3

    const/high16 p3, 0x40400000    # 3.0f

    mul-float/2addr v0, p3

    const/high16 p3, 0x41000000    # 8.0f

    add-float/2addr v0, p3

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->dp(F)F

    move-result p3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p4, p2, p3, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->paint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method

.method scale()F
    .locals 3

    .line 70
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Update;

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->referenceWidth:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-lez v0, :cond_1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->referenceHeight:F

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->referenceWidth:F

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->referenceHeight:F

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->zoom:F

    mul-float/2addr v0, v1

    goto :goto_1

    :cond_1
    :goto_0
    const/high16 v0, 0x3f800000    # 1.0f

    :goto_1
    return v0
.end method

.method public setHudEmbedded(Z)V
    .locals 0

    .line 105
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;->embedded:Z

    return-void
.end method
