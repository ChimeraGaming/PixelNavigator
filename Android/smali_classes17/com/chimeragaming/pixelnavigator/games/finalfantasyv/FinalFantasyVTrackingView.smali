.class public final Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;
.super Landroid/view/View;
.source "FinalFantasyVTrackingView.java"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;,
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$ActorFrame;,
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;,
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Drawing;
    }
.end annotation


# instance fields
.field volatile active:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;

.field current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;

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

.field zoom:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 32
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 18
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->paint:Landroid/graphics/Paint;

    .line 24
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->following:Z

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->overview:Z

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->showPickups:Z

    .line 25
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->zoom:F

    .line 26
    const-string v0, "Waiting for Final Fantasy V"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->message:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->selectedTreasure:Ljava/lang/String;

    .line 29
    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->dialogChest:I

    .line 32
    const/4 v0, 0x7

    const/16 v1, 0x11

    const/4 v2, 0x2

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->setBackgroundColor(I)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/FinalFantasyWaitingArt;

    const-string v1, "shared/final_fantasy_v_advance/waiting.png"

    invoke-direct {v0, p1, v1}, Lcom/chimeragaming/pixelnavigator/ui/FinalFantasyWaitingArt;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->waitingArt:Lcom/chimeragaming/pixelnavigator/ui/FinalFantasyWaitingArt;

    .line 33
    new-instance v0, Landroid/view/ScaleGestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$1;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    .line 41
    new-instance v0, Landroid/view/GestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$2;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$2;-><init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->gestures:Landroid/view/GestureDetector;

    .line 52
    return-void
.end method

