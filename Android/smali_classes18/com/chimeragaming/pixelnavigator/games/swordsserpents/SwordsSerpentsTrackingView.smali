.class public final Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;
.super Landroid/view/View;
.source "SwordsSerpentsTrackingView.java"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$Session;
    }
.end annotation


# instance fields
.field volatile active:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$Session;

.field ageNanos:J

.field final arrow:Landroid/graphics/Path;

.field atlas:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;

.field current:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;

.field detected:Z

.field final frame:Lcom/chimeragaming/pixelnavigator/ui/DungeonCrawlerFrame;

.field frames:J

.field final gestures:Landroid/view/GestureDetector;

.field legendFits:Z

.field final mapArea:Landroid/graphics/RectF;

.field markerDialog:Landroid/app/AlertDialog;

.field message:Ljava/lang/String;

.field final paint:Landroid/graphics/Paint;

.field panX:F

.field panY:F

.field final pinch:Landroid/view/ScaleGestureDetector;

.field readNanos:J

.field selected:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;

.field final waiting:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

.field zoom:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 4

    .line 19
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 15
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->paint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->arrow:Landroid/graphics/Path;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->mapArea:Landroid/graphics/RectF;

    .line 18
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->zoom:F

    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->legendFits:Z

    const-string v0, "Waiting for Swords and Serpents"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->message:Ljava/lang/String;

    .line 19
    const v0, -0xfdf8ef

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->setBackgroundColor(I)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/DungeonCrawlerFrame;

    invoke-direct {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/DungeonCrawlerFrame;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->frame:Lcom/chimeragaming/pixelnavigator/ui/DungeonCrawlerFrame;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    const/high16 v1, -0x1000000

    const/4 v2, -0x1

    const-string v3, "shared/swords_and_serpents_nes/waiting.png"

    invoke-direct {v0, p1, v3, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->waiting:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    .line 20
    new-instance v0, Landroid/view/GestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$1;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->gestures:Landroid/view/GestureDetector;

    .line 21
    new-instance v0, Landroid/view/ScaleGestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$2;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$2;-><init>(Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    .line 22
    return-void
.end method

.method public static configureReadiness(Landroid/view/View;Landroid/widget/TextView;)V
    .locals 1

    .line 47
    instance-of v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;

    if-eqz v0, :cond_0

    check-cast p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->waiting:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    invoke-virtual {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->configureReadiness(Landroid/view/View;Landroid/widget/TextView;)V

    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->waiting:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    const-string p1, ""

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->updateReadiness(Ljava/lang/String;)V

    :cond_0
    return-void
.end method


# virtual methods
.method apply(Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;)V
    .locals 2

    .line 25
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->battle:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->enemy(Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Enemy;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->level:I

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->level:I

    if-eq v0, v1, :cond_3

    :cond_2
    const/4 v0, 0x0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->panY:F

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->panX:F

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->dismissPanels()V

    :cond_3
    iget-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->battle:Z

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->selected:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->selected:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->visible(Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;)Z

    move-result v0

    if-nez v0, :cond_5

    :cond_4
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->dismissPanels()V

    :cond_5
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->detected:Z

    const-string p1, "Live"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->message:Ljava/lang/String;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->waiting:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    const-string v0, ""

    invoke-virtual {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->updateReadiness(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->invalidate()V

    return-void
.end method

.method area()V
    .locals 9

    .line 27
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->density()F

    move-result v0

    const/high16 v1, 0x41b00000    # 22.0f

    mul-float/2addr v1, v0

    const/high16 v2, 0x42280000    # 42.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const/high16 v3, 0x433e0000    # 190.0f

    mul-float/2addr v3, v0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->getWidth()I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x40000000    # 2.0f

    mul-float v6, v1, v5

    sub-float/2addr v4, v6

    const/high16 v7, 0x3e800000    # 0.25f

    mul-float/2addr v4, v7

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    const/high16 v4, 0x41c00000    # 24.0f

    mul-float/2addr v4, v0

    add-float/2addr v4, v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->getHeight()I

    move-result v7

    int-to-float v7, v7

    const/high16 v8, 0x42a40000    # 82.0f

    mul-float/2addr v2, v0

    invoke-static {v8, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    sub-float/2addr v7, v2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v2, v6

    sub-float/2addr v2, v3

    const/high16 v3, 0x41400000    # 12.0f

    mul-float/2addr v0, v3

    sub-float/2addr v2, v0

    sub-float/2addr v7, v4

    invoke-static {v2, v7}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->getDisplay()Landroid/view/Display;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->getDisplay()Landroid/view/Display;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Display;->getDisplayId()I

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v1, v0

    div-float/2addr v1, v5

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v2, v1

    sub-float v1, v2, v0

    :goto_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->mapArea:Landroid/graphics/RectF;

    add-float v3, v1, v0

    add-float/2addr v0, v4

    invoke-virtual {v2, v1, v4, v3, v0}, Landroid/graphics/RectF;->set(FFFF)V

    return-void
.end method

.method battle(Landroid/graphics/Canvas;)V
    .locals 32

    .line 40
    move-object/from16 v8, p0

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;

    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->enemy(Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Enemy;

    move-result-object v9

    if-nez v9, :cond_0

    return-void

    :cond_0
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->density()F

    move-result v0

    const/high16 v1, 0x42280000    # 42.0f

    const/high16 v2, 0x41b00000    # 22.0f

    mul-float/2addr v0, v2

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v10

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v11, 0x40000000    # 2.0f

    mul-float v1, v10, v11

    sub-float v12, v0, v1

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    sub-float/2addr v0, v1

    const/high16 v1, 0x42000000    # 32.0f

    div-float v1, v12, v1

    div-float/2addr v0, v2

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v13

    const/high16 v0, 0x3fc00000    # 1.5f

    mul-float/2addr v0, v13

    add-float v14, v10, v0

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->enemyHp:[I

    array-length v1, v0

    const/4 v15, 0x0

    move v2, v15

    move v7, v2

    :goto_0
    if-ge v2, v1, :cond_2

    aget v3, v0, v2

    if-lez v3, :cond_1

    add-int/lit8 v7, v7, 0x1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Level "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->level:I

    const/4 v6, 0x1

    add-int/2addr v1, v6

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " encounter"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float v3, v0, v11

    const v0, 0x3f933333    # 1.15f

    mul-float v5, v13, v0

    const/16 v16, -0x1

    sget-object v17, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v4, v14

    move/from16 v6, v16

    move/from16 v19, v7

    move-object/from16 v7, v17

    invoke-virtual/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    .line 41
    const v0, 0x3edc28f6    # 0.43f

    mul-float/2addr v0, v12

    add-float/2addr v0, v10

    add-float v1, v14, v13

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v2, v10

    const/high16 v16, 0x40800000    # 4.0f

    mul-float v3, v13, v16

    sub-float/2addr v2, v3

    iget-object v3, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;

    invoke-virtual {v3, v9}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->art(Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Enemy;)Landroid/graphics/Bitmap;

    move-result-object v3

    if-eqz v3, :cond_3

    sub-float v4, v0, v10

    mul-float v5, v13, v11

    sub-float/2addr v4, v5

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v4, v6

    sub-float v6, v2, v1

    sub-float/2addr v6, v5

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v6, v5

    invoke-static {v4, v6}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v5, v4

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, v4

    iget-object v4, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v4, v15}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    iget-object v4, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v4, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v7, 0xff

    invoke-virtual {v4, v7}, Landroid/graphics/Paint;->setAlpha(I)V

    new-instance v4, Landroid/graphics/RectF;

    add-float/2addr v0, v10

    sub-float v7, v0, v5

    div-float/2addr v7, v11

    add-float/2addr v1, v2

    sub-float v17, v1, v6

    div-float v15, v17, v11

    add-float/2addr v0, v5

    div-float/2addr v0, v11

    add-float/2addr v1, v6

    div-float/2addr v1, v11

    invoke-direct {v4, v7, v15, v0, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    move-object/from16 v15, p1

    invoke-virtual {v15, v3, v1, v4, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_1

    :cond_3
    move-object/from16 v15, p1

    .line 42
    :goto_1
    const v0, 0x3ef5c28f    # 0.48f

    mul-float/2addr v0, v12

    add-float v17, v10, v0

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    sub-float v27, v0, v10

    mul-float/2addr v11, v13

    add-float/2addr v14, v11

    const v0, 0x400ccccd    # 2.2f

    mul-float/2addr v0, v13

    sub-float/2addr v2, v14

    move/from16 v7, v19

    const/4 v1, 0x1

    invoke-static {v1, v7}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v2, v1

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v11

    const/4 v0, 0x0

    const/4 v7, 0x0

    :goto_2
    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->enemyHp:[I

    array-length v1, v1

    const-string v6, " / "

    const-string v5, "HP "

    if-ge v7, v1, :cond_5

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->enemyHp:[I

    aget v4, v1, v7

    if-gtz v4, :cond_4

    move/from16 v31, v7

    move/from16 v29, v11

    move/from16 v30, v14

    goto/16 :goto_3

    :cond_4
    add-int/lit8 v18, v0, 0x1

    int-to-float v0, v0

    mul-float/2addr v0, v11

    add-float v19, v14, v0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Enemy "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    add-int/lit8 v1, v7, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const v0, 0x3f666666    # 0.9f

    mul-float v21, v13, v0

    const v22, -0x514334

    sget-object v23, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v3, v17

    move/from16 v28, v4

    move/from16 v4, v19

    move/from16 v29, v11

    move-object v11, v5

    move/from16 v5, v21

    move/from16 v30, v14

    move-object v14, v6

    move/from16 v6, v22

    move/from16 v31, v7

    move-object/from16 v7, v23

    invoke-virtual/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v11, v28

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v9, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Enemy;->maxHp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v6, -0x1

    sget-object v7, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v3, v27

    invoke-virtual/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->paint:Landroid/graphics/Paint;

    const v1, -0xd9cab9

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const v0, 0x3eb33333    # 0.35f

    mul-float/2addr v0, v13

    add-float v0, v19, v0

    const v1, 0x3f0ccccd    # 0.55f

    mul-float/2addr v1, v13

    add-float v1, v19, v1

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v21, p1

    move/from16 v22, v17

    move/from16 v23, v0

    move/from16 v24, v27

    move/from16 v25, v1

    move-object/from16 v26, v2

    invoke-virtual/range {v21 .. v26}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->paint:Landroid/graphics/Paint;

    const v3, -0xaa2701

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    sub-float v2, v27, v17

    int-to-float v3, v11

    iget v4, v9, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Enemy;->maxHp:I

    int-to-float v4, v4

    div-float/2addr v3, v4

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    mul-float/2addr v2, v3

    add-float v24, v17, v2

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v26, v2

    invoke-virtual/range {v21 .. v26}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move/from16 v0, v18

    :goto_3
    add-int/lit8 v7, v31, 0x1

    move/from16 v11, v29

    move/from16 v14, v30

    goto/16 :goto_2

    .line 43
    :cond_5
    move-object v11, v5

    move-object v14, v6

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    sub-float/2addr v0, v10

    const v1, 0x40133333    # 2.3f

    mul-float/2addr v1, v13

    sub-float v9, v0, v1

    div-float v12, v12, v16

    const/4 v7, 0x0

    :goto_4
    const/4 v0, 0x4

    if-ge v7, v0, :cond_6

    new-instance v0, Ljava/lang/String;

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->nativeRam:[B

    mul-int/lit8 v2, v7, 0x20

    add-int/lit16 v2, v2, 0x600

    const/4 v3, 0x6

    sget-object v4, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v0, v1, v2, v3, v4}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    int-to-float v0, v7

    const/high16 v1, 0x3f000000    # 0.5f

    add-float/2addr v0, v1

    mul-float/2addr v0, v12

    add-float v16, v10, v0

    const v0, 0x3f4ccccd    # 0.8f

    mul-float v17, v13, v0

    const v6, -0x514334

    sget-object v18, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v3, v16

    move v4, v9

    move/from16 v5, v17

    move/from16 v20, v7

    move-object/from16 v7, v18

    invoke-virtual/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->partyHp:[I

    aget v1, v1, v20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->partyMaxHp:[I

    aget v1, v1, v20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const v0, 0x3fa66666    # 1.3f

    mul-float/2addr v0, v13

    add-float v4, v9, v0

    const/4 v6, -0x1

    sget-object v7, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    add-int/lit8 v7, v20, 0x1

    goto :goto_4

    .line 44
    :cond_6
    return-void
.end method

.method density()F
    .locals 1

    .line 26
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    return v0
.end method

.method public dismissPanels()V
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->markerDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->markerDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->markerDialog:Landroid/app/AlertDialog;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->selected:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;

    return-void
.end method

.method geometry()[F
    .locals 5

    .line 28
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->area()V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->mapArea:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/high16 v1, 0x41800000    # 16.0f

    div-float/2addr v0, v1

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->zoom:F

    mul-float/2addr v0, v1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->mapArea:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    const/high16 v2, 0x41000000    # 8.0f

    mul-float/2addr v2, v0

    sub-float/2addr v1, v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->mapArea:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    sub-float/2addr v3, v2

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->zoom:F

    const/high16 v4, 0x3f800000    # 1.0f

    cmpl-float v2, v2, v4

    if-lez v2, :cond_0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;

    if-eqz v2, :cond_0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->mapArea:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->x:I

    int-to-float v2, v2

    const/high16 v3, 0x3f000000    # 0.5f

    add-float/2addr v2, v3

    mul-float/2addr v2, v0

    sub-float/2addr v1, v2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->mapArea:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->y:I

    rsub-int/lit8 v4, v4, 0xf

    int-to-float v4, v4

    add-float/2addr v4, v3

    mul-float/2addr v4, v0

    sub-float v3, v2, v4

    :cond_0
    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->panX:F

    add-float/2addr v1, v2

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->panY:F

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

    .line 45
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->ageNanos:J

    return-wide v0
.end method

.method public getReadNanos()J
    .locals 2

    .line 45
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->readNanos:J

    return-wide v0
.end method

.method public getRenderedFrames()J
    .locals 2

    .line 45
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->frames:J

    return-wide v0
.end method

.method public hasDetectedGame()Z
    .locals 1

    .line 45
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->detected:Z

    return v0
.end method

.method hold(FF)V
    .locals 4

    .line 39
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;

    iget-boolean v0, v0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->battle:Z

    if-eqz v0, :cond_0

    goto/16 :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->geometry()[F

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->mapArea:Landroid/graphics/RectF;

    invoke-virtual {v1, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v1

    if-nez v1, :cond_1

    return-void

    :cond_1
    const/4 v1, 0x1

    aget v1, v0, v1

    sub-float/2addr p1, v1

    const/4 v1, 0x0

    aget v2, v0, v1

    div-float/2addr p1, v2

    float-to-double v2, p1

    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    double-to-int p1, v2

    const/4 v2, 0x2

    aget v2, v0, v2

    sub-float/2addr p2, v2

    aget v0, v0, v1

    div-float/2addr p2, v0

    float-to-double v2, p2

    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    double-to-int p2, v2

    rsub-int/lit8 p2, p2, 0xf

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->events:[Ljava/util/List;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->level:I

    aget-object v0, v0, v2

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->x:I

    if-ne v3, p1, :cond_2

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->y:I

    if-ne v3, p2, :cond_2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;

    invoke-virtual {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->visible(Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;)Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->dismissPanels()V

    iput-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->selected:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;

    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->title()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;

    invoke-virtual {v2, p2}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->detail(Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string p2, "Close"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->markerDialog:Landroid/app/AlertDialog;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->markerDialog:Landroid/app/AlertDialog;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/PopupTheme;->show(Landroid/app/Dialog;)V

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->performHapticFeedback(I)Z

    :cond_3
    :goto_0
    return-void
.end method

.method public hudTelemetry()Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;
    .locals 7

    .line 51
    new-instance v6, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->message:Ljava/lang/String;

    const/4 v0, 0x0

    new-array v4, v0, [Z

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v5

    const-string v2, "Swords and Serpents"

    const-string v3, ""

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[ZLjava/util/List;)V

    return-object v6
.end method

.method public isMapLegendFitting()Z
    .locals 1

    .line 45
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->legendFits:Z

    return v0
.end method

.method synthetic lambda$onAttachedToWindow$0$com-chimeragaming-pixelnavigator-games-swordsserpents-SwordsSerpentsTrackingView(Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;)V
    .locals 1

    .line 23
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$Session;

    if-ne v0, p1, :cond_0

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;

    :cond_0
    return-void
.end method

.method synthetic lambda$onAttachedToWindow$1$com-chimeragaming-pixelnavigator-games-swordsserpents-SwordsSerpentsTrackingView(Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$Session;)V
    .locals 0

    .line 23
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->poll(Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$Session;)V

    return-void
.end method

.method synthetic lambda$onAttachedToWindow$2$com-chimeragaming-pixelnavigator-games-swordsserpents-SwordsSerpentsTrackingView(Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$Session;)V
    .locals 1

    .line 23
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$Session;

    if-ne v0, p1, :cond_0

    const-string p1, "Download the Swords and Serpents maps, then reopen the companion."

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->message:Ljava/lang/String;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->waiting:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->message:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->updateReadiness(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->invalidate()V

    :cond_0
    return-void
.end method

.method synthetic lambda$onAttachedToWindow$3$com-chimeragaming-pixelnavigator-games-swordsserpents-SwordsSerpentsTrackingView(Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$Session;)V
    .locals 9

    .line 23
    :try_start_0
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;-><init>(Landroid/content/Context;)V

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

    iput-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$Session;->client:Ljava/lang/Object;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$Session;->client:Ljava/lang/Object;

    invoke-direct {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;-><init>(Ljava/lang/Object;)V

    iput-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;)V

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->post(Ljava/lang/Runnable;)Z

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$$ExternalSyntheticLambda2;

    invoke-direct {v3, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$$ExternalSyntheticLambda2;-><init>(Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$Session;)V

    sget-object v8, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x1

    invoke-interface/range {v2 .. v8}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$$ExternalSyntheticLambda3;-><init>(Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$Session;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->post(Ljava/lang/Runnable;)Z

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$Session;->close()V

    :goto_0
    return-void
.end method

.method synthetic lambda$poll$4$com-chimeragaming-pixelnavigator-games-swordsserpents-SwordsSerpentsTrackingView(Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$Session;)V
    .locals 4

    .line 24
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$Session;->posted:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$Session;

    if-ne v0, p1, :cond_0

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;

    if-eqz v0, :cond_0

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->apply(Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;)V

    iget-wide v0, p1, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$Session;->read:J

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->readNanos:J

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iget-wide v2, p1, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$Session;->sampled:J

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->ageNanos:J

    :cond_0
    return-void
.end method

.method legend(Landroid/graphics/Canvas;)V
    .locals 28

    .line 30
    move-object/from16 v8, p0

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->density()F

    move-result v9

    const/high16 v0, 0x41b00000    # 22.0f

    mul-float v10, v9, v0

    const/high16 v0, 0x42280000    # 42.0f

    invoke-static {v0, v10}, Ljava/lang/Math;->max(FF)F

    move-result v11

    const/high16 v0, 0x41900000    # 18.0f

    mul-float/2addr v0, v9

    add-float v12, v11, v0

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->mapArea:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    sub-float/2addr v0, v11

    const/high16 v1, 0x41400000    # 12.0f

    mul-float v13, v9, v1

    sub-float v14, v0, v13

    const/4 v15, 0x1

    iput-boolean v15, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->legendFits:Z

    const/high16 v0, 0x41a00000    # 20.0f

    mul-float v5, v9, v0

    const/4 v6, -0x1

    sget-object v7, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const-string v2, "MAP"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v11

    move v4, v12

    invoke-virtual/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    add-float/2addr v12, v10

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Level "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->level:I

    add-int/2addr v1, v15

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const v6, -0x514334

    sget-object v7, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v4, v12

    move v5, v13

    invoke-virtual/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    const/high16 v0, 0x42080000    # 34.0f

    mul-float/2addr v0, v9

    add-float/2addr v12, v0

    .line 31
    const-string v26, "Q  Quest"

    const-string v27, "Current position"

    const-string v15, "Door"

    const-string v16, "Locked door"

    const-string v17, "U  Stairs up"

    const-string v18, "D  Stairs down"

    const-string v19, "T  Teleport / zoom tube"

    const-string v20, "I  Item / spell"

    const-string v21, "!  Encounter / hazard"

    const-string v22, "A  Armory"

    const-string v23, "H  Temple"

    const-string v24, "F  Magic fountain"

    const-string v25, "K  Lock switch"

    filled-new-array/range {v15 .. v27}, [Ljava/lang/String;

    move-result-object v10

    const/4 v15, 0x0

    move v7, v15

    :goto_0
    const/16 v0, 0xd

    if-ge v7, v0, :cond_6

    aget-object v2, v10, v7

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v13}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    cmpl-float v1, v0, v14

    if-lez v1, :cond_0

    div-float v0, v14, v0

    mul-float/2addr v0, v13

    move v5, v0

    goto :goto_1

    :cond_0
    move v5, v13

    :goto_1
    const/high16 v0, 0x41100000    # 9.0f

    mul-float/2addr v0, v9

    cmpg-float v0, v5, v0

    if-gez v0, :cond_1

    iput-boolean v15, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->legendFits:Z

    :cond_1
    const-string v0, "Locked door"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/16 v0, -0x3db9

    :goto_2
    move v6, v0

    goto :goto_4

    :cond_2
    const-string v0, "!"

    invoke-virtual {v2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/16 v0, -0x5b95

    goto :goto_2

    :cond_3
    const-string v0, "Door"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "I "

    invoke-virtual {v2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_3

    :cond_4
    const v0, -0x516701

    goto :goto_2

    :cond_5
    :goto_3
    const v0, -0xb32601

    goto :goto_2

    :goto_4
    sget-object v16, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v11

    move v4, v12

    move/from16 v17, v7

    move-object/from16 v7, v16

    invoke-virtual/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    const/high16 v0, 0x41980000    # 19.0f

    mul-float/2addr v0, v9

    add-float/2addr v12, v0

    add-int/lit8 v7, v17, 0x1

    goto :goto_0

    :cond_6
    const/high16 v0, 0x41880000    # 17.0f

    mul-float/2addr v0, v9

    add-float v4, v12, v0

    const/high16 v0, 0x41300000    # 11.0f

    mul-float v5, v9, v0

    const v6, -0x514334

    sget-object v7, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const-string v2, "Hold a marker"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v11

    invoke-virtual/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    const/high16 v0, 0x41f00000    # 30.0f

    mul-float/2addr v0, v9

    add-float/2addr v12, v0

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x41c00000    # 24.0f

    mul-float/2addr v9, v1

    sub-float/2addr v0, v9

    cmpl-float v0, v12, v0

    if-lez v0, :cond_7

    iput-boolean v15, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->legendFits:Z

    .line 32
    :cond_7
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 3

    .line 23
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$Session;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$Session;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$Session;

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0, v0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$$ExternalSyntheticLambda4;-><init>(Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$Session;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onCompanionSettingsChanged()V
    .locals 0

    .line 51
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->invalidate()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 50
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->dismissPanels()V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$Session;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$Session;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$Session;->close()V

    :cond_0
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 27

    .line 33
    move-object/from16 v8, p0

    move-object/from16 v9, p1

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;

    if-eqz v0, :cond_28

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;

    if-nez v0, :cond_0

    goto/16 :goto_1a

    :cond_0
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->frame:Lcom/chimeragaming/pixelnavigator/ui/DungeonCrawlerFrame;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->getWidth()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->getHeight()I

    move-result v2

    const/4 v6, 0x0

    invoke-virtual {v0, v6, v6, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/DungeonCrawlerFrame;->setBounds(IIII)V

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->frame:Lcom/chimeragaming/pixelnavigator/ui/DungeonCrawlerFrame;

    invoke-virtual {v0, v9}, Lcom/chimeragaming/pixelnavigator/ui/DungeonCrawlerFrame;->draw(Landroid/graphics/Canvas;)V

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;

    iget-boolean v0, v0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->battle:Z

    const-wide/16 v10, 0x1

    if-eqz v0, :cond_1

    invoke-virtual/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->battle(Landroid/graphics/Canvas;)V

    iget-wide v0, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->frames:J

    add-long/2addr v0, v10

    iput-wide v0, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->frames:J

    return-void

    :cond_1
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->area()V

    invoke-virtual/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->legend(Landroid/graphics/Canvas;)V

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->geometry()[F

    move-result-object v0

    aget v12, v0, v6

    const/4 v13, 0x1

    aget v14, v0, v13

    const/4 v15, 0x2

    aget v16, v0, v15

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->mapArea:Landroid/graphics/RectF;

    invoke-virtual {v9, v0}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->paint:Landroid/graphics/Paint;

    const v7, -0xe7d7c8

    invoke-virtual {v0, v7}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v0, 0x41800000    # 16.0f

    mul-float/2addr v0, v12

    add-float v3, v14, v0

    add-float v4, v16, v0

    iget-object v5, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move v1, v14

    move/from16 v2, v16

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 34
    move v5, v6

    :goto_0
    const/16 v17, -0x3db9

    const v18, -0xb32601

    const/4 v2, 0x3

    const/16 v1, 0x10

    const/16 v19, 0x0

    if-ge v5, v1, :cond_1d

    move v0, v6

    :goto_1
    if-ge v0, v1, :cond_1c

    :goto_2
    const/4 v4, 0x4

    if-ge v6, v4, :cond_1b

    iget-object v10, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;

    iget-object v11, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;

    iget v11, v11, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->level:I

    invoke-virtual {v10, v11, v0, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->boundary(IIII)I

    move-result v10

    iget-object v11, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;

    invoke-virtual {v11, v10}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->boundaryBehavior(I)I

    move-result v10

    if-nez v10, :cond_2

    move v15, v0

    move/from16 v24, v1

    move v13, v2

    move v10, v5

    const/high16 v9, 0x3f800000    # 1.0f

    goto/16 :goto_14

    :cond_2
    int-to-float v11, v0

    mul-float/2addr v11, v12

    add-float/2addr v11, v14

    rsub-int/lit8 v7, v5, 0xf

    int-to-float v7, v7

    mul-float/2addr v7, v12

    add-float v7, v16, v7

    if-ne v6, v13, :cond_3

    add-float v22, v11, v12

    goto :goto_3

    :cond_3
    move/from16 v22, v11

    :goto_3
    if-ne v6, v15, :cond_4

    add-float v23, v7, v12

    goto :goto_4

    :cond_4
    move/from16 v23, v7

    :goto_4
    if-ne v6, v2, :cond_5

    goto :goto_5

    :cond_5
    add-float/2addr v11, v12

    :goto_5
    if-nez v6, :cond_6

    goto :goto_6

    :cond_6
    add-float/2addr v7, v12

    :goto_6
    if-ne v6, v13, :cond_7

    move/from16 v24, v13

    goto :goto_7

    :cond_7
    if-ne v6, v2, :cond_8

    const/16 v24, -0x1

    goto :goto_7

    :cond_8
    const/16 v24, 0x0

    :goto_7
    add-int v2, v0, v24

    if-nez v6, :cond_9

    move/from16 v24, v13

    goto :goto_8

    :cond_9
    if-ne v6, v15, :cond_a

    const/16 v24, -0x1

    goto :goto_8

    :cond_a
    const/16 v24, 0x0

    :goto_8
    add-int v3, v5, v24

    if-ltz v2, :cond_e

    if-ge v2, v1, :cond_e

    if-ltz v3, :cond_e

    if-ge v3, v1, :cond_e

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;

    iget-object v15, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;

    iget-object v13, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;

    iget v13, v13, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->level:I

    add-int/lit8 v25, v6, 0x2

    rem-int/lit8 v4, v25, 0x4

    invoke-virtual {v15, v13, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->boundary(IIII)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->boundaryBehavior(I)I

    move-result v1

    if-eq v1, v10, :cond_e

    const v1, 0x3d6147ae    # 0.055f

    mul-float/2addr v1, v12

    if-nez v6, :cond_b

    add-float v23, v23, v1

    add-float/2addr v7, v1

    goto :goto_9

    :cond_b
    const/4 v2, 0x1

    if-ne v6, v2, :cond_c

    sub-float v22, v22, v1

    sub-float/2addr v11, v1

    goto :goto_9

    :cond_c
    const/4 v2, 0x2

    if-ne v6, v2, :cond_d

    sub-float v23, v23, v1

    sub-float/2addr v7, v1

    goto :goto_9

    :cond_d
    add-float v22, v22, v1

    add-float/2addr v11, v1

    :cond_e
    :goto_9
    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->paint:Landroid/graphics/Paint;

    const v2, 0x3d03126f    # 0.032f

    mul-float/2addr v2, v12

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->paint:Landroid/graphics/Paint;

    const v2, -0x413830

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v13, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->paint:Landroid/graphics/Paint;

    move v15, v0

    move-object/from16 v0, p1

    const/16 v24, 0x10

    move/from16 v1, v22

    const/4 v4, 0x3

    move/from16 v2, v23

    move v9, v3

    move v3, v11

    move v4, v7

    move/from16 v26, v5

    move-object v5, v13

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const/4 v0, 0x2

    if-ge v10, v0, :cond_f

    move/from16 v10, v26

    const/4 v13, 0x3

    goto/16 :goto_14

    :cond_f
    add-float v22, v22, v11

    const/high16 v0, 0x40000000    # 2.0f

    div-float v22, v22, v0

    add-float v23, v23, v7

    div-float v23, v23, v0

    const v0, 0x3e3851ec    # 0.18f

    mul-float v7, v12, v0

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->paint:Landroid/graphics/Paint;

    const v1, -0xe7d7c8

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->paint:Landroid/graphics/Paint;

    const v1, 0x3de147ae    # 0.11f

    mul-float/2addr v1, v12

    const/high16 v2, 0x40400000    # 3.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    rem-int/lit8 v11, v6, 0x2

    if-nez v11, :cond_10

    move v0, v7

    goto :goto_a

    :cond_10
    move/from16 v0, v19

    :goto_a
    sub-float v1, v22, v0

    const/4 v0, 0x1

    if-ne v11, v0, :cond_11

    move v0, v7

    goto :goto_b

    :cond_11
    move/from16 v0, v19

    :goto_b
    sub-float v2, v23, v0

    if-nez v11, :cond_12

    move v0, v7

    goto :goto_c

    :cond_12
    move/from16 v0, v19

    :goto_c
    add-float v3, v22, v0

    const/4 v0, 0x1

    if-ne v11, v0, :cond_13

    move v0, v7

    goto :goto_d

    :cond_13
    move/from16 v0, v19

    :goto_d
    add-float v4, v23, v0

    iget-object v5, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->paint:Landroid/graphics/Paint;

    const v1, 0x3d3851ec    # 0.045f

    mul-float/2addr v1, v12

    invoke-static {v9, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v13, 0x3

    if-ne v10, v13, :cond_14

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;

    move/from16 v10, v26

    invoke-virtual {v1, v2, v15, v10, v6}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->locked(Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;III)Z

    move-result v1

    if-eqz v1, :cond_15

    move/from16 v1, v17

    goto :goto_e

    :cond_14
    move/from16 v10, v26

    :cond_15
    move/from16 v1, v18

    :goto_e
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    if-nez v11, :cond_16

    move v0, v7

    goto :goto_f

    :cond_16
    move/from16 v0, v19

    :goto_f
    sub-float v1, v22, v0

    const/4 v0, 0x1

    if-ne v11, v0, :cond_17

    move v0, v7

    goto :goto_10

    :cond_17
    move/from16 v0, v19

    :goto_10
    sub-float v2, v23, v0

    if-nez v11, :cond_18

    move v0, v7

    goto :goto_11

    :cond_18
    move/from16 v0, v19

    :goto_11
    add-float v3, v22, v0

    const/4 v0, 0x1

    if-ne v11, v0, :cond_19

    move v0, v7

    goto :goto_12

    :cond_19
    move/from16 v0, v19

    :goto_12
    add-float v4, v23, v0

    iget-object v5, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const v0, 0x3db851ec    # 0.09f

    if-nez v11, :cond_1a

    sub-float v3, v22, v7

    mul-float/2addr v0, v12

    sub-float v11, v23, v0

    add-float v21, v23, v0

    iget-object v5, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move v1, v3

    move v2, v11

    move/from16 v4, v21

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float v3, v22, v7

    iget-object v5, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->paint:Landroid/graphics/Paint;

    move v1, v3

    goto :goto_13

    :cond_1a
    mul-float/2addr v0, v12

    sub-float v11, v22, v0

    sub-float v4, v23, v7

    add-float v21, v22, v0

    iget-object v5, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move v1, v11

    move v2, v4

    move/from16 v3, v21

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float v4, v23, v7

    iget-object v5, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->paint:Landroid/graphics/Paint;

    move v2, v4

    :goto_13
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    :goto_14
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v9, p1

    move v5, v10

    move v2, v13

    move v0, v15

    move/from16 v1, v24

    const v7, -0xe7d7c8

    const-wide/16 v10, 0x1

    const/4 v13, 0x1

    const/4 v15, 0x2

    goto/16 :goto_2

    :cond_1b
    move v15, v0

    move/from16 v24, v1

    move v13, v2

    move v10, v5

    const/high16 v9, 0x3f800000    # 1.0f

    add-int/lit8 v0, v15, 0x1

    move-object/from16 v9, p1

    const/4 v6, 0x0

    const v7, -0xe7d7c8

    const-wide/16 v10, 0x1

    const/4 v13, 0x1

    const/4 v15, 0x2

    goto/16 :goto_1

    :cond_1c
    move v10, v5

    add-int/lit8 v5, v10, 0x1

    move-object/from16 v9, p1

    const/4 v6, 0x0

    const v7, -0xe7d7c8

    const-wide/16 v10, 0x1

    const/4 v13, 0x1

    const/4 v15, 0x2

    goto/16 :goto_0

    .line 35
    :cond_1d
    move v13, v2

    const/high16 v9, 0x3f800000    # 1.0f

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->events:[Ljava/util/List;

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->level:I

    aget-object v0, v0, v1

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_15
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/high16 v1, 0x3f000000    # 0.5f

    if-eqz v0, :cond_23

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;

    invoke-virtual {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->visible(Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;)Z

    move-result v2

    if-eqz v2, :cond_22

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->x:I

    int-to-float v2, v2

    add-float/2addr v2, v1

    mul-float/2addr v2, v12

    add-float v6, v14, v2

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->y:I

    rsub-int/lit8 v2, v2, 0xf

    int-to-float v2, v2

    add-float/2addr v2, v1

    mul-float/2addr v2, v12

    add-float v7, v16, v2

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->type:I

    const/16 v2, 0xb

    const/16 v11, -0x5b95

    if-ne v1, v2, :cond_1e

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->paint:Landroid/graphics/Paint;

    const v1, 0x457b2b1d

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const v0, 0x3ef0a3d7    # 0.47f

    mul-float/2addr v0, v12

    sub-float v1, v6, v0

    sub-float v2, v7, v0

    add-float v3, v6, v0

    add-float v4, v7, v0

    iget-object v5, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v11}, Landroid/graphics/Paint;->setColor(I)V

    const v0, 0x3d851eb8    # 0.065f

    mul-float/2addr v0, v12

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->paint:Landroid/graphics/Paint;

    move v15, v9

    move-object/from16 v9, p1

    invoke-virtual {v9, v6, v7, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const v11, -0xe7d7c8

    goto/16 :goto_17

    :cond_1e
    move v15, v9

    move-object/from16 v9, p1

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->paint:Landroid/graphics/Paint;

    const v5, -0xe7d7c8

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setColor(I)V

    const v1, 0x3e8f5c29    # 0.28f

    mul-float/2addr v1, v12

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v9, v6, v7, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->paint:Landroid/graphics/Paint;

    const v3, 0x3d23d70a    # 0.04f

    mul-float/2addr v3, v12

    const/high16 v4, 0x3fc00000    # 1.5f

    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->danger()Z

    move-result v3

    if-eqz v3, :cond_1f

    goto :goto_16

    :cond_1f
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->item()Z

    move-result v3

    if-eqz v3, :cond_21

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->name:Ljava/lang/String;

    const-string v4, "gold"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_20

    move/from16 v11, v17

    goto :goto_16

    :cond_20
    move/from16 v11, v18

    goto :goto_16

    :cond_21
    const v11, -0x516701

    :goto_16
    invoke-virtual {v2, v11}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v9, v6, v7, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->code()Ljava/lang/String;

    move-result-object v2

    const v0, 0x3e0f5c29    # 0.14f

    mul-float/2addr v0, v12

    add-float v4, v7, v0

    const v0, 0x3ecccccd    # 0.4f

    mul-float v7, v12, v0

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getColor()I

    move-result v11

    sget-object v20, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v6

    move/from16 v21, v5

    move v5, v7

    move v6, v11

    move/from16 v11, v21

    move-object/from16 v7, v20

    invoke-virtual/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    goto :goto_17

    :cond_22
    move v15, v9

    const v11, -0xe7d7c8

    move-object/from16 v9, p1

    :goto_17
    move v9, v15

    goto/16 :goto_15

    .line 36
    :cond_23
    move v15, v9

    move-object/from16 v9, p1

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->x:I

    int-to-float v0, v0

    add-float/2addr v0, v1

    mul-float/2addr v0, v12

    add-float/2addr v14, v0

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->y:I

    rsub-int/lit8 v0, v0, 0xf

    int-to-float v0, v0

    add-float/2addr v0, v1

    mul-float/2addr v0, v12

    add-float v16, v16, v0

    const v0, 0x3e99999a    # 0.3f

    mul-float/2addr v12, v0

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->facing:I

    const/high16 v3, -0x40800000    # -1.0f

    const/4 v1, 0x1

    if-ne v0, v1, :cond_24

    move v0, v15

    goto :goto_18

    :cond_24
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->facing:I

    if-ne v0, v13, :cond_25

    move v0, v3

    goto :goto_18

    :cond_25
    move/from16 v0, v19

    :goto_18
    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->facing:I

    if-nez v1, :cond_26

    goto :goto_19

    :cond_26
    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->facing:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_27

    move v3, v15

    goto :goto_19

    :cond_27
    move/from16 v3, v19

    :goto_19
    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->arrow:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->arrow:Landroid/graphics/Path;

    mul-float/2addr v0, v12

    add-float v2, v14, v0

    mul-float/2addr v3, v12

    add-float v4, v16, v3

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->arrow:Landroid/graphics/Path;

    const v2, 0x3f19999a    # 0.6f

    mul-float/2addr v0, v2

    sub-float/2addr v14, v0

    mul-float/2addr v3, v2

    sub-float v2, v14, v3

    sub-float v16, v16, v3

    add-float v4, v16, v0

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->arrow:Landroid/graphics/Path;

    add-float/2addr v14, v3

    sub-float v0, v16, v0

    invoke-virtual {v1, v14, v0}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->arrow:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->arrow:Landroid/graphics/Path;

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v9, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    invoke-virtual/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->remainingItems(Landroid/graphics/Canvas;)V

    iget-wide v0, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->frames:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->frames:J

    .line 37
    return-void

    .line 33
    :cond_28
    :goto_1a
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->waiting:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    invoke-virtual {v0, v9, v8}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->draw(Landroid/graphics/Canvas;Landroid/view/View;)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 48
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;

    iget-boolean v0, v0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->battle:Z

    if-eqz v0, :cond_0

    return v1

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->gestures:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-ne p1, v1, :cond_1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->performClick()Z

    :cond_1
    return v1
.end method

.method public performClick()Z
    .locals 1

    .line 49
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    const/4 v0, 0x1

    return v0
.end method

.method poll(Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$Session;)V
    .locals 5

    .line 24
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$Session;

    if-ne v0, p1, :cond_2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->isShown()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->readNative()Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;

    move-result-object v2

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    if-nez v2, :cond_1

    return-void

    :cond_1
    iput-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;

    sub-long v0, v3, v0

    iput-wide v0, p1, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$Session;->read:J

    iput-wide v3, p1, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$Session;->sampled:J

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$Session;->posted:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView$Session;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->post(Ljava/lang/Runnable;)Z

    :cond_2
    :goto_0
    return-void
.end method

.method remainingItems(Landroid/graphics/Canvas;)V
    .locals 14

    .line 38
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->density()F

    move-result v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->mapArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    const/high16 v2, 0x41c00000    # 24.0f

    mul-float/2addr v2, v0

    add-float/2addr v1, v2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->getWidth()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x41b00000    # 22.0f

    mul-float/2addr v4, v0

    const/high16 v5, 0x42280000    # 42.0f

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    sub-float/2addr v3, v4

    sub-float/2addr v3, v1

    const/high16 v4, 0x42b40000    # 90.0f

    mul-float/2addr v4, v0

    cmpg-float v4, v3, v4

    if-gez v4, :cond_0

    return-void

    :cond_0
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->mapArea:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    const/high16 v5, 0x41600000    # 14.0f

    mul-float/2addr v5, v0

    add-float/2addr v4, v5

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->events:[Ljava/util/List;

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;

    iget v6, v6, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->level:I

    aget-object v5, v5, v6

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_1
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->item()Z

    move-result v7

    if-eqz v7, :cond_1

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;

    invoke-virtual {v6, v7}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->visible(Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;)Z

    move-result v7

    if-eqz v7, :cond_1

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->paint:Landroid/graphics/Paint;

    iget-object v8, v6, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->name:Ljava/lang/String;

    const-string v9, "gold"

    invoke-virtual {v8, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_2

    const/16 v8, -0x3db9

    goto :goto_1

    :cond_2
    const v8, -0xb32601

    :goto_1
    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v7, 0x40800000    # 4.0f

    mul-float/2addr v7, v0

    sub-float v7, v4, v7

    const/high16 v8, 0x40400000    # 3.0f

    mul-float/2addr v8, v0

    iget-object v9, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v7, v8, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const/high16 v7, 0x41300000    # 11.0f

    mul-float/2addr v7, v0

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v8, v7}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->paint:Landroid/graphics/Paint;

    iget-object v9, v6, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->name:Ljava/lang/String;

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v8

    const/high16 v9, 0x41500000    # 13.0f

    mul-float/2addr v9, v0

    sub-float v9, v3, v9

    cmpl-float v10, v8, v9

    if-lez v10, :cond_3

    div-float/2addr v9, v8

    mul-float/2addr v7, v9

    :cond_3
    move v11, v7

    iget-object v8, v6, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->name:Ljava/lang/String;

    const/high16 v6, 0x41400000    # 12.0f

    mul-float/2addr v6, v0

    add-float v9, v1, v6

    const v12, -0x1c1201

    sget-object v13, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    move-object v6, p0

    move-object v7, p1

    move v10, v4

    invoke-virtual/range {v6 .. v13}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    add-float/2addr v4, v2

    goto :goto_0

    :cond_4
    return-void
.end method

.method public setHudEmbedded(Z)V
    .locals 0

    .line 51
    return-void
.end method

.method text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V
    .locals 2

    .line 29
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p7}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object p7, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p7, p5}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p5, p6}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, p5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method
