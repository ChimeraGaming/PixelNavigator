.class public final Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;
.super Landroid/view/View;
.source "MetroidFusionTrackingView.java"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;,
        Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;,
        Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Item;
    }
.end annotation


# instance fields
.field private volatile active:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;

.field private current:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;

.field private detected:Z

.field private embedded:Z

.field private following:Z

.field private final gestures:Landroid/view/GestureDetector;

.field private message:Ljava/lang/String;

.field private final paint:Landroid/graphics/Paint;

.field private panX:F

.field private panY:F

.field private final pinch:Landroid/view/ScaleGestureDetector;

.field private zoom:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 26
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 17
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->paint:Landroid/graphics/Paint;

    .line 21
    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->following:Z

    .line 22
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->zoom:F

    .line 24
    const-string v0, "Waiting for gameplay"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->message:Ljava/lang/String;

    .line 26
    const/16 v0, 0xf

    const/16 v1, 0x17

    const/4 v2, 0x2

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->setBackgroundColor(I)V

    .line 27
    new-instance v0, Landroid/view/ScaleGestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$1;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    .line 34
    new-instance v0, Landroid/view/GestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$2;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$2;-><init>(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->gestures:Landroid/view/GestureDetector;

    .line 39
    return-void
.end method

.method static synthetic access$000(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;)F
    .locals 0

    .line 16
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->scale()F

    move-result p0

    return p0
.end method

.method static synthetic access$100(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;)F
    .locals 0

    .line 16
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->zoom:F

    return p0
.end method

.method static synthetic access$102(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;F)F
    .locals 0

    .line 16
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->zoom:F

    return p1
.end method

.method static synthetic access$200(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;)F
    .locals 0

    .line 16
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->panX:F

    return p0
.end method

.method static synthetic access$202(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;F)F
    .locals 0

    .line 16
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->panX:F

    return p1
.end method

.method static synthetic access$224(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;F)F
    .locals 1

    .line 16
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->panX:F

    sub-float/2addr v0, p1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->panX:F

    return v0
.end method

.method static synthetic access$300(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;)F
    .locals 0

    .line 16
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->panY:F

    return p0
.end method

.method static synthetic access$302(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;F)F
    .locals 0

    .line 16
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->panY:F

    return p1
.end method

.method static synthetic access$324(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;F)F
    .locals 1

    .line 16
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->panY:F

    sub-float/2addr v0, p1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->panY:F

    return v0
.end method

.method static synthetic access$402(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;Z)Z
    .locals 0

    .line 16
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->following:Z

    return p1
.end method

.method static synthetic access$500(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;)Landroid/view/ScaleGestureDetector;
    .locals 0

    .line 16
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    return-object p0
.end method

.method static synthetic access$600(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;)V
    .locals 0

    .line 16
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->center()V

    return-void
.end method

.method private apply(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;)V
    .locals 4

    .line 87
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->area:I

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->area:I

    if-ne v0, v3, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->room:I

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->room:I

    if-eq v0, v3, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v2

    .line 88
    :goto_1
    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->x:F

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->x:F

    cmpl-float v0, v0, v3

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->y:F

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->y:F

    cmpl-float v0, v0, v3

    if-eqz v0, :cond_3

    :cond_2
    move v1, v2

    .line 89
    :cond_3
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;

    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->detected:Z

    const-string p1, "Live"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->message:Ljava/lang/String;

    if-eqz v1, :cond_4

    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->following:Z

    :cond_4
    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->following:Z

    if-eqz p1, :cond_5

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->center()V

    :cond_5
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->invalidate()V

    .line 90
    return-void
.end method

.method private center()V
    .locals 5

    .line 93
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->scale()F

    move-result v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->zoom:F

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v1, v1, v2

    const/high16 v3, 0x40000000    # 2.0f

    if-nez v1, :cond_1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v0

    sub-float/2addr v1, v4

    div-float/2addr v1, v3

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v3

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->x:F

    mul-float/2addr v4, v0

    sub-float/2addr v1, v4

    :goto_0
    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->panX:F

    .line 94
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->zoom:F

    cmpl-float v1, v1, v2

    if-nez v1, :cond_2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v0

    sub-float/2addr v1, v2

    div-float/2addr v1, v3

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v3

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->y:F

    mul-float/2addr v2, v0

    sub-float/2addr v1, v2

    :goto_1
    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->panY:F

    return-void
.end method

.method private dp(F)F
    .locals 1

    .line 91
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    return p1
.end method

.method private healthBounds(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;)Landroid/graphics/RectF;
    .locals 5

    .line 117
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->scale()F

    move-result v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->panX:F

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;->x:F

    iget v3, p1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;->left:I

    int-to-float v3, v3

    add-float/2addr v2, v3

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    add-float/2addr v2, v3

    mul-float/2addr v2, v0

    add-float/2addr v1, v2

    .line 118
    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->panY:F

    iget v3, p1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;->y:F

    iget v4, p1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;->top:I

    int-to-float v4, v4

    add-float/2addr v3, v4

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;->visibleTop:I

    int-to-float p1, p1

    add-float/2addr v3, p1

    mul-float/2addr v3, v0

    add-float/2addr v2, v3

    const/high16 p1, 0x41000000    # 8.0f

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->dp(F)F

    move-result p1

    sub-float/2addr v2, p1

    .line 119
    new-instance p1, Landroid/graphics/RectF;

    const/high16 v0, 0x41800000    # 16.0f

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->dp(F)F

    move-result v3

    sub-float v3, v1, v3

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->dp(F)F

    move-result v0

    add-float/2addr v1, v0

    const/high16 v0, 0x40800000    # 4.0f

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->dp(F)F

    move-result v0

    add-float/2addr v0, v2

    invoke-direct {p1, v3, v2, v1, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object p1
.end method

.method private static items(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Item;",
            ">;"
        }
    .end annotation

    .line 127
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 128
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->clip:[B

    array-length v3, v3

    if-ge v2, v3, :cond_9

    .line 129
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->clip:[B

    invoke-static {v3, v2}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->half([BI)I

    move-result v3

    .line 130
    const/4 v4, 0x1

    const/16 v5, 0x62

    const/4 v6, 0x2

    if-lt v3, v5, :cond_3

    const/16 v7, 0x6a

    if-gt v3, v7, :cond_3

    if-eq v3, v5, :cond_7

    const/16 v5, 0x64

    if-eq v3, v5, :cond_7

    const/16 v5, 0x66

    if-ne v3, v5, :cond_0

    goto :goto_2

    :cond_0
    const/16 v4, 0x63

    if-eq v3, v4, :cond_2

    const/16 v4, 0x65

    if-eq v3, v4, :cond_2

    const/16 v4, 0x67

    if-ne v3, v4, :cond_1

    goto :goto_1

    :cond_1
    move v4, v6

    goto :goto_2

    :cond_2
    :goto_1
    move v4, v1

    goto :goto_2

    .line 131
    :cond_3
    const v5, 0x801c

    if-lt v3, v5, :cond_6

    const v7, 0x801e

    if-gt v3, v7, :cond_6

    if-ne v3, v5, :cond_4

    goto :goto_2

    :cond_4
    const v4, 0x801d

    if-ne v3, v4, :cond_5

    move v4, v1

    goto :goto_2

    :cond_5
    move v4, v6

    goto :goto_2

    .line 132
    :cond_6
    const/4 v4, -0x1

    :cond_7
    :goto_2
    if-ltz v4, :cond_8

    div-int/lit8 v3, v2, 0x2

    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Item;

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->clipWidth:I

    rem-int v6, v3, v6

    mul-int/lit8 v6, v6, 0x10

    add-int/lit8 v6, v6, 0x8

    iget v7, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->clipWidth:I

    div-int/2addr v3, v7

    mul-int/lit8 v3, v3, 0x10

    add-int/lit8 v3, v3, 0x8

    invoke-direct {v5, v6, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Item;-><init>(III)V

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 128
    :cond_8
    add-int/lit8 v2, v2, 0x2

    goto :goto_0

    .line 133
    :cond_9
    return-object v0
.end method

.method private poll(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;)V
    .locals 8

    .line 62
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;

    if-eq v0, p1, :cond_0

    return-void

    .line 63
    :cond_0
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;->entities:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->read()Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;

    move-result-object v0

    .line 64
    if-nez v0, :cond_2

    .line 65
    iget-wide v0, p1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;->lastValid:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;->lastValid:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x258

    cmp-long v0, v0, v2

    if-gez v0, :cond_1

    return-void

    .line 66
    :cond_1
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;->entities:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;->status:Ljava/lang/String;

    .line 67
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 70
    :cond_2
    :try_start_0
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;->read:Ljava/lang/reflect/Method;

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;->reader:Ljava/lang/Object;

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 71
    if-eqz v1, :cond_a

    const-string v2, "getArea"

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->property(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v2

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->area:I

    if-ne v2, v4, :cond_a

    const-string v2, "getRoom"

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->property(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v2

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->room:I

    if-eq v2, v4, :cond_3

    goto/16 :goto_1

    .line 72
    :cond_3
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->items(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;)Ljava/util/List;

    move-result-object v2

    .line 73
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->area:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ":"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->room:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionRooms;->signature(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;)Ljava/lang/String;

    move-result-object v5

    .line 74
    iget-object v6, p1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;->map:Landroid/graphics/Bitmap;

    if-eqz v6, :cond_4

    iget-object v6, p1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;->room:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    iget-object v6, p1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;->items:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_6

    .line 75
    :cond_4
    iget-object v6, p1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;->rooms:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionRooms;

    iget-object v7, p1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;->sprites:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;

    invoke-virtual {v6, v1, v0, v7}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionRooms;->render(Ljava/lang/Object;Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 76
    if-nez v1, :cond_5

    return-void

    .line 77
    :cond_5
    iput-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;->map:Landroid/graphics/Bitmap;

    iput-object v4, p1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;->room:Ljava/lang/String;

    iput-object v5, p1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;->items:Ljava/lang/String;

    .line 79
    :cond_6
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;->sprites:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;

    invoke-virtual {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;->compose(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;)Ljava/util/List;

    move-result-object v1

    .line 80
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move v5, v3

    :cond_7
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const/4 v7, 0x1

    if-eqz v6, :cond_8

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;

    iget-boolean v6, v6, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;->player:Z

    if-eqz v6, :cond_7

    move v5, v7

    goto :goto_0

    .line 81
    :cond_8
    if-nez v5, :cond_9

    return-void

    .line 82
    :cond_9
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    iput-wide v4, p1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;->lastValid:J

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;

    iget-object v5, p1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;->map:Landroid/graphics/Bitmap;

    invoke-direct {v4, v0, v5, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;-><init>(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;Landroid/graphics/Bitmap;Ljava/util/List;Ljava/util/List;)V

    iput-object v4, p1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;

    .line 83
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;->queued:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v3, v7}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_b

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$$ExternalSyntheticLambda2;-><init>(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->postOnAnimation(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    .line 71
    :cond_a
    :goto_1
    return-void

    .line 84
    :catch_0
    move-exception p1

    :cond_b
    :goto_2
    nop

    .line 85
    return-void
.end method

.method private static property(Ljava/lang/Object;Ljava/lang/String;)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 60
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, p1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v0, v1, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method private pulse(Landroid/graphics/Canvas;FFZF)V
    .locals 6

    .line 122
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

    .line 123
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v2, 0xff

    if-eqz p4, :cond_0

    const/16 v3, 0xe0

    const/16 v4, 0xf5

    const/16 v5, 0x56

    invoke-static {v5, v3, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    goto :goto_0

    :cond_0
    const/16 v3, 0xd2

    const/16 v4, 0x46

    invoke-static {v2, v3, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    :goto_0
    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v3, 0x3fc00000    # 1.5f

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->dp(F)F

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v3, 0x42c80000    # 100.0f

    mul-float/2addr v3, v0

    const/high16 v4, 0x42b40000    # 90.0f

    add-float/2addr v3, v4

    float-to-int v3, v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 124
    const/high16 v1, 0x40400000    # 3.0f

    if-eqz p4, :cond_1

    const/high16 p4, 0x41100000    # 9.0f

    mul-float/2addr v0, v1

    add-float/2addr v0, p4

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->dp(F)F

    move-result p4

    goto :goto_1

    :cond_1
    const/high16 p4, 0x41000000    # 8.0f

    invoke-direct {p0, p4}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->dp(F)F

    move-result p4

    invoke-static {p4, p5}, Ljava/lang/Math;->max(FF)F

    move-result p4

    const/high16 p5, 0x40000000    # 2.0f

    mul-float/2addr v0, v1

    add-float/2addr v0, p5

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->dp(F)F

    move-result p5

    add-float/2addr p4, p5

    :goto_1
    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, p5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->paint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 125
    return-void
.end method

.method private scale()F
    .locals 3

    .line 92
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;

    if-nez v0, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->zoom:F

    mul-float/2addr v0, v1

    :goto_0
    return v0
.end method

.method private sprites()Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 41
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v1, "games/metroid_fusion/sprites/catalog.json"

    invoke-virtual {v0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    :try_start_0
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 42
    const/16 v2, 0x2000

    :try_start_1
    new-array v2, v2, [B

    :goto_0
    invoke-virtual {v0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_0

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 43
    :cond_0
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;

    new-instance v3, Lorg/json/JSONObject;

    const-string v4, "UTF-8"

    invoke-virtual {v1, v4}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-direct {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;-><init>(Lorg/json/JSONObject;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 44
    :try_start_2
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 43
    :cond_1
    return-object v2

    .line 41
    :catchall_0
    move-exception v2

    :try_start_3
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v1

    :try_start_4
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception v1

    if-eqz v0, :cond_2

    :try_start_5
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_2
    throw v1
.end method


# virtual methods
.method public hasDetectedGame()Z
    .locals 1

    .line 138
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->detected:Z

    return v0
.end method

.method public hudTelemetry()Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;
    .locals 10

    .line 142
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->message:Ljava/lang/String;

    new-array v6, v1, [Z

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v7

    const-string v4, ""

    const-string v5, ""

    move-object v2, v0

    invoke-direct/range {v2 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[ZLjava/util/List;)V

    return-object v0

    .line 143
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 144
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;->drawings:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    const v4, 0x7f7fffff    # Float.MAX_VALUE

    move v5, v1

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;

    iget-boolean v7, v6, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;->item:Z

    if-eqz v7, :cond_1

    add-int/lit8 v0, v0, 0x1

    :cond_1
    iget v7, v6, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;->hp:I

    if-lez v7, :cond_2

    add-int/lit8 v5, v5, 0x1

    iget v7, v6, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;->x:F

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;

    iget-object v8, v8, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;

    iget v8, v8, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->x:F

    sub-float/2addr v7, v8

    iget v8, v6, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;->y:F

    iget-object v9, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;

    iget-object v9, v9, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;

    iget v9, v9, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->y:F

    sub-float/2addr v8, v9

    .line 145
    mul-float/2addr v7, v7

    mul-float/2addr v8, v8

    add-float/2addr v7, v8

    cmpg-float v8, v7, v4

    if-gez v8, :cond_2

    move-object v3, v6

    move v4, v7

    :cond_2
    goto :goto_0

    .line 146
    :cond_3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Items "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " / Enemies "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 147
    if-eqz v3, :cond_4

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " | "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, v3, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;->name:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, v3, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;->hp:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, v3, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;->maxHp:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_4
    move-object v4, v0

    .line 148
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->message:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "X "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->x:F

    float-to-int v5, v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, "  Y "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->y:F

    float-to-int v5, v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-array v6, v1, [Z

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v7

    move-object v2, v0

    invoke-direct/range {v2 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[ZLjava/util/List;)V

    return-object v0
.end method

.method synthetic lambda$onAttachedToWindow$0$com-chimeragaming-pixelnavigator-games-metroidfusion-MetroidFusionTrackingView(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;)V
    .locals 0

    .line 56
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->poll(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;)V

    return-void
.end method

.method synthetic lambda$onAttachedToWindow$1$com-chimeragaming-pixelnavigator-games-metroidfusion-MetroidFusionTrackingView(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;)V
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;

    if-ne v0, p1, :cond_0

    const-string p1, "Sprite package unavailable"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->invalidate()V

    :cond_0
    return-void
.end method

.method synthetic lambda$onAttachedToWindow$2$com-chimeragaming-pixelnavigator-games-metroidfusion-MetroidFusionTrackingView(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;)V
    .locals 8

    .line 50
    :try_start_0
    const-string v0, "com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 51
    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;->client:Ljava/lang/Object;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;->client:Ljava/lang/Object;

    invoke-direct {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;-><init>(Ljava/lang/Object;)V

    iput-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;->entities:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->sprites()Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;

    move-result-object v2

    iput-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;->sprites:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;

    .line 52
    const-string v2, "com.chimeragaming.pixelnavigator.games.metroidfusion.MetroidFusionMemoryReader"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 53
    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;->client:Ljava/lang/Object;

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;->reader:Ljava/lang/Object;

    const-string v0, "read"

    new-array v1, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v0, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;->read:Ljava/lang/reflect/Method;

    .line 54
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionRooms;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;->client:Ljava/lang/Object;

    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionRooms;-><init>(Landroid/content/Context;Ljava/lang/Object;)V

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;->rooms:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionRooms;

    .line 55
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;

    if-eq v0, p1, :cond_0

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;->close()V

    return-void

    .line 56
    :cond_0
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$$ExternalSyntheticLambda3;-><init>(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;)V

    sget-object v7, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x8

    invoke-interface/range {v1 .. v7}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 57
    goto :goto_0

    :catch_0
    move-exception v0

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$$ExternalSyntheticLambda4;-><init>(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->post(Ljava/lang/Runnable;)Z

    .line 58
    :goto_0
    return-void
.end method

.method synthetic lambda$poll$3$com-chimeragaming-pixelnavigator-games-metroidfusion-MetroidFusionTrackingView(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;Ljava/lang/String;)V
    .locals 1

    .line 67
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;

    if-ne v0, p1, :cond_2

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->message:Ljava/lang/String;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;

    if-eqz p1, :cond_0

    const-string p1, "Paused"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->detected:Z

    const-string p1, "Different game"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;

    :cond_1
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->invalidate()V

    :cond_2
    return-void
.end method

.method synthetic lambda$poll$4$com-chimeragaming-pixelnavigator-games-metroidfusion-MetroidFusionTrackingView(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;)V
    .locals 3

    .line 83
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;->queued:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;

    if-ne v1, p1, :cond_0

    if-eqz v0, :cond_0

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->apply(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;)V

    :cond_0
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 3

    .line 47
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;-><init>(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$1;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;

    .line 48
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 59
    return-void
.end method

.method public onCompanionSettingsChanged()V
    .locals 0

    .line 140
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->invalidate()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 137
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Session;->close()V

    :cond_0
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 13

    .line 97
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 98
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;

    const/high16 v1, 0x40000000    # 2.0f

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->embedded:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->paint:Landroid/graphics/Paint;

    const v2, -0x333334

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x41800000    # 16.0f

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->dp(F)F

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->message:Ljava/lang/String;

    const/high16 v2, 0x41a00000    # 20.0f

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->dp(F)F

    move-result v2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v3, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_0
    return-void

    .line 99
    :cond_1
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->scale()F

    move-result v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v3, 0xff

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 100
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;->map:Landroid/graphics/Bitmap;

    new-instance v3, Landroid/graphics/RectF;

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->panX:F

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->panY:F

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->panX:F

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;

    iget-object v7, v7, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v7, v0

    add-float/2addr v6, v7

    iget v7, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->panY:F

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;

    iget-object v8, v8, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    int-to-float v8, v8

    mul-float/2addr v8, v0

    add-float/2addr v7, v8

    invoke-direct {v3, v4, v5, v6, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {p1, v2, v5, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 101
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;->drawings:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;

    .line 102
    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->panX:F

    iget v6, v3, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;->x:F

    mul-float/2addr v6, v0

    add-float/2addr v4, v6

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->panY:F

    iget v7, v3, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;->y:F

    mul-float/2addr v7, v0

    add-float/2addr v6, v7

    .line 103
    iget-boolean v7, v3, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;->player:Z

    if-nez v7, :cond_2

    iget-boolean v7, v3, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;->item:Z

    if-eqz v7, :cond_3

    :cond_2
    iget v7, v3, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;->top:I

    int-to-float v7, v7

    iget-object v8, v3, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    int-to-float v8, v8

    div-float/2addr v8, v1

    add-float/2addr v7, v8

    mul-float/2addr v7, v0

    add-float v10, v6, v7

    iget-boolean v11, v3, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;->player:Z

    iget-object v7, v3, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    iget-object v8, v3, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    invoke-static {v7, v8}, Ljava/lang/Math;->max(II)I

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v7, v0

    div-float v12, v7, v1

    move-object v7, p0

    move-object v8, p1

    move v9, v4

    invoke-direct/range {v7 .. v12}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->pulse(Landroid/graphics/Canvas;FFZF)V

    .line 104
    :cond_3
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {p1, v4, v6}, Landroid/graphics/Canvas;->translate(FF)V

    .line 105
    iget-object v4, v3, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;->image:Landroid/graphics/Bitmap;

    new-instance v6, Landroid/graphics/RectF;

    iget v7, v3, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;->left:I

    int-to-float v7, v7

    mul-float/2addr v7, v0

    iget v8, v3, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;->top:I

    int-to-float v8, v8

    mul-float/2addr v8, v0

    iget v9, v3, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;->left:I

    iget-object v10, v3, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    add-int/2addr v9, v10

    int-to-float v9, v9

    mul-float/2addr v9, v0

    iget v10, v3, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;->top:I

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    add-int/2addr v10, v3

    int-to-float v3, v10

    mul-float/2addr v3, v0

    invoke-direct {v6, v7, v8, v9, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v5, v6, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 106
    goto :goto_0

    .line 107
    :cond_4
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;->items:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Item;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->panX:F

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Item;->x:I

    int-to-float v4, v4

    mul-float/2addr v4, v0

    add-float v7, v3, v4

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->panY:F

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Item;->y:I

    int-to-float v2, v2

    mul-float/2addr v2, v0

    add-float v8, v3, v2

    const/high16 v2, 0x41000000    # 8.0f

    mul-float v10, v0, v2

    const/4 v9, 0x0

    move-object v5, p0

    move-object v6, p1

    invoke-direct/range {v5 .. v10}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->pulse(Landroid/graphics/Canvas;FFZF)V

    goto :goto_1

    .line 108
    :cond_5
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView$Update;->drawings:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;->hp:I

    if-lez v2, :cond_6

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;->maxHp:I

    if-lez v2, :cond_6

    .line 109
    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->healthBounds(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;)Landroid/graphics/RectF;

    move-result-object v2

    .line 110
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v4, 0xd

    const/16 v5, 0x8

    invoke-static {v5, v5, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget v3, v2, Landroid/graphics/RectF;->left:F

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->dp(F)F

    move-result v5

    sub-float v7, v3, v5

    iget v3, v2, Landroid/graphics/RectF;->top:F

    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->dp(F)F

    move-result v5

    sub-float v8, v3, v5

    iget v3, v2, Landroid/graphics/RectF;->right:F

    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->dp(F)F

    move-result v5

    add-float v9, v3, v5

    iget v3, v2, Landroid/graphics/RectF;->bottom:F

    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->dp(F)F

    move-result v4

    add-float v10, v3, v4

    iget-object v11, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->paint:Landroid/graphics/Paint;

    move-object v6, p1

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 111
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v4, 0x1c

    const/16 v5, 0x1e

    const/16 v6, 0x4b

    invoke-static {v6, v4, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 112
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v4, 0xf5

    const/16 v5, 0x36

    invoke-static {v4, v6, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget v6, v2, Landroid/graphics/RectF;->left:F

    iget v7, v2, Landroid/graphics/RectF;->top:F

    iget v3, v2, Landroid/graphics/RectF;->left:F

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v4

    iget v5, v1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;->hp:I

    int-to-float v5, v5

    mul-float/2addr v4, v5

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;->maxHp:I

    int-to-float v1, v1

    div-float/2addr v4, v1

    add-float v8, v3, v4

    iget v9, v2, Landroid/graphics/RectF;->bottom:F

    iget-object v10, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->paint:Landroid/graphics/Paint;

    move-object v5, p1

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 108
    :cond_6
    goto/16 :goto_2

    .line 114
    :cond_7
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->postInvalidateOnAnimation()V

    .line 115
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 95
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->following:Z

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->center()V

    :cond_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 135
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->gestures:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->performClick()Z

    :cond_0
    return v0
.end method

.method public performClick()Z
    .locals 1

    .line 136
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    const/4 v0, 0x1

    return v0
.end method

.method public setHudEmbedded(Z)V
    .locals 0

    .line 139
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionTrackingView;->embedded:Z

    return-void
.end method
