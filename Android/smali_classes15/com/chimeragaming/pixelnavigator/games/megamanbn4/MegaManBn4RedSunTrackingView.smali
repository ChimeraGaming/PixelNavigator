.class public final Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;
.super Landroid/view/View;
.source "MegaManBn4RedSunTrackingView.java"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Session;,
        Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;
    }
.end annotation


# instance fields
.field private volatile active:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Session;

.field private current:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;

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

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->paint:Landroid/graphics/Paint;

    .line 26
    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->overview:Z

    .line 27
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->zoom:F

    .line 28
    const-string v0, "Waiting for gameplay"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->message:Ljava/lang/String;

    .line 30
    const/4 v0, 0x7

    const/16 v1, 0x11

    const/4 v2, 0x2

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->setBackgroundColor(I)V

    .line 31
    new-instance v0, Landroid/view/ScaleGestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$1;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    .line 36
    new-instance v0, Landroid/view/GestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$2;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$2;-><init>(Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->gestures:Landroid/view/GestureDetector;

    .line 41
    return-void
.end method

.method static synthetic access$000(Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;)F
    .locals 0

    .line 20
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->zoom:F

    return p0
.end method

.method static synthetic access$002(Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;F)F
    .locals 0

    .line 20
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->zoom:F

    return p1
.end method

.method static synthetic access$102(Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;Z)Z
    .locals 0

    .line 20
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->overview:Z

    return p1
.end method

.method static synthetic access$202(Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;Z)Z
    .locals 0

    .line 20
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->following:Z

    return p1
.end method

.method static synthetic access$300(Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;)V
    .locals 0

    .line 20
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->center()V

    return-void
.end method

.method static synthetic access$400(Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;)Landroid/view/ScaleGestureDetector;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    return-object p0
.end method

.method static synthetic access$524(Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;F)F
    .locals 1

    .line 20
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->panX:F

    sub-float/2addr v0, p1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->panX:F

    return v0
.end method

.method static synthetic access$624(Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;F)F
    .locals 1

    .line 20
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->panY:F

    sub-float/2addr v0, p1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->panY:F

    return v0
.end method

.method static synthetic access$700(Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;)V
    .locals 0

    .line 20
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->fit()V

    return-void
.end method

.method private apply(Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;)V
    .locals 5

    .line 81
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;->mapId:I

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;->mapId:I

    if-eq v0, v3, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v2

    .line 82
    :goto_1
    if-nez v0, :cond_2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;->x:I

    iget-object v4, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;->x:I

    if-ne v3, v4, :cond_2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;->y:I

    iget-object v4, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;->y:I

    if-eq v3, v4, :cond_3

    :cond_2
    move v1, v2

    .line 83
    :cond_3
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;

    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->detected:Z

    const-string v3, "Live"

    iput-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->message:Ljava/lang/String;

    .line 84
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->referenceWidth:F

    const/4 v4, 0x0

    cmpl-float v3, v3, v4

    if-eqz v3, :cond_4

    if-eqz v0, :cond_5

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->overview:Z

    if-eqz v0, :cond_5

    :cond_4
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->referenceWidth:F

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->referenceHeight:F

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->zoom:F

    .line 85
    :cond_5
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->overview:Z

    if-eqz v0, :cond_6

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->scale()F

    move-result v2

    mul-float/2addr v1, v2

    sub-float/2addr v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->panX:F

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    int-to-float p1, p1

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->scale()F

    move-result v2

    mul-float/2addr p1, v2

    sub-float/2addr v0, p1

    div-float/2addr v0, v1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->panY:F

    goto :goto_2

    .line 86
    :cond_6
    if-eqz v1, :cond_7

    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->following:Z

    :cond_7
    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->following:Z

    if-eqz p1, :cond_8

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->center()V

    .line 87
    :cond_8
    :goto_2
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->invalidate()V

    .line 88
    return-void
.end method

.method private center()V
    .locals 5

    .line 93
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->scale()F

    move-result v0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;->x:I

    int-to-float v4, v4

    add-float/2addr v3, v4

    mul-float/2addr v3, v0

    sub-float/2addr v1, v3

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->panX:F

    .line 94
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;->y:I

    int-to-float v2, v2

    add-float/2addr v3, v2

    mul-float/2addr v3, v0

    sub-float/2addr v1, v3

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->panY:F

    return-void
.end method

.method private dp(F)F
    .locals 1

    .line 89
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    return p1
.end method

.method private fit()V
    .locals 4

    .line 91
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->referenceWidth:F

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->referenceHeight:F

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->zoom:F

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->overview:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->following:Z

    .line 92
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->scale()F

    move-result v2

    mul-float/2addr v1, v2

    sub-float/2addr v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->panX:F

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->scale()F

    move-result v3

    mul-float/2addr v2, v3

    sub-float/2addr v0, v2

    div-float/2addr v0, v1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->panY:F

    return-void
.end method

.method private poll(Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Session;)V
    .locals 7

    .line 60
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Session;

    if-ne v0, p1, :cond_c

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->isShown()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 62
    :cond_0
    :try_start_0
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Session;->client:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "read"

    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v2, v3}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Session;->client:Ljava/lang/Object;

    const-wide/32 v2, 0x80000a0

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const/16 v3, 0x1e

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v2, v4}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 63
    if-eqz v0, :cond_a

    array-length v1, v0

    if-eq v1, v3, :cond_1

    goto/16 :goto_2

    .line 64
    :cond_1
    const/16 v1, 0xc

    aget-byte v1, v0, v1

    const/16 v2, 0x42

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-ne v1, v2, :cond_2

    const/16 v1, 0xd

    aget-byte v1, v0, v1

    const/16 v2, 0x34

    if-ne v1, v2, :cond_2

    const/16 v1, 0xe

    aget-byte v1, v0, v1

    const/16 v2, 0x57

    if-ne v1, v2, :cond_2

    const/16 v1, 0xf

    aget-byte v1, v0, v1

    const/16 v2, 0x45

    if-ne v1, v2, :cond_2

    const/16 v1, 0x1c

    aget-byte v0, v0, v1

    if-nez v0, :cond_2

    move v0, v3

    goto :goto_0

    :cond_2
    move v0, v4

    .line 65
    :goto_0
    if-nez v0, :cond_3

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Session;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 66
    :cond_3
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Session;->client:Ljava/lang/Object;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->readSceneBn4RedSun(Ljava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;

    move-result-object v0

    .line 67
    if-nez v0, :cond_4

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Session;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 68
    :cond_4
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Session;->maps:Ljava/util/Map;

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;->mapId:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/json/JSONObject;

    .line 69
    if-nez v1, :cond_5

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$$ExternalSyntheticLambda2;-><init>(Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Session;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 70
    :cond_5
    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Session;->map:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_6

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Session;->mapId:I

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;->mapId:I

    if-eq v2, v5, :cond_7

    .line 71
    :cond_6
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "games/mega_man_battle_network_4_red_sun/maps/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "file"

    invoke-virtual {v1, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 72
    :try_start_1
    invoke-static {v2}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v5

    iput-object v5, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Session;->map:Landroid/graphics/Bitmap;

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;->mapId:I

    iput v5, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Session;->mapId:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 73
    if-eqz v2, :cond_7

    :try_start_2
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 75
    :cond_7
    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Session;->map:Landroid/graphics/Bitmap;

    if-nez v2, :cond_8

    return-void

    .line 76
    :cond_8
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;

    iget-object v5, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Session;->map:Landroid/graphics/Bitmap;

    const-string v6, "name"

    invoke-virtual {v1, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v0, v5, v1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;-><init>(Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;Landroid/graphics/Bitmap;Ljava/lang/String;)V

    iput-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;

    .line 77
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Session;->queued:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v4, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_b

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$$ExternalSyntheticLambda3;-><init>(Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Session;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->postOnAnimation(Ljava/lang/Runnable;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_3

    .line 71
    :catchall_0
    move-exception p1

    if-eqz v2, :cond_9

    :try_start_3
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_9
    :goto_1
    throw p1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 63
    :cond_a
    :goto_2
    return-void

    .line 78
    :catch_0
    move-exception p1

    :cond_b
    :goto_3
    nop

    .line 79
    return-void

    .line 60
    :cond_c
    :goto_4
    return-void
.end method

.method private pulse(Landroid/graphics/Canvas;FFF)V
    .locals 5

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
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v2, 0xd2

    const/16 v3, 0x46

    const/16 v4, 0xff

    invoke-static {v4, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x3fc00000    # 1.5f

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->dp(F)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float/2addr v2, v0

    const/high16 v3, 0x42b40000    # 90.0f

    add-float/2addr v2, v3

    float-to-int v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 122
    const/high16 v1, 0x41000000    # 8.0f

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->dp(F)F

    move-result v1

    invoke-static {v1, p4}, Ljava/lang/Math;->max(FF)F

    move-result p4

    const/high16 v1, 0x40400000    # 3.0f

    mul-float/2addr v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    add-float/2addr v0, v1

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->dp(F)F

    move-result v0

    add-float/2addr p4, v0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->paint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 123
    return-void
.end method

.method private scale()F
    .locals 3

    .line 90
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->referenceWidth:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->referenceWidth:F

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->referenceHeight:F

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->zoom:F

    mul-float/2addr v0, v1

    :goto_0
    return v0
.end method

.method private withinMap(Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;)Z
    .locals 4

    .line 115
    iget-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->player:Z

    const/4 v1, 0x1

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;

    if-nez v0, :cond_0

    goto :goto_1

    .line 116
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v0, v2

    iget v3, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->x:I

    int-to-float v3, v3

    add-float/2addr v0, v3

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->y:I

    int-to-float p1, p1

    add-float/2addr v3, p1

    .line 117
    const/4 p1, 0x0

    cmpl-float v2, v0, p1

    if-ltz v2, :cond_1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    cmpg-float v0, v0, v2

    if-gez v0, :cond_1

    cmpl-float p1, v3, p1

    if-ltz p1, :cond_1

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;->map:Landroid/graphics/Bitmap;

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

    .line 115
    :cond_2
    :goto_1
    return v1
.end method


# virtual methods
.method public getDetected()Z
    .locals 1

    .line 128
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->detected:Z

    return v0
.end method

.method public hasDetectedGame()Z
    .locals 1

    .line 127
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->detected:Z

    return v0
.end method

.method public hudTelemetry()Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;
    .locals 10

    .line 132
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->message:Ljava/lang/String;

    new-array v6, v1, [Z

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v7

    const-string v4, ""

    const-string v5, ""

    move-object v2, v0

    invoke-direct/range {v2 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[ZLjava/util/List;)V

    return-object v0

    .line 133
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;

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

    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->withinMap(Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;)Z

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

    .line 134
    :cond_3
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->message:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;->name:Ljava/lang/String;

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

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;->x:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "  Y "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;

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

.method synthetic lambda$onAttachedToWindow$0$com-chimeragaming-pixelnavigator-games-megamanbn4-MegaManBn4RedSunTrackingView(Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Session;)V
    .locals 0

    .line 55
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->poll(Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Session;)V

    return-void
.end method

.method synthetic lambda$onAttachedToWindow$1$com-chimeragaming-pixelnavigator-games-megamanbn4-MegaManBn4RedSunTrackingView(Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Session;)V
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Session;

    if-ne v0, p1, :cond_0

    const-string p1, "Map package unavailable"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->invalidate()V

    :cond_0
    return-void
.end method

.method synthetic lambda$onAttachedToWindow$2$com-chimeragaming-pixelnavigator-games-megamanbn4-MegaManBn4RedSunTrackingView(Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Session;)V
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

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Session;->client:Ljava/lang/Object;

    .line 49
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v2, "games/mega_man_battle_network_4_red_sun/maps/catalog.json"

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

    iget-object v5, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Session;->maps:Ljava/util/Map;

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
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Session;

    if-eq v0, p1, :cond_3

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Session;->close()V

    return-void

    .line 55
    :cond_3
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$$ExternalSyntheticLambda4;-><init>(Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Session;)V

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

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$$ExternalSyntheticLambda5;-><init>(Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Session;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->post(Ljava/lang/Runnable;)Z

    .line 57
    :goto_4
    return-void
.end method

.method synthetic lambda$poll$3$com-chimeragaming-pixelnavigator-games-megamanbn4-MegaManBn4RedSunTrackingView(Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Session;)V
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Session;

    if-ne v0, p1, :cond_0

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->detected:Z

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;

    const-string p1, "Start Mega Man Battle Network 4: Red Sun"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->invalidate()V

    :cond_0
    return-void
.end method

.method synthetic lambda$poll$4$com-chimeragaming-pixelnavigator-games-megamanbn4-MegaManBn4RedSunTrackingView(Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Session;)V
    .locals 1

    .line 67
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Session;

    if-ne v0, p1, :cond_2

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->detected:Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;

    if-nez p1, :cond_1

    const-string p1, "Waiting for a walkable area"

    goto :goto_1

    :cond_1
    const-string p1, "Paused"

    :goto_1
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->invalidate()V

    :cond_2
    return-void
.end method

.method synthetic lambda$poll$5$com-chimeragaming-pixelnavigator-games-megamanbn4-MegaManBn4RedSunTrackingView(Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Session;)V
    .locals 1

    .line 69
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Session;

    if-ne v0, p1, :cond_0

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;

    const-string p1, "Map not packaged"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->message:Ljava/lang/String;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->detected:Z

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->invalidate()V

    :cond_0
    return-void
.end method

.method synthetic lambda$poll$6$com-chimeragaming-pixelnavigator-games-megamanbn4-MegaManBn4RedSunTrackingView(Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Session;)V
    .locals 3

    .line 77
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Session;->queued:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Session;

    if-ne v1, p1, :cond_0

    if-eqz v0, :cond_0

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->apply(Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;)V

    :cond_0
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 3

    .line 43
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Session;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Session;-><init>(Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$1;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Session;

    .line 44
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0, v0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$$ExternalSyntheticLambda6;-><init>(Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Session;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 58
    return-void
.end method

.method public onCompanionSettingsChanged()V
    .locals 0

    .line 130
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->invalidate()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 126
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Session;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Session;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Session;->close()V

    :cond_0
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 16

    .line 97
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 98
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;

    const/high16 v3, 0x40000000    # 2.0f

    if-nez v2, :cond_1

    iget-boolean v2, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->embedded:Z

    if-nez v2, :cond_0

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->paint:Landroid/graphics/Paint;

    const v4, -0x333334

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v4, 0x41800000    # 16.0f

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->dp(F)F

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->message:Ljava/lang/String;

    const/high16 v4, 0x41a00000    # 20.0f

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->dp(F)F

    move-result v4

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->getHeight()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v3

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v4, v5, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_0
    return-void

    .line 99
    :cond_1
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->scale()F

    move-result v2

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v6, 0xff

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 100
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;->map:Landroid/graphics/Bitmap;

    new-instance v6, Landroid/graphics/RectF;

    iget v7, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->panX:F

    iget v8, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->panY:F

    iget v9, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->panX:F

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;

    iget-object v10, v10, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    int-to-float v10, v10

    mul-float/2addr v10, v2

    add-float/2addr v9, v10

    iget v10, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->panY:F

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;

    iget-object v11, v11, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v11

    int-to-float v11, v11

    mul-float/2addr v11, v2

    add-float/2addr v10, v11

    invoke-direct {v6, v7, v8, v9, v10}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v8, 0x0

    invoke-virtual {v1, v4, v8, v6, v7}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 101
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBnMarkerStyle;->dot(Landroid/content/Context;)Z

    move-result v4

    .line 102
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;->drawings:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_5

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;

    .line 103
    invoke-direct {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->withinMap(Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;)Z

    move-result v9

    if-nez v9, :cond_2

    goto :goto_0

    .line 104
    :cond_2
    if-eqz v4, :cond_3

    iget-boolean v9, v7, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->player:Z

    if-eqz v9, :cond_3

    goto :goto_0

    .line 105
    :cond_3
    iget v9, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->panX:F

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;

    iget-object v10, v10, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    int-to-float v10, v10

    div-float/2addr v10, v3

    iget v11, v7, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->x:I

    int-to-float v11, v11

    add-float/2addr v10, v11

    mul-float/2addr v10, v2

    add-float/2addr v9, v10

    iget v10, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->panY:F

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;

    iget-object v11, v11, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v11

    int-to-float v11, v11

    div-float/2addr v11, v3

    iget v12, v7, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->y:I

    int-to-float v12, v12

    add-float/2addr v11, v12

    mul-float/2addr v11, v2

    add-float/2addr v10, v11

    .line 106
    iget-boolean v11, v7, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->item:Z

    if-eqz v11, :cond_4

    iget v5, v7, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->left:I

    int-to-float v5, v5

    iget-object v11, v7, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v11

    int-to-float v11, v11

    div-float/2addr v11, v3

    add-float/2addr v5, v11

    mul-float/2addr v5, v2

    add-float/2addr v5, v9

    iget v11, v7, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->top:I

    int-to-float v11, v11

    iget-object v12, v7, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v12

    int-to-float v12, v12

    div-float/2addr v12, v3

    add-float/2addr v11, v12

    mul-float/2addr v11, v2

    add-float/2addr v11, v10

    iget-object v12, v7, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v12

    iget-object v13, v7, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v13}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v13

    invoke-static {v12, v13}, Ljava/lang/Math;->max(II)I

    move-result v12

    int-to-float v12, v12

    mul-float/2addr v12, v2

    div-float/2addr v12, v3

    invoke-direct {v0, v1, v5, v11, v12}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->pulse(Landroid/graphics/Canvas;FFF)V

    const/4 v5, 0x1

    .line 107
    :cond_4
    iget-object v11, v7, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->image:Landroid/graphics/Bitmap;

    new-instance v12, Landroid/graphics/RectF;

    iget v13, v7, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->left:I

    int-to-float v13, v13

    mul-float/2addr v13, v2

    add-float/2addr v13, v9

    iget v14, v7, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->top:I

    int-to-float v14, v14

    mul-float/2addr v14, v2

    add-float/2addr v14, v10

    iget v15, v7, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->left:I

    iget-object v3, v7, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    add-int/2addr v15, v3

    int-to-float v3, v15

    mul-float/2addr v3, v2

    add-float/2addr v9, v3

    iget v3, v7, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->top:I

    iget-object v7, v7, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    add-int/2addr v3, v7

    int-to-float v3, v3

    mul-float/2addr v3, v2

    add-float/2addr v10, v3

    invoke-direct {v12, v13, v14, v9, v10}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v11, v8, v12, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 108
    const/high16 v3, 0x40000000    # 2.0f

    goto/16 :goto_0

    .line 109
    :cond_5
    if-eqz v4, :cond_6

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->paint:Landroid/graphics/Paint;

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->panX:F

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;

    iget-object v7, v7, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;->map:Landroid/graphics/Bitmap;

    .line 110
    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    int-to-float v7, v7

    const/high16 v8, 0x40000000    # 2.0f

    div-float/2addr v7, v8

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;

    iget-object v8, v8, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;

    iget v8, v8, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;->x:I

    int-to-float v8, v8

    add-float/2addr v7, v8

    mul-float/2addr v7, v2

    add-float/2addr v6, v7

    iget v7, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->panY:F

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;

    iget-object v8, v8, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;->map:Landroid/graphics/Bitmap;

    .line 111
    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    int-to-float v8, v8

    const/high16 v9, 0x40000000    # 2.0f

    div-float/2addr v8, v9

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;

    iget-object v9, v9, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;

    iget v9, v9, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;->y:I

    int-to-float v9, v9

    add-float/2addr v8, v9

    mul-float/2addr v8, v2

    add-float/2addr v7, v8

    .line 109
    invoke-static {v3, v1, v4, v6, v7}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBnMarkerStyle;->drawDot(Landroid/content/Context;Landroid/graphics/Canvas;Landroid/graphics/Paint;FF)V

    .line 112
    :cond_6
    if-eqz v5, :cond_7

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->postInvalidateOnAnimation()V

    .line 113
    :cond_7
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 95
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->overview:Z

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->fit()V

    goto :goto_0

    :cond_0
    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->following:Z

    if-eqz p1, :cond_1

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->center()V

    :cond_1
    :goto_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 124
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->gestures:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->performClick()Z

    :cond_0
    return v0
.end method

.method public performClick()Z
    .locals 1

    .line 125
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    const/4 v0, 0x1

    return v0
.end method

.method public setHudEmbedded(Z)V
    .locals 0

    .line 129
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;->embedded:Z

    return-void
.end method
