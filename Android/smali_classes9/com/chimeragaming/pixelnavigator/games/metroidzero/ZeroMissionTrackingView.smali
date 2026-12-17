.class public final Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;
.super Landroid/view/View;
.source "ZeroMissionTrackingView.java"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;,
        Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;,
        Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Item;
    }
.end annotation


# instance fields
.field private volatile active:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;

.field private current:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;

.field private detected:Z

.field private embedded:Z

.field private following:Z

.field private final gestures:Landroid/view/GestureDetector;

.field private message:Ljava/lang/String;

.field private overview:Z

.field private final paint:Landroid/graphics/Paint;

.field private panX:F

.field private panY:F

.field private final pinch:Landroid/view/ScaleGestureDetector;

.field private referenceHeight:F

.field private referenceWidth:F

.field private zoom:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 27
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 17
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->paint:Landroid/graphics/Paint;

    .line 21
    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->following:Z

    .line 22
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->zoom:F

    .line 23
    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->overview:Z

    .line 25
    const-string v0, "Waiting for gameplay"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->message:Ljava/lang/String;

    .line 27
    const/16 v0, 0xf

    const/16 v1, 0x17

    const/4 v2, 0x2

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->setBackgroundColor(I)V

    .line 28
    new-instance v0, Landroid/view/ScaleGestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$1;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    .line 35
    new-instance v0, Landroid/view/GestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$2;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$2;-><init>(Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->gestures:Landroid/view/GestureDetector;

    .line 40
    return-void
.end method

.method static synthetic access$000(Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;)F
    .locals 0

    .line 16
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->scale()F

    move-result p0

    return p0
.end method

.method static synthetic access$100(Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;)F
    .locals 0

    .line 16
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->zoom:F

    return p0
.end method

.method static synthetic access$102(Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;F)F
    .locals 0

    .line 16
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->zoom:F

    return p1
.end method

.method static synthetic access$200(Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;)F
    .locals 0

    .line 16
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->panX:F

    return p0
.end method

.method static synthetic access$202(Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;F)F
    .locals 0

    .line 16
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->panX:F

    return p1
.end method

.method static synthetic access$224(Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;F)F
    .locals 1

    .line 16
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->panX:F

    sub-float/2addr v0, p1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->panX:F

    return v0
.end method

.method static synthetic access$300(Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;)F
    .locals 0

    .line 16
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->panY:F

    return p0
.end method

.method static synthetic access$302(Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;F)F
    .locals 0

    .line 16
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->panY:F

    return p1
.end method

.method static synthetic access$324(Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;F)F
    .locals 1

    .line 16
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->panY:F

    sub-float/2addr v0, p1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->panY:F

    return v0
.end method

.method static synthetic access$402(Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;Z)Z
    .locals 0

    .line 16
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->following:Z

    return p1
.end method

.method static synthetic access$502(Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;Z)Z
    .locals 0

    .line 16
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->overview:Z

    return p1
.end method

.method static synthetic access$600(Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;)Landroid/view/ScaleGestureDetector;
    .locals 0

    .line 16
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    return-object p0
.end method

.method static synthetic access$700(Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;)V
    .locals 0

    .line 16
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->fit()V

    return-void
.end method

.method private apply(Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;)V
    .locals 5

    .line 82
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;->area:I

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;->area:I

    if-ne v0, v3, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;->room:I

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;->room:I

    if-eq v0, v3, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v2

    .line 83
    :goto_1
    if-nez v0, :cond_3

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;->x:F

    iget-object v4, p1, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;->x:F

    cmpl-float v3, v3, v4

    if-nez v3, :cond_3

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;->y:F

    iget-object v4, p1, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;->y:F

    cmpl-float v3, v3, v4

    if-eqz v3, :cond_2

    goto :goto_2

    :cond_2
    move v3, v1

    goto :goto_3

    :cond_3
    :goto_2
    move v3, v2

    .line 84
    :goto_3
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;

    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->detected:Z

    const-string p1, "Live"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->message:Ljava/lang/String;

    .line 85
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->referenceWidth:F

    const/4 v4, 0x0

    cmpl-float p1, p1, v4

    if-nez p1, :cond_4

    const/high16 p1, 0x44000000    # 512.0f

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->referenceWidth:F

    const/high16 p1, 0x43c00000    # 384.0f

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->referenceHeight:F

    const/high16 p1, 0x3f800000    # 1.0f

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->zoom:F

    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->overview:Z

    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->following:Z

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->center()V

    goto :goto_4

    .line 86
    :cond_4
    if-eqz v0, :cond_5

    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->overview:Z

    :cond_5
    if-eqz v3, :cond_6

    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->following:Z

    :cond_6
    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->following:Z

    if-eqz p1, :cond_7

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->center()V

    :cond_7
    :goto_4
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->invalidate()V

    .line 87
    return-void
.end method

.method private center()V
    .locals 4

    .line 91
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->scale()F

    move-result v0

    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->overview:Z

    const/high16 v2, 0x40000000    # 2.0f

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v0

    sub-float/2addr v1, v3

    div-float/2addr v1, v2

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;->x:F

    mul-float/2addr v3, v0

    sub-float/2addr v1, v3

    :goto_0
    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->panX:F

    .line 92
    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->overview:Z

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v0

    sub-float/2addr v1, v3

    div-float/2addr v1, v2

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;->y:F

    mul-float/2addr v2, v0

    sub-float/2addr v1, v2

    :goto_1
    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->panY:F

    return-void
.end method

.method private dp(F)F
    .locals 1

    .line 88
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    return p1
.end method

.method private fit()V
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->referenceWidth:F

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->referenceHeight:F

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->zoom:F

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->overview:Z

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->following:Z

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->center()V

    return-void
.end method

.method private healthBounds(Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;)Landroid/graphics/RectF;
    .locals 5

    .line 115
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->scale()F

    move-result v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->panX:F

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;->x:F

    iget v3, p1, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;->left:I

    int-to-float v3, v3

    add-float/2addr v2, v3

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    add-float/2addr v2, v3

    mul-float/2addr v2, v0

    add-float/2addr v1, v2

    .line 116
    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->panY:F

    iget v3, p1, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;->y:F

    iget v4, p1, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;->top:I

    int-to-float v4, v4

    add-float/2addr v3, v4

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;->visibleTop:I

    int-to-float p1, p1

    add-float/2addr v3, p1

    mul-float/2addr v3, v0

    add-float/2addr v2, v3

    const/high16 p1, 0x41000000    # 8.0f

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->dp(F)F

    move-result p1

    sub-float/2addr v2, p1

    .line 117
    new-instance p1, Landroid/graphics/RectF;

    const/high16 v0, 0x41800000    # 16.0f

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->dp(F)F

    move-result v3

    sub-float v3, v1, v3

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->dp(F)F

    move-result v0

    add-float/2addr v1, v0

    const/high16 v0, 0x40800000    # 4.0f

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->dp(F)F

    move-result v0

    add-float/2addr v0, v2

    invoke-direct {p1, v3, v2, v1, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object p1
.end method

.method private static items(Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Item;",
            ">;"
        }
    .end annotation

    .line 125
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 126
    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;->clip:[B

    array-length v2, v2

    if-ge v1, v2, :cond_8

    .line 127
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;->clip:[B

    invoke-static {v2, v1}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->half([BI)I

    move-result v2

    .line 128
    const/16 v3, 0x5c

    if-lt v2, v3, :cond_0

    const/16 v3, 0x5f

    if-le v2, v3, :cond_2

    :cond_0
    const/16 v3, 0x6c

    if-lt v2, v3, :cond_1

    const/16 v3, 0x6f

    if-le v2, v3, :cond_2

    :cond_1
    const/16 v3, 0x7c

    if-lt v2, v3, :cond_3

    const/16 v3, 0x7f

    if-gt v2, v3, :cond_3

    :cond_2
    and-int/lit8 v2, v2, 0x3

    goto :goto_1

    .line 129
    :cond_3
    const v3, 0x801c

    if-lt v2, v3, :cond_4

    const v3, 0x801f

    if-le v2, v3, :cond_5

    :cond_4
    const v3, 0x802c

    if-lt v2, v3, :cond_6

    const v3, 0x802f

    if-gt v2, v3, :cond_6

    :cond_5
    and-int/lit8 v2, v2, 0x3

    goto :goto_1

    .line 130
    :cond_6
    const/4 v2, -0x1

    :goto_1
    if-ltz v2, :cond_7

    div-int/lit8 v3, v1, 0x2

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Item;

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;->clipWidth:I

    rem-int v5, v3, v5

    mul-int/lit8 v5, v5, 0x10

    add-int/lit8 v5, v5, 0x8

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;->clipWidth:I

    div-int/2addr v3, v6

    mul-int/lit8 v3, v3, 0x10

    add-int/lit8 v3, v3, 0x8

    invoke-direct {v4, v5, v3, v2}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Item;-><init>(III)V

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 126
    :cond_7
    add-int/lit8 v1, v1, 0x2

    goto :goto_0

    .line 131
    :cond_8
    return-object v0
.end method

.method private poll(Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;)V
    .locals 8

    .line 61
    const-string v0, ":"

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;

    if-ne v1, p1, :cond_9

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->isShown()Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_2

    .line 62
    :cond_0
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;->entities:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->read()Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;

    move-result-object v1

    .line 63
    if-nez v1, :cond_1

    .line 64
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;->entities:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;->status:Ljava/lang/String;

    .line 65
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$$ExternalSyntheticLambda2;-><init>(Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 68
    :cond_1
    :try_start_0
    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->items(Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;)Ljava/util/List;

    move-result-object v2

    .line 69
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;->area:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;->room:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v3, v1, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;->mothership:Z

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 70
    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;->map:Landroid/graphics/Bitmap;

    if-eqz v3, :cond_2

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;->room:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;->bg1:[B

    iget-object v4, p1, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;->blocks:[B

    invoke-static {v3, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-nez v3, :cond_4

    .line 71
    :cond_2
    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;->rooms:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroRooms;

    invoke-virtual {v3, v1}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroRooms;->render(Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;)Landroid/graphics/Bitmap;

    move-result-object v3

    if-nez v3, :cond_3

    return-void

    .line 72
    :cond_3
    iput-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;->map:Landroid/graphics/Bitmap;

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;->room:Ljava/lang/String;

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;->bg1:[B

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;->blocks:[B

    .line 74
    :cond_4
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;->sprites:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites;

    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites;->compose(Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;)Ljava/util/List;

    move-result-object v0

    .line 75
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v4, 0x0

    move v5, v4

    :cond_5
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const/4 v7, 0x1

    if-eqz v6, :cond_6

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;

    iget-boolean v6, v6, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;->player:Z

    if-eqz v6, :cond_5

    move v5, v7

    goto :goto_0

    .line 76
    :cond_6
    if-nez v5, :cond_7

    return-void

    .line 77
    :cond_7
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    iput-wide v5, p1, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;->lastValid:J

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;

    iget-object v5, p1, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;->map:Landroid/graphics/Bitmap;

    invoke-direct {v3, v1, v5, v0, v2}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;-><init>(Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;Landroid/graphics/Bitmap;Ljava/util/List;Ljava/util/List;)V

    iput-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;

    .line 78
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;->queued:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v4, v7}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_8

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$$ExternalSyntheticLambda3;-><init>(Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->postOnAnimation(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 79
    :catch_0
    move-exception p1

    :cond_8
    :goto_1
    nop

    .line 80
    return-void

    .line 61
    :cond_9
    :goto_2
    return-void
.end method

.method private pulse(Landroid/graphics/Canvas;FFZF)V
    .locals 6

    .line 120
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

    .line 121
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->paint:Landroid/graphics/Paint;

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

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v3, 0x3fc00000    # 1.5f

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->dp(F)F

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v3, 0x42c80000    # 100.0f

    mul-float/2addr v3, v0

    const/high16 v4, 0x42b40000    # 90.0f

    add-float/2addr v3, v4

    float-to-int v3, v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 122
    const/high16 v1, 0x40400000    # 3.0f

    if-eqz p4, :cond_1

    const/high16 p4, 0x41100000    # 9.0f

    mul-float/2addr v0, v1

    add-float/2addr v0, p4

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->dp(F)F

    move-result p4

    goto :goto_1

    :cond_1
    const/high16 p4, 0x41000000    # 8.0f

    invoke-direct {p0, p4}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->dp(F)F

    move-result p4

    invoke-static {p4, p5}, Ljava/lang/Math;->max(FF)F

    move-result p4

    const/high16 p5, 0x40000000    # 2.0f

    mul-float/2addr v0, v1

    add-float/2addr v0, p5

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->dp(F)F

    move-result p5

    add-float/2addr p4, p5

    :goto_1
    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, p5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->paint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 123
    return-void
.end method

.method private scale()F
    .locals 3

    .line 89
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->referenceWidth:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->referenceWidth:F

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->referenceHeight:F

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->zoom:F

    mul-float/2addr v0, v1

    :goto_0
    return v0
.end method

.method private sprites()Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 42
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v1, "games/metroid_zero_mission/sprites/catalog.json"

    invoke-virtual {v0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    :try_start_0
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 43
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

    .line 44
    :cond_0
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites;

    new-instance v3, Lorg/json/JSONObject;

    const-string v4, "UTF-8"

    invoke-virtual {v1, v4}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-direct {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites;-><init>(Lorg/json/JSONObject;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 45
    :try_start_2
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 44
    :cond_1
    return-object v2

    .line 42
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

    .line 136
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->detected:Z

    return v0
.end method

.method public hudTelemetry()Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;
    .locals 10

    .line 140
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->message:Ljava/lang/String;

    new-array v6, v1, [Z

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v7

    const-string v4, ""

    const-string v5, ""

    move-object v2, v0

    invoke-direct/range {v2 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[ZLjava/util/List;)V

    return-object v0

    .line 141
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 142
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;->drawings:Ljava/util/List;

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

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;

    iget-boolean v7, v6, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;->item:Z

    if-eqz v7, :cond_1

    add-int/lit8 v0, v0, 0x1

    :cond_1
    iget v7, v6, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;->hp:I

    if-lez v7, :cond_2

    add-int/lit8 v5, v5, 0x1

    iget v7, v6, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;->x:F

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;

    iget-object v8, v8, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;

    iget v8, v8, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;->x:F

    sub-float/2addr v7, v8

    iget v8, v6, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;->y:F

    iget-object v9, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;

    iget-object v9, v9, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;

    iget v9, v9, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;->y:F

    sub-float/2addr v8, v9

    .line 143
    mul-float/2addr v7, v7

    mul-float/2addr v8, v8

    add-float/2addr v7, v8

    cmpg-float v8, v7, v4

    if-gez v8, :cond_2

    move-object v3, v6

    move v4, v7

    :cond_2
    goto :goto_0

    .line 144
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

    .line 145
    if-eqz v3, :cond_4

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " | "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, v3, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;->name:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, v3, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;->hp:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, v3, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;->maxHp:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_4
    move-object v4, v0

    .line 146
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->message:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "X "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;->x:F

    float-to-int v5, v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, "  Y "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;->y:F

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

.method synthetic lambda$onAttachedToWindow$0$com-chimeragaming-pixelnavigator-games-metroidzero-ZeroMissionTrackingView(Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;)V
    .locals 0

    .line 56
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->poll(Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;)V

    return-void
.end method

.method synthetic lambda$onAttachedToWindow$1$com-chimeragaming-pixelnavigator-games-metroidzero-ZeroMissionTrackingView(Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;)V
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;

    if-ne v0, p1, :cond_0

    const-string p1, "Sprite package unavailable"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->invalidate()V

    :cond_0
    return-void
.end method

.method synthetic lambda$onAttachedToWindow$2$com-chimeragaming-pixelnavigator-games-metroidzero-ZeroMissionTrackingView(Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;)V
    .locals 8

    .line 51
    const/16 v0, 0xa

    :try_start_0
    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    .line 52
    const-string v0, "com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 53
    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;->client:Ljava/lang/Object;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;->client:Ljava/lang/Object;

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;-><init>(Ljava/lang/Object;)V

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;->entities:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->sprites()Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites;

    move-result-object v0

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;->sprites:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites;

    .line 54
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroRooms;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroRooms;-><init>(Landroid/content/Context;)V

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;->rooms:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroRooms;

    .line 55
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;

    if-eq v0, p1, :cond_0

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;->close()V

    return-void

    .line 56
    :cond_0
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;)V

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

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->post(Ljava/lang/Runnable;)Z

    .line 58
    :goto_0
    return-void
.end method

.method synthetic lambda$poll$3$com-chimeragaming-pixelnavigator-games-metroidzero-ZeroMissionTrackingView(Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;Ljava/lang/String;)V
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;

    if-ne v0, p1, :cond_3

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->message:Ljava/lang/String;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;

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
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->detected:Z

    const-string p1, "Different game"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;

    :cond_2
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->invalidate()V

    :cond_3
    return-void
.end method

.method synthetic lambda$poll$4$com-chimeragaming-pixelnavigator-games-metroidzero-ZeroMissionTrackingView(Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;)V
    .locals 3

    .line 78
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;->queued:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;

    if-ne v1, p1, :cond_0

    if-eqz v0, :cond_0

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->apply(Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;)V

    :cond_0
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 3

    .line 48
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;-><init>(Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$1;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;

    .line 49
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0, v0}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$$ExternalSyntheticLambda4;-><init>(Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 59
    return-void
.end method

.method public onCompanionSettingsChanged()V
    .locals 0

    .line 138
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->invalidate()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 135
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;->close()V

    :cond_0
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 13

    .line 95
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 96
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;

    const/high16 v1, 0x40000000    # 2.0f

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->embedded:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->paint:Landroid/graphics/Paint;

    const v2, -0x333334

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x41800000    # 16.0f

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->dp(F)F

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->message:Ljava/lang/String;

    const/high16 v2, 0x41a00000    # 20.0f

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->dp(F)F

    move-result v2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v3, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_0
    return-void

    .line 97
    :cond_1
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->scale()F

    move-result v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v3, 0xff

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 98
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;->map:Landroid/graphics/Bitmap;

    new-instance v3, Landroid/graphics/RectF;

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->panX:F

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->panY:F

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->panX:F

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;

    iget-object v7, v7, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v7, v0

    add-float/2addr v6, v7

    iget v7, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->panY:F

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;

    iget-object v8, v8, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    int-to-float v8, v8

    mul-float/2addr v8, v0

    add-float/2addr v7, v8

    invoke-direct {v3, v4, v5, v6, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {p1, v2, v5, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 99
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;->drawings:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;

    .line 100
    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->panX:F

    iget v6, v3, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;->x:F

    mul-float/2addr v6, v0

    add-float/2addr v4, v6

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->panY:F

    iget v7, v3, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;->y:F

    mul-float/2addr v7, v0

    add-float/2addr v6, v7

    .line 101
    iget-boolean v7, v3, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;->player:Z

    if-nez v7, :cond_2

    iget-boolean v7, v3, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;->item:Z

    if-eqz v7, :cond_3

    :cond_2
    iget v7, v3, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;->top:I

    int-to-float v7, v7

    iget-object v8, v3, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    int-to-float v8, v8

    div-float/2addr v8, v1

    add-float/2addr v7, v8

    mul-float/2addr v7, v0

    add-float v10, v6, v7

    iget-boolean v11, v3, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;->player:Z

    iget-object v7, v3, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    iget-object v8, v3, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;->image:Landroid/graphics/Bitmap;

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

    invoke-direct/range {v7 .. v12}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->pulse(Landroid/graphics/Canvas;FFZF)V

    .line 102
    :cond_3
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {p1, v4, v6}, Landroid/graphics/Canvas;->translate(FF)V

    .line 103
    iget-object v4, v3, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;->image:Landroid/graphics/Bitmap;

    new-instance v6, Landroid/graphics/RectF;

    iget v7, v3, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;->left:I

    int-to-float v7, v7

    mul-float/2addr v7, v0

    iget v8, v3, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;->top:I

    int-to-float v8, v8

    mul-float/2addr v8, v0

    iget v9, v3, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;->left:I

    iget-object v10, v3, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    add-int/2addr v9, v10

    int-to-float v9, v9

    mul-float/2addr v9, v0

    iget v10, v3, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;->top:I

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    add-int/2addr v10, v3

    int-to-float v3, v10

    mul-float/2addr v3, v0

    invoke-direct {v6, v7, v8, v9, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v5, v6, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 104
    goto :goto_0

    .line 105
    :cond_4
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;->items:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Item;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->panX:F

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Item;->x:I

    int-to-float v4, v4

    mul-float/2addr v4, v0

    add-float v7, v3, v4

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->panY:F

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Item;->y:I

    int-to-float v2, v2

    mul-float/2addr v2, v0

    add-float v8, v3, v2

    const/high16 v2, 0x41000000    # 8.0f

    mul-float v10, v0, v2

    const/4 v9, 0x0

    move-object v5, p0

    move-object v6, p1

    invoke-direct/range {v5 .. v10}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->pulse(Landroid/graphics/Canvas;FFZF)V

    goto :goto_1

    .line 106
    :cond_5
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Update;->drawings:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;->hp:I

    if-lez v2, :cond_6

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;->maxHp:I

    if-lez v2, :cond_6

    .line 107
    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->healthBounds(Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;)Landroid/graphics/RectF;

    move-result-object v2

    .line 108
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v4, 0xd

    const/16 v5, 0x8

    invoke-static {v5, v5, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget v3, v2, Landroid/graphics/RectF;->left:F

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->dp(F)F

    move-result v5

    sub-float v7, v3, v5

    iget v3, v2, Landroid/graphics/RectF;->top:F

    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->dp(F)F

    move-result v5

    sub-float v8, v3, v5

    iget v3, v2, Landroid/graphics/RectF;->right:F

    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->dp(F)F

    move-result v5

    add-float v9, v3, v5

    iget v3, v2, Landroid/graphics/RectF;->bottom:F

    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->dp(F)F

    move-result v4

    add-float v10, v3, v4

    iget-object v11, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->paint:Landroid/graphics/Paint;

    move-object v6, p1

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 109
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v4, 0x1c

    const/16 v5, 0x1e

    const/16 v6, 0x4b

    invoke-static {v6, v4, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 110
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->paint:Landroid/graphics/Paint;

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

    iget v5, v1, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;->hp:I

    int-to-float v5, v5

    mul-float/2addr v4, v5

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;->maxHp:I

    int-to-float v1, v1

    div-float/2addr v4, v1

    add-float v8, v3, v4

    iget v9, v2, Landroid/graphics/RectF;->bottom:F

    iget-object v10, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->paint:Landroid/graphics/Paint;

    move-object v5, p1

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 106
    :cond_6
    goto/16 :goto_2

    .line 112
    :cond_7
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->postInvalidateOnAnimation()V

    .line 113
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 93
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->following:Z

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->center()V

    :cond_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 133
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->gestures:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->performClick()Z

    :cond_0
    return v0
.end method

.method public performClick()Z
    .locals 1

    .line 134
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    const/4 v0, 0x1

    return v0
.end method

.method public setHudEmbedded(Z)V
    .locals 0

    .line 137
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->embedded:Z

    return-void
.end method
