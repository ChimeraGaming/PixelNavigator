.class public final Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;
.super Landroid/view/View;
.source "MightMagicTrackingView.java"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$Session;
    }
.end annotation


# instance fields
.field volatile active:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$Session;

.field ageNanos:J

.field battleDex:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;

.field current:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

.field volatile detected:Z

.field final direction:Landroid/graphics/Path;

.field doorFace:I

.field doorX:I

.field doorY:I

.field volatile events:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents;

.field frames:J

.field final gestures:Landroid/view/GestureDetector;

.field final mapArea:Landroid/graphics/RectF;

.field final mapFrame:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Frame;

.field markerDialog:Landroid/app/AlertDialog;

.field markerTitle:Ljava/lang/String;

.field volatile message:Ljava/lang/String;

.field final paint:Landroid/graphics/Paint;

.field panX:F

.field panY:F

.field final pinch:Landroid/view/ScaleGestureDetector;

.field readNanos:J

.field selectedEvent:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents$Event;

.field selectedPlace:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;

.field final waitingArt:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

.field zoom:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 4

    .line 18
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 14
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->direction:Landroid/graphics/Path;

    .line 16
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->zoom:F

    const-string v0, "Waiting for Might & Magic"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->message:Ljava/lang/String;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->mapArea:Landroid/graphics/RectF;

    const-string v0, ""

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->markerTitle:Ljava/lang/String;

    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->doorX:I

    .line 18
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Frame;

    invoke-direct {v1, p1}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Frame;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->mapFrame:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Frame;

    const/high16 v1, -0x1000000

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->setBackgroundColor(I)V

    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    const-string v3, "shared/might_and_magic_nes/waiting.png"

    invoke-direct {v2, p1, v3, v1, v0}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    iput-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->waitingArt:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    .line 19
    new-instance v0, Landroid/view/GestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$1;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->gestures:Landroid/view/GestureDetector;

    .line 20
    new-instance v0, Landroid/view/ScaleGestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$2;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$2;-><init>(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    .line 21
    return-void
.end method

.method public static configureReadiness(Landroid/view/View;Landroid/widget/TextView;)V
    .locals 1

    .line 80
    instance-of v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;

    if-eqz v0, :cond_0

    check-cast p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->waitingArt:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    invoke-virtual {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->configureReadiness(Landroid/view/View;Landroid/widget/TextView;)V

    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->waitingArt:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    const-string p1, ""

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->updateReadiness(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method static faceName(I)Ljava/lang/String;
    .locals 4

    .line 62
    const-string v0, "south"

    const-string v1, "west"

    const-string v2, "north"

    const-string v3, "east"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    aget-object p0, v0, p0

    return-object p0
.end method


# virtual methods
.method apply(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;)V
    .locals 5

    .line 24
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle;->shouldPresent(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;)Z

    move-result v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->level:I

    iget v3, p1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->level:I

    if-eq v1, v3, :cond_2

    :cond_0
    const/4 v1, 0x0

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->panY:F

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->panX:F

    iput-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->selectedPlace:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->markerDialog:Landroid/app/AlertDialog;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->markerDialog:Landroid/app/AlertDialog;

    invoke-virtual {v1}, Landroid/app/AlertDialog;->dismiss()V

    :cond_1
    const/4 v1, -0x1

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->doorX:I

    :cond_2
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->selectedEvent:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents$Event;

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->selectedEvent:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents$Event;

    invoke-virtual {v1, p1}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents$Event;->available(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;)Z

    move-result v1

    if-nez v1, :cond_4

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->markerDialog:Landroid/app/AlertDialog;

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->markerDialog:Landroid/app/AlertDialog;

    invoke-virtual {v1}, Landroid/app/AlertDialog;->dismiss()V

    :cond_3
    iput-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->selectedEvent:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents$Event;

    :cond_4
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->detected:Z

    iget-boolean v1, p1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->battle:Z

    if-eqz v1, :cond_5

    const-string v1, "Battle"

    goto :goto_0

    :cond_5
    const-string v1, "Live"

    :goto_0
    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->message:Ljava/lang/String;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->waitingArt:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    const-string v2, ""

    invoke-virtual {v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->updateReadiness(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->battleDex:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;

    if-eqz v1, :cond_6

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->battleDex:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;

    invoke-virtual {v1, p1}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;->update(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;)V

    :cond_6
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->markerDialog:Landroid/app/AlertDialog;

    if-eqz v1, :cond_7

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->markerDialog:Landroid/app/AlertDialog;

    invoke-virtual {v1}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v1

    if-eqz v1, :cond_7

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->doorX:I

    if-ltz v1, :cond_7

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->markerDialog:Landroid/app/AlertDialog;

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->doorX:I

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->doorY:I

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->doorFace:I

    invoke-virtual {p0, p1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->doorInfo(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;III)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/app/AlertDialog;->setMessage(Ljava/lang/CharSequence;)V

    :cond_7
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->invalidate()V

    if-eqz v0, :cond_8

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->openBattleDex()V

    :cond_8
    return-void
.end method

.method boundary(Landroid/graphics/Canvas;FFFFZIIF)V
    .locals 6

    .line 79
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    move-object v0, p1

    move v1, p2

    move v2, p3

    move v3, p4

    move v4, p5

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method configureMapArea()V
    .locals 9

    .line 25
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x41d00000    # 26.0f

    mul-float/2addr v1, v0

    const/high16 v2, 0x42480000    # 50.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const/high16 v2, 0x43520000    # 210.0f

    mul-float/2addr v2, v0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->getWidth()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x40000000    # 2.0f

    mul-float v5, v1, v4

    sub-float/2addr v3, v5

    const/high16 v6, 0x3e800000    # 0.25f

    mul-float/2addr v3, v6

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/high16 v3, 0x42100000    # 36.0f

    mul-float/2addr v3, v0

    add-float/2addr v3, v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->getHeight()I

    move-result v6

    int-to-float v6, v6

    const/high16 v7, 0x42700000    # 60.0f

    mul-float/2addr v7, v0

    const/high16 v8, 0x430c0000    # 140.0f

    invoke-static {v8, v7}, Ljava/lang/Math;->max(FF)F

    move-result v7

    sub-float/2addr v6, v7

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->getWidth()I

    move-result v7

    int-to-float v7, v7

    sub-float/2addr v7, v5

    sub-float/2addr v7, v2

    const/high16 v2, 0x41400000    # 12.0f

    mul-float/2addr v0, v2

    sub-float/2addr v7, v0

    sub-float/2addr v6, v3

    invoke-static {v7, v6}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->getDisplay()Landroid/view/Display;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->getDisplay()Landroid/view/Display;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Display;->getDisplayId()I

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v1, v0

    div-float/2addr v1, v4

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v2, v1

    sub-float v1, v2, v0

    :goto_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->mapArea:Landroid/graphics/RectF;

    add-float v4, v1, v0

    add-float/2addr v0, v3

    invoke-virtual {v2, v1, v3, v4, v0}, Landroid/graphics/RectF;->set(FFFF)V

    return-void
.end method

.method public dismissPanels()V
    .locals 1

    .line 69
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->markerDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->markerDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->battleDex:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->battleDex:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;->close()V

    :cond_1
    return-void
.end method

.method doorInfo(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;III)Ljava/lang/String;
    .locals 1

    .line 63
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->doorLocked(III)Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "Locked"

    goto :goto_0

    :cond_0
    const-string p1, "Unlocked"

    :goto_0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " from the "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    add-int/lit8 v0, p4, 0x2

    rem-int/lit8 v0, v0, 0x4

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->faceName(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " side.\n\nCell "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ", "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    rsub-int/lit8 p2, p3, 0xf

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "; face "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {p4}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->faceName(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ".\n\nThe color follows the game\'s current lock state. Each side can differ."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method drawDoors(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;FFF)V
    .locals 30

    .line 43
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    const v3, -0xe7d7c8

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    const v3, 0x3e3851ec    # 0.18f

    mul-float v3, v3, p5

    const/high16 v4, 0x40400000    # 3.0f

    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 44
    const/4 v3, 0x0

    :goto_0
    const/4 v4, 0x3

    const/4 v5, 0x4

    const v6, 0x3e6b851f    # 0.23f

    const/16 v8, 0x10

    const/4 v9, 0x2

    const/4 v11, 0x0

    const/high16 v12, 0x3f000000    # 0.5f

    const/4 v13, 0x1

    if-ge v3, v8, :cond_9

    const/4 v14, 0x0

    :goto_1
    if-ge v14, v8, :cond_8

    const/4 v15, 0x0

    :goto_2
    if-ge v15, v5, :cond_7

    invoke-virtual {v1, v14, v3, v15}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->boundaryKind(III)I

    move-result v2

    if-ne v2, v9, :cond_6

    int-to-float v2, v14

    add-float/2addr v2, v12

    mul-float v2, v2, p5

    add-float v2, p3, v2

    int-to-float v7, v3

    add-float/2addr v7, v12

    mul-float v7, v7, p5

    add-float v7, p4, v7

    rem-int/lit8 v10, v15, 0x2

    if-nez v10, :cond_0

    const/high16 v16, 0x3f800000    # 1.0f

    goto :goto_3

    :cond_0
    move/from16 v16, v11

    :goto_3
    if-ne v10, v13, :cond_1

    const/high16 v10, 0x3f800000    # 1.0f

    goto :goto_4

    :cond_1
    move v10, v11

    :goto_4
    if-ne v15, v13, :cond_2

    const/high16 v17, -0x40800000    # -1.0f

    goto :goto_5

    :cond_2
    if-ne v15, v4, :cond_3

    const/high16 v17, 0x3f800000    # 1.0f

    goto :goto_5

    :cond_3
    move/from16 v17, v11

    :goto_5
    if-nez v15, :cond_4

    const/high16 v18, 0x3f800000    # 1.0f

    goto :goto_6

    :cond_4
    if-ne v15, v9, :cond_5

    const/high16 v18, -0x40800000    # -1.0f

    goto :goto_6

    :cond_5
    move/from16 v18, v11

    :goto_6
    mul-float v17, v17, p5

    mul-float v17, v17, v12

    sub-float v2, v2, v17

    mul-float v18, v18, p5

    mul-float v18, v18, v12

    sub-float v7, v7, v18

    mul-float v16, v16, p5

    mul-float v16, v16, v6

    sub-float v18, v2, v16

    mul-float v10, v10, p5

    mul-float/2addr v10, v6

    sub-float v19, v7, v10

    add-float v20, v2, v16

    add-float v21, v7, v10

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v17, p1

    move-object/from16 v22, v2

    invoke-virtual/range {v17 .. v22}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    :cond_6
    add-int/lit8 v15, v15, 0x1

    goto :goto_2

    :cond_7
    add-int/lit8 v14, v14, 0x1

    goto :goto_1

    :cond_8
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 45
    :cond_9
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    const v3, 0x3d3851ec    # 0.045f

    mul-float v3, v3, p5

    const/high16 v7, 0x3fc00000    # 1.5f

    invoke-static {v7, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 46
    const/4 v2, 0x0

    :goto_7
    if-ge v2, v8, :cond_14

    const/4 v3, 0x0

    :goto_8
    if-ge v3, v8, :cond_13

    const/4 v7, 0x0

    :goto_9
    if-ge v7, v5, :cond_12

    invoke-virtual {v1, v3, v2, v7}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->boundaryKind(III)I

    move-result v10

    if-ne v10, v9, :cond_11

    rem-int/lit8 v10, v7, 0x2

    if-nez v10, :cond_a

    const/high16 v14, 0x3f800000    # 1.0f

    goto :goto_a

    :cond_a
    move v14, v11

    :goto_a
    if-ne v10, v13, :cond_b

    const/high16 v10, 0x3f800000    # 1.0f

    goto :goto_b

    :cond_b
    move v10, v11

    :goto_b
    if-ne v7, v13, :cond_c

    const/high16 v15, -0x40800000    # -1.0f

    goto :goto_c

    :cond_c
    if-ne v7, v4, :cond_d

    const/high16 v15, 0x3f800000    # 1.0f

    goto :goto_c

    :cond_d
    move v15, v11

    :goto_c
    if-nez v7, :cond_e

    const/high16 v16, 0x3f800000    # 1.0f

    goto :goto_d

    :cond_e
    if-ne v7, v9, :cond_f

    const/high16 v16, -0x40800000    # -1.0f

    goto :goto_d

    :cond_f
    move/from16 v16, v11

    :goto_d
    int-to-float v4, v3

    add-float/2addr v4, v12

    mul-float v4, v4, p5

    add-float v4, p3, v4

    mul-float v18, v15, p5

    mul-float v19, v18, v12

    sub-float v4, v4, v19

    int-to-float v5, v2

    add-float/2addr v5, v12

    mul-float v5, v5, p5

    add-float v5, p4, v5

    mul-float v20, v16, p5

    mul-float v21, v20, v12

    sub-float v5, v5, v21

    mul-float v21, p5, v6

    const v22, 0x3d4ccccd    # 0.05f

    mul-float v22, v22, p5

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v2, v7}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->doorLocked(III)Z

    move-result v23

    if-eqz v23, :cond_10

    const/16 v23, -0x40b0

    goto :goto_e

    :cond_10
    const v23, -0xb32601

    :goto_e
    move/from16 v8, v23

    invoke-virtual {v6, v8}, Landroid/graphics/Paint;->setColor(I)V

    mul-float v6, v14, v21

    sub-float v8, v4, v6

    mul-float v15, v15, v22

    add-float v25, v8, v15

    mul-float v8, v10, v21

    sub-float v23, v5, v8

    mul-float v16, v16, v22

    add-float v26, v23, v16

    add-float/2addr v6, v4

    add-float v27, v6, v15

    add-float/2addr v8, v5

    add-float v28, v8, v16

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v24, p1

    move-object/from16 v29, v6

    invoke-virtual/range {v24 .. v29}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const/4 v6, -0x1

    :goto_f
    if-gt v6, v13, :cond_11

    int-to-float v8, v6

    mul-float v15, v8, v14

    mul-float v15, v15, v21

    add-float v25, v4, v15

    mul-float/2addr v8, v10

    mul-float v8, v8, v21

    add-float v26, v5, v8

    const v8, 0x3df5c28f    # 0.12f

    mul-float v15, v18, v8

    add-float v27, v25, v15

    mul-float v8, v8, v20

    add-float v28, v26, v8

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v24, p1

    move-object/from16 v29, v8

    invoke-virtual/range {v24 .. v29}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v6, v6, 0x2

    goto :goto_f

    :cond_11
    add-int/lit8 v7, v7, 0x1

    const/4 v4, 0x3

    const/4 v5, 0x4

    const v6, 0x3e6b851f    # 0.23f

    const/16 v8, 0x10

    goto/16 :goto_9

    :cond_12
    add-int/lit8 v3, v3, 0x1

    const/4 v4, 0x3

    const/4 v5, 0x4

    const v6, 0x3e6b851f    # 0.23f

    const/16 v8, 0x10

    goto/16 :goto_8

    :cond_13
    add-int/lit8 v2, v2, 0x1

    const/4 v4, 0x3

    const/4 v5, 0x4

    const v6, 0x3e6b851f    # 0.23f

    const/16 v8, 0x10

    goto/16 :goto_7

    .line 47
    :cond_14
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 48
    return-void
.end method

.method drawEvents(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;FFF)V
    .locals 7

    .line 41
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->events:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents;->events:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents$Event;

    invoke-virtual {v1, p2}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents$Event;->available(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents$Event;->x:I

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents$Event;->y:I

    invoke-virtual {p0, p2, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->hasDedicatedMarker(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;II)Z

    move-result v2

    if-nez v2, :cond_1

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents$Event;->x:I

    int-to-float v2, v2

    const/high16 v3, 0x3f000000    # 0.5f

    add-float/2addr v2, v3

    mul-float/2addr v2, p5

    add-float/2addr v2, p3

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents$Event;->y:I

    rsub-int/lit8 v4, v4, 0xf

    int-to-float v4, v4

    add-float/2addr v4, v3

    mul-float/2addr v4, p5

    add-float/2addr v4, p4

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    const v5, -0xe7d7c8

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    const v3, 0x3e75c28f    # 0.24f

    mul-float/2addr v3, p5

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v4, v3, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    iget-boolean v5, v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents$Event;->encounter:Z

    if-eqz v5, :cond_2

    const/16 v5, -0x40b0

    goto :goto_1

    :cond_2
    const v5, -0x394201

    :goto_1
    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v5, v5, Landroid/util/DisplayMetrics;->density:F

    const/high16 v6, 0x41400000    # 12.0f

    mul-float/2addr v5, v6

    const v6, 0x3ecccccd    # 0.4f

    mul-float/2addr v6, p5

    invoke-static {v5, v6}, Ljava/lang/Math;->min(FF)F

    move-result v5

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-boolean v1, v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents$Event;->encounter:Z

    if-eqz v1, :cond_3

    const-string v1, "E"

    goto :goto_2

    :cond_3
    const-string v1, "I"

    :goto_2
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->getTextSize()F

    move-result v3

    const v5, 0x3eae147b    # 0.34f

    mul-float/2addr v3, v5

    add-float/2addr v4, v3

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v4, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto/16 :goto_0

    :cond_4
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    return-void
.end method

.method drawMapLegend(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;)V
    .locals 12

    .line 39
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x41d00000    # 26.0f

    mul-float/2addr v1, v0

    const/high16 v2, 0x42480000    # 50.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const/high16 v2, 0x41a00000    # 20.0f

    mul-float/2addr v2, v0

    add-float v3, v1, v2

    const/high16 v4, 0x41900000    # 18.0f

    mul-float/2addr v4, v0

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v5, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    const v5, -0x1c1201

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColor(I)V

    const-string v2, "MAP"

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v1, v3, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v5, 0x41400000    # 12.0f

    mul-float/2addr v5, v0

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    const v6, -0x514334

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->name()Ljava/lang/String;

    move-result-object v2

    const/high16 v7, 0x41b00000    # 22.0f

    mul-float/2addr v7, v0

    add-float/2addr v7, v3

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v1, v7, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const/high16 v2, 0x426c0000    # 59.0f

    mul-float/2addr v2, v0

    add-float/2addr v3, v2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v7, -0x40b0

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setColor(I)V

    const-string v2, "Locked door"

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v1, v3, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    add-float/2addr v3, v4

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    const v8, -0xb32601

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setColor(I)V

    const-string v2, "Door"

    iget-object v9, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v1, v3, v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    add-float/2addr v3, v4

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    const v9, -0x555b11

    invoke-virtual {v2, v9}, Landroid/graphics/Paint;->setColor(I)V

    const-string v2, "Current position"

    iget-object v9, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v1, v3, v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    add-float/2addr v3, v4

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    const v9, -0x516701

    invoke-virtual {v2, v9}, Landroid/graphics/Paint;->setColor(I)V

    const-string v2, "U  Stairs up"

    iget-object v9, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v1, v3, v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    add-float/2addr v3, v4

    const-string v2, "D  Stairs down"

    iget-object v9, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v1, v3, v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    add-float/2addr v3, v4

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setColor(I)V

    const-string v2, "E  Encounter"

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v1, v3, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    add-float/2addr v3, v4

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    const v7, -0x394201

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setColor(I)V

    const-string v2, "I  Information"

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v1, v3, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    add-float/2addr v5, v4

    add-float/2addr v3, v5

    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces;->SOURCE:[Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;

    array-length v5, v2

    const/4 v7, 0x0

    :goto_0
    if-ge v7, v5, :cond_1

    aget-object v9, v2, v7

    invoke-virtual {v9, p2}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;->available(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;)Z

    move-result v10

    if-eqz v10, :cond_0

    iget-object v10, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    const v11, -0x495b01

    invoke-virtual {v10, v11}, Landroid/graphics/Paint;->setColor(I)V

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v11, v9, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;->code:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "  "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    iget-object v9, v9, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;->name:Ljava/lang/String;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    iget-object v10, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v9, v1, v3, v10}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    add-float/2addr v3, v4

    :cond_0
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_1
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v4, 0x41300000    # 11.0f

    mul-float/2addr v4, v0

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    const/high16 v2, 0x41600000    # 14.0f

    mul-float/2addr v2, v0

    add-float/2addr v2, v3

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    const-string v5, "Hold a marker"

    invoke-virtual {p1, v5, v1, v2, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    invoke-static {p2}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards;->remaining(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards$Reward;

    move-result-object v2

    if-eqz v2, :cond_3

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, p2}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards$Reward;->available(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;)Z

    move-result p2

    if-eqz p2, :cond_2

    goto :goto_1

    :cond_2
    const v8, -0x5c5653

    :goto_1
    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p2, v2, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards$Reward;->name:Ljava/lang/String;

    const/high16 v2, 0x42200000    # 40.0f

    mul-float/2addr v0, v2

    add-float/2addr v3, v0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v1, v3, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_3
    return-void
.end method

.method drawPlaces(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;FFF)V
    .locals 10

    .line 51
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces;->SOURCE:[Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_5

    aget-object v3, v0, v2

    invoke-virtual {v3, p2}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;->available(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;)Z

    move-result v4

    if-eqz v4, :cond_4

    iget v4, v3, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;->facing:I

    const/high16 v5, -0x40800000    # -1.0f

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, 0x1

    if-ne v4, v8, :cond_0

    move v4, v7

    goto :goto_1

    :cond_0
    iget v4, v3, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;->facing:I

    const/4 v8, 0x3

    if-ne v4, v8, :cond_1

    move v4, v5

    goto :goto_1

    :cond_1
    move v4, v6

    :goto_1
    iget v8, v3, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;->facing:I

    if-nez v8, :cond_2

    goto :goto_2

    :cond_2
    iget v5, v3, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;->facing:I

    const/4 v8, 0x2

    if-ne v5, v8, :cond_3

    move v5, v7

    goto :goto_2

    :cond_3
    move v5, v6

    :goto_2
    iget v6, v3, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;->x:I

    int-to-float v6, v6

    const/high16 v7, 0x3f000000    # 0.5f

    add-float/2addr v6, v7

    const v8, 0x3ea3d70a    # 0.32f

    mul-float/2addr v4, v8

    add-float/2addr v6, v4

    mul-float/2addr v6, p5

    add-float/2addr v6, p3

    iget v4, v3, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;->y:I

    rsub-int/lit8 v4, v4, 0xf

    int-to-float v4, v4

    add-float/2addr v4, v7

    mul-float/2addr v5, v8

    add-float/2addr v4, v5

    mul-float/2addr v4, p5

    add-float/2addr v4, p4

    const v5, 0x3e8f5c29    # 0.28f

    mul-float/2addr v5, p5

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    const v8, -0xe7d7c8

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v6, v4, v5, v7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    const v8, -0x495b01

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    const v8, 0x3d23d70a    # 0.04f

    mul-float/2addr v8, p5

    const/high16 v9, 0x3fc00000    # 1.5f

    invoke-static {v9, v8}, Ljava/lang/Math;->max(FF)F

    move-result v8

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v6, v4, v5, v7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v7

    iget v7, v7, Landroid/util/DisplayMetrics;->density:F

    const/high16 v8, 0x41400000    # 12.0f

    mul-float/2addr v7, v8

    const v8, 0x3ebd70a4    # 0.37f

    mul-float/2addr v8, p5

    invoke-static {v7, v8}, Ljava/lang/Math;->min(FF)F

    move-result v7

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;->code:Ljava/lang/String;

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v5}, Landroid/graphics/Paint;->getTextSize()F

    move-result v5

    const v7, 0x3eae147b    # 0.34f

    mul-float/2addr v5, v7

    add-float/2addr v4, v5

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v6, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 52
    :cond_5
    return-void
.end method

.method drawReward(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;FFF)V
    .locals 4

    .line 73
    invoke-static {p2}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards;->remaining(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards$Reward;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards$Reward;->x:I

    int-to-float v1, v1

    const/high16 v2, 0x3f000000    # 0.5f

    add-float/2addr v1, v2

    mul-float/2addr v1, p5

    add-float/2addr p3, v1

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards$Reward;->y:I

    rsub-int/lit8 v1, v1, 0xf

    int-to-float v1, v1

    add-float/2addr v1, v2

    mul-float/2addr v1, p5

    add-float/2addr p4, v1

    invoke-virtual {v0, p2}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards$Reward;->available(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;)Z

    move-result p2

    if-eqz p2, :cond_1

    const v0, -0xb32601

    goto :goto_0

    :cond_1
    const v0, -0x5c5653

    .line 74
    :goto_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v2, -0x1000000

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    const v2, 0x3da3d70a    # 0.08f

    mul-float/2addr v2, p5

    const/high16 v3, 0x40400000    # 3.0f

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const v1, 0x3e6147ae    # 0.22f

    mul-float/2addr v1, p5

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p3, p4, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    const v2, 0x3d3851ec    # 0.045f

    mul-float/2addr v2, p5

    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p3, p4, v1, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    if-eqz p2, :cond_2

    const p2, 0x3d8f5c29    # 0.07f

    mul-float/2addr p5, p2

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p3, p4, p5, p2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 76
    :cond_2
    return-void
.end method

.method drawStairs(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;FFF)V
    .locals 10

    .line 49
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicStairs;->SOURCE:[Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicStairs$Stair;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_3

    aget-object v3, v0, v2

    invoke-virtual {v3, p2}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicStairs$Stair;->visible(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;)Z

    move-result v4

    if-eqz v4, :cond_2

    iget v4, v3, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicStairs$Stair;->x:I

    int-to-float v4, v4

    const/high16 v5, 0x3f000000    # 0.5f

    add-float/2addr v4, v5

    mul-float/2addr v4, p5

    add-float/2addr v4, p3

    iget v6, v3, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicStairs$Stair;->y:I

    rsub-int/lit8 v6, v6, 0xf

    int-to-float v6, v6

    add-float/2addr v6, v5

    mul-float/2addr v6, p5

    add-float/2addr v6, p4

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    const v7, -0xe7d7c8

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setColor(I)V

    const v5, 0x3e8f5c29    # 0.28f

    mul-float/2addr v5, p5

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v6, v5, v7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3, p2}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicStairs$Stair;->usable(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;)Z

    move-result v8

    if-eqz v8, :cond_0

    const v8, -0x516701

    goto :goto_1

    :cond_0
    const v8, -0x5c5653

    :goto_1
    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    const v8, 0x3d23d70a    # 0.04f

    mul-float/2addr v8, p5

    const/high16 v9, 0x3fc00000    # 1.5f

    invoke-static {v9, v8}, Ljava/lang/Math;->max(FF)F

    move-result v8

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v6, v5, v7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    const v7, 0x3ecccccd    # 0.4f

    mul-float/2addr v7, p5

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-boolean v3, v3, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicStairs$Stair;->up:Z

    if-eqz v3, :cond_1

    const-string v3, "U"

    goto :goto_2

    :cond_1
    const-string v3, "D"

    :goto_2
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v5}, Landroid/graphics/Paint;->getTextSize()F

    move-result v5

    const v7, 0x3eae147b    # 0.34f

    mul-float/2addr v5, v7

    add-float/2addr v6, v5

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v4, v6, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :cond_3
    return-void
.end method

.method public getBattleDexText()Ljava/lang/String;
    .locals 1

    .line 68
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->battleDex:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;

    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->battleDex:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;->rendered:Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method public getDrawAgeNanos()J
    .locals 2

    .line 81
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->ageNanos:J

    return-wide v0
.end method

.method public getMarkerTitle()Ljava/lang/String;
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->markerTitle:Ljava/lang/String;

    return-object v0
.end method

.method public getReadNanos()J
    .locals 2

    .line 81
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->readNanos:J

    return-wide v0
.end method

.method public getRemainingRewardName()Ljava/lang/String;
    .locals 1

    .line 77
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards;->remaining(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards$Reward;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards$Reward;->name:Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method public getRenderedFrames()J
    .locals 2

    .line 81
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->frames:J

    return-wide v0
.end method

.method public getSelectedPlaceName()Ljava/lang/String;
    .locals 3

    .line 71
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->selectedPlace:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->selectedPlace:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

    if-nez v0, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->level:I

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->x:I

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->y:I

    invoke-static {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces;->at(III)Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;

    move-result-object v0

    :goto_0
    if-nez v0, :cond_2

    const-string v0, ""

    goto :goto_1

    :cond_2
    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;->name:Ljava/lang/String;

    :goto_1
    return-object v0
.end method

.method public getVisiblePlaceCount()I
    .locals 6

    .line 70
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces;->SOURCE:[Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;

    array-length v2, v0

    move v3, v1

    :goto_0
    if-ge v1, v2, :cond_1

    aget-object v4, v0, v1

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

    invoke-virtual {v4, v5}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;->available(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;)Z

    move-result v4

    if-eqz v4, :cond_0

    add-int/lit8 v3, v3, 0x1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    move v1, v3

    :cond_2
    return v1
.end method

.method hasDedicatedMarker(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;II)Z
    .locals 7

    .line 40
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces;->SOURCE:[Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/4 v4, 0x1

    if-ge v3, v1, :cond_1

    aget-object v5, v0, v3

    iget v6, v5, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;->x:I

    if-ne v6, p2, :cond_0

    iget v6, v5, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;->y:I

    if-ne v6, p3, :cond_0

    invoke-virtual {v5, p1}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;->available(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;)Z

    move-result v5

    if-eqz v5, :cond_0

    return v4

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicStairs;->SOURCE:[Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicStairs$Stair;

    array-length v1, v0

    move v3, v2

    :goto_1
    if-ge v3, v1, :cond_3

    aget-object v5, v0, v3

    iget v6, v5, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicStairs$Stair;->x:I

    if-ne v6, p2, :cond_2

    iget v6, v5, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicStairs$Stair;->y:I

    if-ne v6, p3, :cond_2

    invoke-virtual {v5, p1}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicStairs$Stair;->visible(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;)Z

    move-result v5

    if-eqz v5, :cond_2

    return v4

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_3
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards;->remaining(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards$Reward;

    move-result-object p1

    if-eqz p1, :cond_4

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards$Reward;->x:I

    if-ne v0, p2, :cond_4

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards$Reward;->y:I

    if-ne p1, p3, :cond_4

    move v2, v4

    :cond_4
    return v2
.end method

.method public hasDetectedGame()Z
    .locals 1

    .line 81
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->detected:Z

    return v0
.end method

.method holdMarker(FF)V
    .locals 19

    .line 55
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

    if-nez v1, :cond_0

    return-void

    :cond_0
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->mapGeometry()[F

    move-result-object v2

    const/4 v3, 0x0

    aget v4, v2, v3

    const/4 v5, 0x1

    aget v6, v2, v5

    const/4 v7, 0x2

    aget v2, v2, v7

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

    invoke-static {v8}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards;->remaining(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards$Reward;

    move-result-object v8

    const-string v9, ", "

    const v10, 0x3eae147b    # 0.34f

    const/high16 v11, 0x41600000    # 14.0f

    const/high16 v12, 0x3f000000    # 0.5f

    if-eqz v8, :cond_4

    sub-float v13, p1, v6

    iget v14, v8, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards$Reward;->x:I

    int-to-float v14, v14

    add-float/2addr v14, v12

    mul-float/2addr v14, v4

    sub-float/2addr v13, v14

    float-to-double v13, v13

    sub-float v15, p2, v2

    iget v3, v8, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards$Reward;->y:I

    rsub-int/lit8 v3, v3, 0xf

    int-to-float v3, v3

    add-float/2addr v3, v12

    mul-float/2addr v3, v4

    sub-float/2addr v15, v3

    move/from16 v16, v6

    float-to-double v5, v15

    invoke-static {v13, v14, v5, v6}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v5

    mul-float v13, v4, v10

    mul-float v14, v1, v11

    invoke-static {v13, v14}, Ljava/lang/Math;->max(FF)F

    move-result v13

    float-to-double v13, v13

    cmpg-double v5, v5, v13

    if-gtz v5, :cond_5

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards$Reward;->name:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Hidden reward at "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v8, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards$Reward;->x:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v8, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards$Reward;->y:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".\n\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

    invoke-virtual {v8, v3}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards$Reward;->available(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;)Z

    move-result v3

    if-eqz v3, :cond_1

    const-string v3, "Available"

    goto :goto_0

    :cond_1
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->hasBackpackSpace()Z

    move-result v3

    if-eqz v3, :cond_2

    const-string v3, "Not currently available."

    goto :goto_0

    :cond_2
    const-string v3, "Your party needs a free backpack slot."

    :goto_0
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v8, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards$Reward;->item:I

    const/16 v4, 0xe7

    if-ne v3, v4, :cond_3

    const-string v3, "Hidden while any current party member holds the scroll. It becomes available again when no party member holds it."

    goto :goto_1

    :cond_3
    const-string v3, "Removed after the game grants the map. It can return when the game reloads this maze."

    :goto_1
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->showMarker(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_4
    move/from16 v16, v6

    .line 56
    :cond_5
    sget-object v5, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicStairs;->SOURCE:[Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicStairs$Stair;

    array-length v6, v5

    const/4 v8, 0x0

    :goto_2
    if-ge v8, v6, :cond_8

    aget-object v13, v5, v8

    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

    invoke-virtual {v13, v14}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicStairs$Stair;->visible(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;)Z

    move-result v14

    if-eqz v14, :cond_6

    sub-float v14, p1, v16

    iget v15, v13, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicStairs$Stair;->x:I

    int-to-float v15, v15

    add-float/2addr v15, v12

    mul-float/2addr v15, v4

    sub-float/2addr v14, v15

    float-to-double v14, v14

    sub-float v17, p2, v2

    iget v3, v13, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicStairs$Stair;->y:I

    rsub-int/lit8 v3, v3, 0xf

    int-to-float v3, v3

    add-float/2addr v3, v12

    mul-float/2addr v3, v4

    sub-float v3, v17, v3

    move/from16 v18, v8

    float-to-double v7, v3

    invoke-static {v14, v15, v7, v8}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v7

    mul-float v3, v4, v10

    mul-float v14, v1, v11

    invoke-static {v3, v14}, Ljava/lang/Math;->max(FF)F

    move-result v3

    float-to-double v14, v3

    cmpg-double v3, v7, v14

    if-gtz v3, :cond_7

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicStairs$Stair;->title()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicStairs$Stair;->detail()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->showMarker(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_6
    move/from16 v18, v8

    :cond_7
    add-int/lit8 v8, v18, 0x1

    const/4 v7, 0x2

    goto :goto_2

    .line 57
    :cond_8
    invoke-virtual/range {p0 .. p2}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->selectPlace(FF)V

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->selectedPlace:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;

    if-eqz v3, :cond_9

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->selectedPlace:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;->name:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Entrance at "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->selectedPlace:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;->x:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->selectedPlace:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;->y:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".\nFace "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->selectedPlace:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;->facing:I

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->faceName(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " to interact in the game."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->showMarker(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 58
    :cond_9
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->events:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents;

    if-eqz v3, :cond_b

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents;->events:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_a
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_b

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents$Event;

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

    invoke-virtual {v5, v6}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents$Event;->available(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;)Z

    move-result v6

    if-eqz v6, :cond_a

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

    iget v7, v5, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents$Event;->x:I

    iget v8, v5, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents$Event;->y:I

    invoke-virtual {v0, v6, v7, v8}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->hasDedicatedMarker(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;II)Z

    move-result v6

    if-nez v6, :cond_a

    sub-float v6, p1, v16

    iget v7, v5, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents$Event;->x:I

    int-to-float v7, v7

    add-float/2addr v7, v12

    mul-float/2addr v7, v4

    sub-float/2addr v6, v7

    float-to-double v6, v6

    sub-float v8, p2, v2

    iget v9, v5, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents$Event;->y:I

    rsub-int/lit8 v9, v9, 0xf

    int-to-float v9, v9

    add-float/2addr v9, v12

    mul-float/2addr v9, v4

    sub-float/2addr v8, v9

    float-to-double v8, v8

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v6

    mul-float v8, v4, v10

    mul-float v9, v1, v11

    invoke-static {v8, v9}, Ljava/lang/Math;->max(FF)F

    move-result v8

    float-to-double v8, v8

    cmpg-double v6, v6, v8

    if-gtz v6, :cond_a

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents$Event;->title()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents$Event;->detail()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->showMarker(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->selectedEvent:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents$Event;

    return-void

    .line 59
    :cond_b
    const v3, 0x3e99999a    # 0.3f

    mul-float/2addr v3, v4

    mul-float/2addr v1, v11

    invoke-static {v3, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const/4 v3, -0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_3
    const/16 v8, 0x10

    if-ge v5, v8, :cond_14

    const/4 v9, 0x0

    :goto_4
    if-ge v9, v8, :cond_13

    const/4 v10, 0x0

    :goto_5
    const/4 v11, 0x4

    if-ge v10, v11, :cond_12

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

    invoke-virtual {v11, v9, v5, v10}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->boundaryKind(III)I

    move-result v11

    const/4 v13, 0x2

    if-ne v11, v13, :cond_10

    const/high16 v11, -0x40800000    # -1.0f

    const/4 v13, 0x0

    const/high16 v14, 0x3f800000    # 1.0f

    const/4 v15, 0x1

    if-ne v10, v15, :cond_c

    move v8, v14

    goto :goto_6

    :cond_c
    const/4 v8, 0x3

    if-ne v10, v8, :cond_d

    move v8, v11

    goto :goto_6

    :cond_d
    move v8, v13

    :goto_6
    if-nez v10, :cond_e

    move v13, v11

    const/4 v11, 0x2

    goto :goto_7

    :cond_e
    const/4 v11, 0x2

    if-ne v10, v11, :cond_f

    move v13, v14

    :cond_f
    :goto_7
    int-to-float v14, v9

    add-float/2addr v14, v12

    const v17, 0x3ee66666    # 0.45f

    mul-float v8, v8, v17

    add-float/2addr v14, v8

    mul-float/2addr v14, v4

    add-float v8, v16, v14

    int-to-float v14, v5

    add-float/2addr v14, v12

    mul-float v13, v13, v17

    add-float/2addr v14, v13

    mul-float/2addr v14, v4

    add-float/2addr v14, v2

    sub-float v8, p1, v8

    float-to-double v11, v8

    sub-float v8, p2, v14

    float-to-double v13, v8

    invoke-static {v11, v12, v13, v14}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v11

    double-to-float v8, v11

    cmpg-float v11, v8, v1

    if-gez v11, :cond_11

    move v6, v5

    move v1, v8

    move v3, v9

    move v7, v10

    goto :goto_8

    :cond_10
    const/4 v15, 0x1

    :cond_11
    :goto_8
    add-int/lit8 v10, v10, 0x1

    const/16 v8, 0x10

    const/high16 v12, 0x3f000000    # 0.5f

    goto :goto_5

    :cond_12
    const/4 v15, 0x1

    add-int/lit8 v9, v9, 0x1

    const/16 v8, 0x10

    const/high16 v12, 0x3f000000    # 0.5f

    goto :goto_4

    :cond_13
    const/4 v15, 0x1

    add-int/lit8 v5, v5, 0x1

    const/high16 v12, 0x3f000000    # 0.5f

    goto :goto_3

    .line 60
    :cond_14
    if-ltz v3, :cond_15

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

    invoke-virtual {v0, v1, v3, v6, v7}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->doorInfo(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;III)Ljava/lang/String;

    move-result-object v1

    const-string v2, "Door"

    invoke-virtual {v0, v2, v1}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->showMarker(Ljava/lang/String;Ljava/lang/String;)V

    iput v3, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->doorX:I

    iput v6, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->doorY:I

    iput v7, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->doorFace:I

    .line 61
    :cond_15
    return-void
.end method

.method public hudTelemetry()Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;
    .locals 7

    .line 84
    new-instance v6, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->message:Ljava/lang/String;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

    if-nez v0, :cond_0

    const-string v0, "Might & Magic"

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->name()Ljava/lang/String;

    move-result-object v0

    :goto_0
    move-object v2, v0

    const/4 v0, 0x0

    new-array v4, v0, [Z

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v5

    const-string v3, ""

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[ZLjava/util/List;)V

    return-object v6
.end method

.method public isBattleDexShowing()Z
    .locals 1

    .line 67
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->battleDex:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->battleDex:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isMarkerPopupShowing()Z
    .locals 1

    .line 66
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->markerDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->markerDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isRemainingRewardAvailable()Z
    .locals 2

    .line 78
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards;->remaining(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards$Reward;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards$Reward;->available(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method synthetic lambda$onAttachedToWindow$0$com-chimeragaming-pixelnavigator-games-mightmagic-MightMagicTrackingView(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$Session;)V
    .locals 0

    .line 22
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->poll(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$Session;)V

    return-void
.end method

.method synthetic lambda$onAttachedToWindow$1$com-chimeragaming-pixelnavigator-games-mightmagic-MightMagicTrackingView(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$Session;)V
    .locals 9

    .line 22
    :try_start_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v1, "shared/might_and_magic_nes/events.bin"

    invoke-virtual {v0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents;->read(Ljava/io/InputStream;)Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents;

    move-result-object v1

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->events:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_0

    :try_start_2
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    :cond_0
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

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$Session;->client:Ljava/lang/Object;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$Session;->client:Ljava/lang/Object;

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;-><init>(Ljava/lang/Object;)V

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$Session;)V

    sget-object v8, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x1

    invoke-interface/range {v2 .. v8}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    :catchall_0
    move-exception v1

    if-eqz v0, :cond_1

    :try_start_3
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw v1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception v0

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$Session;->close()V

    :goto_1
    return-void
.end method

.method synthetic lambda$poll$2$com-chimeragaming-pixelnavigator-games-mightmagic-MightMagicTrackingView(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$Session;Ljava/lang/String;)V
    .locals 1

    .line 23
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$Session;

    if-ne v0, p1, :cond_0

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->invalidate()V

    :cond_0
    return-void
.end method

.method synthetic lambda$poll$3$com-chimeragaming-pixelnavigator-games-mightmagic-MightMagicTrackingView(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$Session;)V
    .locals 4

    .line 23
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$Session;->posted:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$Session;

    if-ne v0, p1, :cond_0

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

    if-eqz v0, :cond_0

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->apply(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;)V

    iget-wide v0, p1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$Session;->read:J

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->readNanos:J

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iget-wide v2, p1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$Session;->sampled:J

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->ageNanos:J

    :cond_0
    return-void
.end method

.method mapGeometry()[F
    .locals 6

    .line 26
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->configureMapArea()V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->mapArea:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->mapArea:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const v1, 0x3f7ae148    # 0.98f

    mul-float/2addr v0, v1

    const/high16 v1, 0x41800000    # 16.0f

    div-float/2addr v0, v1

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->zoom:F

    mul-float/2addr v0, v2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->mapArea:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->mapArea:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    mul-float/2addr v1, v0

    sub-float/2addr v3, v1

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    add-float/2addr v2, v3

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->mapArea:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->mapArea:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    sub-float/2addr v5, v1

    div-float/2addr v5, v4

    add-float/2addr v3, v5

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->zoom:F

    const/high16 v4, 0x3f800000    # 1.0f

    cmpl-float v1, v1, v4

    if-lez v1, :cond_0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->mapArea:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->x:I

    int-to-float v2, v2

    const/high16 v3, 0x3f000000    # 0.5f

    add-float/2addr v2, v3

    mul-float/2addr v2, v0

    sub-float v2, v1, v2

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->mapArea:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->y:I

    rsub-int/lit8 v4, v4, 0xf

    int-to-float v4, v4

    add-float/2addr v4, v3

    mul-float/2addr v4, v0

    sub-float v3, v1, v4

    :cond_0
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->panX:F

    add-float/2addr v2, v1

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->panY:F

    add-float/2addr v3, v1

    const/4 v1, 0x3

    new-array v1, v1, [F

    const/4 v4, 0x0

    aput v0, v1, v4

    const/4 v0, 0x1

    aput v2, v1, v0

    const/4 v0, 0x2

    aput v3, v1, v0

    return-object v1
.end method

.method protected onAttachedToWindow()V
    .locals 3

    .line 22
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$Session;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$Session;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$Session;

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, v0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$$ExternalSyntheticLambda3;-><init>(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$Session;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onCompanionSettingsChanged()V
    .locals 0

    .line 84
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->invalidate()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 83
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->dismissPanels()V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$Session;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$Session;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$Session;->close()V

    :cond_0
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 26

    .line 27
    move-object/from16 v10, p0

    move-object/from16 v11, p1

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

    if-nez v0, :cond_0

    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->waitingArt:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    invoke-virtual {v0, v11, v10}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->draw(Landroid/graphics/Canvas;Landroid/view/View;)V

    return-void

    :cond_0
    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->mapFrame:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Frame;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->getWidth()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->getHeight()I

    move-result v2

    const/4 v12, 0x0

    invoke-virtual {v0, v12, v12, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Frame;->setBounds(IIII)V

    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->mapFrame:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Frame;

    invoke-virtual {v0, v11}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Frame;->draw(Landroid/graphics/Canvas;)V

    iget-object v13, v10, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

    iget-boolean v0, v13, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->battle:Z

    const/high16 v1, 0x41800000    # 16.0f

    if-nez v0, :cond_10

    const-string v0, "Battle"

    iget-object v2, v10, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->message:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    move-object v6, v11

    goto/16 :goto_a

    :cond_1
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->configureMapArea()V

    invoke-virtual {v10, v11, v13}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->drawMapLegend(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;)V

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->mapGeometry()[F

    move-result-object v0

    aget v14, v0, v12

    const/4 v15, 0x1

    aget v16, v0, v15

    const/4 v9, 0x2

    aget v17, v0, v9

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->mapArea:Landroid/graphics/RectF;

    invoke-virtual {v11, v0}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    .line 28
    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    const v2, -0xe7d7c8

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    mul-float/2addr v1, v14

    add-float v3, v16, v1

    add-float v4, v17, v1

    iget-object v5, v10, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move/from16 v1, v16

    move/from16 v2, v17

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    const v8, -0x191c2c

    invoke-virtual {v0, v8}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    const v1, 0x3d3851ec    # 0.045f

    mul-float/2addr v1, v14

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static {v7, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 29
    move v6, v12

    :goto_0
    const/16 v5, 0x10

    if-ge v6, v5, :cond_b

    move v4, v12

    :goto_1
    if-ge v4, v5, :cond_a

    .line 30
    invoke-virtual {v13, v12, v4, v6}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->cell(III)I

    move-result v18

    int-to-float v0, v4

    mul-float/2addr v0, v14

    add-float v19, v16, v0

    int-to-float v0, v6

    mul-float/2addr v0, v14

    add-float v20, v17, v0

    .line 31
    and-int/lit8 v0, v18, 0x8

    if-eqz v0, :cond_3

    add-float v21, v19, v14

    add-int/lit8 v0, v6, 0xf

    rem-int/2addr v0, v5

    invoke-virtual {v13, v12, v4, v0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->cell(III)I

    move-result v0

    and-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_2

    move/from16 v22, v15

    goto :goto_2

    :cond_2
    move/from16 v22, v12

    :goto_2
    const/16 v23, 0x0

    const/16 v24, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, v19

    move/from16 v3, v20

    move v15, v4

    move/from16 v4, v21

    move/from16 v21, v5

    move/from16 v5, v20

    move/from16 v25, v6

    move/from16 v6, v22

    move/from16 v7, v23

    move/from16 v8, v24

    move v9, v14

    invoke-virtual/range {v0 .. v9}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->boundary(Landroid/graphics/Canvas;FFFFZIIF)V

    goto :goto_3

    :cond_3
    move v15, v4

    move/from16 v21, v5

    move/from16 v25, v6

    .line 32
    :goto_3
    and-int/lit8 v0, v18, 0x2

    if-eqz v0, :cond_5

    add-float v5, v20, v14

    add-int/lit8 v4, v15, 0xf

    rem-int/lit8 v4, v4, 0x10

    move/from16 v9, v25

    invoke-virtual {v13, v12, v4, v9}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->cell(III)I

    move-result v0

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-eqz v0, :cond_4

    const/4 v6, 0x1

    goto :goto_4

    :cond_4
    move v6, v12

    :goto_4
    const/4 v7, 0x1

    const/4 v8, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, v19

    move/from16 v3, v20

    move/from16 v4, v19

    move v11, v9

    move v9, v14

    invoke-virtual/range {v0 .. v9}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->boundary(Landroid/graphics/Canvas;FFFFZIIF)V

    goto :goto_5

    :cond_5
    move/from16 v11, v25

    .line 33
    :goto_5
    and-int/lit8 v0, v18, 0x1

    if-eqz v0, :cond_7

    add-float v4, v19, v14

    add-float v5, v20, v14

    add-int/lit8 v0, v15, 0x1

    rem-int/lit8 v0, v0, 0x10

    invoke-virtual {v13, v12, v0, v11}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->cell(III)I

    move-result v0

    const/4 v9, 0x2

    and-int/2addr v0, v9

    if-eqz v0, :cond_6

    const/4 v6, 0x1

    goto :goto_6

    :cond_6
    move v6, v12

    :goto_6
    const/4 v7, -0x1

    const/4 v8, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v4

    move/from16 v3, v20

    move v9, v14

    invoke-virtual/range {v0 .. v9}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->boundary(Landroid/graphics/Canvas;FFFFZIIF)V

    .line 34
    :cond_7
    and-int/lit8 v0, v18, 0x4

    if-eqz v0, :cond_9

    add-float v5, v20, v14

    add-float v4, v19, v14

    add-int/lit8 v6, v11, 0x1

    rem-int/lit8 v6, v6, 0x10

    invoke-virtual {v13, v12, v15, v6}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->cell(III)I

    move-result v0

    and-int/lit8 v0, v0, 0x8

    if-eqz v0, :cond_8

    const/4 v6, 0x1

    goto :goto_7

    :cond_8
    move v6, v12

    :goto_7
    const/4 v7, 0x0

    const/4 v8, -0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, v19

    move v3, v5

    move v9, v14

    invoke-virtual/range {v0 .. v9}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->boundary(Landroid/graphics/Canvas;FFFFZIIF)V

    .line 29
    :cond_9
    add-int/lit8 v4, v15, 0x1

    move v6, v11

    move/from16 v5, v21

    const/high16 v7, 0x3f800000    # 1.0f

    const v8, -0x191c2c

    const/4 v9, 0x2

    const/4 v15, 0x1

    move-object/from16 v11, p1

    goto/16 :goto_1

    :cond_a
    move v11, v6

    add-int/lit8 v6, v11, 0x1

    move-object/from16 v11, p1

    const/high16 v7, 0x3f800000    # 1.0f

    const v8, -0x191c2c

    const/4 v9, 0x2

    const/4 v15, 0x1

    goto/16 :goto_0

    .line 36
    :cond_b
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v13

    move/from16 v3, v16

    move/from16 v4, v17

    move v5, v14

    invoke-virtual/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->drawEvents(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;FFF)V

    invoke-virtual/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->drawDoors(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;FFF)V

    invoke-virtual/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->drawPlaces(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;FFF)V

    invoke-virtual/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->drawStairs(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;FFF)V

    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 37
    iget v0, v13, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->x:I

    int-to-float v0, v0

    const/high16 v1, 0x3f000000    # 0.5f

    add-float/2addr v0, v1

    mul-float/2addr v0, v14

    add-float v0, v16, v0

    iget v2, v13, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->y:I

    rsub-int/lit8 v2, v2, 0xf

    int-to-float v2, v2

    add-float/2addr v2, v1

    mul-float/2addr v2, v14

    add-float v2, v17, v2

    const/high16 v1, 0x3e800000    # 0.25f

    mul-float/2addr v1, v14

    iget-object v3, v10, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v4, -0x1000000

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    const v3, 0x3d23d70a    # 0.04f

    mul-float/2addr v3, v14

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    add-float/2addr v3, v1

    iget-object v5, v10, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v6, p1

    invoke-virtual {v6, v0, v2, v3, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v3, v10, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    const v5, -0x999923

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v3, v10, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v6, v0, v2, v1, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget v3, v13, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->facing:I

    const/high16 v7, -0x40800000    # -1.0f

    const/4 v5, 0x0

    if-nez v3, :cond_c

    move v3, v4

    goto :goto_8

    :cond_c
    iget v3, v13, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->facing:I

    const/4 v8, 0x1

    if-ne v3, v8, :cond_d

    move v3, v7

    goto :goto_8

    :cond_d
    move v3, v5

    :goto_8
    iget v8, v13, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->facing:I

    const/4 v9, 0x2

    if-ne v8, v9, :cond_e

    move v7, v4

    goto :goto_9

    :cond_e
    iget v4, v13, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->facing:I

    const/4 v8, 0x3

    if-ne v4, v8, :cond_f

    goto :goto_9

    :cond_f
    move v7, v5

    :goto_9
    iget-object v4, v10, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->direction:Landroid/graphics/Path;

    invoke-virtual {v4}, Landroid/graphics/Path;->reset()V

    iget-object v4, v10, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->direction:Landroid/graphics/Path;

    mul-float/2addr v3, v1

    const v5, 0x3fd9999a    # 1.7f

    mul-float v8, v3, v5

    add-float/2addr v8, v0

    mul-float/2addr v7, v1

    mul-float/2addr v5, v7

    add-float/2addr v5, v2

    invoke-virtual {v4, v8, v5}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v1, v10, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->direction:Landroid/graphics/Path;

    const v4, 0x3f333333    # 0.7f

    mul-float/2addr v7, v4

    sub-float v5, v0, v7

    mul-float/2addr v3, v4

    add-float v4, v2, v3

    invoke-virtual {v1, v5, v4}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v1, v10, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->direction:Landroid/graphics/Path;

    add-float/2addr v0, v7

    sub-float/2addr v2, v3

    invoke-virtual {v1, v0, v2}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->direction:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    const v1, -0x191c2c

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->direction:Landroid/graphics/Path;

    iget-object v1, v10, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v6, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v13

    move/from16 v3, v16

    move/from16 v4, v17

    move v5, v14

    invoke-virtual/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->drawReward(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;FFF)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    iget-wide v0, v10, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->frames:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, v10, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->frames:J

    .line 38
    return-void

    .line 27
    :cond_10
    move-object v6, v11

    :goto_a
    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    const v2, -0x2b2116

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v2, v1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    const/high16 v0, 0x42b40000    # 90.0f

    iget-object v1, v10, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->paint:Landroid/graphics/Paint;

    const-string v2, "Reading battle data..."

    const/high16 v3, 0x42700000    # 60.0f

    invoke-virtual {v6, v2, v3, v0, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 82
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->gestures:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->performClick()Z

    :cond_0
    return v0
.end method

.method openBattleDex()V
    .locals 2

    .line 54
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->encounter:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->markerDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->markerDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->battleDex:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->battleDex:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_2

    return-void

    :cond_2
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

    invoke-direct {v0, p0, v1}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;-><init>(Landroid/view/View;Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->battleDex:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;

    :cond_3
    :goto_0
    return-void
.end method

.method public performClick()Z
    .locals 1

    .line 82
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    const/4 v0, 0x1

    return v0
.end method

.method poll(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$Session;)V
    .locals 6

    .line 23
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$Session;

    if-ne v0, p1, :cond_4

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->isShown()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->readNative()Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

    move-result-object v2

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    if-nez v2, :cond_2

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->status:Ljava/lang/String;

    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->detected:Z

    if-eqz v1, :cond_1

    const-string v1, "Battle"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->message:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$Session;Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->post(Ljava/lang/Runnable;)Z

    :cond_1
    return-void

    :cond_2
    iget-boolean v5, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->detected:Z

    if-nez v5, :cond_3

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    iput-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

    sub-long v0, v3, v0

    iput-wide v0, p1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$Session;->read:J

    iput-wide v3, p1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$Session;->sampled:J

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$Session;->posted:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_4

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$$ExternalSyntheticLambda2;-><init>(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView$Session;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->post(Ljava/lang/Runnable;)Z

    :cond_4
    :goto_0
    return-void
.end method

.method selectPlace(FF)V
    .locals 16

    .line 53
    move-object/from16 v0, p0

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->selectedPlace:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

    if-eqz v1, :cond_5

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->mapGeometry()[F

    move-result-object v1

    const/4 v2, 0x0

    aget v3, v1, v2

    const/4 v4, 0x1

    aget v5, v1, v4

    const/4 v6, 0x2

    aget v1, v1, v6

    sget-object v7, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces;->SOURCE:[Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;

    array-length v8, v7

    :goto_0
    if-ge v2, v8, :cond_5

    aget-object v9, v7, v2

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

    invoke-virtual {v9, v10}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;->available(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;)Z

    move-result v10

    if-eqz v10, :cond_4

    iget v10, v9, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;->facing:I

    const/high16 v11, -0x40800000    # -1.0f

    const/4 v12, 0x0

    const/high16 v13, 0x3f800000    # 1.0f

    if-ne v10, v4, :cond_0

    move v10, v13

    goto :goto_1

    :cond_0
    iget v10, v9, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;->facing:I

    const/4 v14, 0x3

    if-ne v10, v14, :cond_1

    move v10, v11

    goto :goto_1

    :cond_1
    move v10, v12

    :goto_1
    iget v14, v9, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;->facing:I

    if-nez v14, :cond_2

    goto :goto_2

    :cond_2
    iget v11, v9, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;->facing:I

    if-ne v11, v6, :cond_3

    move v11, v13

    goto :goto_2

    :cond_3
    move v11, v12

    :goto_2
    iget v12, v9, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;->x:I

    int-to-float v12, v12

    const/high16 v13, 0x3f000000    # 0.5f

    add-float/2addr v12, v13

    const v14, 0x3ea3d70a    # 0.32f

    mul-float/2addr v10, v14

    add-float/2addr v12, v10

    mul-float/2addr v12, v3

    add-float/2addr v12, v5

    iget v10, v9, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;->y:I

    rsub-int/lit8 v10, v10, 0xf

    int-to-float v10, v10

    add-float/2addr v10, v13

    mul-float/2addr v11, v14

    add-float/2addr v10, v11

    mul-float/2addr v10, v3

    add-float/2addr v10, v1

    const v11, 0x3eae147b    # 0.34f

    mul-float/2addr v11, v3

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v13

    invoke-virtual {v13}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v13

    iget v13, v13, Landroid/util/DisplayMetrics;->density:F

    const/high16 v14, 0x41400000    # 12.0f

    mul-float/2addr v13, v14

    invoke-static {v11, v13}, Ljava/lang/Math;->max(FF)F

    move-result v11

    sub-float v12, p1, v12

    float-to-double v12, v12

    sub-float v10, p2, v10

    float-to-double v14, v10

    invoke-static {v12, v13, v14, v15}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v12

    float-to-double v10, v11

    cmpg-double v10, v12, v10

    if-gtz v10, :cond_4

    iput-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->selectedPlace:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;

    goto :goto_3

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_5
    :goto_3
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->invalidate()V

    return-void
.end method

.method public setHudEmbedded(Z)V
    .locals 0

    .line 84
    return-void
.end method

.method showMarker(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 64
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->markerDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->markerDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    :cond_0
    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->doorX:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->selectedEvent:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents$Event;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->markerTitle:Ljava/lang/String;

    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string p2, "Close"

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->markerDialog:Landroid/app/AlertDialog;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->markerDialog:Landroid/app/AlertDialog;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/PopupTheme;->show(Landroid/app/Dialog;)V

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicTrackingView;->performHapticFeedback(I)Z

    return-void
.end method
