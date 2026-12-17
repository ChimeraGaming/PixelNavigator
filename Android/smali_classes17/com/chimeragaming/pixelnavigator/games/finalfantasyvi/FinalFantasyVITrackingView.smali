.class public final Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;
.super Landroid/view/View;
.source "FinalFantasyVITrackingView.java"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;,
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$ActorFrame;,
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;,
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Drawing;
    }
.end annotation


# instance fields
.field volatile active:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;

.field current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

.field detected:Z

.field dialog:Landroid/app/AlertDialog;

.field dialogChest:I

.field dialogCollected:Z

.field embedded:Z

.field following:Z

.field final gestures:Landroid/view/GestureDetector;

.field message:Ljava/lang/String;

.field overview:Z

.field final paint:Landroid/graphics/Paint;

.field panX:F

.field panY:F

.field final pinch:Landroid/view/ScaleGestureDetector;

.field readinessMessage:Landroid/widget/TextView;

.field readinessOriginal:Ljava/lang/String;

.field selectedTreasure:Ljava/lang/String;

.field showPickups:Z

.field final waitingArt:Lcom/chimeragaming/pixelnavigator/ui/FinalFantasyWaitingArt;

.field worldBitmap:Landroid/graphics/Bitmap;

.field final worldMatrix:Landroid/graphics/Matrix;

.field final worldPaint:Landroid/graphics/Paint;

.field worldShader:Landroid/graphics/BitmapShader;

.field zoom:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 34
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 18
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->paint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->worldPaint:Landroid/graphics/Paint;

    .line 19
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->worldMatrix:Landroid/graphics/Matrix;

    .line 26
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->following:Z

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->overview:Z

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->showPickups:Z

    .line 27
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->zoom:F

    .line 28
    const-string v0, "Waiting for Final Fantasy VI"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->message:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->selectedTreasure:Ljava/lang/String;

    .line 31
    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->dialogChest:I

    .line 34
    const/4 v0, 0x7

    const/16 v1, 0x11

    const/4 v2, 0x2

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->setBackgroundColor(I)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/FinalFantasyWaitingArt;

    const-string v1, "shared/final_fantasy_vi_advance/waiting.png"

    invoke-direct {v0, p1, v1}, Lcom/chimeragaming/pixelnavigator/ui/FinalFantasyWaitingArt;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->waitingArt:Lcom/chimeragaming/pixelnavigator/ui/FinalFantasyWaitingArt;

    .line 35
    new-instance v0, Landroid/view/ScaleGestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$1;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    .line 43
    new-instance v0, Landroid/view/GestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$2;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$2;-><init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->gestures:Landroid/view/GestureDetector;

    .line 54
    return-void
.end method

