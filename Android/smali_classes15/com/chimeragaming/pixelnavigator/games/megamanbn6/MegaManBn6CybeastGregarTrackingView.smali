.class public final Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;
.super Landroid/view/View;
.source "MegaManBn6CybeastGregarTrackingView.java"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Session;,
        Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;
    }
.end annotation


# instance fields
.field private volatile active:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Session;

.field private current:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;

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

    .line 30
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 21
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->paint:Landroid/graphics/Paint;

    .line 26
    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->overview:Z

    .line 27
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->zoom:F

    .line 28
    const-string v0, "Waiting for gameplay"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->message:Ljava/lang/String;

    .line 30
    const/4 v0, 0x7

    const/16 v1, 0x11

    const/4 v2, 0x2

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->setBackgroundColor(I)V

    .line 31
    new-instance v0, Landroid/view/ScaleGestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$1;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    .line 36
    new-instance v0, Landroid/view/GestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$2;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$2;-><init>(Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->gestures:Landroid/view/GestureDetector;

    .line 41
    return-void
.end method

.method static synthetic access$000(Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;)F
    .locals 0

    .line 20
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->zoom:F

    return p0
.end method

.method static synthetic access$002(Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;F)F
    .locals 0

    .line 20
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->zoom:F

    return p1
.end method

.method static synthetic access$102(Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;Z)Z
    .locals 0

    .line 20
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->overview:Z

    return p1
.end method

.method static synthetic access$202(Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;Z)Z
    .locals 0

    .line 20
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->following:Z

    return p1
.end method

.method static synthetic access$300(Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;)V
    .locals 0

    .line 20
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->center()V

    return-void
.end method

.method static synthetic access$400(Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;)Landroid/view/ScaleGestureDetector;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    return-object p0
.end method

.method static synthetic access$524(Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;F)F
    .locals 1

    .line 20
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->panX:F

    sub-float/2addr v0, p1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->panX:F

    return v0
.end method

.method static synthetic access$624(Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;F)F
    .locals 1

    .line 20
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->panY:F

    sub-float/2addr v0, p1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->panY:F

    return v0
.end method

.method static synthetic access$700(Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;)V
    .locals 0

    .line 20
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->fit()V

    return-void
.end method

.method private apply(Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;)V
    .locals 5

    .line 86
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;->mapId:I

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;->mapId:I

    if-eq v0, v3, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v2

    .line 87
    :goto_1
    if-nez v0, :cond_2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;->x:I

    iget-object v4, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;->x:I

    if-ne v3, v4, :cond_2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;->y:I

    iget-object v4, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;->y:I

    if-eq v3, v4, :cond_3

    :cond_2
    move v1, v2

    .line 88
    :cond_3
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;

    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->detected:Z

    const-string v3, "Live"

    iput-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->message:Ljava/lang/String;

    .line 89
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->referenceWidth:F

    const/4 v4, 0x0

    cmpl-float v3, v3, v4

    if-eqz v3, :cond_4

    if-eqz v0, :cond_5

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->overview:Z

    if-eqz v0, :cond_5

    :cond_4
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->referenceWidth:F

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->referenceHeight:F

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->zoom:F

    .line 90
    :cond_5
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->overview:Z

    if-eqz v0, :cond_6

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->scale()F

    move-result v2

    mul-float/2addr v1, v2

    sub-float/2addr v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->panX:F

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    int-to-float p1, p1

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->scale()F

    move-result v2

    mul-float/2addr p1, v2

    sub-float/2addr v0, p1

    div-float/2addr v0, v1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->panY:F

    goto :goto_2

    .line 91
    :cond_6
    if-eqz v1, :cond_7

    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->following:Z

    :cond_7
    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->following:Z

    if-eqz p1, :cond_8

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->center()V

    .line 92
    :cond_8
    :goto_2
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->invalidate()V

    .line 93
    return-void
.end method

.method private center()V
    .locals 5

    .line 98
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->scale()F

    move-result v0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;->x:I

    int-to-float v4, v4

    add-float/2addr v3, v4

    mul-float/2addr v3, v0

    sub-float/2addr v1, v3

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->panX:F

    .line 99
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;->y:I

    int-to-float v2, v2

    add-float/2addr v3, v2

    mul-float/2addr v3, v0

    sub-float/2addr v1, v3

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->panY:F

    return-void
.end method

.method private dp(F)F
    .locals 1

    .line 94
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    return p1
.end method

.method private drawForeground(Landroid/graphics/Canvas;IIF)V
    .locals 6

    .line 126
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;->foreground:Landroid/graphics/Bitmap;

    .line 127
    if-eqz v0, :cond_1

    if-gt p3, p2, :cond_0

    goto :goto_0

    .line 128
    :cond_0
    new-instance v1, Landroid/graphics/Rect;

    const/4 v2, 0x0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-direct {v1, v2, p2, v3, p3}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v2, Landroid/graphics/RectF;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->panX:F

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->panY:F

    int-to-float p2, p2

    mul-float/2addr p2, p4

    add-float/2addr v4, p2

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->panX:F

    .line 129
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v5, p4

    add-float/2addr p2, v5

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->panY:F

    int-to-float p3, p3

    mul-float/2addr p3, p4

    add-float/2addr v5, p3

    invoke-direct {v2, v3, v4, p2, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->paint:Landroid/graphics/Paint;

    .line 128
    invoke-virtual {p1, v0, v1, v2, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 130
    return-void

    .line 127
    :cond_1
    :goto_0
    return-void
.end method

.method private fit()V
    .locals 4

    .line 96
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->referenceWidth:F

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->referenceHeight:F

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->zoom:F

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->overview:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->following:Z

    .line 97
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->scale()F

    move-result v2

    mul-float/2addr v1, v2

    sub-float/2addr v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->panX:F

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->scale()F

    move-result v3

    mul-float/2addr v2, v3

    sub-float/2addr v0, v2

    div-float/2addr v0, v1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->panY:F

    return-void
.end method

.method private poll(Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Session;)V
    .locals 8

    .line 60
    const-string v0, "games/mega_man_battle_network_6_cybeast_gregar/maps/"

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Session;

    if-ne v1, p1, :cond_e

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->isShown()Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_6

    .line 62
    :cond_0
    :try_start_0
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Session;->client:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "read"

    sget-object v3, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v3, v4}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Session;->client:Ljava/lang/Object;

    const-wide/32 v3, 0x80000a0

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const/16 v4, 0x1e

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v3, v5}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    .line 63
    if-eqz v1, :cond_c

    array-length v2, v1

    if-eq v2, v4, :cond_1

    goto/16 :goto_4

    .line 64
    :cond_1
    const/16 v2, 0xc

    aget-byte v2, v1, v2

    const/16 v3, 0x42

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-ne v2, v3, :cond_2

    const/16 v2, 0xd

    aget-byte v2, v1, v2

    const/16 v3, 0x52

    if-ne v2, v3, :cond_2

    const/16 v2, 0xe

    aget-byte v2, v1, v2

    const/16 v3, 0x35

    if-ne v2, v3, :cond_2

    const/16 v2, 0xf

    aget-byte v2, v1, v2

    const/16 v3, 0x45

    if-ne v2, v3, :cond_2

    const/16 v2, 0x1c

    aget-byte v1, v1, v2

    if-nez v1, :cond_2

    move v1, v4

    goto :goto_0

    :cond_2
    move v1, v5

    .line 65
    :goto_0
    if-nez v1, :cond_3

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$$ExternalSyntheticLambda3;-><init>(Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Session;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 66
    :cond_3
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Session;->client:Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->readSceneBn6CybeastGregar(Ljava/lang/Object;Landroid/content/Context;)Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;

    move-result-object v1

    .line 67
    if-nez v1, :cond_4

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$$ExternalSyntheticLambda4;-><init>(Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Session;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 68
    :cond_4
    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Session;->maps:Ljava/util/Map;

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;->mapId:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/json/JSONObject;

    .line 69
    if-nez v2, :cond_5

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$$ExternalSyntheticLambda5;-><init>(Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Session;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 70
    :cond_5
    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Session;->map:Landroid/graphics/Bitmap;

    if-eqz v3, :cond_6

    iget v3, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Session;->mapId:I

    iget v6, v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;->mapId:I

    if-eq v3, v6, :cond_9

    .line 71
    :cond_6
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "file"

    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 72
    :try_start_1
    invoke-static {v3}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v6

    iput-object v6, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Session;->map:Landroid/graphics/Bitmap;

    iget v6, v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;->mapId:I

    iput v6, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Session;->mapId:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 73
    if-eqz v3, :cond_7

    :try_start_2
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    .line 74
    :cond_7
    const/4 v3, 0x0

    iput-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Session;->foreground:Landroid/graphics/Bitmap;

    .line 75
    const-string v3, "foreground_file"

    const-string v6, ""

    invoke-virtual {v2, v3, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 76
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_9

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 77
    :try_start_3
    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v3

    iput-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Session;->foreground:Landroid/graphics/Bitmap;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 78
    if-eqz v0, :cond_9

    :try_start_4
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_2

    .line 76
    :catchall_0
    move-exception p1

    if-eqz v0, :cond_8

    :try_start_5
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_6
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_8
    :goto_1
    throw p1

    .line 80
    :cond_9
    :goto_2
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Session;->map:Landroid/graphics/Bitmap;

    if-nez v0, :cond_a

    return-void

    .line 81
    :cond_a
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Session;->map:Landroid/graphics/Bitmap;

    iget-object v6, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Session;->foreground:Landroid/graphics/Bitmap;

    const-string v7, "name"

    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v3, v6, v2}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;-><init>(Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Ljava/lang/String;)V

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;

    .line 82
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Session;->queued:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v5, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_d

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$$ExternalSyntheticLambda6;-><init>(Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Session;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->postOnAnimation(Ljava/lang/Runnable;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    goto :goto_5

    .line 71
    :catchall_2
    move-exception p1

    if-eqz v3, :cond_b

    :try_start_7
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v0

    :try_start_8
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_b
    :goto_3
    throw p1
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    .line 63
    :cond_c
    :goto_4
    return-void

    .line 83
    :catch_0
    move-exception p1

    :cond_d
    :goto_5
    nop

    .line 84
    return-void

    .line 60
    :cond_e
    :goto_6
    return-void
.end method

.method private pulse(Landroid/graphics/Canvas;FFF)V
    .locals 5

    .line 138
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

    .line 139
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v2, 0xd2

    const/16 v3, 0x46

    const/16 v4, 0xff

    invoke-static {v4, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x3fc00000    # 1.5f

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->dp(F)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float/2addr v2, v0

    const/high16 v3, 0x42b40000    # 90.0f

    add-float/2addr v2, v3

    float-to-int v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 140
    const/high16 v1, 0x41000000    # 8.0f

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->dp(F)F

    move-result v1

    invoke-static {v1, p4}, Ljava/lang/Math;->max(FF)F

    move-result p4

    const/high16 v1, 0x40400000    # 3.0f

    mul-float/2addr v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    add-float/2addr v0, v1

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->dp(F)F

    move-result v0

    add-float/2addr p4, v0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->paint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 141
    return-void
.end method

.method private scale()F
    .locals 3

    .line 95
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->referenceWidth:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->referenceWidth:F

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->referenceHeight:F

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->zoom:F

    mul-float/2addr v0, v1

    :goto_0
    return v0
.end method

.method private withinMap(Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;)Z
    .locals 4

    .line 132
    iget-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->player:Z

    const/4 v1, 0x1

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;

    if-nez v0, :cond_0

    goto :goto_1

    .line 133
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v0, v2

    iget v3, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->x:I

    int-to-float v3, v3

    add-float/2addr v0, v3

    .line 134
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->y:I

    int-to-float p1, p1

    add-float/2addr v3, p1

    .line 135
    const/4 p1, 0x0

    cmpl-float v2, v0, p1

    if-ltz v2, :cond_1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    cmpg-float v0, v0, v2

    if-gez v0, :cond_1

    cmpl-float p1, v3, p1

    if-ltz p1, :cond_1

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    int-to-float p1, p1

    cmpg-float p1, v3, p1

    if-gez p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    return v1

    .line 132
    :cond_2
    :goto_1
    return v1
.end method


# virtual methods
.method public getDetected()Z
    .locals 1

    .line 146
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->detected:Z

    return v0
.end method

.method public hasDetectedGame()Z
    .locals 1

    .line 145
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->detected:Z

    return v0
.end method

.method public hudTelemetry()Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;
    .locals 10

    .line 150
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->message:Ljava/lang/String;

    new-array v6, v1, [Z

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v7

    const-string v4, ""

    const-string v5, ""

    move-object v2, v0

    invoke-direct/range {v2 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[ZLjava/util/List;)V

    return-object v0

    .line 151
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;->drawings:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v2, v1

    move v3, v2

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;

    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->withinMap(Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;)Z

    move-result v5

    if-eqz v5, :cond_1

    iget-boolean v5, v4, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->item:Z

    if-eqz v5, :cond_2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    iget-boolean v4, v4, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->player:Z

    if-nez v4, :cond_1

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 152
    :cond_3
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->message:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;->name:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " | Items "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " / Sprites "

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

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;->x:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "  Y "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;->y:I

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

.method synthetic lambda$onAttachedToWindow$0$com-chimeragaming-pixelnavigator-games-megamanbn6-MegaManBn6CybeastGregarTrackingView(Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Session;)V
    .locals 0

    .line 55
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->poll(Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Session;)V

    return-void
.end method

.method synthetic lambda$onAttachedToWindow$1$com-chimeragaming-pixelnavigator-games-megamanbn6-MegaManBn6CybeastGregarTrackingView(Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Session;)V
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Session;

    if-ne v0, p1, :cond_0

    const-string p1, "Map package unavailable"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->invalidate()V

    :cond_0
    return-void
.end method

.method synthetic lambda$onAttachedToWindow$2$com-chimeragaming-pixelnavigator-games-megamanbn6-MegaManBn6CybeastGregarTrackingView(Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Session;)V
    .locals 8

    .line 46
    const/16 v0, 0xa

    :try_start_0
    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    .line 47
    const-string v0, "com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 48
    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    new-array v2, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Session;->client:Ljava/lang/Object;

    .line 49
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v2, "games/mega_man_battle_network_6_cybeast_gregar/maps/catalog.json"

    invoke-virtual {v0, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 50
    const/16 v3, 0x2000

    :try_start_2
    new-array v3, v3, [B

    :goto_0
    invoke-virtual {v0, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_0

    invoke-virtual {v2, v3, v1, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 51
    :cond_0
    new-instance v3, Lorg/json/JSONObject;

    const-string v4, "UTF-8"

    invoke-virtual {v2, v4}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v4, "maps"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    .line 52
    nop

    :goto_1
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v1, v4, :cond_1

    invoke-virtual {v3, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    iget-object v5, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Session;->maps:Ljava/util/Map;

    const-string v6, "id"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 53
    :cond_1
    :try_start_3
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz v0, :cond_2

    :try_start_4
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 54
    :cond_2
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Session;

    if-eq v0, p1, :cond_3

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Session;->close()V

    return-void

    .line 55
    :cond_3
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Session;)V

    sget-object v7, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x8

    invoke-interface/range {v1 .. v7}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 56
    goto :goto_4

    .line 49
    :catchall_0
    move-exception v1

    :try_start_5
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v2

    :try_start_6
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception v1

    if-eqz v0, :cond_4

    :try_start_7
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v0

    :try_start_8
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_3
    throw v1
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    .line 56
    :catch_0
    move-exception v0

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$$ExternalSyntheticLambda2;-><init>(Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Session;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->post(Ljava/lang/Runnable;)Z

    .line 57
    :goto_4
    return-void
.end method

.method synthetic lambda$poll$3$com-chimeragaming-pixelnavigator-games-megamanbn6-MegaManBn6CybeastGregarTrackingView(Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Session;)V
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Session;

    if-ne v0, p1, :cond_0

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->detected:Z

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;

    const-string p1, "Start Mega Man Battle Network 6: Cybeast Gregar"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->invalidate()V

    :cond_0
    return-void
.end method

.method synthetic lambda$poll$4$com-chimeragaming-pixelnavigator-games-megamanbn6-MegaManBn6CybeastGregarTrackingView(Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Session;)V
    .locals 1

    .line 67
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Session;

    if-ne v0, p1, :cond_2

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->detected:Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;

    if-nez p1, :cond_1

    const-string p1, "Waiting for a walkable area"

    goto :goto_1

    :cond_1
    const-string p1, "Paused"

    :goto_1
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->invalidate()V

    :cond_2
    return-void
.end method

.method synthetic lambda$poll$5$com-chimeragaming-pixelnavigator-games-megamanbn6-MegaManBn6CybeastGregarTrackingView(Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Session;)V
    .locals 1

    .line 69
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Session;

    if-ne v0, p1, :cond_0

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;

    const-string p1, "Map not packaged"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->message:Ljava/lang/String;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->detected:Z

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->invalidate()V

    :cond_0
    return-void
.end method

.method synthetic lambda$poll$6$com-chimeragaming-pixelnavigator-games-megamanbn6-MegaManBn6CybeastGregarTrackingView(Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Session;)V
    .locals 3

    .line 82
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Session;->queued:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Session;

    if-ne v1, p1, :cond_0

    if-eqz v0, :cond_0

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->apply(Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;)V

    :cond_0
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 3

    .line 43
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Session;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Session;-><init>(Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$1;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Session;

    .line 44
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Session;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 58
    return-void
.end method

.method public onCompanionSettingsChanged()V
    .locals 0

    .line 148
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->invalidate()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 144
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Session;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Session;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Session;->close()V

    :cond_0
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 16

    .line 102
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 103
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;

    const/high16 v3, 0x40000000    # 2.0f

    if-nez v2, :cond_1

    iget-boolean v2, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->embedded:Z

    if-nez v2, :cond_0

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->paint:Landroid/graphics/Paint;

    const v4, -0x333334

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v4, 0x41800000    # 16.0f

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->dp(F)F

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->message:Ljava/lang/String;

    const/high16 v4, 0x41a00000    # 20.0f

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->dp(F)F

    move-result v4

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->getHeight()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v3

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v4, v5, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_0
    return-void

    .line 104
    :cond_1
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->scale()F

    move-result v2

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v6, 0xff

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 105
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;->map:Landroid/graphics/Bitmap;

    new-instance v6, Landroid/graphics/RectF;

    iget v7, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->panX:F

    iget v8, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->panY:F

    iget v9, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->panX:F

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;

    iget-object v10, v10, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    int-to-float v10, v10

    mul-float/2addr v10, v2

    add-float/2addr v9, v10

    iget v10, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->panY:F

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;

    iget-object v11, v11, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v11

    int-to-float v11, v11

    mul-float/2addr v11, v2

    add-float/2addr v10, v11

    invoke-direct {v6, v7, v8, v9, v10}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v8, 0x0

    invoke-virtual {v1, v4, v8, v6, v7}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 106
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBnMarkerStyle;->dot(Landroid/content/Context;)Z

    move-result v4

    .line 107
    nop

    .line 108
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;->drawings:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    move v7, v5

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_5

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;

    .line 109
    invoke-direct {v0, v9}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->withinMap(Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;)Z

    move-result v10

    if-nez v10, :cond_2

    goto :goto_0

    .line 110
    :cond_2
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;

    iget-object v10, v10, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;

    iget-object v11, v11, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v11

    int-to-float v11, v11

    div-float/2addr v11, v3

    iget v12, v9, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->y:I

    int-to-float v12, v12

    add-float/2addr v11, v12

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    invoke-static {v10, v11}, Ljava/lang/Math;->min(II)I

    move-result v10

    invoke-static {v5, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    .line 111
    invoke-direct {v0, v1, v5, v10, v2}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->drawForeground(Landroid/graphics/Canvas;IIF)V

    .line 112
    nop

    .line 113
    if-eqz v4, :cond_3

    iget-boolean v5, v9, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->player:Z

    if-eqz v5, :cond_3

    move v5, v10

    goto :goto_0

    .line 114
    :cond_3
    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->panX:F

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;

    iget-object v11, v11, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v11

    int-to-float v11, v11

    div-float/2addr v11, v3

    iget v12, v9, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->x:I

    int-to-float v12, v12

    add-float/2addr v11, v12

    mul-float/2addr v11, v2

    add-float/2addr v5, v11

    .line 115
    iget v11, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->panY:F

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;

    iget-object v12, v12, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v12

    int-to-float v12, v12

    div-float/2addr v12, v3

    iget v13, v9, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->y:I

    int-to-float v13, v13

    add-float/2addr v12, v13

    mul-float/2addr v12, v2

    add-float/2addr v11, v12

    .line 116
    iget-boolean v12, v9, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->item:Z

    if-eqz v12, :cond_4

    iget v7, v9, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->left:I

    int-to-float v7, v7

    iget-object v12, v9, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v12

    int-to-float v12, v12

    div-float/2addr v12, v3

    add-float/2addr v7, v12

    mul-float/2addr v7, v2

    add-float/2addr v7, v5

    iget v12, v9, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->top:I

    int-to-float v12, v12

    iget-object v13, v9, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v13}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v13

    int-to-float v13, v13

    div-float/2addr v13, v3

    add-float/2addr v12, v13

    mul-float/2addr v12, v2

    add-float/2addr v12, v11

    iget-object v13, v9, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v13}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v13

    iget-object v14, v9, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v14}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v14

    invoke-static {v13, v14}, Ljava/lang/Math;->max(II)I

    move-result v13

    int-to-float v13, v13

    mul-float/2addr v13, v2

    div-float/2addr v13, v3

    invoke-direct {v0, v1, v7, v12, v13}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->pulse(Landroid/graphics/Canvas;FFF)V

    const/4 v7, 0x1

    .line 117
    :cond_4
    iget-object v12, v9, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->image:Landroid/graphics/Bitmap;

    new-instance v13, Landroid/graphics/RectF;

    iget v14, v9, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->left:I

    int-to-float v14, v14

    mul-float/2addr v14, v2

    add-float/2addr v14, v5

    iget v15, v9, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->top:I

    int-to-float v15, v15

    mul-float/2addr v15, v2

    add-float/2addr v15, v11

    iget v3, v9, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->left:I

    iget-object v8, v9, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    add-int/2addr v3, v8

    int-to-float v3, v3

    mul-float/2addr v3, v2

    add-float/2addr v5, v3

    iget v3, v9, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->top:I

    iget-object v8, v9, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    add-int/2addr v3, v8

    int-to-float v3, v3

    mul-float/2addr v3, v2

    add-float/2addr v11, v3

    invoke-direct {v13, v14, v15, v5, v11}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v8, 0x0

    invoke-virtual {v1, v12, v8, v13, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 118
    move v5, v10

    const/high16 v3, 0x40000000    # 2.0f

    goto/16 :goto_0

    .line 119
    :cond_5
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    invoke-direct {v0, v1, v5, v3, v2}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->drawForeground(Landroid/graphics/Canvas;IIF)V

    .line 120
    if-eqz v4, :cond_6

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->paint:Landroid/graphics/Paint;

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->panX:F

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;->map:Landroid/graphics/Bitmap;

    .line 121
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    int-to-float v6, v6

    const/high16 v8, 0x40000000    # 2.0f

    div-float/2addr v6, v8

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;

    iget-object v8, v8, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;

    iget v8, v8, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;->x:I

    int-to-float v8, v8

    add-float/2addr v6, v8

    mul-float/2addr v6, v2

    add-float/2addr v5, v6

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->panY:F

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;

    iget-object v8, v8, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;->map:Landroid/graphics/Bitmap;

    .line 122
    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    int-to-float v8, v8

    const/high16 v9, 0x40000000    # 2.0f

    div-float/2addr v8, v9

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;

    iget-object v9, v9, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;

    iget v9, v9, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;->y:I

    int-to-float v9, v9

    add-float/2addr v8, v9

    mul-float/2addr v8, v2

    add-float/2addr v6, v8

    .line 120
    invoke-static {v3, v1, v4, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBnMarkerStyle;->drawDot(Landroid/content/Context;Landroid/graphics/Canvas;Landroid/graphics/Paint;FF)V

    .line 123
    :cond_6
    if-eqz v7, :cond_7

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->postInvalidateOnAnimation()V

    .line 124
    :cond_7
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 100
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->overview:Z

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->fit()V

    goto :goto_0

    :cond_0
    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->following:Z

    if-eqz p1, :cond_1

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->center()V

    :cond_1
    :goto_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 142
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->gestures:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->performClick()Z

    :cond_0
    return v0
.end method

.method public performClick()Z
    .locals 1

    .line 143
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    const/4 v0, 0x1

    return v0
.end method

.method public setHudEmbedded(Z)V
    .locals 0

    .line 147
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn6/MegaManBn6CybeastGregarTrackingView;->embedded:Z

    return-void
.end method
