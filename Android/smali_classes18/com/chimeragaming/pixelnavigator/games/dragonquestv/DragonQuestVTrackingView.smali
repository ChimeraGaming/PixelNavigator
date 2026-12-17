.class public final Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;
.super Landroid/widget/FrameLayout;
.source "DragonQuestVTrackingView.java"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Surface;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Markers;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Layer;
    }
.end annotation


# instance fields
.field volatile active:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;

.field volatile current:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;

.field volatile detected:Z

.field volatile dragX:F

.field volatile dragY:F

.field volatile drawAgeNanos:J

.field final gestures:Landroid/view/GestureDetector;

.field volatile graphicsUnavailable:Z

.field volatile lastFailure:Ljava/lang/String;

.field volatile lastSceneUploadNanos:J

.field listTouch:Z

.field final markers:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Markers;

.field volatile message:Ljava/lang/String;

.field final pickupList:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickupList;

.field final pinch:Landroid/view/ScaleGestureDetector;

.field volatile readNanos:J

.field volatile renderedFrames:J

.field final renderer:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;

.field final surface:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Surface;

.field volatile transitionActorsReadyNanos:J

.field volatile transitionFirstFrameNanos:J

.field volatile transitionGeometryReadyNanos:J

.field volatile transitionSceneAddress:I

.field volatile transitionSceneId:Ljava/lang/String;

.field volatile transitionStartedNanos:J

.field viewDisplayId:I

.field final waitingArt:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