.method public static configureReadiness(Landroid/view/View;Landroid/widget/TextView;)V
    .locals 1

    .line 167
    instance-of v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;

    if-nez v0, :cond_0

    return-void

    .line 168
    :cond_0
    check-cast p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;

    .line 169
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->readinessMessage:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->readinessOriginal:Ljava/lang/String;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->waitingArt:Lcom/chimeragaming/pixelnavigator/ui/FinalFantasyWaitingArt;

    invoke-virtual {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/FinalFantasyWaitingArt;->configureReadiness(Landroid/view/View;Landroid/widget/TextView;)V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->refreshReadiness()V

    .line 170
    return-void
.end method


# virtual methods
.method apply(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;)V
    .locals 4

    .line 99
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;->id:I

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;->id:I

    if-eq v0, v3, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v2

    .line 100
    :goto_1
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->detected:Z

    const-string v3, "Live"

    iput-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->refreshReadiness()V

    .line 101
    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->dismiss()V

    const-string v0, ""

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->selectedTreasure:Ljava/lang/String;

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->zoom:F

    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->following:Z

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;->width:I

    const/16 v3, 0x2d0

    if-gt v0, v3, :cond_2

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;->height:I

    const/16 v0, 0x1e0

    if-gt p1, v0, :cond_2

    move v1, v2

    :cond_2
    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->overview:Z

    .line 102
    :cond_3
    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->following:Z

    if-eqz p1, :cond_4

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->center()V

    :cond_4
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->refreshDialog()V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->invalidate()V

    .line 103
    return-void
.end method

.method bitmap(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FF)V
    .locals 6

    .line 115
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->scale()F

    move-result v0

    new-instance v1, Landroid/graphics/RectF;

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->panX:F

    mul-float v3, p3, v0

    add-float/2addr v2, v3

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->panY:F

    mul-float v4, p4, v0

    add-float/2addr v3, v4

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->panX:F

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    add-float/2addr p3, v5

    mul-float/2addr p3, v0

    add-float/2addr v4, p3

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->panY:F

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    add-float/2addr p4, v5

    mul-float/2addr p4, v0

    add-float/2addr p3, p4

    invoke-direct {v1, v2, v3, v4, p3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->paint:Landroid/graphics/Paint;

    const/4 p4, 0x0

    invoke-virtual {p1, p2, p4, v1, p3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void
.end method

.method center()V
    .locals 5

    .line 110
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->scale()F

    move-result v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;

    .line 111
    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->overview:Z

    const/high16 v3, 0x40000000    # 2.0f

    if-eqz v2, :cond_1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;->width:I

    int-to-float v2, v2

    mul-float/2addr v2, v0

    sub-float/2addr v1, v2

    div-float/2addr v1, v3

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->panX:F

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;->height:I

    int-to-float v2, v2

    mul-float/2addr v2, v0

    sub-float/2addr v1, v2

    div-float/2addr v1, v3

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->panY:F

    goto :goto_2

    .line 112
    :cond_1
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;

    iget-boolean v2, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->worldCoordinatesKnown:Z

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->worldX:F

    goto :goto_0

    :cond_2
    if-nez v1, :cond_3

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->cameraX:I

    add-int/lit8 v2, v2, 0x78

    int-to-float v2, v2

    goto :goto_0

    :cond_3
    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;->worldX:F

    :goto_0
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;

    iget-boolean v4, v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->worldCoordinatesKnown:Z

    if-eqz v4, :cond_4

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->worldY:F

    goto :goto_1

    :cond_4
    if-nez v1, :cond_5

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->cameraY:I

    add-int/lit8 v1, v1, 0x50

    int-to-float v1, v1

    goto :goto_1

    :cond_5
    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;->worldY:F

    :goto_1
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->getWidth()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v3

    mul-float/2addr v2, v0

    sub-float/2addr v4, v2

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->panX:F

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v3

    mul-float/2addr v1, v0

    sub-float/2addr v2, v1

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->panY:F

    .line 113
    :goto_2
    return-void
.end method

.method dismiss()V
    .locals 2

    .line 165
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->dialog:Landroid/app/AlertDialog;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->dialog:Landroid/app/AlertDialog;

    const/4 v1, -0x1

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->dialogChest:I

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    :cond_0
    return-void
.end method

.method dp(F)F
    .locals 1

    .line 181
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    return p1
.end method

.method public hasDetectedGame()Z
    .locals 1

    .line 184
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->detected:Z

    return v0
.end method

.method public hudTelemetry()Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;
    .locals 9

    .line 189
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->selectedTreasure:Ljava/lang/String;

    .line 190
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;->chests:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    .line 191
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;->chests:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v1, v2

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Chest;

    iget-boolean v3, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Chest;->collected:Z

    if-nez v3, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 192
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Treasures "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " / "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;->chests:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " remaining"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v6, v0

    goto :goto_1

    .line 194
    :cond_2
    move-object v6, v0

    :goto_1
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->message:Ljava/lang/String;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

    if-nez v1, :cond_3

    const-string v1, "Final Fantasy VI"

    goto :goto_2

    :cond_3
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;->name:Ljava/lang/String;

    :goto_2
    move-object v5, v1

    new-array v7, v2, [Z

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v8

    move-object v3, v0

    invoke-direct/range {v3 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[ZLjava/util/List;)V

    return-object v0
.end method

.method synthetic lambda$onAttachedToWindow$0$com-chimeragaming-pixelnavigator-games-finalfantasyvi-FinalFantasyVITrackingView(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;)V
    .locals 0

    .line 62
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->poll(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;)V

    return-void
.end method

.method synthetic lambda$onAttachedToWindow$1$com-chimeragaming-pixelnavigator-games-finalfantasyvi-FinalFantasyVITrackingView(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;)V
    .locals 1

    .line 63
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;

    if-ne v0, p1, :cond_0

    const-string p1, "Map package unavailable"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->invalidate()V

    :cond_0
    return-void
.end method

.method synthetic lambda$onAttachedToWindow$2$com-chimeragaming-pixelnavigator-games-finalfantasyvi-FinalFantasyVITrackingView(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;)V
    .locals 9

    .line 59
    :try_start_0
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;-><init>(Landroid/content/Context;)V

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;->atlas:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;

    .line 60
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

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;->client:Ljava/lang/Object;

    .line 61
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;->client:Ljava/lang/Object;

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;-><init>(Ljava/lang/Object;)V

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;

    .line 62
    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$$ExternalSyntheticLambda7;

    invoke-direct {v3, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$$ExternalSyntheticLambda7;-><init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;)V

    sget-object v8, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x8

    invoke-interface/range {v2 .. v8}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 63
    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;->close()V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$$ExternalSyntheticLambda8;-><init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->post(Ljava/lang/Runnable;)Z

    .line 64
    :goto_0
    return-void
.end method

.method synthetic lambda$poll$3$com-chimeragaming-pixelnavigator-games-finalfantasyvi-FinalFantasyVITrackingView(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;Ljava/lang/String;)V
    .locals 1

    .line 70
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;

    if-eq v0, p1, :cond_0

    return-void

    :cond_0
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->message:Ljava/lang/String;

    .line 71
    const-string p1, "Connection interrupted"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->detected:Z

    .line 72
    :cond_1
    const-string p1, "Different game"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    const-string p1, "Different ROM version"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    :cond_2
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->dismiss()V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->detected:Z

    const-string p1, ""

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->selectedTreasure:Ljava/lang/String;

    .line 73
    :cond_3
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->refreshReadiness()V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->invalidate()V

    return-void
.end method

.method synthetic lambda$poll$4$com-chimeragaming-pixelnavigator-games-finalfantasyvi-FinalFantasyVITrackingView(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;)V
    .locals 1

    .line 75
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;

    if-eq v0, p1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->dismiss()V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->detected:Z

    const-string p1, ""

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->selectedTreasure:Ljava/lang/String;

    const-string p1, "Different ROM version"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->refreshReadiness()V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->invalidate()V

    .line 76
    return-void
.end method

.method synthetic lambda$poll$5$com-chimeragaming-pixelnavigator-games-finalfantasyvi-FinalFantasyVITrackingView(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;)V
    .locals 1

    .line 78
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;

    if-eq v0, p1, :cond_0

    return-void

    :cond_0
    iget-boolean p1, p2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->transitioning:Z

    if-eqz p1, :cond_1

    const-string p1, "Entering area"

    goto :goto_0

    :cond_1
    iget-object p1, p2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->statusString:Ljava/lang/String;

    :goto_0
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->message:Ljava/lang/String;

    .line 79
    iget-boolean p1, p2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->title:Z

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->dismiss()V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->detected:Z

    const-string p1, ""

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->selectedTreasure:Ljava/lang/String;

    .line 80
    :cond_2
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->refreshReadiness()V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->invalidate()V

    return-void
.end method

.method synthetic lambda$poll$6$com-chimeragaming-pixelnavigator-games-finalfantasyvi-FinalFantasyVITrackingView(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;)V
    .locals 1

    .line 83
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;

    if-ne v0, p1, :cond_0

    const-string p1, "Entering area"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->invalidate()V

    :cond_0
    return-void
.end method

.method synthetic lambda$poll$7$com-chimeragaming-pixelnavigator-games-finalfantasyvi-FinalFantasyVITrackingView(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;)V
    .locals 2

    .line 94
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;->posted:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;

    if-ne v1, p1, :cond_0

    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->apply(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;)V

    .line 95
    :cond_0
    return-void
.end method

.method synthetic lambda$poll$8$com-chimeragaming-pixelnavigator-games-finalfantasyvi-FinalFantasyVITrackingView(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;)V
    .locals 1

    .line 96
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;

    if-ne v0, p1, :cond_0

    const-string p1, "Map package unavailable"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->invalidate()V

    :cond_0
    return-void
.end method

.method synthetic lambda$select$9$com-chimeragaming-pixelnavigator-games-finalfantasyvi-FinalFantasyVITrackingView(Landroid/app/AlertDialog;Landroid/content/DialogInterface;)V
    .locals 0

    .line 154
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->dialog:Landroid/app/AlertDialog;

    if-ne p2, p1, :cond_0

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->dialog:Landroid/app/AlertDialog;

    const/4 p1, -0x1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->dialogChest:I

    :cond_0
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 3

    .line 56
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->refreshSettings()V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;

    .line 57
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 65
    return-void
.end method

.method public onCompanionSettingsChanged()V
    .locals 1

    .line 187
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->refreshSettings()V

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->showPickups:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->dismiss()V

    const-string v0, ""

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->selectedTreasure:Ljava/lang/String;

    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->invalidate()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 196
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->dismiss()V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;->close()V

    :cond_0
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 18

    .line 117
    move-object/from16 v0, p0

    move-object/from16 v7, p1

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->paint:Landroid/graphics/Paint;

    const/16 v8, 0xff

    invoke-virtual {v1, v8}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->paint:Landroid/graphics/Paint;

    const/4 v9, 0x0

    invoke-virtual {v1, v9}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 118
    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->detected:Z

    if-nez v1, :cond_0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->waitingArt:Lcom/chimeragaming/pixelnavigator/ui/FinalFantasyWaitingArt;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/FinalFantasyWaitingArt;->hasArtwork()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->waitingArt:Lcom/chimeragaming/pixelnavigator/ui/FinalFantasyWaitingArt;

    invoke-virtual {v1, v7, v0}, Lcom/chimeragaming/pixelnavigator/ui/FinalFantasyWaitingArt;->draw(Landroid/graphics/Canvas;Landroid/view/View;)V

    return-void

    .line 119
    :cond_0
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

    const/high16 v10, 0x40000000    # 2.0f

    if-nez v1, :cond_2

    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->embedded:Z

    if-nez v1, :cond_1

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->paint:Landroid/graphics/Paint;

    const v2, -0x333334

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x41800000    # 16.0f

    invoke-virtual {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->dp(F)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->message:Ljava/lang/String;

    const/high16 v2, 0x41a00000    # 20.0f

    invoke-virtual {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->dp(F)F

    move-result v2

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v10

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_1
    return-void

    .line 120
    :cond_2
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;

    iget-boolean v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->world:Z

    if-eqz v1, :cond_4

    .line 121
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->worldBitmap:Landroid/graphics/Bitmap;

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;->image:Landroid/graphics/Bitmap;

    if-eq v1, v2, :cond_3

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;->image:Landroid/graphics/Bitmap;

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->worldBitmap:Landroid/graphics/Bitmap;

    new-instance v1, Landroid/graphics/BitmapShader;

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->worldBitmap:Landroid/graphics/Bitmap;

    sget-object v3, Landroid/graphics/Shader$TileMode;->REPEAT:Landroid/graphics/Shader$TileMode;

    sget-object v4, Landroid/graphics/Shader$TileMode;->REPEAT:Landroid/graphics/Shader$TileMode;

    invoke-direct {v1, v2, v3, v4}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->worldShader:Landroid/graphics/BitmapShader;

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->worldPaint:Landroid/graphics/Paint;

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->worldShader:Landroid/graphics/BitmapShader;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->worldPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v9}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 122
    :cond_3
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->worldMatrix:Landroid/graphics/Matrix;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->scale()F

    move-result v2

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->scale()F

    move-result v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Matrix;->setScale(FF)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->worldMatrix:Landroid/graphics/Matrix;

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->panX:F

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->panY:F

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->worldShader:Landroid/graphics/BitmapShader;

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->worldMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v1, v2}, Landroid/graphics/BitmapShader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->getWidth()I

    move-result v1

    int-to-float v4, v1

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->getHeight()I

    move-result v1

    int-to-float v5, v1

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->worldPaint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto :goto_0

    .line 123
    :cond_4
    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->worldBitmap:Landroid/graphics/Bitmap;

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->worldShader:Landroid/graphics/BitmapShader;

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->worldPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;->image:Landroid/graphics/Bitmap;

    const/4 v2, 0x0

    invoke-virtual {v0, v7, v1, v2, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->bitmap(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FF)V

    .line 124
    :goto_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    long-to-double v1, v1

    const-wide v3, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v1, v3

    const-wide v3, 0x407c200000000000L    # 450.0

    div-double/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    const-wide/high16 v3, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v1, v3

    add-double/2addr v1, v3

    double-to-float v1, v1

    .line 125
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v3, 0x3fc00000    # 1.5f

    invoke-virtual {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->dp(F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->paint:Landroid/graphics/Paint;

    const/16 v3, 0xd2

    const/16 v4, 0x46

    invoke-static {v8, v3, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v3, 0x42c80000    # 100.0f

    mul-float/2addr v3, v1

    const/high16 v4, 0x42b40000    # 90.0f

    add-float/2addr v3, v4

    float-to-int v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 126
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;->chests:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/high16 v4, 0x40e00000    # 7.0f

    if-eqz v3, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Chest;

    iget-boolean v5, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->showPickups:Z

    if-eqz v5, :cond_5

    iget-boolean v5, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Chest;->collected:Z

    if-nez v5, :cond_5

    .line 127
    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->panX:F

    iget v6, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Chest;->x:I

    int-to-float v6, v6

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->scale()F

    move-result v9

    mul-float/2addr v6, v9

    add-float/2addr v5, v6

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->panY:F

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Chest;->y:I

    int-to-float v3, v3

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->scale()F

    move-result v9

    mul-float/2addr v3, v9

    add-float/2addr v6, v3

    mul-float v3, v1, v10

    add-float/2addr v3, v4

    invoke-virtual {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->dp(F)F

    move-result v3

    const/high16 v4, 0x41100000    # 9.0f

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->scale()F

    move-result v9

    mul-float/2addr v9, v4

    invoke-static {v3, v9}, Ljava/lang/Math;->max(FF)F

    move-result v3

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v5, v6, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const/4 v3, 0x1

    move v9, v3

    .line 126
    :cond_5
    goto :goto_1

    .line 129
    :cond_6
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v8}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 130
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;->actors:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Drawing;

    .line 131
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;

    iget-boolean v3, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->world:Z

    if-nez v3, :cond_7

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Drawing;->image:Landroid/graphics/Bitmap;

    iget v5, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Drawing;->x:I

    int-to-float v5, v5

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Drawing;->y:I

    int-to-float v2, v2

    invoke-virtual {v0, v7, v3, v5, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->bitmap(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FF)V

    goto :goto_2

    .line 132
    :cond_7
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->scale()F

    move-result v3

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;->width:I

    int-to-float v5, v5

    mul-float/2addr v5, v3

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;

    iget v6, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;->height:I

    int-to-float v6, v6

    mul-float/2addr v6, v3

    .line 133
    iget v8, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->panX:F

    neg-float v8, v8

    iget v10, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Drawing;->x:I

    iget-object v11, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Drawing;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v11

    add-int/2addr v10, v11

    int-to-float v10, v10

    mul-float/2addr v10, v3

    sub-float/2addr v8, v10

    div-float/2addr v8, v5

    float-to-double v10, v8

    invoke-static {v10, v11}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v10

    double-to-int v8, v10

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->getWidth()I

    move-result v10

    int-to-float v10, v10

    iget v11, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->panX:F

    sub-float/2addr v10, v11

    iget v11, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Drawing;->x:I

    int-to-float v11, v11

    mul-float/2addr v11, v3

    sub-float/2addr v10, v11

    div-float/2addr v10, v5

    float-to-double v10, v10

    invoke-static {v10, v11}, Ljava/lang/Math;->floor(D)D

    move-result-wide v10

    double-to-int v5, v10

    .line 134
    iget v10, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->panY:F

    neg-float v10, v10

    iget v11, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Drawing;->y:I

    iget-object v12, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Drawing;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v12

    add-int/2addr v11, v12

    int-to-float v11, v11

    mul-float/2addr v11, v3

    sub-float/2addr v10, v11

    div-float/2addr v10, v6

    float-to-double v10, v10

    invoke-static {v10, v11}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v10

    double-to-int v10, v10

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->getHeight()I

    move-result v11

    int-to-float v11, v11

    iget v12, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->panY:F

    sub-float/2addr v11, v12

    iget v12, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Drawing;->y:I

    int-to-float v12, v12

    mul-float/2addr v12, v3

    sub-float/2addr v11, v12

    div-float/2addr v11, v6

    float-to-double v11, v11

    invoke-static {v11, v12}, Ljava/lang/Math;->floor(D)D

    move-result-wide v11

    double-to-int v3, v11

    .line 135
    nop

    :goto_3
    if-gt v10, v3, :cond_9

    move v6, v8

    :goto_4
    if-gt v6, v5, :cond_8

    iget-object v11, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Drawing;->image:Landroid/graphics/Bitmap;

    iget v12, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Drawing;->x:I

    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

    iget-object v13, v13, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;

    iget v13, v13, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;->width:I

    mul-int/2addr v13, v6

    add-int/2addr v12, v13

    int-to-float v12, v12

    iget v13, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Drawing;->y:I

    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

    iget-object v14, v14, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;

    iget v14, v14, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;->height:I

    mul-int/2addr v14, v10

    add-int/2addr v13, v14

    int-to-float v13, v13

    invoke-virtual {v0, v7, v11, v12, v13}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->bitmap(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FF)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    :cond_8
    add-int/lit8 v10, v10, 0x1

    goto :goto_3

    .line 136
    :cond_9
    goto/16 :goto_2

    .line 137
    :cond_a
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;

    iget-boolean v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->world:Z

    if-eqz v1, :cond_d

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;

    iget-boolean v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->worldCoordinatesKnown:Z

    if-eqz v1, :cond_d

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;->actors:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_d

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->nativeMode:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_b

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;

    iget-boolean v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->partyVisible:Z

    if-eqz v1, :cond_d

    .line 138
    :cond_b
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;->width:I

    int-to-float v1, v1

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->scale()F

    move-result v2

    mul-float/2addr v1, v2

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;->height:I

    int-to-float v2, v2

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->scale()F

    move-result v3

    mul-float/2addr v2, v3

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->panX:F

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->worldX:F

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->scale()F

    move-result v6

    mul-float/2addr v5, v6

    add-float/2addr v3, v5

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->panY:F

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;

    iget v6, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->worldY:F

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->scale()F

    move-result v8

    mul-float/2addr v6, v8

    add-float/2addr v5, v6

    .line 139
    neg-float v6, v3

    div-float/2addr v6, v1

    float-to-double v10, v6

    invoke-static {v10, v11}, Ljava/lang/Math;->floor(D)D

    move-result-wide v10

    double-to-int v6, v10

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->getWidth()I

    move-result v8

    int-to-float v8, v8

    sub-float/2addr v8, v3

    div-float/2addr v8, v1

    float-to-double v10, v8

    invoke-static {v10, v11}, Ljava/lang/Math;->floor(D)D

    move-result-wide v10

    double-to-int v8, v10

    neg-float v10, v5

    div-float/2addr v10, v2

    float-to-double v10, v10

    invoke-static {v10, v11}, Ljava/lang/Math;->floor(D)D

    move-result-wide v10

    double-to-int v10, v10

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->getHeight()I

    move-result v11

    int-to-float v11, v11

    sub-float/2addr v11, v5

    div-float/2addr v11, v2

    float-to-double v11, v11

    invoke-static {v11, v12}, Ljava/lang/Math;->floor(D)D

    move-result-wide v11

    double-to-int v11, v11

    .line 140
    nop

    :goto_5
    if-gt v10, v11, :cond_d

    move v12, v6

    :goto_6
    if-gt v12, v8, :cond_c

    .line 141
    int-to-float v13, v12

    mul-float/2addr v13, v1

    add-float/2addr v13, v3

    int-to-float v14, v10

    mul-float/2addr v14, v2

    add-float/2addr v14, v5

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->paint:Landroid/graphics/Paint;

    move/from16 v16, v1

    const/4 v1, -0x1

    invoke-virtual {v15, v1}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->dp(F)F

    move-result v1

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v13, v14, v1, v15}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->paint:Landroid/graphics/Paint;

    const/16 v15, 0x8e

    const/16 v4, 0xee

    move/from16 v17, v2

    const/16 v2, 0x23

    invoke-static {v2, v15, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v1, 0x40800000    # 4.0f

    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->dp(F)F

    move-result v1

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v13, v14, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 140
    add-int/lit8 v12, v12, 0x1

    move/from16 v1, v16

    move/from16 v2, v17

    const/high16 v4, 0x40e00000    # 7.0f

    goto :goto_6

    :cond_c
    move/from16 v16, v1

    move/from16 v17, v2

    add-int/lit8 v10, v10, 0x1

    const/high16 v4, 0x40e00000    # 7.0f

    goto :goto_5

    .line 144
    :cond_d
    if-eqz v9, :cond_e

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->isShown()Z

    move-result v1

    if-eqz v1, :cond_e

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->postInvalidateOnAnimation()V

    .line 145
    :cond_e
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 114
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->following:Z

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->center()V

    :cond_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 182
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->detected:Z

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->gestures:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-ne p1, v1, :cond_1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->performClick()Z

    :cond_1
    return v1
.end method

.method public performClick()Z
    .locals 1

    .line 183
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    const/4 v0, 0x1

    return v0
.end method

.method poll(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;)V
    .locals 13

    .line 67
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;

    if-ne v0, p1, :cond_a

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->isShown()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 68
    :cond_0
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->readNative()Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;

    move-result-object v0

    .line 69
    if-nez v0, :cond_1

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->status:Ljava/lang/String;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->post(Ljava/lang/Runnable;)Z

    .line 73
    return-void

    .line 74
    :cond_1
    const-string v1, "BZ6P"

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->romCode:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$$ExternalSyntheticLambda2;-><init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->post(Ljava/lang/Runnable;)Z

    .line 76
    return-void

    .line 77
    :cond_2
    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->field:Z

    if-eqz v1, :cond_9

    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->transitioning:Z

    if-eqz v1, :cond_3

    goto/16 :goto_2

    .line 82
    :cond_3
    :try_start_0
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;->atlas:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;

    invoke-virtual {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->map(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;

    move-result-object v1

    .line 83
    if-nez v1, :cond_4

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$$ExternalSyntheticLambda4;-><init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 84
    :cond_4
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 85
    iget-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->world:Z

    const/4 v4, 0x0

    if-eqz v3, :cond_5

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;

    if-eqz v3, :cond_7

    :cond_5
    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;->atlas:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;

    invoke-virtual {v3, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->actors(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;

    .line 86
    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 87
    iget-object v6, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;->atlas:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;

    invoke-virtual {v6, v0, v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;->actor(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;)Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Frame;

    move-result-object v10

    if-nez v10, :cond_6

    goto :goto_0

    .line 88
    :cond_6
    iget v6, v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;->worldX:F

    float-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->floor(D)D

    move-result-wide v6

    double-to-int v6, v6

    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v8, v6, 0x0

    iget v6, v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;->worldY:F

    float-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->floor(D)D

    move-result-wide v6

    double-to-int v6, v6

    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v9, v6, 0x0

    .line 89
    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$ActorFrame;

    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iget v12, v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;->index:I

    const/4 v11, 0x0

    move-object v7, v6

    invoke-direct/range {v7 .. v12}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$ActorFrame;-><init>(IILcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Frame;II)V

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 90
    goto :goto_0

    .line 91
    :cond_7
    invoke-static {v1, v0, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVICompositor;->compose(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    .line 92
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

    invoke-direct {v3, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;-><init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;Ljava/util/List;)V

    iput-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

    .line 93
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;->posted:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v4, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_8

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$$ExternalSyntheticLambda5;-><init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 96
    :cond_8
    goto :goto_1

    :catch_0
    move-exception v0

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$$ExternalSyntheticLambda6;-><init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->post(Ljava/lang/Runnable;)Z

    .line 97
    :goto_1
    return-void

    .line 77
    :cond_9
    :goto_2
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$$ExternalSyntheticLambda3;-><init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;)V

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->post(Ljava/lang/Runnable;)Z

    .line 80
    return-void

    .line 67
    :cond_a
    :goto_3
    return-void
.end method

.method refreshDialog()V
    .locals 4

    .line 159
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->dialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

    if-nez v0, :cond_0

    goto :goto_2

    .line 160
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;->chests:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Chest;

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Chest;->id:I

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->dialogChest:I

    if-ne v2, v3, :cond_1

    .line 161
    iget-boolean v0, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Chest;->collected:Z

    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->dialogCollected:Z

    if-eq v0, v2, :cond_4

    iget-boolean v0, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Chest;->collected:Z

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->dialogCollected:Z

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->dialog:Landroid/app/AlertDialog;

    iget-boolean v2, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Chest;->collected:Z

    if-eqz v2, :cond_2

    const-string v2, "Collected"

    goto :goto_0

    :cond_2
    const-string v2, "Not collected"

    :goto_0
    invoke-virtual {v0, v2}, Landroid/app/AlertDialog;->setMessage(Ljava/lang/CharSequence;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Chest;->label:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Chest;->collected:Z

    if-eqz v1, :cond_3

    const-string v1, " (collected)"

    goto :goto_1

    :cond_3
    const-string v1, ""

    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->selectedTreasure:Ljava/lang/String;

    :cond_4
    return-void

    .line 163
    :cond_5
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->dismiss()V

    .line 164
    return-void

    .line 159
    :cond_6
    :goto_2
    return-void
.end method

.method refreshReadiness()V
    .locals 5

    .line 172
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->readinessMessage:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 173
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->waitingArt:Lcom/chimeragaming/pixelnavigator/ui/FinalFantasyWaitingArt;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/FinalFantasyWaitingArt;->hasArtwork()Z

    move-result v0

    const-string v1, "Select Final Fantasy VI Advance (Europe) for this tracker."

    const-string v2, ""

    const-string v3, "Different ROM version"

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->waitingArt:Lcom/chimeragaming/pixelnavigator/ui/FinalFantasyWaitingArt;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->message:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_0

    :cond_1
    move-object v1, v2

    :goto_0
    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/FinalFantasyWaitingArt;->updateReadiness(Ljava/lang/String;)V

    return-void

    .line 174
    :cond_2
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->readinessOriginal:Ljava/lang/String;

    .line 175
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->message:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 176
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->readinessOriginal:Ljava/lang/String;

    const-string v3, "AYN Dashboard"

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->readinessOriginal:Ljava/lang/String;

    const/4 v3, 0x2

    const-string v4, "\n\n"

    invoke-virtual {v2, v4, v3}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aget-object v2, v2, v3

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 177
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 179
    :cond_4
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->readinessMessage:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->readinessMessage:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 180
    :cond_5
    return-void
.end method

.method refreshSettings()V
    .locals 3

    .line 186
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "pixelnavigator_settings"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "show_pickup_items"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->showPickups:Z

    return-void
.end method

.method scale()F
    .locals 4

    .line 105
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

    if-nez v0, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    return v0

    .line 106
    :cond_0
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->overview:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;->width:I

    int-to-float v0, v0

    goto :goto_0

    :cond_1
    const/high16 v0, 0x44340000    # 720.0f

    :goto_0
    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->overview:Z

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;->height:I

    int-to-float v1, v1

    goto :goto_1

    :cond_2
    const/high16 v1, 0x43f00000    # 480.0f

    .line 107
    :goto_1
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x41800000    # 16.0f

    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    div-float/2addr v2, v0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    invoke-static {v3, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    div-float/2addr v0, v1

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->zoom:F

    mul-float/2addr v0, v1

    return v0
.end method

.method select(FFZ)V
    .locals 9

    .line 147
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->detected:Z

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

    if-eqz v0, :cond_7

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->showPickups:Z

    if-nez v0, :cond_0

    goto/16 :goto_3

    :cond_0
    const/high16 v0, 0x41a00000    # 20.0f

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->dp(F)F

    move-result v0

    const/high16 v1, 0x41200000    # 10.0f

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->scale()F

    move-result v2

    mul-float/2addr v2, v1

    invoke-static {v0, v2}, Ljava/lang/Math;->max(FF)F

    move-result v0

    mul-float/2addr v0, v0

    .line 148
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$MapImage;->chests:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    move-object v3, v2

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Chest;

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->panX:F

    sub-float v5, p1, v5

    iget v6, v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Chest;->x:I

    int-to-float v6, v6

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->scale()F

    move-result v7

    mul-float/2addr v6, v7

    sub-float/2addr v5, v6

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->panY:F

    sub-float v6, p2, v6

    iget v7, v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Chest;->y:I

    int-to-float v7, v7

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->scale()F

    move-result v8

    mul-float/2addr v7, v8

    sub-float/2addr v6, v7

    mul-float/2addr v5, v5

    mul-float/2addr v6, v6

    add-float/2addr v5, v6

    .line 149
    cmpg-float v6, v5, v0

    if-gtz v6, :cond_1

    move-object v3, v4

    move v0, v5

    goto :goto_0

    .line 150
    :cond_2
    const-string p1, ""

    if-nez v3, :cond_3

    goto :goto_1

    :cond_3
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Chest;->label:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-boolean v0, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Chest;->collected:Z

    if-eqz v0, :cond_4

    const-string p1, " (collected)"

    :cond_4
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_1
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->selectedTreasure:Ljava/lang/String;

    .line 151
    if-eqz p3, :cond_6

    if-eqz v3, :cond_6

    .line 152
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->dismiss()V

    iget p1, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Chest;->id:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->dialogChest:I

    iget-boolean p1, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Chest;->collected:Z

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->dialogCollected:Z

    .line 153
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object p2, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Chest;->label:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    iget-boolean p2, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Chest;->collected:Z

    if-eqz p2, :cond_5

    const-string p2, "Collected"

    goto :goto_2

    :cond_5
    const-string p2, "Not collected"

    :goto_2
    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string p2, "Close"

    invoke-virtual {p1, p2, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->dialog:Landroid/app/AlertDialog;

    .line 154
    new-instance p2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$$ExternalSyntheticLambda9;

    invoke-direct {p2, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$$ExternalSyntheticLambda9;-><init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;Landroid/app/AlertDialog;)V

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/PopupTheme;->show(Landroid/app/Dialog;)V

    .line 156
    :cond_6
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->invalidate()V

    .line 157
    return-void

    .line 147
    :cond_7
    :goto_3
    return-void
.end method

.method public setHudEmbedded(Z)V
    .locals 0

    .line 185
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->embedded:Z

    return-void
.end method