.method public static configureReadiness(Landroid/view/View;Landroid/widget/TextView;)V
    .locals 1

    .line 146
    instance-of v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;

    if-nez v0, :cond_0

    return-void

    .line 147
    :cond_0
    check-cast p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;

    .line 148
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->readinessMessage:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->readinessOriginal:Ljava/lang/String;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->waitingArt:Lcom/chimeragaming/pixelnavigator/ui/FinalFantasyWaitingArt;

    invoke-virtual {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/FinalFantasyWaitingArt;->configureReadiness(Landroid/view/View;Landroid/widget/TextView;)V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->refreshReadiness()V

    .line 149
    return-void
.end method


# virtual methods
.method apply(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;)V
    .locals 4

    .line 94
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;->id:I

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;->id:I

    if-eq v0, v3, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v2

    .line 95
    :goto_1
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;

    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->detected:Z

    const-string p1, "Live"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->refreshReadiness()V

    .line 96
    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->dismiss()V

    const-string p1, ""

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->selectedTreasure:Ljava/lang/String;

    const/high16 p1, 0x3f800000    # 1.0f

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->zoom:F

    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->following:Z

    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->overview:Z

    .line 97
    :cond_2
    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->following:Z

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->center()V

    :cond_3
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->refreshDialog()V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->invalidate()V

    .line 98
    return-void
.end method

.method bitmap(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FF)V
    .locals 6

    .line 110
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->scale()F

    move-result v0

    new-instance v1, Landroid/graphics/RectF;

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->panX:F

    mul-float v3, p3, v0

    add-float/2addr v2, v3

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->panY:F

    mul-float v4, p4, v0

    add-float/2addr v3, v4

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->panX:F

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    add-float/2addr p3, v5

    mul-float/2addr p3, v0

    add-float/2addr v4, p3

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->panY:F

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    add-float/2addr p4, v5

    mul-float/2addr p4, v0

    add-float/2addr p3, p4

    invoke-direct {v1, v2, v3, v4, p3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->paint:Landroid/graphics/Paint;

    const/4 p4, 0x0

    invoke-virtual {p1, p2, p4, v1, p3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void
.end method

.method center()V
    .locals 5

    .line 105
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->scale()F

    move-result v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;

    .line 106
    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->overview:Z

    const/high16 v3, 0x40000000    # 2.0f

    if-eqz v2, :cond_1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;->width:I

    int-to-float v2, v2

    mul-float/2addr v2, v0

    sub-float/2addr v1, v2

    div-float/2addr v1, v3

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->panX:F

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;->height:I

    int-to-float v2, v2

    mul-float/2addr v2, v0

    sub-float/2addr v1, v2

    div-float/2addr v1, v3

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->panY:F

    goto :goto_2

    .line 107
    :cond_1
    if-nez v1, :cond_2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->cameraX:I

    add-int/lit8 v2, v2, 0x78

    int-to-float v2, v2

    goto :goto_0

    :cond_2
    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->worldX:F

    :goto_0
    if-nez v1, :cond_3

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->cameraY:I

    add-int/lit8 v1, v1, 0x50

    int-to-float v1, v1

    goto :goto_1

    :cond_3
    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->worldY:F

    :goto_1
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->getWidth()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v3

    mul-float/2addr v2, v0

    sub-float/2addr v4, v2

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->panX:F

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v3

    mul-float/2addr v1, v0

    sub-float/2addr v2, v1

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->panY:F

    .line 108
    :goto_2
    return-void
.end method

.method dismiss()V
    .locals 2

    .line 144
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->dialog:Landroid/app/AlertDialog;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->dialog:Landroid/app/AlertDialog;

    const/4 v1, -0x1

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->dialogChest:I

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    :cond_0
    return-void
.end method

.method dp(F)F
    .locals 1

    .line 160
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    return p1
.end method

.method public hasDetectedGame()Z
    .locals 1

    .line 163
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->detected:Z

    return v0
.end method

.method public hudTelemetry()Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;
    .locals 9

    .line 168
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->selectedTreasure:Ljava/lang/String;

    .line 169
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;->chests:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    .line 170
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;->chests:Ljava/util/List;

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

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Chest;

    iget-boolean v3, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Chest;->collected:Z

    if-nez v3, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 171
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

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;->chests:Ljava/util/List;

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

    .line 173
    :cond_2
    move-object v6, v0

    :goto_1
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->message:Ljava/lang/String;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;

    if-nez v1, :cond_3

    const-string v1, "Final Fantasy V"

    goto :goto_2

    :cond_3
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;->name:Ljava/lang/String;

    :goto_2
    move-object v5, v1

    new-array v7, v2, [Z

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v8

    move-object v3, v0

    invoke-direct/range {v3 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[ZLjava/util/List;)V

    return-object v0
.end method

.method synthetic lambda$onAttachedToWindow$0$com-chimeragaming-pixelnavigator-games-finalfantasyv-FinalFantasyVTrackingView(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;)V
    .locals 0

    .line 60
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->poll(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;)V

    return-void
.end method

.method synthetic lambda$onAttachedToWindow$1$com-chimeragaming-pixelnavigator-games-finalfantasyv-FinalFantasyVTrackingView(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;)V
    .locals 1

    .line 61
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;

    if-ne v0, p1, :cond_0

    const-string p1, "Map package unavailable"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->invalidate()V

    :cond_0
    return-void
.end method

.method synthetic lambda$onAttachedToWindow$2$com-chimeragaming-pixelnavigator-games-finalfantasyv-FinalFantasyVTrackingView(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;)V
    .locals 9

    .line 57
    :try_start_0
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;-><init>(Landroid/content/Context;)V

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;->atlas:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;

    .line 58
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

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;->client:Ljava/lang/Object;

    .line 59
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;->client:Ljava/lang/Object;

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;-><init>(Ljava/lang/Object;)V

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;

    .line 60
    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;)V

    sget-object v8, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x8

    invoke-interface/range {v2 .. v8}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 61
    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;->close()V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->post(Ljava/lang/Runnable;)Z

    .line 62
    :goto_0
    return-void
.end method

.method synthetic lambda$poll$3$com-chimeragaming-pixelnavigator-games-finalfantasyv-FinalFantasyVTrackingView(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;Ljava/lang/String;)V
    .locals 1

    .line 68
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;

    if-eq v0, p1, :cond_0

    return-void

    :cond_0
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->message:Ljava/lang/String;

    .line 69
    const-string p1, "Connection interrupted"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->detected:Z

    .line 70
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
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->dismiss()V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->detected:Z

    const-string p1, ""

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->selectedTreasure:Ljava/lang/String;

    .line 71
    :cond_3
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->refreshReadiness()V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->invalidate()V

    return-void
.end method

.method synthetic lambda$poll$4$com-chimeragaming-pixelnavigator-games-finalfantasyv-FinalFantasyVTrackingView(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;)V
    .locals 1

    .line 73
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;

    if-eq v0, p1, :cond_0

    return-void

    :cond_0
    iget-boolean p1, p2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->transitioning:Z

    if-eqz p1, :cond_1

    const-string p1, "Entering area"

    goto :goto_0

    :cond_1
    iget-object p1, p2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->statusString:Ljava/lang/String;

    :goto_0
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->message:Ljava/lang/String;

    .line 74
    iget-boolean p1, p2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->title:Z

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->dismiss()V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->detected:Z

    const-string p1, ""

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->selectedTreasure:Ljava/lang/String;

    .line 75
    :cond_2
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->invalidate()V

    return-void
.end method

.method synthetic lambda$poll$5$com-chimeragaming-pixelnavigator-games-finalfantasyv-FinalFantasyVTrackingView(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;)V
    .locals 1

    .line 78
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;

    if-ne v0, p1, :cond_0

    const-string p1, "Entering area"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->invalidate()V

    :cond_0
    return-void
.end method

.method synthetic lambda$poll$6$com-chimeragaming-pixelnavigator-games-finalfantasyv-FinalFantasyVTrackingView(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;)V
    .locals 2

    .line 89
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;->posted:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;

    if-ne v1, p1, :cond_0

    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->apply(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;)V

    .line 90
    :cond_0
    return-void
.end method

.method synthetic lambda$poll$7$com-chimeragaming-pixelnavigator-games-finalfantasyv-FinalFantasyVTrackingView(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;)V
    .locals 1

    .line 91
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;

    if-ne v0, p1, :cond_0

    const-string p1, "Map package unavailable"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->invalidate()V

    :cond_0
    return-void
.end method

.method synthetic lambda$select$8$com-chimeragaming-pixelnavigator-games-finalfantasyv-FinalFantasyVTrackingView(Landroid/app/AlertDialog;Landroid/content/DialogInterface;)V
    .locals 0

    .line 133
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->dialog:Landroid/app/AlertDialog;

    if-ne p2, p1, :cond_0

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->dialog:Landroid/app/AlertDialog;

    const/4 p1, -0x1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->dialogChest:I

    :cond_0
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 3

    .line 54
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->refreshSettings()V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;

    .line 55
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$$ExternalSyntheticLambda2;-><init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 63
    return-void
.end method

.method public onCompanionSettingsChanged()V
    .locals 1

    .line 166
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->refreshSettings()V

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->showPickups:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->dismiss()V

    const-string v0, ""

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->selectedTreasure:Ljava/lang/String;

    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->invalidate()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 175
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->dismiss()V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;->close()V

    :cond_0
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 9

    .line 112
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v1, 0xff

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 113
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->detected:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->waitingArt:Lcom/chimeragaming/pixelnavigator/ui/FinalFantasyWaitingArt;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/FinalFantasyWaitingArt;->hasArtwork()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->waitingArt:Lcom/chimeragaming/pixelnavigator/ui/FinalFantasyWaitingArt;

    invoke-virtual {v0, p1, p0}, Lcom/chimeragaming/pixelnavigator/ui/FinalFantasyWaitingArt;->draw(Landroid/graphics/Canvas;Landroid/view/View;)V

    return-void

    .line 114
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;

    const/high16 v3, 0x40000000    # 2.0f

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->embedded:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->paint:Landroid/graphics/Paint;

    const v1, -0x333334

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x41800000    # 16.0f

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->dp(F)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->message:Ljava/lang/String;

    const/high16 v1, 0x41a00000    # 20.0f

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->dp(F)F

    move-result v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v3

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_1
    return-void

    .line 115
    :cond_2
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;->image:Landroid/graphics/Bitmap;

    const/4 v4, 0x0

    invoke-virtual {p0, p1, v0, v4, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->bitmap(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FF)V

    .line 116
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    long-to-double v4, v4

    const-wide v6, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v4, v6

    const-wide v6, 0x407c200000000000L    # 450.0

    div-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v4, v6

    add-double/2addr v4, v6

    double-to-float v0, v4

    .line 117
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v5, 0x3fc00000    # 1.5f

    invoke-virtual {p0, v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->dp(F)F

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v5, 0xd2

    const/16 v6, 0x46

    invoke-static {v1, v5, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v5, 0x42c80000    # 100.0f

    mul-float/2addr v5, v0

    const/high16 v6, 0x42b40000    # 90.0f

    add-float/2addr v5, v6

    float-to-int v5, v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 118
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;->chests:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Chest;

    iget-boolean v6, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->showPickups:Z

    if-eqz v6, :cond_3

    iget-boolean v6, v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Chest;->collected:Z

    if-nez v6, :cond_3

    .line 119
    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->panX:F

    iget v6, v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Chest;->x:I

    int-to-float v6, v6

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->scale()F

    move-result v7

    mul-float/2addr v6, v7

    add-float/2addr v2, v6

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->panY:F

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Chest;->y:I

    int-to-float v5, v5

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->scale()F

    move-result v7

    mul-float/2addr v5, v7

    add-float/2addr v6, v5

    const/high16 v5, 0x40e00000    # 7.0f

    mul-float v7, v0, v3

    add-float/2addr v7, v5

    invoke-virtual {p0, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->dp(F)F

    move-result v5

    const/high16 v7, 0x41100000    # 9.0f

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->scale()F

    move-result v8

    mul-float/2addr v8, v7

    invoke-static {v5, v8}, Ljava/lang/Math;->max(FF)F

    move-result v5

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v6, v5, v7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const/4 v2, 0x1

    .line 118
    :cond_3
    goto :goto_0

    .line 121
    :cond_4
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 122
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;->actors:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Drawing;

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Drawing;->image:Landroid/graphics/Bitmap;

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Drawing;->x:I

    int-to-float v4, v4

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Drawing;->y:I

    int-to-float v1, v1

    invoke-virtual {p0, p1, v3, v4, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->bitmap(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FF)V

    goto :goto_1

    .line 123
    :cond_5
    if-eqz v2, :cond_6

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->isShown()Z

    move-result p1

    if-eqz p1, :cond_6

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->postInvalidateOnAnimation()V

    .line 124
    :cond_6
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 109
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->following:Z

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->center()V

    :cond_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 161
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->detected:Z

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->gestures:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-ne p1, v1, :cond_1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->performClick()Z

    :cond_1
    return v1
.end method

.method public performClick()Z
    .locals 1

    .line 162
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    const/4 v0, 0x1

    return v0
.end method

.method poll(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;)V
    .locals 13

    .line 65
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;

    if-ne v0, p1, :cond_9

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->isShown()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 66
    :cond_0
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->readNative()Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;

    move-result-object v0

    .line 67
    if-nez v0, :cond_1

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->status:Ljava/lang/String;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$$ExternalSyntheticLambda3;-><init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->post(Ljava/lang/Runnable;)Z

    .line 71
    return-void

    .line 72
    :cond_1
    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->field:Z

    if-eqz v1, :cond_8

    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->transitioning:Z

    if-eqz v1, :cond_2

    goto/16 :goto_2

    .line 77
    :cond_2
    :try_start_0
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;->atlas:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;

    invoke-virtual {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->map(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;

    move-result-object v1

    .line 78
    if-nez v1, :cond_3

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$$ExternalSyntheticLambda5;-><init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 79
    :cond_3
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 80
    iget-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->world:Z

    const/4 v4, 0x0

    if-eqz v3, :cond_4

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;

    if-eqz v3, :cond_6

    :cond_4
    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;->atlas:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;

    invoke-virtual {v3, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->actors(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;

    .line 81
    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 82
    iget-object v6, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;->atlas:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;

    invoke-virtual {v6, v0, v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;->actor(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;)Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Frame;

    move-result-object v10

    if-nez v10, :cond_5

    goto :goto_0

    .line 83
    :cond_5
    iget v6, v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->worldX:F

    float-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->floor(D)D

    move-result-wide v6

    double-to-int v6, v6

    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v8, v6, 0x0

    iget v6, v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->worldY:F

    float-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->floor(D)D

    move-result-wide v6

    double-to-int v6, v6

    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v9, v6, 0x0

    .line 84
    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$ActorFrame;

    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iget v12, v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->index:I

    const/4 v11, 0x0

    move-object v7, v6

    invoke-direct/range {v7 .. v12}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$ActorFrame;-><init>(IILcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Frame;II)V

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 85
    goto :goto_0

    .line 86
    :cond_6
    invoke-static {v1, v0, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVCompositor;->compose(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    .line 87
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;

    invoke-direct {v3, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;-><init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;Ljava/util/List;)V

    iput-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;

    .line 88
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;->posted:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v4, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_7

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$$ExternalSyntheticLambda6;-><init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 91
    :cond_7
    goto :goto_1

    :catch_0
    move-exception v0

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$$ExternalSyntheticLambda7;-><init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->post(Ljava/lang/Runnable;)Z

    .line 92
    :goto_1
    return-void

    .line 72
    :cond_8
    :goto_2
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$$ExternalSyntheticLambda4;-><init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;)V

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->post(Ljava/lang/Runnable;)Z

    .line 75
    return-void

    .line 65
    :cond_9
    :goto_3
    return-void
.end method

.method refreshDialog()V
    .locals 4

    .line 138
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->dialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;

    if-nez v0, :cond_0

    goto :goto_2

    .line 139
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;->chests:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Chest;

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Chest;->id:I

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->dialogChest:I

    if-ne v2, v3, :cond_1

    .line 140
    iget-boolean v0, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Chest;->collected:Z

    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->dialogCollected:Z

    if-eq v0, v2, :cond_4

    iget-boolean v0, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Chest;->collected:Z

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->dialogCollected:Z

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->dialog:Landroid/app/AlertDialog;

    iget-boolean v2, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Chest;->collected:Z

    if-eqz v2, :cond_2

    const-string v2, "Collected"

    goto :goto_0

    :cond_2
    const-string v2, "Not collected"

    :goto_0
    invoke-virtual {v0, v2}, Landroid/app/AlertDialog;->setMessage(Ljava/lang/CharSequence;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Chest;->label:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Chest;->collected:Z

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

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->selectedTreasure:Ljava/lang/String;

    :cond_4
    return-void

    .line 142
    :cond_5
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->dismiss()V

    .line 143
    return-void

    .line 138
    :cond_6
    :goto_2
    return-void
.end method

.method refreshReadiness()V
    .locals 5

    .line 151
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->readinessMessage:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 152
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->waitingArt:Lcom/chimeragaming/pixelnavigator/ui/FinalFantasyWaitingArt;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/FinalFantasyWaitingArt;->hasArtwork()Z

    move-result v0

    const-string v1, "Select the Ian\'s Balance Hack v1.21 + Treasure Table Fix ROM for this tracker."

    const-string v2, ""

    const-string v3, "Different ROM version"

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->waitingArt:Lcom/chimeragaming/pixelnavigator/ui/FinalFantasyWaitingArt;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->message:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_0

    :cond_1
    move-object v1, v2

    :goto_0
    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/FinalFantasyWaitingArt;->updateReadiness(Ljava/lang/String;)V

    return-void

    .line 153
    :cond_2
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->readinessOriginal:Ljava/lang/String;

    .line 154
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->message:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 155
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->readinessOriginal:Ljava/lang/String;

    const-string v3, "AYN Dashboard"

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->readinessOriginal:Ljava/lang/String;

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

    .line 156
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 158
    :cond_4
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->readinessMessage:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->readinessMessage:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 159
    :cond_5
    return-void
.end method

.method refreshSettings()V
    .locals 3

    .line 165
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "pixelnavigator_settings"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "show_pickup_items"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->showPickups:Z

    return-void
.end method

.method scale()F
    .locals 4

    .line 100
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;

    if-nez v0, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    return v0

    .line 101
    :cond_0
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->overview:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;->width:I

    int-to-float v0, v0

    goto :goto_0

    :cond_1
    const/high16 v0, 0x44340000    # 720.0f

    :goto_0
    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->overview:Z

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;->height:I

    int-to-float v1, v1

    goto :goto_1

    :cond_2
    const/high16 v1, 0x43f00000    # 480.0f

    .line 102
    :goto_1
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x41800000    # 16.0f

    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    div-float/2addr v2, v0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    invoke-static {v3, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    div-float/2addr v0, v1

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->zoom:F

    mul-float/2addr v0, v1

    return v0
.end method

.method select(FFZ)V
    .locals 9

    .line 126
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->detected:Z

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;

    if-eqz v0, :cond_7

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->showPickups:Z

    if-nez v0, :cond_0

    goto/16 :goto_3

    :cond_0
    const/high16 v0, 0x41a00000    # 20.0f

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->dp(F)F

    move-result v0

    const/high16 v1, 0x41200000    # 10.0f

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->scale()F

    move-result v2

    mul-float/2addr v2, v1

    invoke-static {v0, v2}, Ljava/lang/Math;->max(FF)F

    move-result v0

    mul-float/2addr v0, v0

    .line 127
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;->chests:Ljava/util/List;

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

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Chest;

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->panX:F

    sub-float v5, p1, v5

    iget v6, v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Chest;->x:I

    int-to-float v6, v6

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->scale()F

    move-result v7

    mul-float/2addr v6, v7

    sub-float/2addr v5, v6

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->panY:F

    sub-float v6, p2, v6

    iget v7, v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Chest;->y:I

    int-to-float v7, v7

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->scale()F

    move-result v8

    mul-float/2addr v7, v8

    sub-float/2addr v6, v7

    mul-float/2addr v5, v5

    mul-float/2addr v6, v6

    add-float/2addr v5, v6

    .line 128
    cmpg-float v6, v5, v0

    if-gtz v6, :cond_1

    move-object v3, v4

    move v0, v5

    goto :goto_0

    .line 129
    :cond_2
    const-string p1, ""

    if-nez v3, :cond_3

    goto :goto_1

    :cond_3
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Chest;->label:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-boolean v0, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Chest;->collected:Z

    if-eqz v0, :cond_4

    const-string p1, " (collected)"

    :cond_4
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_1
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->selectedTreasure:Ljava/lang/String;

    .line 130
    if-eqz p3, :cond_6

    if-eqz v3, :cond_6

    .line 131
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->dismiss()V

    iget p1, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Chest;->id:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->dialogChest:I

    iget-boolean p1, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Chest;->collected:Z

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->dialogCollected:Z

    .line 132
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object p2, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Chest;->label:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    iget-boolean p2, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Chest;->collected:Z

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

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->dialog:Landroid/app/AlertDialog;

    .line 133
    new-instance p2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$$ExternalSyntheticLambda8;

    invoke-direct {p2, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$$ExternalSyntheticLambda8;-><init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;Landroid/app/AlertDialog;)V

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/PopupTheme;->show(Landroid/app/Dialog;)V

    .line 135
    :cond_6
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->invalidate()V

    .line 136
    return-void

    .line 126
    :cond_7
    :goto_3
    return-void
.end method

.method public setHudEmbedded(Z)V
    .locals 0

    .line 164
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->embedded:Z

    return-void
.end method
