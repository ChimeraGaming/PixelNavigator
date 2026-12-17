.class public final Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;
.super Landroid/view/View;
.source "WizardryScenarioTrackingView.java"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView$Session;
    }
.end annotation


# instance fields
.field volatile active:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView$Session;

.field ageNanos:J

.field final arrow:Landroid/graphics/Path;

.field atlas:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;

.field current:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;

.field detected:Z

.field frames:J

.field final gameId:Ljava/lang/String;

.field final gestures:Landroid/view/GestureDetector;

.field legendFits:Z

.field final mapArea:Landroid/graphics/RectF;

.field final mapFrame:Lcom/chimeragaming/pixelnavigator/ui/DungeonCrawlerFrame;

.field markerDialog:Landroid/app/AlertDialog;

.field message:Ljava/lang/String;

.field final paint:Landroid/graphics/Paint;

.field panX:F

.field panY:F

.field final pinch:Landroid/view/ScaleGestureDetector;

.field readNanos:J

.field final scenario:I

.field selectedMarker:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;

.field selectedNote:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Note;

.field shownBattle:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle;

.field final waitingArt:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

.field zoom:F


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 3

    .line 17
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 14
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->legendFits:Z

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->arrow:Landroid/graphics/Path;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->mapArea:Landroid/graphics/RectF;

    .line 15
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->zoom:F

    const-string v0, "Waiting for Wizardry"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->message:Ljava/lang/String;

    .line 17
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/DungeonCrawlerFrame;

    invoke-direct {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/DungeonCrawlerFrame;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->mapFrame:Lcom/chimeragaming/pixelnavigator/ui/DungeonCrawlerFrame;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->gameId:Ljava/lang/String;

    invoke-static {p2}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;->scenario(Ljava/lang/String;)I

    move-result p2

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->scenario:I

    const p2, -0xfdf8ef

    invoke-virtual {p0, p2}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->setBackgroundColor(I)V

    new-instance p2, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "shared/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->gameId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/waiting.png"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/high16 v1, -0x1000000

    const/4 v2, -0x1

    invoke-direct {p2, p1, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->waitingArt:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    new-instance p2, Landroid/view/GestureDetector;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView$1;

    invoke-direct {v0, p0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;)V

    invoke-direct {p2, p1, v0}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->gestures:Landroid/view/GestureDetector;

    new-instance p2, Landroid/view/ScaleGestureDetector;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView$2;

    invoke-direct {v0, p0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView$2;-><init>(Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;)V

    invoke-direct {p2, p1, v0}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    return-void
.end method

.method public static configureReadiness(Landroid/view/View;Landroid/widget/TextView;)V
    .locals 1

    .line 44
    instance-of v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;

    if-eqz v0, :cond_0

    check-cast p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->waitingArt:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    invoke-virtual {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->configureReadiness(Landroid/view/View;Landroid/widget/TextView;)V

    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->waitingArt:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    const-string p1, ""

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->updateReadiness(Ljava/lang/String;)V

    :cond_0
    return-void
.end method


# virtual methods
.method apply(Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;)V
    .locals 3

    .line 20
    iget-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;->battleMode:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->markerDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->markerDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    :cond_0
    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->selectedMarker:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->selectedNote:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Note;

    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;->level:I

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;->level:I

    if-eq v0, v2, :cond_3

    :cond_2
    const/4 v0, 0x0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->panY:F

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->panX:F

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->markerDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->markerDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    :cond_3
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->selectedNote:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Note;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->selectedNote:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Note;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Note;->visible(Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;)Z

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->markerDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->markerDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    :cond_4
    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->selectedNote:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Note;

    :cond_5
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->selectedMarker:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->selectedMarker:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;->visible(Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;)Z

    move-result v0

    if-nez v0, :cond_7

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->markerDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->markerDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    :cond_6
    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->selectedMarker:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;

    :cond_7
    iget-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;->battleMode:Z

    if-eqz v0, :cond_8

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;->battle:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle;

    if-eqz v0, :cond_9

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;->battle:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->shownBattle:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle;

    goto :goto_0

    :cond_8
    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->shownBattle:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle;

    :cond_9
    :goto_0
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->detected:Z

    const-string p1, "Live"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->message:Ljava/lang/String;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->waitingArt:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    const-string v0, ""

    invoke-virtual {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->updateReadiness(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->invalidate()V

    return-void
.end method

.method configureMapArea()V
    .locals 9

    .line 21
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->getResources()Landroid/content/res/Resources;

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

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->getWidth()I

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

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->getHeight()I

    move-result v6

    int-to-float v6, v6

    const/high16 v7, 0x42700000    # 60.0f

    mul-float/2addr v7, v0

    const/high16 v8, 0x430c0000    # 140.0f

    invoke-static {v8, v7}, Ljava/lang/Math;->max(FF)F

    move-result v7

    sub-float/2addr v6, v7

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->getWidth()I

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

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->getDisplay()Landroid/view/Display;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->getDisplay()Landroid/view/Display;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Display;->getDisplayId()I

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v1, v0

    div-float/2addr v1, v4

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v2, v1

    sub-float v1, v2, v0

    :goto_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->mapArea:Landroid/graphics/RectF;

    add-float v4, v1, v0

    add-float/2addr v0, v3

    invoke-virtual {v2, v1, v3, v4, v0}, Landroid/graphics/RectF;->set(FFFF)V

    return-void
.end method

.method public dismissPanels()V
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->markerDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->markerDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    :cond_0
    return-void
.end method

.method drawBattle(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle;)V
    .locals 35

    .line 35
    move-object/from16 v0, p0

    move-object/from16 v9, p1

    move-object/from16 v10, p2

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->mapFrame:Lcom/chimeragaming/pixelnavigator/ui/DungeonCrawlerFrame;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->getWidth()I

    move-result v2

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->getHeight()I

    move-result v3

    const/4 v11, 0x0

    invoke-virtual {v1, v11, v11, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/DungeonCrawlerFrame;->setBounds(IIII)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->mapFrame:Lcom/chimeragaming/pixelnavigator/ui/DungeonCrawlerFrame;

    invoke-virtual {v1, v9}, Lcom/chimeragaming/pixelnavigator/ui/DungeonCrawlerFrame;->draw(Landroid/graphics/Canvas;)V

    iget-object v1, v10, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle;->groups:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/4 v12, -0x1

    const/high16 v13, 0x40000000    # 2.0f

    if-eqz v1, :cond_0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v12}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    const/high16 v3, 0x41a00000    # 20.0f

    mul-float/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v13

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v13

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->ascent()F

    move-result v3

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v4}, Landroid/graphics/Paint;->descent()F

    move-result v4

    add-float/2addr v3, v4

    div-float/2addr v3, v13

    sub-float/2addr v2, v3

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    const-string v4, "No active enemies"

    invoke-virtual {v9, v4, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    return-void

    :cond_0
    iget-object v1, v10, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle;->groups:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v14

    const/4 v15, 0x1

    if-ne v14, v15, :cond_1

    move v8, v15

    goto :goto_0

    :cond_1
    const/4 v1, 0x2

    move v8, v1

    :goto_0
    add-int v1, v14, v8

    sub-int/2addr v1, v15

    div-int/2addr v1, v8

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->getWidth()I

    move-result v2

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->getHeight()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    int-to-float v2, v2

    const v3, 0x3d0f5c29    # 0.035f

    mul-float v16, v2, v3

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float v3, v16, v13

    sub-float/2addr v2, v3

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->getHeight()I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v4, v3

    const v3, 0x3f333333    # 0.7f

    mul-float v17, v16, v3

    add-int/lit8 v3, v8, -0x1

    int-to-float v3, v3

    mul-float v3, v3, v17

    sub-float/2addr v2, v3

    int-to-float v5, v8

    div-float/2addr v2, v5

    const v6, 0x3f99999a    # 1.2f

    mul-float/2addr v6, v4

    invoke-static {v2, v6}, Ljava/lang/Math;->min(FF)F

    move-result v7

    add-int/lit8 v2, v1, -0x1

    int-to-float v2, v2

    mul-float v2, v2, v17

    sub-float/2addr v4, v2

    int-to-float v1, v1

    div-float v6, v4, v1

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v5, v7

    sub-float/2addr v1, v5

    sub-float/2addr v1, v3

    div-float v18, v1, v13

    .line 36
    move v5, v11

    :goto_1
    if-ge v5, v14, :cond_6

    .line 37
    iget-object v1, v10, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle;->groups:Ljava/util/List;

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle$Group;

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;->enemies:Ljava/util/Map;

    iget v2, v4, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle$Group;->id:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Enemy;

    if-nez v3, :cond_2

    move v15, v5

    move/from16 v31, v6

    move/from16 v26, v7

    move/from16 v25, v8

    move/from16 v22, v13

    move v13, v11

    goto/16 :goto_5

    :cond_2
    rem-int v1, v5, v8

    int-to-float v1, v1

    add-float v2, v7, v17

    mul-float/2addr v1, v2

    add-float v19, v18, v1

    div-int v1, v5, v8

    int-to-float v1, v1

    add-float v2, v6, v17

    mul-float/2addr v1, v2

    add-float v20, v16, v1

    invoke-static {v7, v6}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const v2, 0x3d3851ec    # 0.045f

    mul-float/2addr v1, v2

    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v21

    const/high16 v1, 0x41980000    # 19.0f

    div-float v1, v7, v1

    const/high16 v2, 0x41500000    # 13.0f

    div-float v2, v6, v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 38
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v11, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v11}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->getWidth()I

    move-result v11

    int-to-float v11, v11

    const/high16 v23, 0x447a0000    # 1000.0f

    div-float v11, v11, v23

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-static {v15, v11}, Ljava/lang/Math;->max(FF)F

    move-result v11

    invoke-virtual {v1, v11}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    const v11, -0x272728

    invoke-virtual {v1, v11}, Landroid/graphics/Paint;->setColor(I)V

    add-float v15, v19, v7

    add-float v24, v20, v6

    const/high16 v25, 0x40a00000    # 5.0f

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v26, 0x40a00000    # 5.0f

    move-object/from16 v27, v1

    move-object/from16 v1, p1

    move v11, v2

    move/from16 v2, v19

    move-object v13, v3

    move/from16 v3, v20

    move-object/from16 v30, v4

    move v4, v15

    move v15, v5

    move/from16 v5, v24

    move/from16 v31, v6

    move/from16 v6, v26

    move/from16 v26, v7

    move/from16 v7, v25

    move/from16 v25, v8

    move-object/from16 v8, v27

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v12}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v11}, Landroid/graphics/Paint;->setTextSize(F)V

    move-object/from16 v7, v30

    invoke-virtual {v13, v7}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Enemy;->title(Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle$Group;)Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float v3, v26, v2

    add-float v3, v19, v3

    add-float v20, v20, v21

    add-float v2, v20, v11

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v9, v1, v3, v2, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 39
    iget-object v1, v13, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Enemy;->art:[Landroid/graphics/Bitmap;

    iget-boolean v2, v7, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle$Group;->identified:Z

    aget-object v1, v1, v2

    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle$Group;->hp:[I

    array-length v2, v2

    const/4 v3, 0x3

    if-le v2, v3, :cond_3

    goto :goto_2

    :cond_3
    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle$Group;->hp:[I

    array-length v3, v2

    :goto_2
    move v8, v3

    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle$Group;->hp:[I

    array-length v2, v2

    add-int/2addr v2, v8

    const/4 v13, 0x1

    sub-int/2addr v2, v13

    div-int/2addr v2, v8

    int-to-float v2, v2

    const v23, 0x3fe66666    # 1.8f

    mul-float v2, v2, v23

    const v3, 0x3fa66666    # 1.3f

    add-float/2addr v2, v3

    mul-float/2addr v2, v11

    const/high16 v3, 0x40000000    # 2.0f

    mul-float v4, v11, v3

    add-float v20, v20, v4

    sub-float v24, v24, v21

    sub-float v24, v24, v2

    if-eqz v1, :cond_4

    mul-float v2, v21, v3

    sub-float v2, v26, v2

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    sub-float v3, v24, v20

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float v4, v3, v4

    invoke-static {v2, v4}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const v4, 0x3dcccccd    # 0.1f

    invoke-static {v4, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v2

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v5, v2

    new-instance v2, Landroid/graphics/RectF;

    sub-float v6, v26, v4

    const/high16 v27, 0x40000000    # 2.0f

    div-float v6, v6, v27

    add-float v6, v19, v6

    sub-float v29, v3, v5

    div-float v29, v29, v27

    add-float v13, v20, v29

    add-float v4, v26, v4

    div-float v4, v4, v27

    add-float v4, v19, v4

    add-float/2addr v3, v5

    div-float v3, v3, v27

    add-float v3, v20, v3

    invoke-direct {v2, v6, v13, v4, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v13, 0x0

    invoke-virtual {v3, v13}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    const/4 v3, 0x0

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v9, v1, v3, v2, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_3

    :cond_4
    const/4 v13, 0x0

    .line 40
    :goto_3
    const/high16 v1, 0x40000000    # 2.0f

    mul-float v2, v21, v1

    sub-float v1, v26, v2

    int-to-float v2, v8

    div-float v20, v1, v2

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    const v2, 0x3f59999a    # 0.85f

    mul-float/2addr v2, v11

    const/high16 v3, 0x41180000    # 9.5f

    div-float v3, v20, v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    move v6, v13

    :goto_4
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle$Group;->hp:[I

    array-length v1, v1

    if-ge v6, v1, :cond_5

    add-float v1, v19, v21

    rem-int v2, v6, v8

    int-to-float v2, v2

    mul-float v2, v2, v20

    add-float/2addr v1, v2

    const/high16 v2, 0x3fc00000    # 1.5f

    mul-float/2addr v2, v11

    add-float v2, v24, v2

    div-int v3, v6, v8

    int-to-float v3, v3

    mul-float/2addr v3, v11

    mul-float v3, v3, v23

    add-float/2addr v2, v3

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3, v12}, Landroid/graphics/Paint;->setColor(I)V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "HP "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v7, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle$Group;->hp:[I

    aget v4, v4, v6

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " / "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v7, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle$Group;->maxHp:[I

    aget v4, v4, v6

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/high16 v22, 0x40000000    # 2.0f

    div-float v4, v20, v22

    add-float/2addr v4, v1

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v9, v3, v4, v2, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    const v4, -0xcccccd

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    const v3, 0x3ecccccd    # 0.4f

    mul-float v3, v3, v21

    add-float v27, v1, v3

    const v4, 0x3e99999a    # 0.3f

    mul-float/2addr v4, v11

    add-float v29, v2, v4

    add-float v1, v1, v20

    sub-float v4, v1, v3

    const v1, 0x3ee66666    # 0.45f

    mul-float/2addr v1, v11

    add-float v32, v2, v1

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move/from16 v2, v27

    move/from16 v3, v29

    move-object/from16 v33, v5

    move/from16 v5, v32

    move/from16 v34, v6

    move-object/from16 v6, v33

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    const v6, -0x272728

    invoke-virtual {v1, v6}, Landroid/graphics/Paint;->setColor(I)V

    const v1, 0x3f4ccccd    # 0.8f

    mul-float v1, v1, v21

    sub-float v1, v20, v1

    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle$Group;->hp:[I

    aget v2, v2, v34

    int-to-float v2, v2

    mul-float/2addr v1, v2

    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle$Group;->maxHp:[I

    aget v2, v2, v34

    int-to-float v2, v2

    div-float/2addr v1, v2

    add-float v4, v27, v1

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move/from16 v2, v27

    move-object/from16 v27, v5

    move/from16 v5, v32

    move/from16 v28, v6

    move-object/from16 v6, v27

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v6, v34, 0x1

    goto/16 :goto_4

    :cond_5
    const/high16 v22, 0x40000000    # 2.0f

    .line 36
    :goto_5
    add-int/lit8 v5, v15, 0x1

    move v11, v13

    move/from16 v13, v22

    move/from16 v8, v25

    move/from16 v7, v26

    move/from16 v6, v31

    const/4 v15, 0x1

    goto/16 :goto_1

    .line 41
    :cond_6
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 42
    return-void
.end method

.method drawMapLegend(Landroid/graphics/Canvas;)V
    .locals 24

    .line 24
    move-object/from16 v7, p0

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v8, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v0, 0x41d00000    # 26.0f

    mul-float/2addr v0, v8

    const/high16 v1, 0x42480000    # 50.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v9

    const/high16 v0, 0x41a00000    # 20.0f

    mul-float v5, v8, v0

    add-float v10, v9, v5

    const/high16 v0, 0x41900000    # 18.0f

    mul-float v11, v8, v0

    const/4 v0, 0x1

    iput-boolean v0, v7, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->legendFits:Z

    const-string v2, "MAP"

    const v6, -0x1c1201

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v9

    move v4, v10

    invoke-virtual/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->legendLine(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    const/high16 v0, 0x41b00000    # 22.0f

    mul-float/2addr v0, v8

    add-float/2addr v10, v0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Level "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;->level:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/high16 v0, 0x41400000    # 12.0f

    mul-float v12, v8, v0

    const v6, -0x514334

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v4, v10

    move v5, v12

    invoke-virtual/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->legendLine(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    const/high16 v0, 0x42140000    # 37.0f

    mul-float/2addr v0, v8

    add-float/2addr v10, v0

    const-string v22, "?  Information"

    const-string v23, "Current position"

    const-string v13, "Door"

    const-string v14, "U  Stairs up"

    const-string v15, "D  Stairs down"

    const-string v16, "T  Teleport"

    const-string v17, "I  Item"

    const-string v18, "!  Encounter / danger"

    const-string v19, "K  Item requirement"

    const-string v20, "G  Guardian"

    const-string v21, "F  Fountain / pool"

    filled-new-array/range {v13 .. v23}, [Ljava/lang/String;

    move-result-object v13

    const/4 v0, 0x0

    move v14, v10

    move v10, v0

    :goto_0
    const/16 v0, 0xb

    if-ge v10, v0, :cond_3

    aget-object v2, v13, v10

    const-string v0, "! "

    invoke-virtual {v2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, -0x5b95

    :goto_1
    move v6, v0

    goto :goto_3

    :cond_0
    const-string v0, "Door"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "I "

    invoke-virtual {v2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_2

    :cond_1
    const v0, -0x516701

    goto :goto_1

    :cond_2
    :goto_2
    const v0, -0xb32601

    goto :goto_1

    :goto_3
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v9

    move v4, v14

    move v5, v12

    invoke-virtual/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->legendLine(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    add-float/2addr v14, v11

    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    :cond_3
    const/high16 v0, 0x41600000    # 14.0f

    mul-float/2addr v0, v8

    add-float v4, v14, v0

    const/high16 v0, 0x41300000    # 11.0f

    mul-float v5, v8, v0

    const v6, -0x514334

    const-string v2, "Hold a marker"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v9

    invoke-virtual/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->legendLine(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    return-void
.end method

.method geometry()[F
    .locals 5

    .line 22
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->configureMapArea()V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->mapArea:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/high16 v1, 0x41a00000    # 20.0f

    div-float/2addr v0, v1

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->zoom:F

    mul-float/2addr v0, v1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->mapArea:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    const/high16 v2, 0x41200000    # 10.0f

    mul-float/2addr v2, v0

    sub-float/2addr v1, v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->mapArea:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    sub-float/2addr v3, v2

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->zoom:F

    const/high16 v4, 0x3f800000    # 1.0f

    cmpl-float v2, v2, v4

    if-lez v2, :cond_0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;

    if-eqz v2, :cond_0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->mapArea:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;->x:I

    int-to-float v2, v2

    const/high16 v3, 0x3f000000    # 0.5f

    add-float/2addr v2, v3

    mul-float/2addr v2, v0

    sub-float/2addr v1, v2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->mapArea:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;->y:I

    rsub-int/lit8 v4, v4, 0x13

    int-to-float v4, v4

    add-float/2addr v4, v3

    mul-float/2addr v4, v0

    sub-float v3, v2, v4

    :cond_0
    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->panX:F

    add-float/2addr v1, v2

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->panY:F

    add-float/2addr v3, v2

    const/4 v2, 0x3

    new-array v2, v2, [F

    const/4 v4, 0x0

    aput v0, v2, v4

    const/4 v0, 0x1

    aput v1, v2, v0

    const/4 v0, 0x2

    aput v3, v2, v0

    return-object v2
.end method

.method public getDrawAgeNanos()J
    .locals 2

    .line 43
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->ageNanos:J

    return-wide v0
.end method

.method public getReadNanos()J
    .locals 2

    .line 43
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->readNanos:J

    return-wide v0
.end method

.method public getRenderedFrames()J
    .locals 2

    .line 43
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->frames:J

    return-wide v0
.end method

.method public hasDetectedGame()Z
    .locals 1

    .line 43
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->detected:Z

    return v0
.end method

.method holdMarker(FF)V
    .locals 17

    .line 33
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;

    if-eqz v1, :cond_9

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;

    if-eqz v1, :cond_9

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;

    iget-boolean v1, v1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;->battleMode:Z

    if-eqz v1, :cond_0

    goto/16 :goto_1

    :cond_0
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->geometry()[F

    move-result-object v1

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;->stairs:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const-string v4, "Close"

    const v5, 0x3ee66666    # 0.45f

    const/high16 v6, 0x41600000    # 14.0f

    const/4 v7, 0x2

    const/4 v8, 0x1

    const/4 v9, 0x0

    const/high16 v10, 0x3f000000    # 0.5f

    const/4 v11, 0x0

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Stair;

    iget v12, v3, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Stair;->level:I

    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;

    iget v13, v13, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;->level:I

    if-ne v12, v13, :cond_1

    aget v8, v1, v8

    sub-float v8, p1, v8

    iget v12, v3, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Stair;->x:I

    int-to-float v12, v12

    add-float/2addr v12, v10

    aget v13, v1, v11

    mul-float/2addr v12, v13

    sub-float/2addr v8, v12

    float-to-double v12, v8

    aget v7, v1, v7

    sub-float v7, p2, v7

    iget v8, v3, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Stair;->y:I

    rsub-int/lit8 v8, v8, 0x13

    int-to-float v8, v8

    add-float/2addr v8, v10

    aget v10, v1, v11

    mul-float/2addr v8, v10

    sub-float/2addr v7, v8

    float-to-double v7, v7

    invoke-static {v12, v13, v7, v8}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v7

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    invoke-virtual {v10}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v10

    iget v10, v10, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v10, v6

    aget v6, v1, v11

    mul-float/2addr v6, v5

    invoke-static {v10, v6}, Ljava/lang/Math;->max(FF)F

    move-result v5

    float-to-double v5, v5

    cmpg-double v5, v7, v5

    if-gtz v5, :cond_1

    iput-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->selectedMarker:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->markerDialog:Landroid/app/AlertDialog;

    if-eqz v1, :cond_2

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->markerDialog:Landroid/app/AlertDialog;

    invoke-virtual {v1}, Landroid/app/AlertDialog;->dismiss()V

    :cond_2
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Stair;->title()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Stair;->detail()Ljava/lang/String;

    move-result-object v2

    :goto_0
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v4, v9}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->markerDialog:Landroid/app/AlertDialog;

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->markerDialog:Landroid/app/AlertDialog;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/PopupTheme;->show(Landroid/app/Dialog;)V

    invoke-virtual {v0, v11}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->performHapticFeedback(I)Z

    return-void

    :cond_3
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;->markers:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;

    invoke-virtual {v3, v12}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;->visible(Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;)Z

    move-result v12

    if-eqz v12, :cond_4

    aget v12, v1, v8

    sub-float v12, p1, v12

    iget v13, v3, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;->x:I

    int-to-float v13, v13

    add-float/2addr v13, v10

    aget v14, v1, v11

    mul-float/2addr v13, v14

    sub-float/2addr v12, v13

    float-to-double v12, v12

    aget v14, v1, v7

    sub-float v14, p2, v14

    iget v15, v3, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;->y:I

    rsub-int/lit8 v15, v15, 0x13

    int-to-float v15, v15

    add-float/2addr v15, v10

    aget v16, v1, v11

    mul-float v15, v15, v16

    sub-float/2addr v14, v15

    float-to-double v14, v14

    invoke-static {v12, v13, v14, v15}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v12

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v14

    invoke-virtual {v14}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v14

    iget v14, v14, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v14, v6

    aget v15, v1, v11

    mul-float/2addr v15, v5

    invoke-static {v14, v15}, Ljava/lang/Math;->max(FF)F

    move-result v14

    float-to-double v14, v14

    cmpg-double v12, v12, v14

    if-gtz v12, :cond_4

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->markerDialog:Landroid/app/AlertDialog;

    if-eqz v1, :cond_5

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->markerDialog:Landroid/app/AlertDialog;

    invoke-virtual {v1}, Landroid/app/AlertDialog;->dismiss()V

    :cond_5
    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->selectedMarker:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;

    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v2, v3, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;->title:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;->detail()Ljava/lang/String;

    move-result-object v2

    goto/16 :goto_0

    :cond_6
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;->notes:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_7
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_9

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Note;

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;

    invoke-virtual {v3, v12}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Note;->visible(Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;)Z

    move-result v12

    if-eqz v12, :cond_7

    aget v12, v1, v8

    sub-float v12, p1, v12

    iget v13, v3, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Note;->x:I

    int-to-float v13, v13

    add-float/2addr v13, v10

    aget v14, v1, v11

    mul-float/2addr v13, v14

    sub-float/2addr v12, v13

    float-to-double v12, v12

    aget v14, v1, v7

    sub-float v14, p2, v14

    iget v15, v3, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Note;->y:I

    rsub-int/lit8 v15, v15, 0x13

    int-to-float v15, v15

    add-float/2addr v15, v10

    aget v16, v1, v11

    mul-float v15, v15, v16

    sub-float/2addr v14, v15

    float-to-double v14, v14

    invoke-static {v12, v13, v14, v15}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v12

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v14

    invoke-virtual {v14}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v14

    iget v14, v14, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v14, v6

    aget v15, v1, v11

    mul-float/2addr v15, v5

    invoke-static {v14, v15}, Ljava/lang/Math;->max(FF)F

    move-result v14

    float-to-double v14, v14

    cmpg-double v12, v12, v14

    if-gtz v12, :cond_7

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->markerDialog:Landroid/app/AlertDialog;

    if-eqz v1, :cond_8

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->markerDialog:Landroid/app/AlertDialog;

    invoke-virtual {v1}, Landroid/app/AlertDialog;->dismiss()V

    :cond_8
    iput-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->selectedMarker:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->selectedNote:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Note;

    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v2, v3, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Note;->title:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    iget-object v2, v3, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Note;->detail:Ljava/lang/String;

    goto/16 :goto_0

    :cond_9
    :goto_1
    return-void
.end method

.method public hudTelemetry()Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;
    .locals 7

    .line 47
    new-instance v6, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->message:Ljava/lang/String;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->gameId:Ljava/lang/String;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;->title(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v0, 0x0

    new-array v4, v0, [Z

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v5

    const-string v3, ""

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[ZLjava/util/List;)V

    return-object v6
.end method

.method public isMapLegendFitting()Z
    .locals 1

    .line 25
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->legendFits:Z

    return v0
.end method

.method label(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V
    .locals 2

    .line 26
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p6}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p6, p5}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    sget-object p6, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {p5, p6}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, p5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method synthetic lambda$onAttachedToWindow$0$com-chimeragaming-pixelnavigator-games-wizardry-WizardryScenarioTrackingView(Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;)V
    .locals 1

    .line 18
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView$Session;

    if-ne v0, p1, :cond_0

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;

    :cond_0
    return-void
.end method

.method synthetic lambda$onAttachedToWindow$1$com-chimeragaming-pixelnavigator-games-wizardry-WizardryScenarioTrackingView(Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView$Session;)V
    .locals 0

    .line 18
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->poll(Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView$Session;)V

    return-void
.end method

.method synthetic lambda$onAttachedToWindow$2$com-chimeragaming-pixelnavigator-games-wizardry-WizardryScenarioTrackingView()V
    .locals 2

    .line 18
    const-string v0, "Download the Wizardry maps, then reopen the companion."

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->message:Ljava/lang/String;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->waitingArt:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->message:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->updateReadiness(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->invalidate()V

    return-void
.end method

.method synthetic lambda$onAttachedToWindow$3$com-chimeragaming-pixelnavigator-games-wizardry-WizardryScenarioTrackingView(Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView$Session;)V
    .locals 9

    .line 18
    :try_start_0
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->gameId:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const-string v1, "com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView$Session;->client:Ljava/lang/Object;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState;

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView$Session;->client:Ljava/lang/Object;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->scenario:I

    invoke-direct {v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState;-><init>(Ljava/lang/Object;I)V

    iput-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;)V

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->post(Ljava/lang/Runnable;)Z

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView$Session;)V

    sget-object v8, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x1

    invoke-interface/range {v2 .. v8}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView$$ExternalSyntheticLambda2;-><init>(Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->post(Ljava/lang/Runnable;)Z

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView$Session;->close()V

    :goto_0
    return-void
.end method

.method synthetic lambda$poll$4$com-chimeragaming-pixelnavigator-games-wizardry-WizardryScenarioTrackingView(Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView$Session;)V
    .locals 4

    .line 19
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView$Session;->posted:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView$Session;

    if-ne v0, p1, :cond_0

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;

    if-eqz v0, :cond_0

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->apply(Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;)V

    iget-wide v0, p1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView$Session;->read:J

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->readNanos:J

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iget-wide v2, p1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView$Session;->sampled:J

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->ageNanos:J

    :cond_0
    return-void
.end method

.method legendLine(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V
    .locals 4

    .line 23
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->mapArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    sub-float/2addr v1, p3

    const/high16 v2, 0x41400000    # 12.0f

    mul-float/2addr v2, v0

    sub-float/2addr v1, v2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, p5}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, p2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v2

    cmpl-float v3, v2, v1

    if-lez v3, :cond_0

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    mul-float/2addr p5, v1

    div-float/2addr p5, v2

    invoke-virtual {v3, p5}, Landroid/graphics/Paint;->setTextSize(F)V

    :cond_0
    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p5, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p5, p6}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, p5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1}, Landroid/graphics/Paint;->getTextSize()F

    move-result p1

    const/high16 p2, 0x41100000    # 9.0f

    mul-float/2addr p2, v0

    cmpg-float p1, p1, p2

    if-ltz p1, :cond_1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->getHeight()I

    move-result p1

    int-to-float p1, p1

    const/high16 p2, 0x42280000    # 42.0f

    mul-float/2addr v0, p2

    sub-float/2addr p1, v0

    cmpl-float p1, p4, p1

    if-lez p1, :cond_2

    :cond_1
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->legendFits:Z

    :cond_2
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 3

    .line 18
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView$Session;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView$Session;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView$Session;

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0, v0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView$$ExternalSyntheticLambda4;-><init>(Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView$Session;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onCompanionSettingsChanged()V
    .locals 0

    .line 47
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->invalidate()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 46
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->dismissPanels()V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView$Session;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView$Session;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView$Session;->close()V

    :cond_0
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 27

    .line 27
    move-object/from16 v0, p0

    move-object/from16 v7, p1

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;

    if-eqz v1, :cond_24

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;

    if-nez v1, :cond_0

    goto/16 :goto_1b

    :cond_0
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;

    iget-boolean v1, v1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;->battleMode:Z

    const-wide/16 v8, 0x1

    if-eqz v1, :cond_1

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->shownBattle:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle;

    if-eqz v1, :cond_1

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;->enemies:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->shownBattle:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle;

    invoke-virtual {v0, v7, v1}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->drawBattle(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle;)V

    iget-wide v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->frames:J

    add-long/2addr v1, v8

    iput-wide v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->frames:J

    return-void

    :cond_1
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->mapFrame:Lcom/chimeragaming/pixelnavigator/ui/DungeonCrawlerFrame;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->getWidth()I

    move-result v2

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->getHeight()I

    move-result v3

    const/4 v10, 0x0

    invoke-virtual {v1, v10, v10, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/DungeonCrawlerFrame;->setBounds(IIII)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->mapFrame:Lcom/chimeragaming/pixelnavigator/ui/DungeonCrawlerFrame;

    invoke-virtual {v1, v7}, Lcom/chimeragaming/pixelnavigator/ui/DungeonCrawlerFrame;->draw(Landroid/graphics/Canvas;)V

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->configureMapArea()V

    invoke-virtual/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->drawMapLegend(Landroid/graphics/Canvas;)V

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->geometry()[F

    move-result-object v1

    aget v11, v1, v10

    const/4 v12, 0x1

    aget v13, v1, v12

    const/4 v14, 0x2

    aget v15, v1, v14

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->mapArea:Landroid/graphics/RectF;

    invoke-virtual {v7, v1}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    const v6, -0xe7d7c8

    invoke-virtual {v1, v6}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v1, 0x41a00000    # 20.0f

    mul-float/2addr v1, v11

    add-float v4, v13, v1

    add-float v5, v15, v1

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v13

    move-object/from16 v16, v3

    move v3, v15

    move v10, v6

    move-object/from16 v6, v16

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    const v2, 0x3d0f5c29    # 0.035f

    mul-float v6, v11, v2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 28
    const/4 v4, 0x0

    :goto_0
    const/4 v2, 0x3

    const/16 v1, 0x14

    const/16 v16, 0x0

    if-ge v4, v1, :cond_13

    const/4 v8, 0x0

    :goto_1
    if-ge v8, v1, :cond_12

    const/4 v9, 0x0

    :goto_2
    const/4 v1, 0x4

    if-ge v9, v1, :cond_11

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;->level:I

    invoke-virtual {v1, v3, v8, v4, v9}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;->boundary(IIII)I

    move-result v3

    if-nez v3, :cond_2

    move/from16 v25, v4

    move v10, v5

    move v2, v6

    const/16 v18, 0x14

    const v24, -0xb32601

    goto/16 :goto_10

    :cond_2
    int-to-float v1, v8

    mul-float/2addr v1, v11

    add-float/2addr v1, v13

    rsub-int/lit8 v5, v4, 0x13

    int-to-float v5, v5

    mul-float/2addr v5, v11

    add-float/2addr v5, v15

    if-ne v9, v12, :cond_3

    add-float v20, v1, v11

    goto :goto_3

    :cond_3
    move/from16 v20, v1

    :goto_3
    if-ne v9, v14, :cond_4

    add-float v21, v5, v11

    goto :goto_4

    :cond_4
    move/from16 v21, v5

    :goto_4
    if-ne v9, v2, :cond_5

    goto :goto_5

    :cond_5
    add-float/2addr v1, v11

    :goto_5
    move/from16 v22, v1

    if-nez v9, :cond_6

    goto :goto_6

    :cond_6
    add-float/2addr v5, v11

    :goto_6
    move/from16 v23, v5

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    const v5, -0x403b37

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v18, 0x14

    move-object/from16 v1, p1

    move/from16 v2, v20

    move v12, v3

    move/from16 v3, v21

    move/from16 v25, v4

    move/from16 v4, v22

    move-object/from16 v19, v5

    move/from16 v5, v23

    move/from16 v26, v6

    move-object/from16 v6, v19

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    if-lt v12, v14, :cond_10

    add-float v20, v20, v22

    const/high16 v1, 0x40000000    # 2.0f

    div-float v20, v20, v1

    add-float v21, v21, v23

    div-float v21, v21, v1

    const v1, 0x3e3851ec    # 0.18f

    mul-float v12, v11, v1

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    const v2, 0x3dcccccd    # 0.1f

    mul-float/2addr v2, v11

    const/high16 v3, 0x40400000    # 3.0f

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    rem-int/lit8 v6, v9, 0x2

    if-nez v6, :cond_7

    move v1, v12

    goto :goto_7

    :cond_7
    move/from16 v1, v16

    :goto_7
    sub-float v2, v20, v1

    const/4 v1, 0x1

    if-ne v6, v1, :cond_8

    move v1, v12

    goto :goto_8

    :cond_8
    move/from16 v1, v16

    :goto_8
    sub-float v3, v21, v1

    if-nez v6, :cond_9

    move v1, v12

    goto :goto_9

    :cond_9
    move/from16 v1, v16

    :goto_9
    add-float v4, v20, v1

    const/4 v1, 0x1

    if-ne v6, v1, :cond_a

    move v1, v12

    goto :goto_a

    :cond_a
    move/from16 v1, v16

    :goto_a
    add-float v5, v21, v1

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v19, v1

    move-object/from16 v1, p1

    move v14, v6

    move-object/from16 v6, v19

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    const v2, 0x3d3851ec    # 0.045f

    mul-float/2addr v2, v11

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v6, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    const v5, -0xb32601

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setColor(I)V

    if-nez v14, :cond_b

    move v1, v12

    goto :goto_b

    :cond_b
    move/from16 v1, v16

    :goto_b
    sub-float v2, v20, v1

    const/4 v1, 0x1

    if-ne v14, v1, :cond_c

    move v1, v12

    goto :goto_c

    :cond_c
    move/from16 v1, v16

    :goto_c
    sub-float v3, v21, v1

    if-nez v14, :cond_d

    move v1, v12

    goto :goto_d

    :cond_d
    move/from16 v1, v16

    :goto_d
    add-float v4, v20, v1

    const/4 v1, 0x1

    if-ne v14, v1, :cond_e

    move v1, v12

    goto :goto_e

    :cond_e
    move/from16 v1, v16

    :goto_e
    add-float v19, v21, v1

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v23, v1

    move-object/from16 v1, p1

    move/from16 v24, v5

    move/from16 v5, v19

    move v10, v6

    move-object/from16 v6, v23

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const v1, 0x3db851ec    # 0.09f

    if-nez v14, :cond_f

    sub-float v4, v20, v12

    mul-float/2addr v1, v11

    sub-float v14, v21, v1

    add-float v21, v21, v1

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v4

    move v3, v14

    move/from16 v5, v21

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float v4, v20, v12

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    move v2, v4

    goto :goto_f

    :cond_f
    mul-float/2addr v1, v11

    sub-float v14, v20, v1

    sub-float v5, v21, v12

    add-float v20, v20, v1

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v14

    move v3, v5

    move/from16 v4, v20

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float v5, v21, v12

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    move v3, v5

    :goto_f
    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    move/from16 v2, v26

    invoke-static {v10, v2}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    goto :goto_10

    :cond_10
    move/from16 v2, v26

    const/high16 v10, 0x3f800000    # 1.0f

    const v24, -0xb32601

    :goto_10
    add-int/lit8 v9, v9, 0x1

    move v6, v2

    move v5, v10

    move/from16 v1, v18

    move/from16 v4, v25

    const/4 v2, 0x3

    const v10, -0xe7d7c8

    const/4 v12, 0x1

    const/4 v14, 0x2

    goto/16 :goto_2

    :cond_11
    move/from16 v25, v4

    move v10, v5

    move v2, v6

    const/16 v18, 0x14

    const v24, -0xb32601

    add-int/lit8 v8, v8, 0x1

    move/from16 v1, v18

    const/4 v2, 0x3

    const v10, -0xe7d7c8

    const/4 v12, 0x1

    const/4 v14, 0x2

    goto/16 :goto_1

    :cond_12
    move/from16 v25, v4

    move v10, v5

    move v2, v6

    add-int/lit8 v4, v25, 0x1

    const-wide/16 v8, 0x1

    const v10, -0xe7d7c8

    const/4 v12, 0x1

    const/4 v14, 0x2

    goto/16 :goto_0

    .line 29
    :cond_13
    move v10, v5

    const v24, -0xb32601

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    const v2, 0x3ef5c28f    # 0.48f

    mul-float v8, v11, v2

    invoke-virtual {v1, v8}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;->stairs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_14
    :goto_11
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/high16 v9, -0x1000000

    const v12, 0x3e99999a    # 0.3f

    const v14, -0x516701

    const/high16 v17, 0x3f000000    # 0.5f

    if-eqz v2, :cond_17

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Stair;

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Stair;->level:I

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;->level:I

    if-ne v3, v4, :cond_14

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Stair;->x:I

    int-to-float v3, v3

    add-float v3, v3, v17

    mul-float/2addr v3, v11

    add-float/2addr v3, v13

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Stair;->y:I

    rsub-int/lit8 v4, v4, 0x13

    int-to-float v4, v4

    add-float v4, v4, v17

    mul-float/2addr v4, v11

    add-float/2addr v4, v15

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v5, v14}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    mul-float/2addr v12, v11

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v3, v4, v12, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v5, v9}, Landroid/graphics/Paint;->setColor(I)V

    iget-boolean v5, v2, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Stair;->stairs:Z

    if-eqz v5, :cond_16

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Stair;->up()Z

    move-result v2

    if-eqz v2, :cond_15

    const-string v2, "U"

    goto :goto_12

    :cond_15
    const-string v2, "D"

    goto :goto_12

    :cond_16
    const-string v2, "T"

    :goto_12
    const v5, 0x3e2e147b    # 0.17f

    mul-float/2addr v5, v11

    add-float/2addr v4, v5

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_11

    .line 30
    :cond_17
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;->notes:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v18

    :goto_13
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const-string v2, "!"

    if-eqz v1, :cond_1b

    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Note;

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;

    invoke-virtual {v1, v3}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Note;->visible(Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;)Z

    move-result v3

    if-eqz v3, :cond_1a

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Note;->x:I

    int-to-float v3, v3

    add-float v3, v3, v17

    mul-float/2addr v3, v11

    add-float v5, v13, v3

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Note;->y:I

    rsub-int/lit8 v3, v3, 0x13

    int-to-float v3, v3

    add-float v3, v3, v17

    mul-float/2addr v3, v11

    add-float v4, v15, v3

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-boolean v3, v1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Note;->hazard:Z

    if-eqz v3, :cond_18

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    const v2, 0x407b2b1d

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    sub-float v2, v5, v8

    sub-float v3, v4, v8

    add-float v6, v5, v8

    add-float v21, v4, v8

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v23, v1

    move-object/from16 v1, p1

    move v10, v4

    move v4, v6

    move v6, v5

    move/from16 v5, v21

    move v9, v6

    const/16 v14, -0x5b95

    move-object/from16 v6, v23

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v14}, Landroid/graphics/Paint;->setColor(I)V

    const v1, 0x3d8f5c29    # 0.07f

    mul-float/2addr v1, v11

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v9, v10, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_15

    :cond_18
    move v10, v4

    move v9, v5

    const/16 v14, -0x5b95

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    const v4, -0xe7d7c8

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    const v3, 0x3e8a3d71    # 0.27f

    mul-float/2addr v3, v11

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v9, v10, v3, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    const v6, 0x3d23d70a    # 0.04f

    mul-float/2addr v6, v11

    const/high16 v4, 0x3fc00000    # 1.5f

    invoke-static {v4, v6}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-virtual {v5, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Note;->code:Ljava/lang/String;

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_19

    move v6, v14

    goto :goto_14

    :cond_19
    const v6, -0x516701

    :goto_14
    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v9, v10, v3, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    const v3, 0x3ec7ae14    # 0.39f

    mul-float/2addr v3, v11

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Note;->code:Ljava/lang/String;

    const v2, 0x3e0f5c29    # 0.14f

    mul-float/2addr v2, v11

    add-float v4, v10, v2

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v9, v4, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_1a
    :goto_15
    const/high16 v9, -0x1000000

    const/high16 v10, 0x3f800000    # 1.0f

    const v14, -0x516701

    goto/16 :goto_13

    .line 31
    :cond_1b
    const/16 v14, -0x5b95

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;->markers:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_16
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;

    invoke-virtual {v3, v4}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;->visible(Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;)Z

    move-result v4

    if-eqz v4, :cond_1e

    iget v4, v3, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;->x:I

    int-to-float v4, v4

    add-float v4, v4, v17

    mul-float/2addr v4, v11

    add-float/2addr v4, v13

    iget v5, v3, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;->y:I

    rsub-int/lit8 v5, v5, 0x13

    int-to-float v5, v5

    add-float v5, v5, v17

    mul-float/2addr v5, v11

    add-float/2addr v5, v15

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v6, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    iget-boolean v8, v3, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;->encounter:Z

    if-eqz v8, :cond_1c

    move v8, v14

    goto :goto_17

    :cond_1c
    move/from16 v8, v24

    :goto_17
    invoke-virtual {v6, v8}, Landroid/graphics/Paint;->setColor(I)V

    mul-float v6, v11, v12

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v4, v5, v6, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v8, -0x1000000

    invoke-virtual {v6, v8}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v9, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v6, v9}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    const v9, 0x3ee66666    # 0.45f

    mul-float/2addr v9, v11

    invoke-virtual {v6, v9}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-boolean v3, v3, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;->encounter:Z

    if-eqz v3, :cond_1d

    move-object v3, v2

    goto :goto_18

    :cond_1d
    const-string v3, "I"

    :goto_18
    const v6, 0x3e23d70a    # 0.16f

    mul-float/2addr v6, v11

    add-float/2addr v5, v6

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v3, v4, v5, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_16

    :cond_1e
    const/high16 v8, -0x1000000

    goto :goto_16

    .line 32
    :cond_1f
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;->x:I

    int-to-float v1, v1

    add-float v1, v1, v17

    mul-float/2addr v1, v11

    add-float/2addr v13, v1

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;->y:I

    rsub-int/lit8 v1, v1, 0x13

    int-to-float v1, v1

    add-float v1, v1, v17

    mul-float/2addr v1, v11

    add-float/2addr v15, v1

    const v1, 0x3e947ae1    # 0.29f

    mul-float/2addr v11, v1

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;->facing:I

    const/high16 v5, -0x40800000    # -1.0f

    const/4 v2, 0x1

    if-ne v1, v2, :cond_20

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_19

    :cond_20
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;->facing:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_21

    move v1, v5

    goto :goto_19

    :cond_21
    move/from16 v1, v16

    :goto_19
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;->facing:I

    if-nez v2, :cond_22

    goto :goto_1a

    :cond_22
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;->facing:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_23

    const/high16 v5, 0x3f800000    # 1.0f

    goto :goto_1a

    :cond_23
    move/from16 v5, v16

    :goto_1a
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->arrow:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->arrow:Landroid/graphics/Path;

    mul-float/2addr v1, v11

    add-float v3, v13, v1

    mul-float/2addr v5, v11

    add-float v4, v15, v5

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->arrow:Landroid/graphics/Path;

    const v3, 0x3f19999a    # 0.6f

    mul-float/2addr v1, v3

    sub-float/2addr v13, v1

    mul-float/2addr v5, v3

    sub-float v3, v13, v5

    sub-float/2addr v15, v5

    add-float v4, v15, v1

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->arrow:Landroid/graphics/Path;

    add-float/2addr v13, v5

    sub-float/2addr v15, v1

    invoke-virtual {v2, v13, v15}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->arrow:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->arrow:Landroid/graphics/Path;

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    iget-wide v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->frames:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    iput-wide v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->frames:J

    return-void

    .line 27
    :cond_24
    :goto_1b
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->waitingArt:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    invoke-virtual {v1, v7, v0}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->draw(Landroid/graphics/Canvas;Landroid/view/View;)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 45
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;

    iget-boolean v0, v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;->battleMode:Z

    if-eqz v0, :cond_0

    return v1

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->gestures:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-ne p1, v1, :cond_1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->performClick()Z

    :cond_1
    return v1
.end method

.method public performClick()Z
    .locals 1

    .line 45
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    const/4 v0, 0x1

    return v0
.end method

.method poll(Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView$Session;)V
    .locals 5

    .line 19
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView$Session;

    if-ne v0, p1, :cond_2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->isShown()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState;->readNative()Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;

    move-result-object v2

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    if-nez v2, :cond_1

    return-void

    :cond_1
    iput-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;

    sub-long v0, v3, v0

    iput-wide v0, p1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView$Session;->read:J

    iput-wide v3, p1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView$Session;->sampled:J

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView$Session;->posted:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView$$ExternalSyntheticLambda3;-><init>(Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView$Session;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioTrackingView;->post(Ljava/lang/Runnable;)Z

    :cond_2
    :goto_0
    return-void
.end method

.method public setHudEmbedded(Z)V
    .locals 0

    .line 47
    return-void
.end method
