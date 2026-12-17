.class public final Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;
.super Landroid/view/View;
.source "BardsTaleTrackingView.java"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView$Session;
    }
.end annotation


# instance fields
.field volatile active:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView$Session;

.field ageNanos:J

.field battleDex:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex;

.field current:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;

.field dashCell:F

.field volatile detected:Z

.field final direction:Landroid/graphics/Path;

.field frames:J

.field final gestures:Landroid/view/GestureDetector;

.field legendFits:Z

.field final mapArea:Landroid/graphics/RectF;

.field final mapFrame:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Frame;

.field markerDialog:Landroid/app/AlertDialog;

.field markerTitle:Ljava/lang/String;

.field message:Ljava/lang/String;

.field oneWay:Landroid/graphics/PathEffect;

.field final paint:Landroid/graphics/Paint;

.field panX:F

.field panY:F

.field final pinch:Landroid/view/ScaleGestureDetector;

.field readNanos:J

.field selectedDoorFace:I

.field selectedDoorX:I

.field selectedDoorY:I

.field selectedEvent:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

.field selectedInformation:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleInformation$Info;

.field selectedReward:Z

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

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->direction:Landroid/graphics/Path;

    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->dashCell:F

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->mapArea:Landroid/graphics/RectF;

    .line 16
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->zoom:F

    const-string v0, "Waiting for The Bard\'s Tale"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->message:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->markerTitle:Ljava/lang/String;

    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->selectedDoorX:I

    .line 18
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Frame;

    invoke-direct {v1, p1}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Frame;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->mapFrame:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Frame;

    const/high16 v1, -0x1000000

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->setBackgroundColor(I)V

    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    const-string v3, "shared/bards_tale_nes/waiting.png"

    invoke-direct {v2, p1, v3, v1, v0}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    iput-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->waitingArt:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    .line 19
    new-instance v0, Landroid/view/GestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView$1;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->gestures:Landroid/view/GestureDetector;

    .line 20
    new-instance v0, Landroid/view/ScaleGestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView$2;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView$2;-><init>(Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    .line 21
    return-void
.end method

.method public static configureReadiness(Landroid/view/View;Landroid/widget/TextView;)V
    .locals 1

    .line 106
    instance-of v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;

    if-eqz v0, :cond_0

    check-cast p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->waitingArt:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    invoke-virtual {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->configureReadiness(Landroid/view/View;Landroid/widget/TextView;)V

    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->waitingArt:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    const-string p1, ""

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->updateReadiness(Ljava/lang/String;)V

    :cond_0
    return-void
.end method


# virtual methods
.method apply(Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;)V
    .locals 3

    .line 24
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->level:I

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->level:I

    if-eq v0, v1, :cond_1

    :cond_0
    const/4 v0, 0x0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->panY:F

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->panX:F

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->dismissMarker()V

    :cond_1
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->detected:Z

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->battleDex:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->battleDex:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex;->update(Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;)V

    :cond_2
    iget-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->battle:Z

    if-eqz v0, :cond_3

    const-string v0, "Battle"

    goto :goto_0

    :cond_3
    const-string v0, "Live"

    :goto_0
    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->message:Ljava/lang/String;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->waitingArt:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    const-string v1, ""

    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->updateReadiness(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->markerDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->markerDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_8

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->selectedReward:Z

    if-eqz v0, :cond_5

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards;->remaining(Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;

    move-result-object v0

    if-nez v0, :cond_4

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->dismissMarker()V

    goto :goto_2

    :cond_4
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->markerDialog:Landroid/app/AlertDialog;

    invoke-virtual {p0, v0, p1}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->rewardInfo(Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog;->setMessage(Ljava/lang/CharSequence;)V

    goto :goto_2

    :cond_5
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->selectedEvent:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->selectedEvent:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;->available(Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;)Z

    move-result v0

    if-nez v0, :cond_6

    :goto_1
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->dismissMarker()V

    goto :goto_2

    :cond_6
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->selectedInformation:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleInformation$Info;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->selectedInformation:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleInformation$Info;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleInformation$Info;->available(Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;)Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_1

    :cond_7
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->selectedDoorX:I

    if-ltz v0, :cond_8

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->selectedDoorX:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->selectedDoorY:I

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->selectedDoorFace:I

    invoke-virtual {p1, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->townEntrance(III)Z

    move-result v0

    if-nez v0, :cond_8

    goto :goto_1

    :cond_8
    :goto_2
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->invalidate()V

    iget-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->battle:Z

    if-eqz v0, :cond_9

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->encounter:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle;

    if-eqz v0, :cond_9

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->encounter:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle;->groups:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_9

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->openBattleDex()V

    :cond_9
    return-void
.end method

.method boundary(Landroid/graphics/Canvas;FFFFZIIF)V
    .locals 10

    .line 103
    move-object v0, p0

    if-nez p6, :cond_0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->oneWay:Landroid/graphics/PathEffect;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    :cond_0
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    move-object v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    move v7, p5

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 104
    if-nez p6, :cond_1

    add-float v1, p2, p4

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    add-float v3, p3, p5

    div-float/2addr v3, v2

    const v2, 0x3df5c28f    # 0.12f

    mul-float v2, v2, p9

    move/from16 v4, p7

    int-to-float v4, v4

    mul-float/2addr v4, v2

    sub-float v5, v1, v4

    move/from16 v6, p8

    int-to-float v6, v6

    mul-float/2addr v6, v2

    sub-float v2, v3, v6

    add-float v7, v1, v4

    add-float v8, v3, v6

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    move-object p2, p1

    move p3, v5

    move p4, v2

    move p5, v7

    move/from16 p6, v8

    move-object/from16 p7, v9

    invoke-virtual/range {p2 .. p7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    sub-float v2, v1, v6

    add-float v5, v3, v4

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    move p3, v7

    move p4, v8

    move p5, v2

    move/from16 p6, v5

    move-object/from16 p7, v9

    invoke-virtual/range {p2 .. p7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float/2addr v1, v6

    sub-float v2, v3, v4

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    move p2, v7

    move p3, v8

    move p4, v1

    move p5, v2

    move-object/from16 p6, v3

    invoke-virtual/range {p1 .. p6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 105
    :cond_1
    return-void
.end method

.method configureMapArea()V
    .locals 9

    .line 44
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->getResources()Landroid/content/res/Resources;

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

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->getWidth()I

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

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->getHeight()I

    move-result v6

    int-to-float v6, v6

    const/high16 v7, 0x42700000    # 60.0f

    mul-float/2addr v7, v0

    const/high16 v8, 0x430c0000    # 140.0f

    invoke-static {v8, v7}, Ljava/lang/Math;->max(FF)F

    move-result v7

    sub-float/2addr v6, v7

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->getWidth()I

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

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->getDisplay()Landroid/view/Display;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->getDisplay()Landroid/view/Display;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Display;->getDisplayId()I

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v1, v0

    div-float/2addr v1, v4

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v2, v1

    sub-float v1, v2, v0

    :goto_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->mapArea:Landroid/graphics/RectF;

    add-float v4, v1, v0

    add-float/2addr v0, v3

    invoke-virtual {v2, v1, v3, v4, v0}, Landroid/graphics/RectF;->set(FFFF)V

    return-void
.end method

.method public dismissMarker()V
    .locals 1

    .line 93
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->markerDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->markerDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->selectedReward:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->selectedEvent:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->selectedInformation:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleInformation$Info;

    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->selectedDoorX:I

    return-void
.end method

.method public dismissPanels()V
    .locals 1

    .line 63
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->dismissMarker()V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->battleDex:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->battleDex:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex;->close()V

    :cond_0
    return-void
.end method

.method drawEntrances(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;FFF)V
    .locals 24

    .line 65
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    const v2, 0x3d3851ec    # 0.045f

    mul-float v2, v2, p5

    const/high16 v3, 0x3fc00000    # 1.5f

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    const v2, -0xb32601

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 66
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/16 v3, 0x10

    if-ge v2, v3, :cond_7

    move v4, v1

    :goto_1
    if-ge v4, v3, :cond_6

    move v5, v1

    :goto_2
    const/4 v6, 0x4

    if-ge v5, v6, :cond_5

    move-object/from16 v6, p2

    invoke-virtual {v6, v4, v2, v5}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->townEntrance(III)Z

    move-result v7

    if-eqz v7, :cond_4

    .line 67
    const/high16 v7, -0x40800000    # -1.0f

    const/4 v8, 0x0

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v10, 0x1

    if-nez v5, :cond_0

    move v11, v9

    goto :goto_3

    :cond_0
    if-ne v5, v10, :cond_1

    move v11, v7

    goto :goto_3

    :cond_1
    move v11, v8

    :goto_3
    const/4 v12, 0x2

    if-ne v5, v12, :cond_2

    move v7, v9

    goto :goto_4

    :cond_2
    const/4 v9, 0x3

    if-ne v5, v9, :cond_3

    goto :goto_4

    :cond_3
    move v7, v8

    :goto_4
    int-to-float v8, v4

    const/high16 v9, 0x3f000000    # 0.5f

    add-float/2addr v8, v9

    mul-float v12, v11, v9

    add-float/2addr v8, v12

    mul-float v8, v8, p5

    add-float v8, p3, v8

    int-to-float v12, v2

    add-float/2addr v12, v9

    mul-float/2addr v9, v7

    add-float/2addr v12, v9

    mul-float v12, v12, p5

    add-float v9, p4, v12

    const v12, 0x3e6147ae    # 0.22f

    mul-float v12, v12, p5

    .line 68
    mul-float v13, v7, v12

    sub-float v15, v8, v13

    mul-float v14, v11, v12

    sub-float v16, v9, v14

    add-float v17, v8, v13

    add-float v18, v9, v14

    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v14, p1

    move-object/from16 v19, v13

    invoke-virtual/range {v14 .. v19}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const/4 v13, -0x1

    :goto_5
    if-gt v13, v10, :cond_4

    int-to-float v14, v13

    mul-float v15, v14, v7

    mul-float/2addr v15, v12

    add-float/2addr v15, v8

    mul-float v16, v11, p5

    const v17, 0x3da3d70a    # 0.08f

    mul-float v16, v16, v17

    sub-float v19, v15, v16

    mul-float/2addr v14, v11

    mul-float/2addr v14, v12

    add-float/2addr v14, v9

    mul-float v18, v7, p5

    mul-float v18, v18, v17

    sub-float v20, v14, v18

    add-float v21, v15, v16

    add-float v22, v14, v18

    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v18, p1

    move-object/from16 v23, v14

    invoke-virtual/range {v18 .. v23}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v13, v13, 0x2

    goto :goto_5

    .line 66
    :cond_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_5
    move-object/from16 v6, p2

    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_1

    :cond_6
    move-object/from16 v6, p2

    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 69
    :cond_7
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 70
    return-void
.end method

.method drawEvents(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;FFF)V
    .locals 14

    .line 75
    move-object v0, p0

    move-object v1, p1

    invoke-static/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards;->remaining(Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;

    move-result-object v2

    .line 76
    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents;->SOURCE:[Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    array-length v4, v3

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v4, :cond_5

    aget-object v6, v3, v5

    move-object/from16 v7, p2

    invoke-virtual {v6, v7}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;->available(Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;)Z

    move-result v8

    if-eqz v8, :cond_4

    if-eqz v2, :cond_0

    iget v8, v2, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;->x:I

    iget v9, v6, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;->x:I

    if-ne v8, v9, :cond_0

    iget v8, v2, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;->y:I

    iget v9, v6, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;->y:I

    if-eq v8, v9, :cond_4

    :cond_0
    iget v8, v6, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;->x:I

    int-to-float v8, v8

    const/high16 v9, 0x3f000000    # 0.5f

    add-float/2addr v8, v9

    mul-float v8, v8, p5

    add-float v8, p3, v8

    iget v10, v6, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;->y:I

    int-to-float v10, v10

    add-float/2addr v10, v9

    mul-float v10, v10, p5

    add-float v9, p4, v10

    const v10, 0x3e8a3d71    # 0.27f

    mul-float v10, v10, p5

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v12, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    const v12, -0xe7d7c8

    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v8, v9, v10, v11}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v12, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    iget-object v12, v6, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;->kind:Ljava/lang/String;

    const-string v13, "encounter"

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_1

    const/16 v12, -0x40b0

    goto :goto_1

    :cond_1
    iget-object v12, v6, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;->kind:Ljava/lang/String;

    const-string v13, "teleport"

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_2

    const v12, -0x394201

    goto :goto_1

    :cond_2
    const v12, -0xb32601

    :goto_1
    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    const v12, 0x3d23d70a    # 0.04f

    mul-float v12, v12, p5

    const/high16 v13, 0x3fc00000    # 1.5f

    invoke-static {v13, v12}, Ljava/lang/Math;->max(FF)F

    move-result v12

    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v8, v9, v10, v11}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v11, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v10, v11}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v11, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v10, v11}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    iget-object v11, v6, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;->code:Ljava/lang/String;

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v11

    const/4 v12, 0x1

    if-le v11, v12, :cond_3

    const v11, 0x3ea3d70a    # 0.32f

    goto :goto_2

    :cond_3
    const v11, 0x3ecccccd    # 0.4f

    :goto_2
    mul-float v11, v11, p5

    invoke-virtual {v10, v11}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;->code:Ljava/lang/String;

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v10}, Landroid/graphics/Paint;->getTextSize()F

    move-result v10

    const v11, 0x3eae147b    # 0.34f

    mul-float/2addr v10, v11

    add-float/2addr v9, v10

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v6, v8, v9, v10}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v6, v8}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    :cond_4
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    .line 77
    :cond_5
    return-void
.end method

.method drawInformation(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;FFF)V
    .locals 10

    .line 79
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleInformation;->SOURCE:[Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleInformation$Info;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-virtual {v3, p2}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleInformation$Info;->available(Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;)Z

    move-result v4

    if-eqz v4, :cond_0

    iget v4, v3, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleInformation$Info;->x:I

    int-to-float v4, v4

    const/high16 v5, 0x3f000000    # 0.5f

    add-float/2addr v4, v5

    mul-float/2addr v4, p5

    add-float/2addr v4, p3

    iget v6, v3, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleInformation$Info;->y:I

    int-to-float v6, v6

    add-float/2addr v6, v5

    mul-float/2addr v6, p5

    add-float/2addr v6, p4

    const v5, 0x3e8a3d71    # 0.27f

    mul-float/2addr v5, p5

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    const v8, -0xe7d7c8

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v6, v5, v7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    const v8, -0x394201

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    const v8, 0x3d23d70a    # 0.04f

    mul-float/2addr v8, p5

    const/high16 v9, 0x3fc00000    # 1.5f

    invoke-static {v9, v8}, Ljava/lang/Math;->max(FF)F

    move-result v8

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v6, v5, v7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    const v7, 0x3ec28f5c    # 0.38f

    mul-float/2addr v7, p5

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleInformation$Info;->code:Ljava/lang/String;

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v5}, Landroid/graphics/Paint;->getTextSize()F

    move-result v5

    const v7, 0x3eae147b    # 0.34f

    mul-float/2addr v5, v7

    add-float/2addr v6, v5

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v4, v6, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 80
    :cond_1
    return-void
.end method

.method drawMapLegend(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;)V
    .locals 26

    .line 50
    move-object/from16 v7, p0

    move-object/from16 v8, p2

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v9, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v0, 0x41d00000    # 26.0f

    mul-float/2addr v0, v9

    const/high16 v1, 0x42480000    # 50.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v10

    const/high16 v0, 0x41a00000    # 20.0f

    mul-float v5, v9, v0

    add-float v11, v10, v5

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->mapArea:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    sub-float/2addr v0, v10

    const/high16 v1, 0x41400000    # 12.0f

    mul-float v12, v9, v1

    sub-float v13, v0, v12

    const/4 v14, 0x1

    iput-boolean v14, v7, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->legendFits:Z

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const-string v2, "MAP"

    const v6, -0x1c1201

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v10

    move v4, v11

    invoke-virtual/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->legendLine(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    const/high16 v0, 0x420c0000    # 35.0f

    mul-float/2addr v0, v9

    add-float/2addr v11, v0

    .line 51
    const-string v24, "M  Magic mouth"

    const-string v25, "Current position"

    const-string v15, "Entrance"

    const-string v16, "U  Stairs up"

    const-string v17, "D  Stairs down"

    const-string v18, "TP  Teleport"

    const-string v19, "E  Encounter"

    const-string v20, "I  Information"

    const-string v21, "G  Gate / statue"

    const-string v22, "P  Puzzle"

    const-string v23, "W  Changing walls"

    filled-new-array/range {v15 .. v25}, [Ljava/lang/String;

    move-result-object v0

    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 52
    const/4 v2, 0x0

    :goto_0
    const v16, -0xb32601

    const/16 v4, 0xb

    if-ge v2, v4, :cond_4

    aget-object v4, v0, v2

    invoke-virtual {v7, v4, v12, v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->legendWrap(Ljava/lang/String;FF)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_3

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v1, v17

    check-cast v1, Ljava/lang/String;

    invoke-interface {v15, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "E "

    invoke-virtual {v4, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, -0x40b0

    goto :goto_3

    :cond_0
    const-string v1, "Entrance"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "U "

    invoke-virtual {v4, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "D "

    invoke-virtual {v4, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_2

    :cond_1
    const v1, -0x394201

    goto :goto_3

    :cond_2
    :goto_2
    move/from16 v1, v16

    :goto_3
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v6, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v5

    .line 53
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTalePlaces;->SOURCE:[Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTalePlaces$Place;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v1, :cond_6

    aget-object v4, v0, v2

    invoke-virtual {v4, v8}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTalePlaces$Place;->available(Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;)Z

    move-result v17

    if-eqz v17, :cond_5

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, v4, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTalePlaces$Place;->code:Ljava/lang/String;

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v14, "  "

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTalePlaces$Place;->name:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7, v3, v12, v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->legendWrap(Ljava/lang/String;FF)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_5
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v15, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const v4, -0x394201

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-interface {v6, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_5
    const v4, -0x394201

    add-int/lit8 v2, v2, 0x1

    const/4 v14, 0x1

    goto :goto_4

    .line 54
    :cond_6
    invoke-static/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards;->remaining(Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;

    move-result-object v13

    if-nez v13, :cond_7

    const/16 v0, 0xa

    goto :goto_6

    :cond_7
    const/16 v0, 0x22

    :goto_6
    int-to-float v0, v0

    mul-float/2addr v0, v9

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x42280000    # 42.0f

    mul-float/2addr v2, v9

    sub-float/2addr v1, v2

    const/high16 v2, 0x41900000    # 18.0f

    mul-float/2addr v2, v9

    sub-float/2addr v1, v11

    sub-float/2addr v1, v12

    sub-float/2addr v1, v0

    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v0

    const/4 v3, 0x1

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v1, v0

    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result v14

    const v0, 0x3f4ccccd    # 0.8f

    mul-float/2addr v0, v14

    invoke-static {v12, v0}, Ljava/lang/Math;->min(FF)F

    move-result v17

    .line 55
    move/from16 v18, v11

    const/4 v11, 0x0

    :goto_7
    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v0

    if-ge v11, v0, :cond_9

    if-ne v11, v5, :cond_8

    add-float v18, v18, v12

    :cond_8
    invoke-interface {v15, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Ljava/lang/String;

    invoke-interface {v6, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v10

    move/from16 v4, v18

    move/from16 v20, v5

    move/from16 v5, v17

    move-object/from16 v21, v6

    move/from16 v6, v19

    invoke-virtual/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->legendLine(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    add-float v18, v18, v14

    add-int/lit8 v11, v11, 0x1

    move/from16 v5, v20

    move-object/from16 v6, v21

    goto :goto_7

    :cond_9
    const/high16 v0, 0x41200000    # 10.0f

    mul-float/2addr v0, v9

    add-float v4, v18, v0

    const/high16 v0, 0x41300000    # 11.0f

    mul-float v11, v9, v0

    const v6, -0x514334

    const-string v2, "Hold a marker"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v10

    move v5, v11

    invoke-virtual/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->legendLine(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    if-eqz v13, :cond_b

    iget-object v2, v13, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;->name:Ljava/lang/String;

    const/high16 v0, 0x42080000    # 34.0f

    mul-float/2addr v9, v0

    add-float v4, v18, v9

    invoke-virtual {v13, v8}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;->available(Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;)Z

    move-result v0

    if-eqz v0, :cond_a

    move/from16 v6, v16

    goto :goto_8

    :cond_a
    const v0, -0x5c5653

    move v6, v0

    :goto_8
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v10

    move v5, v11

    invoke-virtual/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->legendLine(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 56
    :cond_b
    return-void
.end method

.method drawPlaces(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;FFF)V
    .locals 10

    .line 72
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTalePlaces;->SOURCE:[Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTalePlaces$Place;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-virtual {v3, p2}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTalePlaces$Place;->available(Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;)Z

    move-result v4

    if-eqz v4, :cond_0

    iget v4, v3, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTalePlaces$Place;->x:I

    int-to-float v4, v4

    const/high16 v5, 0x3f000000    # 0.5f

    add-float/2addr v4, v5

    mul-float/2addr v4, p5

    add-float/2addr v4, p3

    iget v6, v3, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTalePlaces$Place;->y:I

    int-to-float v6, v6

    add-float/2addr v6, v5

    mul-float/2addr v6, p5

    add-float/2addr v6, p4

    const v5, 0x3e947ae1    # 0.29f

    mul-float/2addr v5, p5

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    const v8, -0xe7d7c8

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v6, v5, v7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    const v8, -0x394201

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    const v8, 0x3d23d70a    # 0.04f

    mul-float/2addr v8, p5

    const/high16 v9, 0x3fc00000    # 1.5f

    invoke-static {v9, v8}, Ljava/lang/Math;->max(FF)F

    move-result v8

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v6, v5, v7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    const v7, 0x3ea8f5c3    # 0.33f

    mul-float/2addr v7, p5

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTalePlaces$Place;->code:Ljava/lang/String;

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v5}, Landroid/graphics/Paint;->getTextSize()F

    move-result v5

    const v7, 0x3eae147b    # 0.34f

    mul-float/2addr v5, v7

    add-float/2addr v6, v5

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v4, v6, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 73
    :cond_1
    return-void
.end method

.method drawReward(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;FFF)V
    .locals 4

    .line 40
    invoke-static {p2}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards;->remaining(Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;->x:I

    int-to-float v1, v1

    const/high16 v2, 0x3f000000    # 0.5f

    add-float/2addr v1, v2

    mul-float/2addr v1, p5

    add-float/2addr p3, v1

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;->y:I

    int-to-float v1, v1

    add-float/2addr v1, v2

    mul-float/2addr v1, p5

    add-float/2addr p4, v1

    invoke-virtual {v0, p2}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;->available(Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;)Z

    move-result p2

    if-eqz p2, :cond_1

    const v0, -0xb32601

    goto :goto_0

    :cond_1
    const v0, -0x5c5653

    .line 41
    :goto_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v2, -0x1000000

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    const v2, 0x3da3d70a    # 0.08f

    mul-float/2addr v2, p5

    const/high16 v3, 0x40400000    # 3.0f

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const v1, 0x3e6147ae    # 0.22f

    mul-float/2addr v1, p5

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p3, p4, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    const v2, 0x3d3851ec    # 0.045f

    mul-float/2addr v2, p5

    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p3, p4, v1, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    if-eqz p2, :cond_2

    const p2, 0x3d8f5c29    # 0.07f

    mul-float/2addr p5, p2

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p3, p4, p5, p2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 43
    :cond_2
    return-void
.end method

.method public getBattleDexText()Ljava/lang/String;
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->battleDex:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex;

    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->battleDex:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex;->rendered:Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method public getDrawAgeNanos()J
    .locals 2

    .line 107
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->ageNanos:J

    return-wide v0
.end method

.method public getMarkerTitle()Ljava/lang/String;
    .locals 1

    .line 94
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->markerTitle:Ljava/lang/String;

    return-object v0
.end method

.method public getReadNanos()J
    .locals 2

    .line 107
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->readNanos:J

    return-wide v0
.end method

.method public getRemainingRewardName()Ljava/lang/String;
    .locals 1

    .line 100
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards;->remaining(Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;->name:Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method public getRenderedFrames()J
    .locals 2

    .line 107
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->frames:J

    return-wide v0
.end method

.method public getVisibleEntranceCount()I
    .locals 7

    .line 99
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    move v0, v1

    move v2, v0

    :goto_0
    const/16 v3, 0x10

    if-ge v0, v3, :cond_3

    move v4, v1

    :goto_1
    if-ge v4, v3, :cond_2

    move v5, v1

    :goto_2
    const/4 v6, 0x4

    if-ge v5, v6, :cond_1

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;

    invoke-virtual {v6, v4, v0, v5}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->townEntrance(III)Z

    move-result v6

    if-eqz v6, :cond_0

    add-int/lit8 v2, v2, 0x1

    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    move v1, v2

    :cond_4
    return v1
.end method

.method public getVisibleEventCount()I
    .locals 8

    .line 96
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards;->remaining(Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;

    move-result-object v0

    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents;->SOURCE:[Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v5, v1, v3

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;

    invoke-virtual {v5, v6}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;->available(Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;)Z

    move-result v6

    if-eqz v6, :cond_1

    if-eqz v0, :cond_0

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;->x:I

    iget v7, v5, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;->x:I

    if-ne v6, v7, :cond_0

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;->y:I

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;->y:I

    if-eq v6, v5, :cond_1

    :cond_0
    add-int/lit8 v4, v4, 0x1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return v4
.end method

.method public getVisibleInformationCount()I
    .locals 6

    .line 97
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleInformation;->SOURCE:[Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleInformation$Info;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v4, v0, v2

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;

    invoke-virtual {v4, v5}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleInformation$Info;->available(Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;)Z

    move-result v4

    if-eqz v4, :cond_0

    add-int/lit8 v3, v3, 0x1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v3
.end method

.method public getVisiblePlaceCount()I
    .locals 6

    .line 98
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTalePlaces;->SOURCE:[Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTalePlaces$Place;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v4, v0, v2

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;

    invoke-virtual {v4, v5}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTalePlaces$Place;->available(Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;)Z

    move-result v4

    if-eqz v4, :cond_0

    add-int/lit8 v3, v3, 0x1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v3
.end method

.method public hasDetectedGame()Z
    .locals 1

    .line 107
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->detected:Z

    return v0
.end method

.method holdMarker(FF)V
    .locals 18

    .line 82
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;

    if-eqz v1, :cond_17

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v1}, Landroid/view/ScaleGestureDetector;->isInProgress()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_a

    :cond_0
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->mapGeometry()[F

    move-result-object v1

    const/4 v2, 0x0

    aget v3, v1, v2

    const/4 v4, 0x1

    aget v5, v1, v4

    const/4 v6, 0x2

    aget v1, v1, v6

    const v7, 0x3ecccccd    # 0.4f

    mul-float/2addr v7, v3

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v8

    iget v8, v8, Landroid/util/DisplayMetrics;->density:F

    const/high16 v9, 0x41600000    # 14.0f

    mul-float/2addr v8, v9

    invoke-static {v7, v8}, Ljava/lang/Math;->max(FF)F

    move-result v7

    .line 83
    sget-object v8, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTalePlaces;->SOURCE:[Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTalePlaces$Place;

    array-length v9, v8

    move v11, v2

    move v13, v7

    const/4 v12, 0x0

    :goto_0
    const/high16 v14, 0x3f000000    # 0.5f

    if-ge v11, v9, :cond_3

    aget-object v15, v8, v11

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;

    invoke-virtual {v15, v2}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTalePlaces$Place;->available(Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;)Z

    move-result v2

    if-eqz v2, :cond_1

    sub-float v2, p1, v5

    iget v10, v15, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTalePlaces$Place;->x:I

    int-to-float v10, v10

    add-float/2addr v10, v14

    mul-float/2addr v10, v3

    sub-float/2addr v2, v10

    move/from16 v16, v7

    float-to-double v6, v2

    sub-float v2, p2, v1

    iget v10, v15, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTalePlaces$Place;->y:I

    int-to-float v10, v10

    add-float/2addr v10, v14

    mul-float/2addr v10, v3

    sub-float/2addr v2, v10

    move/from16 v17, v5

    float-to-double v4, v2

    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v4

    double-to-float v2, v4

    cmpg-float v4, v2, v13

    if-gez v4, :cond_2

    move v13, v2

    move-object v12, v15

    goto :goto_1

    :cond_1
    move/from16 v17, v5

    move/from16 v16, v7

    :cond_2
    :goto_1
    add-int/lit8 v11, v11, 0x1

    move/from16 v7, v16

    move/from16 v5, v17

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/4 v6, 0x2

    goto :goto_0

    .line 84
    :cond_3
    move/from16 v17, v5

    move/from16 v16, v7

    const-string v2, ", "

    if-eqz v12, :cond_4

    iget-object v1, v12, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTalePlaces$Place;->name:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Entrance at "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, v12, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTalePlaces$Place;->x:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v12, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTalePlaces$Place;->y:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".\n\nEnter this building in the game."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->showMarker(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 85
    :cond_4
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards;->remaining(Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;

    move-result-object v4

    if-eqz v4, :cond_5

    sub-float v5, p1, v17

    iget v6, v4, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;->x:I

    int-to-float v6, v6

    add-float/2addr v6, v14

    mul-float/2addr v6, v3

    sub-float/2addr v5, v6

    float-to-double v5, v5

    sub-float v7, p2, v1

    iget v8, v4, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;->y:I

    int-to-float v8, v8

    add-float/2addr v8, v14

    mul-float/2addr v8, v3

    sub-float/2addr v7, v8

    float-to-double v7, v7

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v5

    move/from16 v7, v16

    float-to-double v8, v7

    cmpg-double v5, v5, v8

    if-gez v5, :cond_6

    iget-object v1, v4, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;->name:Ljava/lang/String;

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;

    invoke-virtual {v0, v4, v2}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->rewardInfo(Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->showMarker(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->selectedReward:Z

    return-void

    :cond_5
    move/from16 v7, v16

    .line 86
    :cond_6
    sget-object v4, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents;->SOURCE:[Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    array-length v5, v4

    move v9, v7

    const/4 v6, 0x0

    const/4 v8, 0x0

    :goto_2
    if-ge v6, v5, :cond_8

    aget-object v11, v4, v6

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;

    invoke-virtual {v11, v12}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;->available(Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;)Z

    move-result v12

    if-eqz v12, :cond_7

    sub-float v12, p1, v17

    iget v13, v11, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;->x:I

    int-to-float v13, v13

    add-float/2addr v13, v14

    mul-float/2addr v13, v3

    sub-float/2addr v12, v13

    float-to-double v12, v12

    sub-float v15, p2, v1

    iget v10, v11, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;->y:I

    int-to-float v10, v10

    add-float/2addr v10, v14

    mul-float/2addr v10, v3

    sub-float/2addr v15, v10

    float-to-double v14, v15

    invoke-static {v12, v13, v14, v15}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v12

    double-to-float v12, v12

    cmpg-float v13, v12, v9

    if-gez v13, :cond_7

    move-object v8, v11

    move v9, v12

    :cond_7
    add-int/lit8 v6, v6, 0x1

    const/high16 v14, 0x3f000000    # 0.5f

    goto :goto_2

    :cond_8
    if-eqz v8, :cond_9

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;->name:Ljava/lang/String;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;->description()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->showMarker(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->selectedEvent:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;

    return-void

    .line 87
    :cond_9
    sget-object v4, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleInformation;->SOURCE:[Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleInformation$Info;

    array-length v5, v4

    move v9, v7

    const/4 v6, 0x0

    const/4 v8, 0x0

    :goto_3
    if-ge v8, v5, :cond_b

    aget-object v11, v4, v8

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;

    invoke-virtual {v11, v12}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleInformation$Info;->available(Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;)Z

    move-result v12

    if-eqz v12, :cond_a

    sub-float v12, p1, v17

    iget v13, v11, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleInformation$Info;->x:I

    int-to-float v13, v13

    const/high16 v10, 0x3f000000    # 0.5f

    add-float/2addr v13, v10

    mul-float/2addr v13, v3

    sub-float/2addr v12, v13

    float-to-double v12, v12

    sub-float v14, p2, v1

    iget v15, v11, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleInformation$Info;->y:I

    int-to-float v15, v15

    add-float/2addr v15, v10

    mul-float/2addr v15, v3

    sub-float/2addr v14, v15

    float-to-double v14, v14

    invoke-static {v12, v13, v14, v15}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v12

    double-to-float v12, v12

    cmpg-float v13, v12, v9

    if-gez v13, :cond_a

    move-object v6, v11

    move v9, v12

    :cond_a
    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    :cond_b
    if-eqz v6, :cond_c

    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleInformation$Info;->name:Ljava/lang/String;

    iget-object v2, v6, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleInformation$Info;->text:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->showMarker(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->selectedInformation:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleInformation$Info;

    return-void

    .line 88
    :cond_c
    const v4, 0x3ea8f5c3    # 0.33f

    mul-float/2addr v4, v3

    invoke-static {v7, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    const/4 v5, -0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_4
    const/16 v9, 0x10

    if-ge v6, v9, :cond_15

    const/4 v11, 0x0

    :goto_5
    if-ge v11, v9, :cond_14

    const/4 v12, 0x0

    :goto_6
    const/4 v13, 0x4

    if-ge v12, v13, :cond_13

    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;

    invoke-virtual {v13, v11, v6, v12}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->townEntrance(III)Z

    move-result v13

    if-eqz v13, :cond_11

    const/high16 v13, -0x40800000    # -1.0f

    const/4 v14, 0x0

    const/high16 v15, 0x3f800000    # 1.0f

    if-nez v12, :cond_d

    move/from16 v16, v15

    const/4 v9, 0x1

    goto :goto_7

    :cond_d
    const/4 v9, 0x1

    if-ne v12, v9, :cond_e

    move/from16 v16, v13

    goto :goto_7

    :cond_e
    move/from16 v16, v14

    :goto_7
    const/4 v9, 0x2

    if-ne v12, v9, :cond_f

    move v13, v15

    goto :goto_8

    :cond_f
    const/4 v15, 0x3

    if-ne v12, v15, :cond_10

    goto :goto_8

    :cond_10
    move v13, v14

    :goto_8
    sub-float v14, p1, v17

    int-to-float v15, v11

    const/high16 v10, 0x3f000000    # 0.5f

    add-float/2addr v15, v10

    mul-float v16, v16, v10

    add-float v15, v15, v16

    mul-float/2addr v15, v3

    sub-float/2addr v14, v15

    float-to-double v14, v14

    sub-float v16, p2, v1

    int-to-float v9, v6

    add-float/2addr v9, v10

    mul-float/2addr v13, v10

    add-float/2addr v9, v13

    mul-float/2addr v9, v3

    sub-float v9, v16, v9

    move v13, v11

    float-to-double v10, v9

    invoke-static {v14, v15, v10, v11}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v9

    double-to-float v9, v9

    cmpg-float v10, v9, v4

    if-gez v10, :cond_12

    move v7, v6

    move v4, v9

    move v8, v12

    move v5, v13

    goto :goto_9

    :cond_11
    move v13, v11

    :cond_12
    :goto_9
    add-int/lit8 v12, v12, 0x1

    move v11, v13

    const/16 v9, 0x10

    goto :goto_6

    :cond_13
    move v13, v11

    add-int/lit8 v11, v13, 0x1

    const/16 v9, 0x10

    goto :goto_5

    :cond_14
    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    .line 89
    :cond_15
    if-ltz v5, :cond_16

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Building entrance at "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".\nFace "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "south"

    const-string v3, "north"

    const-string v4, "east"

    const-string v6, "west"

    filled-new-array {v4, v6, v2, v3}, [Ljava/lang/String;

    move-result-object v2

    aget-object v2, v2, v8

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " in the game."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Entrance"

    invoke-virtual {v0, v2, v1}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->showMarker(Ljava/lang/String;Ljava/lang/String;)V

    iput v5, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->selectedDoorX:I

    iput v7, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->selectedDoorY:I

    iput v8, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->selectedDoorFace:I

    .line 90
    :cond_16
    return-void

    .line 82
    :cond_17
    :goto_a
    return-void
.end method

.method public hudTelemetry()Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;
    .locals 7

    .line 110
    new-instance v6, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->message:Ljava/lang/String;

    const/4 v0, 0x0

    new-array v4, v0, [Z

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v5

    const-string v2, "The Bard\'s Tale"

    const-string v3, ""

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[ZLjava/util/List;)V

    return-object v6
.end method

.method public isBattleDexContentFitting()Z
    .locals 1

    .line 61
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->battleDex:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->battleDex:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex;->panel:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;

    iget-boolean v0, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;->allFits:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isBattleDexShowing()Z
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->battleDex:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->battleDex:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex;->dialog:Landroid/app/Dialog;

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

.method public isMapLegendFitting()Z
    .locals 1

    .line 58
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->legendFits:Z

    return v0
.end method

.method public isMarkerPopupShowing()Z
    .locals 1

    .line 95
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->markerDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->markerDialog:Landroid/app/AlertDialog;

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

    .line 101
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards;->remaining(Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;

    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;->available(Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method synthetic lambda$onAttachedToWindow$0$com-chimeragaming-pixelnavigator-games-bardstale-BardsTaleTrackingView(Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView$Session;)V
    .locals 0

    .line 22
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->poll(Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView$Session;)V

    return-void
.end method

.method synthetic lambda$onAttachedToWindow$1$com-chimeragaming-pixelnavigator-games-bardstale-BardsTaleTrackingView(Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView$Session;)V
    .locals 9

    .line 22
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

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView$Session;->client:Ljava/lang/Object;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState;

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView$Session;->client:Ljava/lang/Object;

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState;-><init>(Ljava/lang/Object;)V

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState;

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView$Session;)V

    sget-object v8, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x1

    invoke-interface/range {v2 .. v8}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView$Session;->close()V

    :goto_0
    return-void
.end method

.method synthetic lambda$poll$2$com-chimeragaming-pixelnavigator-games-bardstale-BardsTaleTrackingView(Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView$Session;)V
    .locals 4

    .line 23
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView$Session;->posted:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView$Session;

    if-ne v0, p1, :cond_0

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;

    if-eqz v0, :cond_0

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->apply(Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;)V

    iget-wide v0, p1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView$Session;->read:J

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->readNanos:J

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iget-wide v2, p1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView$Session;->sampled:J

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->ageNanos:J

    :cond_0
    return-void
.end method

.method legendLine(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V
    .locals 4

    .line 47
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->mapArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    sub-float/2addr v1, p3

    const/high16 v2, 0x41400000    # 12.0f

    mul-float/2addr v2, v0

    sub-float/2addr v1, v2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, p5}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, p2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v2

    cmpl-float v3, v2, v1

    if-lez v3, :cond_0

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    mul-float/2addr p5, v1

    div-float/2addr p5, v2

    invoke-virtual {v3, p5}, Landroid/graphics/Paint;->setTextSize(F)V

    :cond_0
    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p5, p6}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, p5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1}, Landroid/graphics/Paint;->getTextSize()F

    move-result p1

    const/high16 p5, 0x41100000    # 9.0f

    mul-float/2addr p5, v0

    cmpg-float p1, p1, p5

    if-ltz p1, :cond_1

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p1

    add-float/2addr p3, p1

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->mapArea:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->left:F

    const/high16 p2, 0x41200000    # 10.0f

    mul-float/2addr p2, v0

    sub-float/2addr p1, p2

    cmpl-float p1, p3, p1

    if-gtz p1, :cond_1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->getHeight()I

    move-result p1

    int-to-float p1, p1

    const/high16 p2, 0x42280000    # 42.0f

    mul-float/2addr v0, p2

    sub-float/2addr p1, v0

    cmpl-float p1, p4, p1

    if-lez p1, :cond_2

    :cond_1
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->legendFits:Z

    :cond_2
    return-void
.end method

.method legendWrap(Ljava/lang/String;FF)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "FF)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 48
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setTextSize(F)V

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    const-string v0, " "

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v1, p1

    const-string v2, ""

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v4, p1, v3

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_0

    move-object v5, v4

    goto :goto_1

    :cond_0
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :goto_1
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_1

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v6, v5}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v6

    cmpl-float v6, v6, p3

    if-lez v6, :cond_1

    invoke-interface {p2, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v2, v4

    goto :goto_2

    :cond_1
    move-object v2, v5

    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_3

    invoke-interface {p2, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    return-object p2
.end method

.method mapCenterY()F
    .locals 1

    .line 45
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->configureMapArea()V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->mapArea:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v0

    return v0
.end method

.method mapGeometry()[F
    .locals 6

    .line 46
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->configureMapArea()V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->mapArea:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->mapArea:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const v1, 0x3f7ae148    # 0.98f

    mul-float/2addr v0, v1

    const/high16 v1, 0x41800000    # 16.0f

    div-float/2addr v0, v1

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->zoom:F

    mul-float/2addr v0, v2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->mapArea:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->mapArea:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    mul-float/2addr v1, v0

    sub-float/2addr v3, v1

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    add-float/2addr v2, v3

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->mapArea:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->mapArea:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    sub-float/2addr v5, v1

    div-float/2addr v5, v4

    add-float/2addr v3, v5

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->zoom:F

    const/high16 v4, 0x3f800000    # 1.0f

    cmpl-float v1, v1, v4

    if-lez v1, :cond_0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->mapArea:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->x:I

    int-to-float v2, v2

    const/high16 v3, 0x3f000000    # 0.5f

    add-float/2addr v2, v3

    mul-float/2addr v2, v0

    sub-float v2, v1, v2

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->mapArea:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->y:I

    int-to-float v4, v4

    add-float/2addr v4, v3

    mul-float/2addr v4, v0

    sub-float v3, v1, v4

    :cond_0
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->panX:F

    add-float/2addr v2, v1

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->panY:F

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

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView$Session;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView$Session;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView$Session;

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView$Session;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onCompanionSettingsChanged()V
    .locals 0

    .line 110
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->invalidate()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 109
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->dismissPanels()V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView$Session;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView$Session;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView$Session;->close()V

    :cond_0
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 27

    .line 25
    move-object/from16 v10, p0

    move-object/from16 v11, p1

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;

    if-nez v0, :cond_0

    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->waitingArt:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    invoke-virtual {v0, v11, v10}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->draw(Landroid/graphics/Canvas;Landroid/view/View;)V

    return-void

    .line 26
    :cond_0
    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->mapFrame:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Frame;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->getWidth()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->getHeight()I

    move-result v2

    const/4 v12, 0x0

    invoke-virtual {v0, v12, v12, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Frame;->setBounds(IIII)V

    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->mapFrame:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Frame;

    invoke-virtual {v0, v11}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Frame;->draw(Landroid/graphics/Canvas;)V

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->isBattleDexShowing()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    iget-object v13, v10, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->configureMapArea()V

    invoke-virtual {v10, v11, v13}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->drawMapLegend(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;)V

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->mapGeometry()[F

    move-result-object v0

    aget v14, v0, v12

    const/4 v15, 0x1

    aget v16, v0, v15

    const/4 v9, 0x2

    aget v17, v0, v9

    .line 27
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->mapArea:Landroid/graphics/RectF;

    invoke-virtual {v11, v0}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    .line 28
    iget v0, v10, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->dashCell:F

    cmpl-float v0, v14, v0

    const/4 v8, 0x0

    if-eqz v0, :cond_2

    new-instance v0, Landroid/graphics/DashPathEffect;

    const v1, 0x3df5c28f    # 0.12f

    mul-float/2addr v1, v14

    const v2, 0x3dcccccd    # 0.1f

    mul-float/2addr v2, v14

    new-array v3, v9, [F

    aput v1, v3, v12

    aput v2, v3, v15

    invoke-direct {v0, v3, v8}, Landroid/graphics/DashPathEffect;-><init>([FF)V

    iput-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->oneWay:Landroid/graphics/PathEffect;

    iput v14, v10, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->dashCell:F

    :cond_2
    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    const v1, -0xe7d7c8

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v0, 0x41800000    # 16.0f

    mul-float/2addr v0, v14

    add-float v3, v16, v0

    add-float v4, v17, v0

    iget-object v5, v10, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move/from16 v1, v16

    move/from16 v2, v17

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    const v7, -0x191c2c

    invoke-virtual {v0, v7}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    const v1, 0x3d3851ec    # 0.045f

    mul-float/2addr v1, v14

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v6, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 29
    move v5, v12

    :goto_0
    const/16 v4, 0x10

    if-ge v5, v4, :cond_c

    move v3, v12

    :goto_1
    if-ge v3, v4, :cond_b

    .line 30
    invoke-virtual {v13, v12, v3, v5}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->cell(III)I

    move-result v18

    int-to-float v0, v3

    mul-float/2addr v0, v14

    add-float v19, v16, v0

    int-to-float v0, v5

    mul-float/2addr v0, v14

    add-float v20, v17, v0

    .line 31
    and-int/lit8 v0, v18, 0x8

    if-eqz v0, :cond_4

    add-float v21, v19, v14

    add-int/lit8 v0, v5, 0xf

    rem-int/2addr v0, v4

    invoke-virtual {v13, v12, v3, v0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->cell(III)I

    move-result v0

    and-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_3

    move/from16 v22, v15

    goto :goto_2

    :cond_3
    move/from16 v22, v12

    :goto_2
    const/16 v23, 0x0

    const/16 v24, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, v19

    move v15, v3

    move/from16 v3, v20

    move/from16 v25, v4

    move/from16 v4, v21

    move/from16 v26, v5

    move/from16 v5, v20

    move/from16 v6, v22

    move/from16 v7, v23

    move/from16 v21, v8

    move/from16 v8, v24

    move v9, v14

    invoke-virtual/range {v0 .. v9}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->boundary(Landroid/graphics/Canvas;FFFFZIIF)V

    goto :goto_3

    :cond_4
    move v15, v3

    move/from16 v25, v4

    move/from16 v26, v5

    move/from16 v21, v8

    .line 32
    :goto_3
    and-int/lit8 v0, v18, 0x2

    if-eqz v0, :cond_6

    add-float v5, v20, v14

    add-int/lit8 v3, v15, 0xf

    rem-int/lit8 v3, v3, 0x10

    move/from16 v9, v26

    invoke-virtual {v13, v12, v3, v9}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->cell(III)I

    move-result v0

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-eqz v0, :cond_5

    const/4 v6, 0x1

    goto :goto_4

    :cond_5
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

    invoke-virtual/range {v0 .. v9}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->boundary(Landroid/graphics/Canvas;FFFFZIIF)V

    goto :goto_5

    :cond_6
    move/from16 v11, v26

    .line 33
    :goto_5
    and-int/lit8 v0, v18, 0x1

    if-eqz v0, :cond_8

    add-float v4, v19, v14

    add-float v5, v20, v14

    add-int/lit8 v3, v15, 0x1

    rem-int/lit8 v3, v3, 0x10

    invoke-virtual {v13, v12, v3, v11}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->cell(III)I

    move-result v0

    const/4 v9, 0x2

    and-int/2addr v0, v9

    if-eqz v0, :cond_7

    const/4 v6, 0x1

    goto :goto_6

    :cond_7
    move v6, v12

    :goto_6
    const/4 v7, -0x1

    const/4 v8, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v4

    move/from16 v3, v20

    move v9, v14

    invoke-virtual/range {v0 .. v9}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->boundary(Landroid/graphics/Canvas;FFFFZIIF)V

    .line 34
    :cond_8
    and-int/lit8 v0, v18, 0x4

    if-eqz v0, :cond_a

    add-float v5, v20, v14

    add-float v4, v19, v14

    add-int/lit8 v0, v11, 0x1

    rem-int/lit8 v0, v0, 0x10

    invoke-virtual {v13, v12, v15, v0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->cell(III)I

    move-result v0

    and-int/lit8 v0, v0, 0x8

    if-eqz v0, :cond_9

    const/4 v6, 0x1

    goto :goto_7

    :cond_9
    move v6, v12

    :goto_7
    const/4 v7, 0x0

    const/4 v8, -0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, v19

    move v3, v5

    move v9, v14

    invoke-virtual/range {v0 .. v9}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->boundary(Landroid/graphics/Canvas;FFFFZIIF)V

    .line 29
    :cond_a
    add-int/lit8 v3, v15, 0x1

    move v5, v11

    move/from16 v8, v21

    move/from16 v4, v25

    const/high16 v6, 0x3f800000    # 1.0f

    const v7, -0x191c2c

    const/4 v9, 0x2

    const/4 v15, 0x1

    move-object/from16 v11, p1

    goto/16 :goto_1

    :cond_b
    move v11, v5

    move/from16 v21, v8

    add-int/lit8 v5, v11, 0x1

    move-object/from16 v11, p1

    const/high16 v6, 0x3f800000    # 1.0f

    const v7, -0x191c2c

    const/4 v9, 0x2

    const/4 v15, 0x1

    goto/16 :goto_0

    .line 36
    :cond_c
    move/from16 v21, v8

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v13

    move/from16 v3, v16

    move/from16 v4, v17

    move v5, v14

    invoke-virtual/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->drawEntrances(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;FFF)V

    invoke-virtual/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->drawPlaces(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;FFF)V

    invoke-virtual/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->drawEvents(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;FFF)V

    invoke-virtual/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->drawInformation(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;FFF)V

    .line 37
    iget v0, v13, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->x:I

    int-to-float v0, v0

    const/high16 v1, 0x3f000000    # 0.5f

    add-float/2addr v0, v1

    mul-float/2addr v0, v14

    add-float v0, v16, v0

    iget v2, v13, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->y:I

    int-to-float v2, v2

    add-float/2addr v2, v1

    mul-float/2addr v2, v14

    add-float v2, v17, v2

    const/high16 v1, 0x3e800000    # 0.25f

    mul-float/2addr v1, v14

    iget-object v3, v10, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v4, -0x1000000

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    const v3, 0x3d23d70a    # 0.04f

    mul-float/2addr v3, v14

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    add-float/2addr v3, v1

    iget-object v5, v10, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v6, p1

    invoke-virtual {v6, v0, v2, v3, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v3, v10, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    const v5, -0x999923

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v3, v10, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v6, v0, v2, v1, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget v3, v13, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->facing:I

    const/high16 v8, -0x40800000    # -1.0f

    if-nez v3, :cond_d

    move v3, v4

    goto :goto_8

    :cond_d
    iget v3, v13, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->facing:I

    const/4 v5, 0x1

    if-ne v3, v5, :cond_e

    move v3, v8

    goto :goto_8

    :cond_e
    move/from16 v3, v21

    :goto_8
    iget v5, v13, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->facing:I

    const/4 v7, 0x2

    if-ne v5, v7, :cond_f

    move v8, v4

    goto :goto_9

    :cond_f
    iget v4, v13, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->facing:I

    const/4 v5, 0x3

    if-ne v4, v5, :cond_10

    goto :goto_9

    :cond_10
    move/from16 v8, v21

    :goto_9
    iget-object v4, v10, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->direction:Landroid/graphics/Path;

    invoke-virtual {v4}, Landroid/graphics/Path;->reset()V

    iget-object v4, v10, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->direction:Landroid/graphics/Path;

    mul-float/2addr v3, v1

    const v5, 0x3fd9999a    # 1.7f

    mul-float v7, v3, v5

    add-float/2addr v7, v0

    mul-float/2addr v8, v1

    mul-float/2addr v5, v8

    add-float/2addr v5, v2

    invoke-virtual {v4, v7, v5}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v1, v10, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->direction:Landroid/graphics/Path;

    const v4, 0x3f333333    # 0.7f

    mul-float/2addr v8, v4

    sub-float v5, v0, v8

    mul-float/2addr v3, v4

    add-float v4, v2, v3

    invoke-virtual {v1, v5, v4}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v1, v10, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->direction:Landroid/graphics/Path;

    add-float/2addr v0, v8

    sub-float/2addr v2, v3

    invoke-virtual {v1, v0, v2}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->direction:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    const v1, -0x191c2c

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->direction:Landroid/graphics/Path;

    iget-object v1, v10, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v6, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v13

    move/from16 v3, v16

    move/from16 v4, v17

    move v5, v14

    invoke-virtual/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->drawReward(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;FFF)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    iget-wide v0, v10, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->frames:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, v10, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->frames:J

    .line 38
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 108
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->gestures:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->performClick()Z

    :cond_0
    return v0
.end method

.method openBattleDex()V
    .locals 2

    .line 59
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->encounter:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->encounter:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle;->groups:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->dismissMarker()V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->isBattleDexShowing()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;

    invoke-direct {v0, p0, v1}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex;-><init>(Landroid/view/View;Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->battleDex:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex;

    :cond_2
    :goto_0
    return-void
.end method

.method public performClick()Z
    .locals 1

    .line 108
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    const/4 v0, 0x1

    return v0
.end method

.method poll(Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView$Session;)V
    .locals 6

    .line 23
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView$Session;

    if-ne v0, p1, :cond_2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->isShown()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState;->readNative()Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;

    move-result-object v2

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    if-eqz v2, :cond_2

    iget-boolean v5, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->detected:Z

    if-nez v5, :cond_1

    iget-boolean v5, v2, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->frameDrawn:Z

    if-nez v5, :cond_1

    iget-boolean v5, v2, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->battle:Z

    if-nez v5, :cond_1

    goto :goto_0

    :cond_1
    iput-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;

    sub-long v0, v3, v0

    iput-wide v0, p1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView$Session;->read:J

    iput-wide v3, p1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView$Session;->sampled:J

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView$Session;->posted:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView$$ExternalSyntheticLambda2;-><init>(Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView$Session;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->post(Ljava/lang/Runnable;)Z

    :cond_2
    :goto_0
    return-void
.end method

.method rewardInfo(Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;)Ljava/lang/String;
    .locals 2

    .line 91
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Reward at "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;->x:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;->y:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".\n\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;->available(Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;)Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "Available."

    goto :goto_0

    :cond_0
    const-string p1, "Not currently available."

    :goto_0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\n\nHidden while a current party member holds this item."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public setHudEmbedded(Z)V
    .locals 0

    .line 110
    return-void
.end method

.method showMarker(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 92
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->dismissMarker()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->markerTitle:Ljava/lang/String;

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string p2, "Close"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->markerDialog:Landroid/app/AlertDialog;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->markerDialog:Landroid/app/AlertDialog;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/PopupTheme;->show(Landroid/app/Dialog;)V

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleTrackingView;->performHapticFeedback(I)Z

    return-void
.end method
