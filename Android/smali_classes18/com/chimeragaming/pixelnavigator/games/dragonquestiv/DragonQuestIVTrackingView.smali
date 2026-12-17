.class public final Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;
.super Landroid/view/View;
.source "DragonQuestIVTrackingView.java"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Session;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Update;
    }
.end annotation


# instance fields
.field volatile active:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Session;

.field volatile current:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Update;

.field detected:Z

.field volatile drawAgeNanos:J

.field embedded:Z

.field following:Z

.field final gestures:Landroid/view/GestureDetector;

.field message:Ljava/lang/String;

.field final paint:Landroid/graphics/Paint;

.field volatile panX:F

.field volatile panY:F

.field final pinch:Landroid/view/ScaleGestureDetector;

.field volatile readNanos:J

.field final waitingArt:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

.field volatile zoom:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 4

    .line 36
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 25
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->paint:Landroid/graphics/Paint;

    .line 31
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->following:Z

    .line 32
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->zoom:F

    .line 33
    const-string v0, "Waiting for Dragon Quest IV"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->message:Ljava/lang/String;

    .line 36
    const/high16 v0, -0x1000000

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->setBackgroundColor(I)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 37
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    const-string v2, "shared/dragon_quest_iv/waiting.png"

    const/4 v3, -0x1

    invoke-direct {v1, p1, v2, v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->waitingArt:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    .line 38
    new-instance v0, Landroid/view/ScaleGestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$1;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    .line 45
    new-instance v0, Landroid/view/GestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$2;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$2;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->gestures:Landroid/view/GestureDetector;

    .line 50
    return-void
.end method

.method public static configureReadiness(Landroid/view/View;Landroid/widget/TextView;)V
    .locals 1

    .line 108
    instance-of v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;

    if-eqz v0, :cond_0

    check-cast p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->waitingArt:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    invoke-virtual {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->configureReadiness(Landroid/view/View;Landroid/widget/TextView;)V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->refreshReadiness()V

    :cond_0
    return-void
.end method


# virtual methods
.method apply(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Update;)V
    .locals 4

    .line 87
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Update;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->fieldKey:Ljava/lang/String;

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->fieldKey:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v1

    .line 88
    :goto_1
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Update;

    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->detected:Z

    const-string v2, "Live"

    iput-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->message:Ljava/lang/String;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;

    iget-wide v2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->readNanos:J

    iput-wide v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->readNanos:J

    .line 89
    if-eqz v0, :cond_2

    const/high16 p1, 0x3f800000    # 1.0f

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->zoom:F

    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->following:Z

    .line 90
    :cond_2
    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->following:Z

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->center()V

    :cond_3
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->refreshReadiness()V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->invalidate()V

    .line 91
    return-void
.end method

.method center()V
    .locals 5

    .line 94
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Update;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->scale()F

    move-result v0

    .line 95
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->zoom:F

    const/high16 v2, 0x3f800000    # 1.0f

    cmpg-float v1, v1, v2

    const/high16 v2, 0x40000000    # 2.0f

    if-gtz v1, :cond_1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;->width:I

    int-to-float v3, v3

    mul-float/2addr v3, v0

    sub-float/2addr v1, v3

    div-float/2addr v1, v2

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->panX:F

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;->height:I

    int-to-float v3, v3

    mul-float/2addr v3, v0

    sub-float/2addr v1, v3

    div-float/2addr v1, v2

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->panY:F

    goto :goto_0

    .line 96
    :cond_1
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Update;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->x:I

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;->x(F)F

    move-result v3

    mul-float/2addr v3, v0

    sub-float/2addr v1, v3

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->panX:F

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->y:I

    int-to-float v3, v3

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Update;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->z:I

    int-to-float v4, v4

    invoke-virtual {v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;->y(FF)F

    move-result v2

    mul-float/2addr v2, v0

    sub-float/2addr v1, v2

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->panY:F

    .line 97
    :goto_0
    return-void
.end method

.method public getDrawAgeNanos()J
    .locals 2

    .line 111
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->drawAgeNanos:J

    return-wide v0
.end method

.method public getReadNanos()J
    .locals 2

    .line 112
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->readNanos:J

    return-wide v0
.end method

.method public hasDetectedGame()Z
    .locals 1

    .line 110
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->detected:Z

    return v0
.end method

.method public hudTelemetry()Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;
    .locals 7

    .line 117
    new-instance v6, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->message:Ljava/lang/String;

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

.method synthetic lambda$onAttachedToWindow$0$com-chimeragaming-pixelnavigator-games-dragonquestiv-DragonQuestIVTrackingView(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Session;)V
    .locals 0

    .line 60
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->poll(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Session;)V

    return-void
.end method

.method synthetic lambda$onAttachedToWindow$1$com-chimeragaming-pixelnavigator-games-dragonquestiv-DragonQuestIVTrackingView(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Session;)V
    .locals 1

    .line 61
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Session;

    if-ne v0, p1, :cond_0

    const-string p1, "Map package unavailable"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->refreshReadiness()V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->invalidate()V

    :cond_0
    return-void
.end method

.method synthetic lambda$onAttachedToWindow$2$com-chimeragaming-pixelnavigator-games-dragonquestiv-DragonQuestIVTrackingView(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Session;)V
    .locals 9

    .line 55
    :try_start_0
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;-><init>(Landroid/content/Context;)V

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Session;->atlas:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;

    .line 56
    const-string v0, "com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryAddressSpace"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 57
    const-string v1, "ACHIEVEMENT_RAM"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 58
    const-string v2, "com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v3, v0}, [Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    const v2, 0xd83b

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2, v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Session;->client:Ljava/lang/Object;

    .line 59
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Session;->client:Ljava/lang/Object;

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;-><init>(Ljava/lang/Object;)V

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;

    .line 60
    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$$ExternalSyntheticLambda4;

    invoke-direct {v3, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$$ExternalSyntheticLambda4;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Session;)V

    sget-object v8, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x4

    invoke-interface/range {v2 .. v8}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 61
    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Session;->close()V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$$ExternalSyntheticLambda5;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Session;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->post(Ljava/lang/Runnable;)Z

    .line 62
    :goto_0
    return-void
.end method

.method synthetic lambda$poll$3$com-chimeragaming-pixelnavigator-games-dragonquestiv-DragonQuestIVTrackingView(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Session;Ljava/lang/String;)V
    .locals 1

    .line 68
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Session;

    if-eq v0, p1, :cond_0

    return-void

    :cond_0
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->message:Ljava/lang/String;

    .line 69
    const-string p1, "Different game"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Update;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->detected:Z

    .line 70
    :cond_1
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->refreshReadiness()V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->invalidate()V

    return-void
.end method

.method synthetic lambda$poll$4$com-chimeragaming-pixelnavigator-games-dragonquestiv-DragonQuestIVTrackingView(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Session;)V
    .locals 1

    .line 73
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Session;

    if-ne v0, p1, :cond_0

    const-string p1, "Entering area"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->refreshReadiness()V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->invalidate()V

    :cond_0
    return-void
.end method

.method synthetic lambda$poll$5$com-chimeragaming-pixelnavigator-games-dragonquestiv-DragonQuestIVTrackingView(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Session;)V
    .locals 2

    .line 82
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Session;->posted:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Update;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Session;

    if-ne v1, p1, :cond_0

    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->apply(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Update;)V

    .line 83
    :cond_0
    return-void
.end method

.method synthetic lambda$poll$6$com-chimeragaming-pixelnavigator-games-dragonquestiv-DragonQuestIVTrackingView(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Session;)V
    .locals 1

    .line 84
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Session;

    if-ne v0, p1, :cond_0

    const-string p1, "Map package unavailable"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->refreshReadiness()V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->invalidate()V

    :cond_0
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 3

    .line 52
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Session;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Session;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Session;

    .line 53
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$$ExternalSyntheticLambda6;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Session;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 63
    return-void
.end method

.method public onCompanionSettingsChanged()V
    .locals 0

    .line 116
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->invalidate()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 118
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Session;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Session;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Session;->close()V

    :cond_0
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 5

    .line 100
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v2, 0xff

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 101
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->detected:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->waitingArt:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->hasArtwork()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->waitingArt:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    invoke-virtual {v0, p1, p0}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->draw(Landroid/graphics/Canvas;Landroid/view/View;)V

    return-void

    .line 102
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Update;

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->embedded:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->paint:Landroid/graphics/Paint;

    const v1, -0x333334

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x41800000    # 16.0f

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x41a00000    # 20.0f

    mul-float/2addr v1, v2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_1
    return-void

    .line 103
    :cond_2
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->panX:F

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->panY:F

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Canvas;->translate(FF)V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->scale()F

    move-result v0

    invoke-virtual {p1, v0, v0}, Landroid/graphics/Canvas;->scale(FF)V

    .line 104
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;->width:I

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;->height:I

    invoke-virtual {p1, v1, v1, v0, v2}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;->draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    .line 105
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Update;->drawings:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Drawing;

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Drawing;->image:Landroid/graphics/Bitmap;

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Drawing;->source:Landroid/graphics/Rect;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Drawing;->area:Landroid/graphics/RectF;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3, v1, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_0

    .line 106
    :cond_3
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Update;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;

    iget-wide v2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->sampledAt:J

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->drawAgeNanos:J

    .line 107
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 98
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->following:Z

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->center()V

    :cond_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 113
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->gestures:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->performClick()Z

    :cond_0
    return v0
.end method

.method public performClick()Z
    .locals 1

    .line 114
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    const/4 v0, 0x1

    return v0
.end method

.method poll(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Session;)V
    .locals 10

    .line 65
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Session;

    if-ne v0, p1, :cond_5

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->isShown()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 66
    :cond_0
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->readNative()Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;

    move-result-object v0

    .line 67
    if-nez v0, :cond_1

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->status:Ljava/lang/String;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Session;Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->post(Ljava/lang/Runnable;)Z

    .line 70
    return-void

    .line 72
    :cond_1
    :try_start_0
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Session;->atlas:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;

    invoke-virtual {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;->map(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;

    move-result-object v1

    .line 73
    if-nez v1, :cond_2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Session;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 74
    :cond_2
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Update;

    .line 76
    const/4 v3, 0x1

    if-eqz v2, :cond_3

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;->key:Ljava/lang/String;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;->key:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 77
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->scale()F

    move-result v2

    const v4, 0x38d1b717    # 1.0E-4f

    invoke-static {v4, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    new-instance v4, Landroid/graphics/RectF;

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->panX:F

    neg-float v5, v5

    div-float/2addr v5, v2

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->panY:F

    neg-float v6, v6

    div-float/2addr v6, v2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->getWidth()I

    move-result v7

    int-to-float v7, v7

    iget v8, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->panX:F

    sub-float/2addr v7, v8

    div-float/2addr v7, v2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->getHeight()I

    move-result v8

    int-to-float v8, v8

    iget v9, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->panY:F

    sub-float/2addr v8, v9

    div-float/2addr v8, v2

    invoke-direct {v4, v5, v6, v7, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    goto :goto_0

    .line 78
    :cond_3
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->getWidth()I

    move-result v2

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-float v2, v2

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;->width:I

    int-to-float v4, v4

    div-float/2addr v2, v4

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->getHeight()I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    int-to-float v4, v4

    iget v5, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;->height:I

    int-to-float v5, v5

    div-float/2addr v4, v5

    invoke-static {v2, v4}, Ljava/lang/Math;->min(FF)F

    move-result v2

    new-instance v4, Landroid/graphics/RectF;

    iget v5, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;->width:I

    int-to-float v5, v5

    iget v6, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;->height:I

    int-to-float v6, v6

    const/4 v7, 0x0

    invoke-direct {v4, v7, v7, v5, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 79
    :goto_0
    iget-object v5, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Session;->atlas:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;

    invoke-virtual {v5, v1, v4, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;->prepareViewport(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;Landroid/graphics/RectF;F)V

    .line 80
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Update;

    iget-object v4, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Session;->atlas:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;

    invoke-virtual {v4, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;->drawings(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;)Ljava/util/List;

    move-result-object v4

    invoke-direct {v2, v0, v1, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Update;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;Ljava/util/List;)V

    iput-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Update;

    .line 81
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Session;->posted:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_4

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$$ExternalSyntheticLambda2;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Session;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 84
    :cond_4
    goto :goto_1

    :catch_0
    move-exception v0

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$$ExternalSyntheticLambda3;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Session;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->post(Ljava/lang/Runnable;)Z

    .line 85
    :goto_1
    return-void

    .line 65
    :cond_5
    :goto_2
    return-void
.end method

.method refreshReadiness()V
    .locals 3

    .line 109
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->waitingArt:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    const-string v1, "Different game"

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->message:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "Choose Dragon Quest IV English v1.3 for this tracker."

    goto :goto_0

    :cond_0
    const-string v1, "Map package unavailable"

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->message:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "Download the Dragon Quest IV map package, then reopen the tracker."

    goto :goto_0

    :cond_1
    const-string v1, ""

    :goto_0
    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->updateReadiness(Ljava/lang/String;)V

    return-void
.end method

.method scale()F
    .locals 3

    .line 92
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Update;

    if-nez v0, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;->width:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Update;->map:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;->height:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->zoom:F

    mul-float/2addr v0, v1

    :goto_0
    return v0
.end method

.method public setHudEmbedded(Z)V
    .locals 0

    .line 115
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->embedded:Z

    return-void
.end method
