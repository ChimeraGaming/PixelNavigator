.class public final Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;
.super Landroid/widget/FrameLayout;
.source "DragonQuestIVCameraView.java"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Painter;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Surface;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Markers;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Session;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Update;
    }
.end annotation


# instance fields
.field volatile active:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Session;

.field volatile current:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Update;

.field detected:Z

.field volatile dragX:F

.field volatile dragY:F

.field volatile drawAgeNanos:J

.field embedded:Z

.field volatile following:Z

.field final gestures:Landroid/view/GestureDetector;

.field volatile graphicsUnavailable:Z

.field listTouch:Z

.field final markers:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Markers;

.field message:Ljava/lang/String;

.field final painter:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Painter;

.field final pickupList:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;

.field final pinch:Landroid/view/ScaleGestureDetector;

.field volatile readNanos:J

.field final surface:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Surface;

.field final waitingArt:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

.field volatile zoom:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 5

    .line 22
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 18
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Painter;

    invoke-direct {v0, p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Painter;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->painter:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Painter;

    .line 19
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->zoom:F

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->following:Z

    .line 20
    const-string v0, "Waiting for Dragon Quest IV"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->message:Ljava/lang/String;

    .line 22
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->setWillNotDraw(Z)V

    const/high16 v0, -0x1000000

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->setBackgroundColor(I)V

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    const-string v2, "shared/dragon_quest_iv/waiting.png"

    const/4 v3, -0x1

    invoke-direct {v1, p1, v2, v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->waitingArt:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    .line 23
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Surface;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Surface;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->surface:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Surface;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->surface:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Surface;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Surface;->setVisibility(I)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->surface:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Surface;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Markers;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Markers;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->markers:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Markers;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->markers:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Markers;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 24
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;

    invoke-direct {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->pickupList:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x2

    const/16 v2, 0x35

    invoke-direct {v0, v1, v1, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->dp(F)I

    move-result v2

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->dp(F)I

    move-result v3

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->dp(F)I

    move-result v4

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->dp(F)I

    move-result v1

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->pickupList:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;

    invoke-virtual {p0, v1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 25
    new-instance v0, Landroid/view/ScaleGestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$1;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->pinch:Landroid/view/ScaleGestureDetector;

    .line 34
    new-instance v0, Landroid/view/GestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$2;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$2;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->gestures:Landroid/view/GestureDetector;

    .line 42
    return-void
.end method

.method public static configureReadiness(Landroid/view/View;Landroid/widget/TextView;)V
    .locals 1

    .line 85
    instance-of v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;

    if-eqz v0, :cond_0

    check-cast p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->waitingArt:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    invoke-virtual {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->configureReadiness(Landroid/view/View;Landroid/widget/TextView;)V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->refreshReadiness()V

    :cond_0
    return-void
.end method


# virtual methods
.method apply(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Update;)V
    .locals 5

    .line 67
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->graphicsUnavailable:Z

    if-eqz v0, :cond_0

    return-void

    .line 68
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Update;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->fieldKey:Ljava/lang/String;

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->fieldKey:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    move v0, v1

    goto :goto_1

    :cond_2
    :goto_0
    move v0, v2

    :goto_1
    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->rememberWorldZoom()V

    :cond_3
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Update;

    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->detected:Z

    const-string v3, "Live"

    iput-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->message:Ljava/lang/String;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->active:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Session;

    if-eqz v4, :cond_4

    iput-object v3, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Session;->lastStatus:Ljava/lang/String;

    :cond_4
    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;

    iget-wide v3, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->readNanos:J

    iput-wide v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->readNanos:J

    .line 69
    if-eqz v0, :cond_6

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;

    iget-boolean v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->world:Z

    if-eqz v0, :cond_5

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->preferredWorldZoom()F

    move-result v0

    goto :goto_2

    :cond_5
    const/high16 v0, 0x3f800000    # 1.0f

    :goto_2
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->zoom:F

    const/4 v0, 0x0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->dragY:F

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->dragX:F

    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->following:Z

    :cond_6
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->surface:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Surface;

    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Surface;->setVisibility(I)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->pickupList:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->update(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;)V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->refreshReadiness()V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->surface:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Surface;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Surface;->requestRender()V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->markers:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Markers;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Markers;->invalidate()V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->invalidate()V

    .line 70
    return-void
.end method

.method dp(F)I
    .locals 1

    .line 64
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method public getDrawAgeNanos()J
    .locals 2

    .line 88
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->drawAgeNanos:J

    return-wide v0
.end method

.method public getReadNanos()J
    .locals 2

    .line 88
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->readNanos:J

    return-wide v0
.end method

.method graphicsFailed()V
    .locals 1

    .line 87
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->graphicsUnavailable:Z

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public hasDetectedGame()Z
    .locals 1

    .line 88
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->detected:Z

    return v0
.end method

.method public hudTelemetry()Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;
    .locals 7

    .line 96
    new-instance v6, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->message:Ljava/lang/String;

    const/4 v0, 0x0

    new-array v4, v0, [Z

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v5

    const-string v2, "Dragon Quest IV"

    const-string v3, ""

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[ZLjava/util/List;)V

    return-object v6
.end method

.method synthetic lambda$graphicsFailed$4$com-chimeragaming-pixelnavigator-games-dragonquestiv-DragonQuestIVCameraView()V
    .locals 2

    .line 87
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->detected:Z

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->surface:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Surface;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Surface;->setVisibility(I)V

    const-string v0, "Map renderer unavailable"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->message:Ljava/lang/String;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->pickupList:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->update(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;)V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->refreshReadiness()V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->invalidate()V

    return-void
.end method

.method synthetic lambda$onAttachedToWindow$0$com-chimeragaming-pixelnavigator-games-dragonquestiv-DragonQuestIVCameraView(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Session;)V
    .locals 0

    .line 49
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->poll(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Session;)V

    return-void
.end method

.method synthetic lambda$onAttachedToWindow$1$com-chimeragaming-pixelnavigator-games-dragonquestiv-DragonQuestIVCameraView(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Session;)V
    .locals 9

    .line 46
    :try_start_0
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;-><init>(Landroid/content/Context;)V

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Session;->atlas:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Store;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Store;-><init>(Landroid/content/Context;)V

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Session;->scenes:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Store;

    .line 47
    const-string v0, "com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryAddressSpace"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 48
    const-string v1, "com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v2, v0}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    const v2, 0xd83b

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "ACHIEVEMENT_RAM"

    invoke-virtual {v0, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    filled-new-array {v2, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Session;->client:Ljava/lang/Object;

    .line 49
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Session;->client:Ljava/lang/Object;

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;-><init>(Ljava/lang/Object;)V

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$$ExternalSyntheticLambda4;

    invoke-direct {v3, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$$ExternalSyntheticLambda4;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Session;)V

    sget-object v8, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x4

    invoke-interface/range {v2 .. v8}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 50
    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Session;->close()V

    const-string v0, "Map package unavailable"

    invoke-virtual {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->status(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Session;Ljava/lang/String;)V

    .line 51
    :goto_0
    return-void
.end method

.method synthetic lambda$poll$3$com-chimeragaming-pixelnavigator-games-dragonquestiv-DragonQuestIVCameraView(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Session;)V
    .locals 2

    .line 61
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Session;->posted:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Update;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->active:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Session;

    if-ne v1, p1, :cond_0

    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->apply(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Update;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$status$2$com-chimeragaming-pixelnavigator-games-dragonquestiv-DragonQuestIVCameraView(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Session;Ljava/lang/String;)V
    .locals 1

    .line 54
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->active:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Session;

    if-eq v0, p1, :cond_0

    return-void

    :cond_0
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->message:Ljava/lang/String;

    const-string p1, "Different game"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Update;

    const/4 p2, 0x0

    iput-boolean p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->detected:Z

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->surface:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Surface;

    const/4 v0, 0x4

    invoke-virtual {p2, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Surface;->setVisibility(I)V

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->pickupList:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;

    invoke-virtual {p2, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->update(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;)V

    :cond_1
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->refreshReadiness()V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->invalidate()V

    .line 55
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 3

    .line 44
    invoke-super {p0}, Landroid/widget/FrameLayout;->onAttachedToWindow()V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Session;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Session;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->active:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Session;

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$$ExternalSyntheticLambda3;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Session;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 52
    return-void
.end method

.method public onCompanionSettingsChanged()V
    .locals 1

    .line 95
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->surface:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Surface;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Surface;->requestRender()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 97
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->rememberWorldZoom()V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->active:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Session;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->active:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Session;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Session;->close()V

    :cond_0
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 1

    .line 84
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onDraw(Landroid/graphics/Canvas;)V

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->detected:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->waitingArt:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->hasArtwork()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->waitingArt:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    invoke-virtual {v0, p1, p0}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->draw(Landroid/graphics/Canvas;Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 90
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_1

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->pickupList:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->getVisibility()I

    move-result v3

    if-nez v3, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->pickupList:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->getLeft()I

    move-result v4

    int-to-float v4, v4

    cmpl-float v3, v3, v4

    if-ltz v3, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->pickupList:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->getRight()I

    move-result v4

    int-to-float v4, v4

    cmpg-float v3, v3, v4

    if-gez v3, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->pickupList:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->getTop()I

    move-result v4

    int-to-float v4, v4

    cmpl-float v3, v3, v4

    if-ltz v3, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->pickupList:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->getBottom()I

    move-result v3

    int-to-float v3, v3

    cmpg-float p1, p1, v3

    if-gez p1, :cond_0

    move p1, v2

    goto :goto_0

    :cond_0
    move p1, v1

    :goto_0
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->listTouch:Z

    .line 91
    :cond_1
    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->listTouch:Z

    if-eqz p1, :cond_4

    if-eq v0, v2, :cond_2

    const/4 p1, 0x3

    if-ne v0, p1, :cond_3

    :cond_2
    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->listTouch:Z

    :cond_3
    return v1

    :cond_4
    return v2
.end method

.method protected onMeasure(II)V
    .locals 5

    .line 65
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->pickupList:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;

    if-eqz v1, :cond_0

    if-lez v0, :cond_0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->pickupList:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;

    const/high16 v2, 0x43700000    # 240.0f

    invoke-virtual {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->dp(F)I

    move-result v2

    const/high16 v3, 0x42f00000    # 120.0f

    invoke-virtual {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->dp(F)I

    move-result v3

    int-to-float v0, v0

    const v4, 0x3e99999a    # 0.3f

    mul-float/2addr v0, v4

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVPickupList;->maxWidthPixels:I

    :cond_0
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onMeasure(II)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 93
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->pinch:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->gestures:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->performClick()Z

    :cond_0
    return v0
.end method

.method public performClick()Z
    .locals 1

    .line 94
    invoke-super {p0}, Landroid/widget/FrameLayout;->performClick()Z

    const/4 v0, 0x1

    return v0
.end method

.method poll(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Session;)V
    .locals 7

    .line 57
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->active:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Session;

    if-ne v0, p1, :cond_6

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->isShown()Z

    move-result v0

    if-eqz v0, :cond_6

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->graphicsUnavailable:Z

    if-eqz v0, :cond_0

    goto :goto_2

    :cond_0
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->readNative()Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;

    move-result-object v0

    if-nez v0, :cond_1

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->status:Ljava/lang/String;

    invoke-virtual {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->status(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Session;Ljava/lang/String;)V

    return-void

    .line 59
    :cond_1
    :try_start_0
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Session;->scenes:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Store;

    invoke-virtual {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Store;->scene(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;

    move-result-object v1

    if-nez v1, :cond_2

    const-string v0, "Map unavailable"

    invoke-virtual {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->status(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Session;Ljava/lang/String;)V

    return-void

    .line 60
    :cond_2
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->actors:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_3
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;

    iget-object v5, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Session;->atlas:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->fieldKey:Ljava/lang/String;

    invoke-virtual {v5, v4, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;->sprite(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Sprite;

    move-result-object v5

    if-eqz v5, :cond_3

    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Actor;

    invoke-direct {v6, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Actor;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Sprite;)V

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 61
    :cond_4
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Update;

    invoke-direct {v3, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Update;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;Ljava/util/List;)V

    iput-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Update;

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Session;->posted:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_5

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Session;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 62
    :cond_5
    goto :goto_1

    :catch_0
    move-exception v0

    const-string v0, "Map package unavailable"

    invoke-virtual {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->status(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Session;Ljava/lang/String;)V

    .line 63
    :goto_1
    return-void

    .line 57
    :cond_6
    :goto_2
    return-void
.end method

.method preferredWorldZoom()F
    .locals 4

    .line 76
    const/high16 v0, 0x3f800000    # 1.0f

    :try_start_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "dragon_quest_iv_map"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->worldZoomKey()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->isFinite(F)Z

    move-result v2
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v2, :cond_0

    const/high16 v2, 0x3e800000    # 0.25f

    cmpl-float v2, v1, v2

    if-ltz v2, :cond_0

    const/high16 v2, 0x41800000    # 16.0f

    cmpg-float v2, v1, v2

    if-gtz v2, :cond_0

    move v0, v1

    :cond_0
    return v0

    :catch_0
    move-exception v1

    return v0
.end method

.method refreshReadiness()V
    .locals 3

    .line 86
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->waitingArt:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    const-string v1, "Different game"

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->message:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "Choose Dragon Quest IV English v1.3 for this tracker."

    goto :goto_0

    :cond_0
    const-string v1, "Map package unavailable"

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->message:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "Download the Dragon Quest IV map package, then reopen the tracker."

    goto :goto_0

    :cond_1
    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->graphicsUnavailable:Z

    if-eqz v1, :cond_2

    const-string v1, "The map renderer could not open on this display. Try moving the companion to the other screen."

    goto :goto_0

    :cond_2
    const-string v1, ""

    :goto_0
    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->updateReadiness(Ljava/lang/String;)V

    return-void
.end method

.method rememberWorldZoom()V
    .locals 4

    .line 79
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Update;

    if-eqz v0, :cond_2

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;

    iget-boolean v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->world:Z

    if-eqz v0, :cond_2

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->zoom:F

    invoke-static {v0}, Ljava/lang/Float;->isFinite(F)Z

    move-result v0

    if-eqz v0, :cond_2

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->zoom:F

    const/high16 v1, 0x3e800000    # 0.25f

    cmpg-float v0, v0, v1

    if-ltz v0, :cond_2

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->zoom:F

    const/high16 v1, 0x41800000    # 16.0f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    goto :goto_0

    .line 80
    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "dragon_quest_iv_map"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->worldZoomKey()Ljava/lang/String;

    move-result-object v1

    .line 81
    const/high16 v2, 0x3f800000    # 1.0f

    :try_start_0
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v2

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->zoom:F
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    cmpl-float v2, v2, v3

    if-nez v2, :cond_1

    return-void

    :catch_0
    move-exception v2

    .line 82
    :cond_1
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->zoom:F

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 83
    return-void

    .line 79
    :cond_2
    :goto_0
    return-void
.end method

.method public setHudEmbedded(Z)V
    .locals 0

    .line 95
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->embedded:Z

    return-void
.end method

.method status(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Session;Ljava/lang/String;)V
    .locals 1

    .line 53
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Session;->lastStatus:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iput-object p2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Session;->lastStatus:Ljava/lang/String;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$$ExternalSyntheticLambda2;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Session;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->post(Ljava/lang/Runnable;)Z

    .line 55
    return-void
.end method

.method worldZoomKey()Ljava/lang/String;
    .locals 3

    .line 72
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->getDisplay()Landroid/view/Display;

    move-result-object v0

    if-nez v0, :cond_0

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-lt v1, v2, :cond_0

    :try_start_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 73
    :cond_0
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "world_zoom.display."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-nez v0, :cond_1

    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    invoke-virtual {v0}, Landroid/view/Display;->getDisplayId()I

    move-result v0

    :goto_1
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