.field volatile zoom:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 4

    .line 25
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 16
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;

    invoke-direct {v0, p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->renderer:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;

    .line 17
    const-string v0, ""

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->lastFailure:Ljava/lang/String;

    .line 21
    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->zoom:F

    .line 22
    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->transitionSceneId:Ljava/lang/String;

    .line 23
    const-string v0, "Waiting for Dragon Quest V"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->message:Ljava/lang/String;

    .line 25
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->setWillNotDraw(Z)V

    const/high16 v0, -0x1000000

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->setBackgroundColor(I)V

    .line 26
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    const-string v2, "shared/dragon_quest_v_ps2_title.png"

    const/4 v3, -0x1

    invoke-direct {v1, p1, v2, v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->waitingArt:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    .line 27
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Surface;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Surface;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->surface:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Surface;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->surface:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Surface;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Surface;->setVisibility(I)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->surface:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Surface;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Markers;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Markers;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->markers:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Markers;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->markers:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Markers;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 28
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickupList;

    invoke-direct {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickupList;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->pickupList:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickupList;

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x2

    const/16 v2, 0x35

    invoke-direct {v0, v1, v1, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x41400000    # 12.0f

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->pickupList:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickupList;

    invoke-virtual {p0, v1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 29
    new-instance v0, Landroid/view/ScaleGestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$1;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    .line 33
    new-instance v0, Landroid/view/GestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$2;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$2;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->gestures:Landroid/view/GestureDetector;

    .line 38
    return-void
.end method

.method public static configureReadiness(Landroid/view/View;Landroid/widget/TextView;)V
    .locals 1

    .line 69
    instance-of v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;

    if-eqz v0, :cond_0

    check-cast p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->waitingArt:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    invoke-virtual {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->configureReadiness(Landroid/view/View;Landroid/widget/TextView;)V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->refreshReadiness()V

    :cond_0
    return-void
.end method

.method static synthetic lambda$secondaryLayers$3(Ljava/lang/Integer;)Ljava/util/List;
    .locals 0

    .line 55
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method


# virtual methods
.method apply(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;)V
    .locals 3

    .line 66
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->graphicsUnavailable:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;->field:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->playerX:F

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;->field:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->playerX:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;->field:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->playerY:F

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;->field:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->playerY:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;->field:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->playerZ:F

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;->field:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->playerZ:F

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_2

    :cond_1
    const/4 v0, 0x0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->dragY:F

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->dragX:F

    :cond_2
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->pickupList:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickupList;

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;->field:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->sceneId:Ljava/lang/String;

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;->pickups:Ljava/util/List;

    invoke-virtual {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickupList;->update(Ljava/lang/String;Ljava/util/List;)V

    iget-wide v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;->readNanos:J

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->readNanos:J

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->surface:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Surface;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Surface;->setVisibility(I)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->surface:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Surface;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Surface;->requestRender()V

    return-void
.end method

.method public getDrawAgeNanos()J
    .locals 2

    .line 73
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->drawAgeNanos:J

    return-wide v0
.end method

.method public getReadNanos()J
    .locals 2

    .line 73
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->readNanos:J

    return-wide v0
.end method

.method public getRenderedFrames()J
    .locals 2

    .line 73
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->renderedFrames:J

    return-wide v0
.end method

.method graphicsFailed()V
    .locals 1

    .line 71
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->graphicsUnavailable:Z

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$$ExternalSyntheticLambda2;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public hasDetectedGame()Z
    .locals 1

    .line 72
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->detected:Z

    return v0
.end method

.method public hudTelemetry()Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;
    .locals 7

    .line 80
    new-instance v6, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->message:Ljava/lang/String;

    const/4 v0, 0x0

    new-array v4, v0, [Z

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v5

    const-string v2, "Dragon Quest V"

    const-string v3, ""

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[ZLjava/util/List;)V

    return-object v6
.end method

.method synthetic lambda$graphicsFailed$7$com-chimeragaming-pixelnavigator-games-dragonquestv-DragonQuestVTrackingView()V
    .locals 2

    .line 71
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->detected:Z

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->surface:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Surface;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Surface;->setVisibility(I)V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->refreshReadiness()V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->invalidate()V

    return-void
.end method

.method synthetic lambda$offer$4$com-chimeragaming-pixelnavigator-games-dragonquestv-DragonQuestVTrackingView(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;)V
    .locals 2

    .line 64
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;->posted:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;

    if-ne v0, p1, :cond_0

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;

    if-eqz v0, :cond_0

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->apply(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$onAttachedToWindow$0$com-chimeragaming-pixelnavigator-games-dragonquestv-DragonQuestVTrackingView(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;)V
    .locals 0

    .line 41
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->poll(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;)V

    return-void
.end method

.method synthetic lambda$onAttachedToWindow$1$com-chimeragaming-pixelnavigator-games-dragonquestv-DragonQuestVTrackingView(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;)V
    .locals 8

    .line 41
    :try_start_0
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;-><init>(Landroid/content/Context;)V

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;->atlas:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;-><init>()V

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;->memory:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;->atlas:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Models;)V

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;->actors:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;-><init>()V

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;->pickups:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$$ExternalSyntheticLambda4;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;)V

    sget-object v7, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x1

    invoke-interface/range {v1 .. v7}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 42
    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->lastFailure:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;->close()V

    const-string v0, "Map package unavailable"

    invoke-virtual {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->status(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;Ljava/lang/String;)V

    .line 43
    :goto_0
    return-void
.end method

.method synthetic lambda$poll$2$com-chimeragaming-pixelnavigator-games-dragonquestv-DragonQuestVTrackingView(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;JLcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 46
    :try_start_0
    invoke-virtual {p0, p1, p4, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->prepareScene(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;J)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    new-instance p2, Ljava/io/IOException;

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    :catch_1
    move-exception p1

    throw p1
.end method

.method synthetic lambda$rendered$6$com-chimeragaming-pixelnavigator-games-dragonquestv-DragonQuestVTrackingView()V
    .locals 1

    .line 67
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->detected:Z

    const-string v0, "Live"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->refreshReadiness()V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->invalidate()V

    :cond_0
    return-void
.end method

.method synthetic lambda$status$5$com-chimeragaming-pixelnavigator-games-dragonquestv-DragonQuestVTrackingView(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;Ljava/lang/String;)V
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;

    if-ne v0, p1, :cond_0

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->refreshReadiness()V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->invalidate()V

    :cond_0
    return-void
.end method

.method offer(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;)V
    .locals 2

    .line 64
    iput-object p2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;

    iget-object p2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;->posted:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p2, v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result p2

    if-eqz p2, :cond_0

    new-instance p2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$$ExternalSyntheticLambda3;

    invoke-direct {p2, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$$ExternalSyntheticLambda3;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;)V

    invoke-virtual {p0, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 3

    .line 40
    invoke-super {p0}, Landroid/widget/FrameLayout;->onAttachedToWindow()V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->getDisplay()Landroid/view/Display;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->getDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getDisplayId()I

    move-result v0

    :goto_0
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->viewDisplayId:I

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v2, "dq5_companion_view"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "zoom_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->viewDisplayId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->isFinite(F)Z

    move-result v1

    if-eqz v1, :cond_1

    const/high16 v1, 0x41800000    # 16.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v2

    :cond_1
    iput v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->zoom:F

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$$ExternalSyntheticLambda5;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 43
    return-void
.end method

.method public onCompanionSettingsChanged()V
    .locals 1

    .line 79
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->surface:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Surface;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Surface;->requestRender()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 81
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->saveZoom()V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;->close()V

    :cond_0
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 1

    .line 68
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onDraw(Landroid/graphics/Canvas;)V

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->detected:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->waitingArt:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    invoke-virtual {v0, p1, p0}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->draw(Landroid/graphics/Canvas;Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 74
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->pickupList:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickupList;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickupList;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->pickupList:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickupList;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickupList;->getLeft()I

    move-result v2

    int-to-float v2, v2

    cmpl-float v0, v0, v2

    if-ltz v0, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->pickupList:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickupList;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickupList;->getRight()I

    move-result v2

    int-to-float v2, v2

    cmpg-float v0, v0, v2

    if-gez v0, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->pickupList:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickupList;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickupList;->getTop()I

    move-result v2

    int-to-float v2, v2

    cmpl-float v0, v0, v2

    if-ltz v0, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->pickupList:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickupList;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickupList;->getBottom()I

    move-result v0

    int-to-float v0, v0

    cmpg-float p1, p1, v0

    if-gez p1, :cond_0

    move p1, v1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->listTouch:Z

    :cond_1
    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->listTouch:Z

    xor-int/2addr p1, v1

    return p1
.end method

.method protected onMeasure(II)V
    .locals 4

    .line 75
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->pickupList:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickupList;

    if-eqz v1, :cond_0

    if-lez v0, :cond_0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->pickupList:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickupList;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    const/high16 v3, 0x43700000    # 240.0f

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    int-to-float v0, v0

    const v3, 0x3e99999a    # 0.3f

    mul-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickupList;->maxWidthPixels:I

    :cond_0
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onMeasure(II)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 76
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->gestures:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->performClick()Z

    :cond_0
    return v0
.end method

.method public performClick()Z
    .locals 1

    .line 77
    invoke-super {p0}, Landroid/widget/FrameLayout;->performClick()Z

    const/4 v0, 0x1

    return v0
.end method

.method poll(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;)V
    .locals 18

    .line 45
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;

    if-ne v0, v2, :cond_6

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->isShown()Z

    move-result v0

    if-eqz v0, :cond_6

    iget-boolean v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->graphicsUnavailable:Z

    if-eqz v0, :cond_0

    goto/16 :goto_2

    .line 46
    :cond_0
    :try_start_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;->memory:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;->actors:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;

    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;->pickups:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;

    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$$ExternalSyntheticLambda7;

    invoke-direct {v7, v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$$ExternalSyntheticLambda7;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;J)V

    invoke-virtual {v0, v5, v6, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->readSnapshot(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory$FieldListener;)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory$Snapshot;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v14

    if-nez v0, :cond_1

    const/4 v5, 0x0

    goto :goto_0

    :cond_1
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory$Snapshot;->field:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;

    :goto_0
    move-object v6, v5

    if-nez v6, :cond_2

    const-string v0, "Entering area"

    invoke-virtual {v1, v2, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->status(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;Ljava/lang/String;)V

    return-void

    .line 47
    :cond_2
    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;->atlas:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;

    iget-object v7, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;->memory:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;

    invoke-virtual {v5, v6, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->scene(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Memory;)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;

    move-result-object v7

    if-nez v7, :cond_3

    const-string v0, "Map unavailable in this area"

    invoke-virtual {v1, v2, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->status(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;Ljava/lang/String;)V

    return-void

    .line 48
    :cond_3
    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;->scene:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;

    if-eq v5, v7, :cond_4

    iput-object v7, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;->scene:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;

    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCamera;

    invoke-direct {v5, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCamera;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;)V

    iput-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;->camera:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCamera;

    iget v5, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->sceneAddress:I

    iput v5, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;->sceneAddress:I

    .line 49
    :cond_4
    iget v5, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->sceneAddress:I

    iget v8, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->transitionSceneAddress:I

    if-ne v5, v8, :cond_5

    iget-object v5, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->sceneId:Ljava/lang/String;

    iget-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->transitionSceneId:Ljava/lang/String;

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    iget-wide v8, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->transitionActorsReadyNanos:J

    const-wide/16 v10, 0x0

    cmp-long v5, v8, v10

    if-nez v5, :cond_5

    iput-wide v14, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->transitionActorsReadyNanos:J

    .line 50
    :cond_5
    new-instance v13, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;

    iget-object v8, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;->camera:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCamera;

    iget-object v9, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;->atlas:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;->atlas:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory$Snapshot;->pickups:Ljava/util/List;

    invoke-virtual {v5, v10}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->pickups(Ljava/util/List;)Ljava/util/List;

    move-result-object v10

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory$Snapshot;->actors:Ljava/util/List;

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory$Snapshot;->sceneMeshes:Ljava/util/List;

    invoke-virtual {v1, v2, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->secondaryLayers(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory$Snapshot;)Ljava/util/List;

    move-result-object v0

    sub-long v16, v14, v3

    move-object v5, v13

    move-object v3, v13

    move-object v13, v0

    invoke-direct/range {v5 .. v17}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCamera;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;JJ)V

    invoke-virtual {v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->offer(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 51
    goto :goto_1

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->lastFailure:Ljava/lang/String;

    const-string v0, "Waiting for Dragon Quest V"

    invoke-virtual {v1, v2, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->status(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;Ljava/lang/String;)V

    .line 52
    :goto_1
    return-void

    .line 45
    :cond_6
    :goto_2
    return-void
.end method

.method prepareScene(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;J)V
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 59
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v3, p2

    move-wide/from16 v4, p3

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;->atlas:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;->memory:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;

    invoke-virtual {v2, v3, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->scene(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Memory;)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;

    move-result-object v6

    if-eqz v6, :cond_2

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;->scene:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;

    if-ne v2, v6, :cond_0

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;->sceneAddress:I

    iget v7, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->sceneAddress:I

    if-ne v2, v7, :cond_0

    goto :goto_0

    .line 60
    :cond_0
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;->memory:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;

    const v7, 0x72b694

    const/4 v8, 0x4

    invoke-virtual {v2, v7, v8}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->read(II)[B

    move-result-object v2

    const/4 v7, 0x0

    invoke-static {v2, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->word([BI)I

    move-result v2

    iget v7, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->sceneAddress:I

    if-ne v2, v7, :cond_1

    .line 61
    iput-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;->scene:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;

    iget v2, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->sceneAddress:I

    iput v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;->sceneAddress:I

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCamera;

    invoke-direct {v2, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCamera;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;)V

    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;->camera:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCamera;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v11

    iget-object v2, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->sceneId:Ljava/lang/String;

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->transitionSceneId:Ljava/lang/String;

    iget v2, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->sceneAddress:I

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->transitionSceneAddress:I

    iput-wide v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->transitionStartedNanos:J

    iput-wide v11, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->transitionGeometryReadyNanos:J

    const-wide/16 v7, 0x0

    iput-wide v7, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->transitionFirstFrameNanos:J

    iput-wide v7, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->transitionActorsReadyNanos:J

    .line 62
    new-instance v15, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;

    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;->camera:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCamera;

    iget-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;->atlas:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v9

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v10

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v13

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v14

    sub-long v16, v11, v4

    move-object v2, v15

    move-object/from16 v3, p2

    move-object v4, v6

    move-object v5, v7

    move-object v6, v8

    move-object v7, v9

    move-object v8, v10

    move-object v9, v13

    move-object v10, v14

    move-wide/from16 v13, v16

    invoke-direct/range {v2 .. v14}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCamera;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;JJ)V

    invoke-virtual {v0, v1, v15}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->offer(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;)V

    .line 63
    return-void

    .line 60
    :cond_1
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Native map changed during load"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 59
    :cond_2
    :goto_0
    return-void
.end method

.method refreshReadiness()V
    .locals 3

    .line 70
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->waitingArt:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    const-string v1, "Map package unavailable"

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->message:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "Download the Dragon Quest V maps, then reopen the companion."

    goto :goto_0

    :cond_0
    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->graphicsUnavailable:Z

    if-eqz v1, :cond_1

    const-string v1, "The map renderer could not open on this display. Try the other screen."

    goto :goto_0

    :cond_1
    const-string v1, ""

    :goto_0
    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->updateReadiness(Ljava/lang/String;)V

    return-void
.end method

.method rendered(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;)V
    .locals 4

    .line 67
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;->field:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->sceneAddress:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->transitionSceneAddress:I

    if-ne v0, v1, :cond_0

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;->field:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->sceneId:Ljava/lang/String;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->transitionSceneId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->transitionFirstFrameNanos:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->transitionFirstFrameNanos:J

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->renderer:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->renderer:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->projection:[F

    invoke-virtual {v1}, [F->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [F

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->lastProjection:[F

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->renderer:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;

    iput-object p1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->presented:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->markers:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Markers;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Markers;->postInvalidateOnAnimation()V

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iget-wide v2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;->sampled:J

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->drawAgeNanos:J

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->renderedFrames:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->renderedFrames:J

    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->detected:Z

    if-nez p1, :cond_1

    new-instance p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;)V

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->post(Ljava/lang/Runnable;)Z

    :cond_1
    return-void
.end method

.method saveZoom()V
    .locals 3

    .line 39
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "dq5_companion_view"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "zoom_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->viewDisplayId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->zoom:F

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method secondaryLayers(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory$Snapshot;)Ljava/util/List;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory$Snapshot;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Layer;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 55
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iget-object v1, p2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory$Snapshot;->sceneMeshes:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneMesh;

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneMesh;->sceneAddress:I

    iget-object v4, p2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory$Snapshot;->field:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->sceneAddress:I

    if-eq v3, v4, :cond_0

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneMesh;->sceneAddress:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$$ExternalSyntheticLambda1;

    invoke-direct {v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 56
    :cond_1
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;->atlas:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    const/4 v5, 0x0

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneMesh;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneMesh;->nativeIdentity:Ljava/lang/String;

    iget-object v5, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;->memory:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;

    invoke-virtual {v2, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->scene(ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Memory;)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;

    move-result-object v7

    if-nez v7, :cond_2

    goto :goto_1

    :cond_2
    new-instance v8, Ljava/util/HashMap;

    invoke-direct {v8}, Ljava/util/HashMap;-><init>()V

    new-instance v9, Ljava/util/HashMap;

    invoke-direct {v9}, Ljava/util/HashMap;-><init>()V

    new-instance v10, Ljava/util/HashMap;

    invoke-direct {v10}, Ljava/util/HashMap;-><init>()V

    new-instance v11, Ljava/util/HashMap;

    invoke-direct {v11}, Ljava/util/HashMap;-><init>()V

    new-instance v12, Ljava/util/HashMap;

    invoke-direct {v12}, Ljava/util/HashMap;-><init>()V

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneMesh;

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneMesh;->name:Ljava/lang/String;

    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneMesh;->matrix:[F

    invoke-interface {v8, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneMesh;->name:Ljava/lang/String;

    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneMesh;->weights:[F

    invoke-interface {v9, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneMesh;->name:Ljava/lang/String;

    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneMesh;->textures:Ljava/util/Map;

    invoke-interface {v10, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneMesh;->name:Ljava/lang/String;

    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneMesh;->materials:Ljava/util/Map;

    invoke-interface {v11, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneMesh;->name:Ljava/lang/String;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneMesh;->light:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;

    invoke-interface {v12, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    :cond_3
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Layer;

    move-object v6, v1

    invoke-direct/range {v6 .. v12}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Layer;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;)V

    invoke-interface {p2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1

    :cond_4
    invoke-static {p2}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public setHudEmbedded(Z)V
    .locals 0

    .line 78
    return-void
.end method

.method status(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;Ljava/lang/String;)V
    .locals 1

    .line 65
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;->status:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iput-object p2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;->status:Ljava/lang/String;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$$ExternalSyntheticLambda6;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
