.class public final Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;
.super Landroid/view/View;
.source "FinalFantasyIIITrackingView.java"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Session;,
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;
    }
.end annotation


# instance fields
.field volatile active:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Session;

.field current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;

.field detected:Z

.field dialog:Landroid/app/AlertDialog;

.field dialogCollected:Z

.field dialogId:I

.field embedded:Z

.field following:Z

.field final gestures:Landroid/view/GestureDetector;

.field message:Ljava/lang/String;

.field overview:Z

.field final paint:Landroid/graphics/Paint;

.field panX:F

.field panY:F

.field final pinch:Landroid/view/ScaleGestureDetector;

.field selectedTreasure:Ljava/lang/String;

.field showPickups:Z

.field final waitingArt:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

.field zoom:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 4

    .line 39
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 28
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->paint:Landroid/graphics/Paint;

    .line 34
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->following:Z

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->overview:Z

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->showPickups:Z

    .line 35
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->zoom:F

    .line 36
    const-string v0, "Waiting for Final Fantasy III"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->message:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->selectedTreasure:Ljava/lang/String;

    .line 37
    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->dialogId:I

    .line 39
    const/4 v1, 0x7

    const/16 v2, 0x11

    const/4 v3, 0x2

    invoke-static {v3, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->setBackgroundColor(I)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 40
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    const-string v2, "shared/final_fantasy_iii_nes/waiting.png"

    const/high16 v3, -0x1000000

    invoke-direct {v1, p1, v2, v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->waitingArt:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    .line 41
    new-instance v0, Landroid/view/ScaleGestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$1;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    .line 48
    new-instance v0, Landroid/view/GestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$2;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$2;-><init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->gestures:Landroid/view/GestureDetector;

    .line 55
    return-void
.end method

.method public static configureReadiness(Landroid/view/View;Landroid/widget/TextView;)V
    .locals 1

    .line 148
    instance-of v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;

    if-eqz v0, :cond_0

    check-cast p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->waitingArt:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    invoke-virtual {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->configureReadiness(Landroid/view/View;Landroid/widget/TextView;)V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->refreshReadiness()V

    .line 149
    :cond_0
    return-void
.end method


# virtual methods
.method apply(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;)V
    .locals 3

    .line 84
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->key:Ljava/lang/String;

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->key:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;->bounds:Landroid/graphics/RectF;

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v0, v2}, Landroid/graphics/RectF;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v1

    .line 85
    :goto_1
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;

    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->detected:Z

    const-string v2, "Live"

    iput-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->refreshReadiness()V

    .line 86
    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->dismiss()V

    const-string v0, ""

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->selectedTreasure:Ljava/lang/String;

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->zoom:F

    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->following:Z

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;

    iget-boolean p1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->world:Z

    xor-int/2addr p1, v1

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->overview:Z

    .line 87
    :cond_2
    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->following:Z

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->center()V

    :cond_3
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->refreshDialog()V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->invalidate()V

    .line 88
    return-void
.end method

.method bitmap(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FF)V
    .locals 6

    .line 100
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->scale()F

    move-result v0

    new-instance v1, Landroid/graphics/RectF;

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->panX:F

    mul-float v3, p3, v0

    add-float/2addr v2, v3

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->panY:F

    mul-float v4, p4, v0

    add-float/2addr v3, v4

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->panX:F

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    add-float/2addr p3, v5

    mul-float/2addr p3, v0

    add-float/2addr v4, p3

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->panY:F

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    add-float/2addr p4, v5

    mul-float/2addr p4, v0

    add-float/2addr p3, p4

    invoke-direct {v1, v2, v3, v4, p3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->paint:Landroid/graphics/Paint;

    const/4 p4, 0x0

    invoke-virtual {p1, p2, p4, v1, p3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 101
    return-void
.end method

.method center()V
    .locals 4

    .line 94
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->scale()F

    move-result v0

    .line 95
    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->overview:Z

    const/high16 v2, 0x40000000    # 2.0f

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    mul-float/2addr v3, v0

    sub-float/2addr v1, v3

    div-float/2addr v1, v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;->bounds:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    mul-float/2addr v3, v0

    sub-float/2addr v1, v3

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->panX:F

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    mul-float/2addr v3, v0

    sub-float/2addr v1, v3

    div-float/2addr v1, v2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;->bounds:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    mul-float/2addr v2, v0

    sub-float/2addr v1, v2

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->panY:F

    goto :goto_0

    .line 96
    :cond_1
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->x:I

    int-to-float v3, v3

    mul-float/2addr v3, v0

    sub-float/2addr v1, v3

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->panX:F

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->y:I

    int-to-float v2, v2

    mul-float/2addr v2, v0

    sub-float/2addr v1, v2

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->panY:F

    .line 97
    :goto_0
    return-void
.end method

.method dismiss()V
    .locals 2

    .line 146
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->dialog:Landroid/app/AlertDialog;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->dialog:Landroid/app/AlertDialog;

    const/4 v1, -0x1

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->dialogId:I

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    :cond_0
    return-void
.end method

.method dp(F)F
    .locals 1

    .line 151
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    return p1
.end method

.method public hasDetectedGame()Z
    .locals 1

    .line 154
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->detected:Z

    return v0
.end method

.method public hudTelemetry()Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;
    .locals 9

    .line 159
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->selectedTreasure:Ljava/lang/String;

    .line 160
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->chests:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move v3, v2

    move v4, v3

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$Chest;

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;->bounds:Landroid/graphics/RectF;

    iget v7, v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$Chest;->x:I

    int-to-float v7, v7

    iget v8, v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$Chest;->y:I

    int-to-float v8, v8

    invoke-virtual {v6, v7, v8}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v6

    if-eqz v6, :cond_0

    add-int/lit8 v3, v3, 0x1

    iget-boolean v5, v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$Chest;->collected:Z

    if-nez v5, :cond_0

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    if-lez v3, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Treasures "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " / "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " remaining"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v6, v0

    goto :goto_1

    .line 161
    :cond_2
    move-object v6, v0

    :goto_1
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->message:Ljava/lang/String;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;

    if-nez v1, :cond_3

    const-string v1, "Final Fantasy III"

    goto :goto_2

    :cond_3
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->name:Ljava/lang/String;

    :goto_2
    move-object v5, v1

    new-array v7, v2, [Z

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v8

    move-object v3, v0

    invoke-direct/range {v3 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[ZLjava/util/List;)V

    return-object v0
.end method

.method synthetic lambda$onAttachedToWindow$0$com-chimeragaming-pixelnavigator-games-finalfantasyiii-FinalFantasyIIITrackingView(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Session;)V
    .locals 0

    .line 63
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->poll(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Session;)V

    return-void
.end method

.method synthetic lambda$onAttachedToWindow$1$com-chimeragaming-pixelnavigator-games-finalfantasyiii-FinalFantasyIIITrackingView(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Session;)V
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Session;

    if-ne v0, p1, :cond_0

    const-string p1, "Map package unavailable"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->refreshReadiness()V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->invalidate()V

    :cond_0
    return-void
.end method

.method synthetic lambda$onAttachedToWindow$2$com-chimeragaming-pixelnavigator-games-finalfantasyiii-FinalFantasyIIITrackingView(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Session;)V
    .locals 9

    .line 60
    :try_start_0
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;-><init>(Landroid/content/Context;)V

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Session;->atlas:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;-><init>(Landroid/content/Context;)V

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Session;->graphics:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;

    .line 61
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

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Session;->client:Ljava/lang/Object;

    .line 62
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Session;->client:Ljava/lang/Object;

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;-><init>(Ljava/lang/Object;)V

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;

    .line 63
    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$$ExternalSyntheticLambda5;

    invoke-direct {v3, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$$ExternalSyntheticLambda5;-><init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Session;)V

    sget-object v8, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x1

    invoke-interface/range {v2 .. v8}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 64
    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Session;->close()V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$$ExternalSyntheticLambda6;-><init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Session;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->post(Ljava/lang/Runnable;)Z

    .line 65
    :goto_0
    return-void
.end method

.method synthetic lambda$poll$3$com-chimeragaming-pixelnavigator-games-finalfantasyiii-FinalFantasyIIITrackingView(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Session;Ljava/lang/String;)V
    .locals 1

    .line 72
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Session;

    if-ne v0, p1, :cond_0

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->refreshReadiness()V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->invalidate()V

    :cond_0
    return-void
.end method

.method synthetic lambda$poll$4$com-chimeragaming-pixelnavigator-games-finalfantasyiii-FinalFantasyIIITrackingView(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Session;)V
    .locals 1

    .line 76
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Session;

    if-ne v0, p1, :cond_0

    const-string p1, "Entering area"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->refreshReadiness()V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->invalidate()V

    :cond_0
    return-void
.end method

.method synthetic lambda$poll$5$com-chimeragaming-pixelnavigator-games-finalfantasyiii-FinalFantasyIIITrackingView(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Session;)V
    .locals 2

    .line 79
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Session;->posted:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Session;

    if-ne v1, p1, :cond_0

    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->apply(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;)V

    .line 80
    :cond_0
    return-void
.end method

.method synthetic lambda$poll$6$com-chimeragaming-pixelnavigator-games-finalfantasyiii-FinalFantasyIIITrackingView(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Session;)V
    .locals 1

    .line 81
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Session;

    if-ne v0, p1, :cond_0

    const-string p1, "Map package unavailable"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->refreshReadiness()V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->invalidate()V

    :cond_0
    return-void
.end method

.method synthetic lambda$select$7$com-chimeragaming-pixelnavigator-games-finalfantasyiii-FinalFantasyIIITrackingView(Landroid/app/AlertDialog;Landroid/content/DialogInterface;)V
    .locals 0

    .line 135
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->dialog:Landroid/app/AlertDialog;

    if-ne p2, p1, :cond_0

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->dialog:Landroid/app/AlertDialog;

    const/4 p1, -0x1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->dialogId:I

    :cond_0
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 3

    .line 57
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->refreshSettings()V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Session;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Session;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Session;

    .line 58
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$$ExternalSyntheticLambda4;-><init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Session;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 66
    return-void
.end method

.method public onCompanionSettingsChanged()V
    .locals 1

    .line 157
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->refreshSettings()V

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->showPickups:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->dismiss()V

    const-string v0, ""

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->selectedTreasure:Ljava/lang/String;

    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->invalidate()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 163
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->dismiss()V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Session;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Session;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Session;->close()V

    :cond_0
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 13

    .line 103
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->paint:Landroid/graphics/Paint;

    const/16 v1, 0xff

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 104
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->detected:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->waitingArt:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->hasArtwork()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->waitingArt:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    invoke-virtual {v0, p1, p0}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->draw(Landroid/graphics/Canvas;Landroid/view/View;)V

    return-void

    .line 105
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;

    const/high16 v3, 0x40000000    # 2.0f

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->embedded:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->paint:Landroid/graphics/Paint;

    const v1, -0x333334

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x41800000    # 16.0f

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->dp(F)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->message:Ljava/lang/String;

    const/high16 v1, 0x41a00000    # 20.0f

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->dp(F)F

    move-result v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v3

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_1
    return-void

    .line 106
    :cond_2
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->scale()F

    move-result v0

    .line 107
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;

    iget-boolean v4, v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->world:Z

    if-nez v4, :cond_3

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->panX:F

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;->bounds:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->left:F

    mul-float/2addr v5, v0

    add-float/2addr v4, v5

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->panY:F

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;->bounds:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->top:F

    mul-float/2addr v6, v0

    add-float/2addr v5, v6

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->panX:F

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;

    iget-object v7, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;->bounds:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->right:F

    mul-float/2addr v7, v0

    add-float/2addr v6, v7

    iget v7, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->panY:F

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;

    iget-object v8, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;->bounds:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->bottom:F

    mul-float/2addr v8, v0

    add-float/2addr v7, v8

    invoke-virtual {p1, v4, v5, v6, v7}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 108
    :cond_3
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->panX:F

    iget v7, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->panY:F

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->getWidth()I

    move-result v9

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->getHeight()I

    move-result v10

    move-object v5, p1

    move v8, v0

    invoke-virtual/range {v4 .. v10}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->draw(Landroid/graphics/Canvas;FFFII)V

    .line 109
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

    double-to-float v4, v4

    .line 110
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->chests:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$Chest;

    iget-boolean v7, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->showPickups:Z

    if-eqz v7, :cond_4

    iget-boolean v7, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$Chest;->collected:Z

    if-nez v7, :cond_4

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$Chest;->pulse()Z

    move-result v7

    if-eqz v7, :cond_4

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;

    iget-object v7, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;->bounds:Landroid/graphics/RectF;

    iget v8, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$Chest;->x:I

    int-to-float v8, v8

    iget v9, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$Chest;->y:I

    int-to-float v9, v9

    invoke-virtual {v7, v8, v9}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v7

    if-eqz v7, :cond_4

    .line 111
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->paint:Landroid/graphics/Paint;

    const/16 v7, 0xd2

    const/16 v8, 0x46

    invoke-static {v1, v7, v8}, Landroid/graphics/Color;->rgb(III)I

    move-result v7

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->paint:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v7, 0x3fc00000    # 1.5f

    invoke-virtual {p0, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->dp(F)F

    move-result v7

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v7, 0x42c80000    # 100.0f

    mul-float/2addr v7, v4

    const/high16 v8, 0x42b40000    # 90.0f

    add-float/2addr v7, v8

    float-to-int v7, v7

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 112
    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->panX:F

    iget v7, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$Chest;->x:I

    int-to-float v7, v7

    mul-float/2addr v7, v0

    add-float/2addr v2, v7

    iget v7, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->panY:F

    iget v6, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$Chest;->y:I

    int-to-float v6, v6

    mul-float/2addr v6, v0

    add-float/2addr v7, v6

    const/high16 v6, 0x40e00000    # 7.0f

    mul-float v8, v4, v3

    add-float/2addr v8, v6

    invoke-virtual {p0, v8}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->dp(F)F

    move-result v6

    const/high16 v8, 0x41100000    # 9.0f

    mul-float/2addr v8, v0

    invoke-static {v6, v8}, Ljava/lang/Math;->max(FF)F

    move-result v6

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v7, v6, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const/4 v2, 0x1

    .line 110
    :cond_4
    goto :goto_0

    .line 114
    :cond_5
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 115
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;->drawings:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics$Drawing;

    .line 116
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;

    iget-boolean v4, v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->world:Z

    if-nez v4, :cond_6

    iget-object v4, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics$Drawing;->image:Landroid/graphics/Bitmap;

    iget v5, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics$Drawing;->x:I

    int-to-float v5, v5

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics$Drawing;->y:I

    int-to-float v3, v3

    invoke-virtual {p0, p1, v4, v5, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->bitmap(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FF)V

    goto :goto_1

    .line 117
    :cond_6
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->width:I

    int-to-float v4, v4

    mul-float/2addr v4, v0

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->height:I

    int-to-float v5, v5

    mul-float/2addr v5, v0

    .line 118
    iget v6, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->panX:F

    neg-float v6, v6

    iget v7, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics$Drawing;->x:I

    iget-object v8, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics$Drawing;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    add-int/2addr v7, v8

    int-to-float v7, v7

    mul-float/2addr v7, v0

    sub-float/2addr v6, v7

    div-float/2addr v6, v4

    float-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v6

    double-to-int v6, v6

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->getWidth()I

    move-result v7

    int-to-float v7, v7

    iget v8, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->panX:F

    sub-float/2addr v7, v8

    iget v8, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics$Drawing;->x:I

    int-to-float v8, v8

    mul-float/2addr v8, v0

    sub-float/2addr v7, v8

    div-float/2addr v7, v4

    float-to-double v7, v7

    invoke-static {v7, v8}, Ljava/lang/Math;->floor(D)D

    move-result-wide v7

    double-to-int v4, v7

    .line 119
    iget v7, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->panY:F

    neg-float v7, v7

    iget v8, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics$Drawing;->y:I

    iget-object v9, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics$Drawing;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    add-int/2addr v8, v9

    int-to-float v8, v8

    mul-float/2addr v8, v0

    sub-float/2addr v7, v8

    div-float/2addr v7, v5

    float-to-double v7, v7

    invoke-static {v7, v8}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v7

    double-to-int v7, v7

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->getHeight()I

    move-result v8

    int-to-float v8, v8

    iget v9, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->panY:F

    sub-float/2addr v8, v9

    iget v9, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics$Drawing;->y:I

    int-to-float v9, v9

    mul-float/2addr v9, v0

    sub-float/2addr v8, v9

    div-float/2addr v8, v5

    float-to-double v8, v8

    invoke-static {v8, v9}, Ljava/lang/Math;->floor(D)D

    move-result-wide v8

    double-to-int v5, v8

    .line 120
    nop

    :goto_2
    if-gt v7, v5, :cond_8

    move v8, v6

    :goto_3
    if-gt v8, v4, :cond_7

    iget-object v9, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics$Drawing;->image:Landroid/graphics/Bitmap;

    iget v10, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics$Drawing;->x:I

    iget-object v11, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;

    iget-object v11, v11, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;

    iget v11, v11, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->width:I

    mul-int/2addr v11, v8

    add-int/2addr v10, v11

    int-to-float v10, v10

    iget v11, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics$Drawing;->y:I

    iget-object v12, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;

    iget-object v12, v12, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;

    iget v12, v12, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->height:I

    mul-int/2addr v12, v7

    add-int/2addr v11, v12

    int-to-float v11, v11

    invoke-virtual {p0, p1, v9, v10, v11}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->bitmap(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FF)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    :cond_7
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 121
    :cond_8
    goto/16 :goto_1

    .line 122
    :cond_9
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    if-eqz v2, :cond_a

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->isShown()Z

    move-result p1

    if-eqz p1, :cond_a

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->postInvalidateOnAnimation()V

    .line 123
    :cond_a
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 98
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->following:Z

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->center()V

    :cond_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 152
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->detected:Z

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->gestures:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-ne p1, v1, :cond_1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->performClick()Z

    :cond_1
    return v1
.end method

.method public performClick()Z
    .locals 1

    .line 153
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    const/4 v0, 0x1

    return v0
.end method

.method poll(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Session;)V
    .locals 4

    .line 68
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Session;

    if-ne v0, p1, :cond_6

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->isShown()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_3

    .line 69
    :cond_0
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->readNative()Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;

    move-result-object v0

    .line 70
    if-eqz v0, :cond_4

    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->field:Z

    if-nez v1, :cond_1

    goto :goto_1

    .line 75
    :cond_1
    :try_start_0
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Session;->atlas:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;

    invoke-virtual {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->map(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;

    move-result-object v1

    .line 76
    if-nez v1, :cond_2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Session;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 77
    :cond_2
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Session;->graphics:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;

    invoke-virtual {v3, v1, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;->compose(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;)Ljava/util/List;

    move-result-object v3

    invoke-direct {v2, v0, v1, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;-><init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;Ljava/util/List;)V

    iput-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;

    .line 78
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Session;->posted:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$$ExternalSyntheticLambda2;-><init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Session;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 81
    :cond_3
    goto :goto_0

    :catch_0
    move-exception v0

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$$ExternalSyntheticLambda3;-><init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Session;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->post(Ljava/lang/Runnable;)Z

    .line 82
    :goto_0
    return-void

    .line 71
    :cond_4
    :goto_1
    if-eqz v0, :cond_5

    iget-boolean v0, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->battle:Z

    if-eqz v0, :cond_5

    const-string v0, "Battle"

    goto :goto_2

    :cond_5
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->status:Ljava/lang/String;

    .line 72
    :goto_2
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Session;Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 68
    :cond_6
    :goto_3
    return-void
.end method

.method refreshDialog()V
    .locals 4

    .line 140
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->dialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;

    if-nez v0, :cond_0

    goto :goto_2

    .line 141
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->chests:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$Chest;

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$Chest;->id:I

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->dialogId:I

    if-ne v2, v3, :cond_1

    .line 142
    iget-boolean v0, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$Chest;->collected:Z

    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->dialogCollected:Z

    if-eq v0, v2, :cond_4

    iget-boolean v0, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$Chest;->collected:Z

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->dialogCollected:Z

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->dialog:Landroid/app/AlertDialog;

    iget-boolean v2, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$Chest;->collected:Z

    if-eqz v2, :cond_2

    const-string v2, "Collected"

    goto :goto_0

    :cond_2
    const-string v2, "Not collected"

    :goto_0
    invoke-virtual {v0, v2}, Landroid/app/AlertDialog;->setMessage(Ljava/lang/CharSequence;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$Chest;->label:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$Chest;->collected:Z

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

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->selectedTreasure:Ljava/lang/String;

    :cond_4
    return-void

    .line 144
    :cond_5
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->dismiss()V

    .line 145
    return-void

    .line 140
    :cond_6
    :goto_2
    return-void
.end method

.method refreshReadiness()V
    .locals 3

    .line 150
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->waitingArt:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    const-string v1, "Map package unavailable"

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->message:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "Download Final Fantasy III maps to start tracking."

    goto :goto_0

    :cond_0
    const-string v1, ""

    :goto_0
    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->updateReadiness(Ljava/lang/String;)V

    return-void
.end method

.method refreshSettings()V
    .locals 3

    .line 156
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "pixelnavigator_settings"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "show_pickup_items"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->showPickups:Z

    return-void
.end method

.method scale()F
    .locals 3

    .line 90
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;

    if-nez v0, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    return v0

    .line 91
    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->overview:Z

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    goto :goto_0

    :cond_1
    const/high16 v1, 0x43c00000    # 384.0f

    :goto_0
    div-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->overview:Z

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    goto :goto_1

    :cond_2
    const/high16 v2, 0x43a00000    # 320.0f

    :goto_1
    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->zoom:F

    mul-float/2addr v0, v1

    return v0
.end method

.method select(FFZ)V
    .locals 9

    .line 125
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->detected:Z

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;

    if-eqz v0, :cond_8

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->showPickups:Z

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 126
    :cond_0
    const/high16 v0, 0x41a00000    # 20.0f

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->dp(F)F

    move-result v0

    const/high16 v1, 0x41200000    # 10.0f

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->scale()F

    move-result v2

    mul-float/2addr v2, v1

    invoke-static {v0, v2}, Ljava/lang/Math;->max(FF)F

    move-result v0

    mul-float/2addr v0, v0

    .line 127
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->chests:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    move-object v3, v2

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$Chest;

    .line 128
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$Update;->bounds:Landroid/graphics/RectF;

    iget v6, v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$Chest;->x:I

    int-to-float v6, v6

    iget v7, v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$Chest;->y:I

    int-to-float v7, v7

    invoke-virtual {v5, v6, v7}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v5

    if-nez v5, :cond_1

    goto :goto_0

    :cond_1
    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->panX:F

    sub-float v5, p1, v5

    iget v6, v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$Chest;->x:I

    int-to-float v6, v6

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->scale()F

    move-result v7

    mul-float/2addr v6, v7

    sub-float/2addr v5, v6

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->panY:F

    sub-float v6, p2, v6

    iget v7, v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$Chest;->y:I

    int-to-float v7, v7

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->scale()F

    move-result v8

    mul-float/2addr v7, v8

    sub-float/2addr v6, v7

    mul-float/2addr v5, v5

    mul-float/2addr v6, v6

    add-float/2addr v5, v6

    .line 129
    cmpg-float v6, v5, v0

    if-gtz v6, :cond_2

    move-object v3, v4

    move v0, v5

    .line 130
    :cond_2
    goto :goto_0

    .line 131
    :cond_3
    const-string p1, ""

    if-nez v3, :cond_4

    goto :goto_1

    :cond_4
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$Chest;->label:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-boolean v0, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$Chest;->collected:Z

    if-eqz v0, :cond_5

    const-string p1, " (collected)"

    :cond_5
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_1
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->selectedTreasure:Ljava/lang/String;

    .line 132
    if-eqz p3, :cond_7

    if-eqz v3, :cond_7

    .line 133
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->dismiss()V

    iget p1, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$Chest;->id:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->dialogId:I

    iget-boolean p1, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$Chest;->collected:Z

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->dialogCollected:Z

    .line 134
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object p2, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$Chest;->label:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    iget-boolean p2, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$Chest;->collected:Z

    if-eqz p2, :cond_6

    const-string p2, "Collected"

    goto :goto_2

    :cond_6
    const-string p2, "Not collected"

    :goto_2
    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string p2, "Close"

    invoke-virtual {p1, p2, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->dialog:Landroid/app/AlertDialog;

    .line 135
    new-instance p2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$$ExternalSyntheticLambda7;

    invoke-direct {p2, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView$$ExternalSyntheticLambda7;-><init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;Landroid/app/AlertDialog;)V

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/PopupTheme;->show(Landroid/app/Dialog;)V

    .line 137
    :cond_7
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->invalidate()V

    .line 138
    return-void

    .line 125
    :cond_8
    :goto_3
    return-void
.end method

.method public setHudEmbedded(Z)V
    .locals 0

    .line 155
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIITrackingView;->embedded:Z

    return-void
.end method
