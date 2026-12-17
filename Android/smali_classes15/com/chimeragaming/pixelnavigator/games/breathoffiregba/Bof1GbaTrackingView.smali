.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;
.super Landroid/view/View;
.source "Bof1GbaTrackingView.java"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;,
        Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;,
        Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;,
        Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$DrawActor;,
        Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Pickup;
    }
.end annotation


# static fields
.field private static final BASE:Ljava/lang/String; = "games/breath_of_fire_gba/"

.field private static final WORLD_ZOOM:Ljava/lang/String; = "game.breath_of_fire_gba.world_map_zoom"


# instance fields
.field private current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

.field private embedded:Z

.field private following:Z

.field private final gestures:Landroid/view/GestureDetector;

.field private lastField:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

.field private message:Ljava/lang/String;

.field private final paint:Landroid/graphics/Paint;

.field private panX:F

.field private panY:F

.field private final pinch:Landroid/view/ScaleGestureDetector;

.field private volatile requestedDetail:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;

.field private selectedEnemy:I

.field private volatile session:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;

.field private volatile showEntrances:Z

.field private volatile showHidden:Z

.field private volatile showPickups:Z

.field private textScale:F

.field private worldZoom:F

.field private zoom:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 4

    .line 48
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 33
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    .line 39
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->textScale:F

    .line 40
    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->following:Z

    .line 41
    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->showHidden:Z

    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->showPickups:Z

    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->showEntrances:Z

    .line 42
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->zoom:F

    .line 43
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->worldZoom:F

    .line 45
    const-string v1, "Waiting for gameplay"

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->message:Ljava/lang/String;

    .line 48
    const/4 v1, 0x7

    const/16 v2, 0x11

    const/4 v3, 0x2

    invoke-static {v3, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->setBackgroundColor(I)V

    .line 49
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->refreshSettings()V

    .line 50
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "pixelnavigator_settings"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "game.breath_of_fire_gba.world_map_zoom"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v1

    .line 51
    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v2

    if-nez v2, :cond_0

    invoke-static {v1}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v2

    if-nez v2, :cond_0

    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->worldZoom:F

    .line 52
    :cond_0
    new-instance v0, Landroid/view/ScaleGestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$1;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    .line 59
    new-instance v0, Landroid/view/GestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$2;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$2;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->gestures:Landroid/view/GestureDetector;

    .line 66
    return-void
.end method

.method static synthetic access$000(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;)F
    .locals 0

    .line 30
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->scale()F

    move-result p0

    return p0
.end method

.method static synthetic access$100(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;)F
    .locals 0

    .line 30
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->zoom:F

    return p0
.end method

.method static synthetic access$102(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;F)F
    .locals 0

    .line 30
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->zoom:F

    return p1
.end method

.method static synthetic access$200(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;)F
    .locals 0

    .line 30
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->panX:F

    return p0
.end method

.method static synthetic access$202(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;F)F
    .locals 0

    .line 30
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->panX:F

    return p1
.end method

.method static synthetic access$224(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;F)F
    .locals 1

    .line 30
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->panX:F

    sub-float/2addr v0, p1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->panX:F

    return v0
.end method

.method static synthetic access$300(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;)F
    .locals 0

    .line 30
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->panY:F

    return p0
.end method

.method static synthetic access$302(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;F)F
    .locals 0

    .line 30
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->panY:F

    return p1
.end method

.method static synthetic access$324(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;F)F
    .locals 1

    .line 30
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->panY:F

    sub-float/2addr v0, p1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->panY:F

    return v0
.end method

.method static synthetic access$402(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;Z)Z
    .locals 0

    .line 30
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->following:Z

    return p1
.end method

.method static synthetic access$500(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;)Landroid/view/ScaleGestureDetector;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    return-object p0
.end method

.method static synthetic access$600(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->saveWorldZoom()V

    return-void
.end method

.method static synthetic access$700(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->center()V

    return-void
.end method

.method private apply(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;)V
    .locals 8

    .line 184
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x1

    if-nez v0, :cond_5

    .line 185
    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->message:Ljava/lang/String;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->message:Ljava/lang/String;

    .line 186
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->message:Ljava/lang/String;

    const-string v0, "Loading"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 187
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    iget-boolean p1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->battle:Z

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->message:Ljava/lang/String;

    const-string v0, "Loading map"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->lastField:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->isWorldMap()Z

    move-result p1

    if-eqz p1, :cond_0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->worldZoom:F

    :cond_0
    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->zoom:F

    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->following:Z

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->center()V

    goto :goto_0

    .line 188
    :cond_1
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->message:Ljava/lang/String;

    const-string v0, "Game menu"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 189
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    iget-boolean p1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->battle:Z

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->lastField:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->isWorldMap()Z

    move-result p1

    if-eqz p1, :cond_2

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->worldZoom:F

    :cond_2
    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->zoom:F

    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->following:Z

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->center()V

    goto :goto_0

    .line 190
    :cond_3
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->message:Ljava/lang/String;

    const-string v0, "Connection interrupted"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->saveWorldZoom()V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->lastField:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    .line 191
    :cond_4
    :goto_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->invalidate()V

    return-void

    .line 193
    :cond_5
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    const/4 v3, 0x0

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->map:I

    iget-object v4, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->map:I

    if-ne v0, v4, :cond_7

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    iget-boolean v0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->battle:Z

    iget-object v4, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    iget-boolean v4, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->battle:Z

    if-eq v0, v4, :cond_6

    goto :goto_1

    :cond_6
    move v0, v3

    goto :goto_2

    :cond_7
    :goto_1
    move v0, v2

    .line 194
    :goto_2
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    if-eqz v4, :cond_9

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->x:I

    iget-object v5, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->x:I

    if-ne v4, v5, :cond_9

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->y:I

    iget-object v5, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->y:I

    if-eq v4, v5, :cond_8

    goto :goto_3

    :cond_8
    move v4, v3

    goto :goto_4

    :cond_9
    :goto_3
    move v4, v2

    .line 195
    :goto_4
    nop

    .line 196
    if-nez v0, :cond_a

    iget-object v5, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    iget-boolean v5, v5, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->battle:Z

    if-eqz v5, :cond_a

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->selectedEnemy:I

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->enemies:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_a

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->enemies:Ljava/util/List;

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->selectedEnemy:I

    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Enemy;

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Enemy;->slot:I

    goto :goto_5

    .line 197
    :cond_a
    const/4 v5, -0x1

    :goto_5
    if-eqz v0, :cond_b

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->saveWorldZoom()V

    .line 198
    :cond_b
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iget-object v6, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    iget-boolean v6, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->battle:Z

    if-eqz v6, :cond_c

    const-string v6, "Battle"

    goto :goto_6

    :cond_c
    const-string v6, "Live"

    :goto_6
    iput-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->message:Ljava/lang/String;

    .line 199
    iget v6, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->selectedEnemy:I

    iget-object v7, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    iget-object v7, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->enemies:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    sub-int/2addr v7, v2

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-static {v3, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    iput v6, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->selectedEnemy:I

    .line 200
    if-ltz v5, :cond_e

    move v6, v3

    :goto_7
    iget-object v7, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    iget-object v7, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->enemies:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_e

    iget-object v7, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    iget-object v7, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->enemies:Ljava/util/List;

    invoke-interface {v7, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Enemy;

    iget v7, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Enemy;->slot:I

    if-ne v7, v5, :cond_d

    iput v6, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->selectedEnemy:I

    goto :goto_8

    :cond_d
    add-int/lit8 v6, v6, 0x1

    goto :goto_7

    .line 201
    :cond_e
    :goto_8
    iget-object v5, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    iget-boolean v5, v5, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->battle:Z

    if-nez v5, :cond_f

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->lastField:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    .line 202
    :cond_f
    if-eqz v0, :cond_11

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->isWorldMap()Z

    move-result p1

    if-eqz p1, :cond_10

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->worldZoom:F

    :cond_10
    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->zoom:F

    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->following:Z

    iput v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->selectedEnemy:I

    :cond_11
    if-eqz v4, :cond_12

    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->following:Z

    :cond_12
    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->following:Z

    if-eqz p1, :cond_13

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->center()V

    :cond_13
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->invalidate()V

    .line 203
    return-void
.end method

.method private asset(Ljava/lang/String;)[B
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 69
    const-string v0, "games/breath_of_fire_gba/"

    :try_start_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 75
    goto :goto_0

    .line 69
    :catch_0
    move-exception v1

    .line 70
    const-string v1, "com.chimeragaming.pixelnavigator.assets.GameAssetPackRegistry"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 71
    const-class v2, Landroid/content/Context;

    const-class v3, Ljava/lang/String;

    filled-new-array {v2, v3}, [Ljava/lang/Class;

    move-result-object v2

    const-string v3, "find"

    invoke-virtual {v1, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const-string v3, "INSTANCE"

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->getContext()Landroid/content/Context;

    move-result-object v5

    const-string v6, "breath_of_fire_gba"

    filled-new-array {v5, v6}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v2, v1, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 72
    const-string v2, "com.chimeragaming.pixelnavigator.assets.GameAssetPackStore"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 73
    const-class v5, Landroid/content/Context;

    const-string v6, "com.chimeragaming.pixelnavigator.assets.GameAssetPack"

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    const-class v7, Ljava/lang/String;

    const-class v8, Ljava/lang/String;

    filled-new-array {v5, v6, v7, v8}, [Ljava/lang/Class;

    move-result-object v5

    const-string v6, "open"

    invoke-virtual {v2, v6, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    .line 74
    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->getContext()Landroid/content/Context;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v3, v1, p1, v0}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v5, v2, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/InputStream;

    .line 76
    :goto_0
    :try_start_1
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 77
    const/16 v1, 0x2000

    :try_start_2
    new-array v1, v1, [B

    :goto_1
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_1

    :cond_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 78
    :try_start_3
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 77
    :cond_1
    return-object v1

    .line 76
    :catchall_0
    move-exception v1

    :try_start_4
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    :try_start_5
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :catchall_2
    move-exception v0

    if-eqz p1, :cond_2

    :try_start_6
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception p1

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_3
    throw v0
.end method

.method private static bankMatches(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;)Z
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 109
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->areas:[Lorg/json/JSONObject;

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->map:I

    aget-object v0, v0, v1

    .line 110
    const-string v1, "bank"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v1

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->bank:I

    const/4 v3, 0x0

    if-ne v1, v2, :cond_3

    const-string v1, "type"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->type:I

    if-eq v0, v1, :cond_0

    goto :goto_1

    .line 111
    :cond_0
    move v0, v3

    :goto_0
    const/4 v1, 0x4

    if-ge v0, v1, :cond_2

    .line 112
    mul-int/lit8 v1, v0, 0x4

    add-int/lit16 v1, v1, 0xfc

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->globals:[B

    invoke-static {v2, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v2

    int-to-long v4, v2

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->globals:[B

    add-int/lit8 v1, v1, 0x2

    invoke-static {v2, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v1

    int-to-long v1, v1

    const/16 v6, 0x10

    shl-long/2addr v1, v6

    or-long/2addr v1, v4

    .line 113
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->pointers:[[J

    iget v5, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->bank:I

    aget-object v4, v4, v5

    aget-wide v5, v4, v0

    cmp-long v1, v1, v5

    if-eqz v1, :cond_1

    return v3

    .line 111
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 115
    :cond_2
    const/4 p0, 0x1

    return p0

    .line 110
    :cond_3
    :goto_1
    return v3
.end method

.method private battleNames()Ljava/lang/String;
    .locals 4

    .line 376
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->groups()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Enemy;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_0

    const-string v3, ", "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Enemy;->name:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private center()V
    .locals 6

    .line 229
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;->bounds:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->scale()F

    move-result v1

    .line 230
    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->zoom:F

    const v3, 0x3f8020c5    # 1.001f

    cmpg-float v2, v2, v3

    const/high16 v3, 0x40000000    # 2.0f

    if-gtz v2, :cond_1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->width:I

    int-to-float v4, v4

    mul-float/2addr v4, v1

    sub-float/2addr v2, v4

    div-float/2addr v2, v3

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->panX:F

    const/high16 v2, 0x42100000    # 36.0f

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v4

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->getHeight()I

    move-result v5

    int-to-float v5, v5

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v2

    sub-float/2addr v5, v2

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->height:I

    int-to-float v0, v0

    mul-float/2addr v0, v1

    sub-float/2addr v5, v0

    div-float/2addr v5, v3

    add-float/2addr v4, v5

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->panY:F

    goto :goto_0

    .line 231
    :cond_1
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v3

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->x:I

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->x:I

    sub-int/2addr v4, v5

    int-to-float v4, v4

    mul-float/2addr v4, v1

    sub-float/2addr v2, v4

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->panX:F

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v3

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->y:I

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->y:I

    sub-int/2addr v3, v0

    add-int/lit8 v3, v3, -0xc

    int-to-float v0, v3

    mul-float/2addr v0, v1

    sub-float/2addr v2, v0

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->panY:F

    .line 232
    :goto_0
    return-void
.end method

.method private dp(F)F
    .locals 1

    .line 226
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    return p1
.end method

.method private drawBattle(Landroid/graphics/Canvas;)V
    .locals 21

    .line 283
    move-object/from16 v8, p0

    move-object/from16 v9, p1

    const/high16 v10, 0x3f800000    # 1.0f

    iput v10, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->textScale:F

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->panelLeft()F

    move-result v11

    const/high16 v0, 0x42100000    # 36.0f

    invoke-direct {v8, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v12

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    sub-float v13, v0, v12

    .line 284
    const/high16 v0, 0x43700000    # 240.0f

    div-float v1, v11, v0

    const/high16 v2, 0x43200000    # 160.0f

    div-float v3, v13, v2

    invoke-static {v1, v3}, Ljava/lang/Math;->min(FF)F

    move-result v14

    mul-float/2addr v0, v14

    sub-float v1, v11, v0

    const/high16 v3, 0x40000000    # 2.0f

    div-float v15, v1, v3

    mul-float/2addr v2, v14

    sub-float v1, v13, v2

    div-float/2addr v1, v3

    add-float v7, v12, v1

    .line 285
    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v3, 0xff

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v6, 0x0

    invoke-virtual {v1, v6}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 286
    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;->back:Landroid/graphics/Bitmap;

    new-instance v3, Landroid/graphics/RectF;

    add-float/2addr v0, v15

    add-float/2addr v2, v7

    invoke-direct {v3, v15, v7, v0, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v4, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v9, v1, v5, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 287
    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;->bounds:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;

    .line 288
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {v9, v15, v7, v0, v2}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 289
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->actors:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$DrawActor;

    .line 290
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$DrawActor;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;->x:I

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;->x:I

    add-int/2addr v2, v3

    iget v3, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->x:I

    sub-int/2addr v2, v3

    int-to-float v2, v2

    mul-float/2addr v2, v14

    add-float/2addr v2, v15

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$DrawActor;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;->y:I

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;

    iget v6, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;->y:I

    add-int/2addr v3, v6

    iget v6, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->y:I

    sub-int/2addr v3, v6

    int-to-float v3, v3

    mul-float/2addr v3, v14

    add-float/2addr v3, v7

    .line 291
    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$DrawActor;->image:Landroid/graphics/Bitmap;

    new-instance v10, Landroid/graphics/RectF;

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;->width:I

    int-to-float v5, v5

    mul-float/2addr v5, v14

    add-float/2addr v5, v2

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;->height:I

    int-to-float v1, v1

    mul-float/2addr v1, v14

    add-float/2addr v1, v3

    invoke-direct {v10, v2, v3, v5, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v9, v6, v5, v10, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 292
    const/4 v6, 0x0

    const/high16 v10, 0x3f800000    # 1.0f

    goto :goto_0

    .line 293
    :cond_0
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->actors:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_1
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$DrawActor;

    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$DrawActor;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;->enemySlot:I

    if-ltz v0, :cond_3

    .line 294
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->enemies:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Enemy;

    iget v1, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Enemy;->slot:I

    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$DrawActor;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;

    iget v6, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;->enemySlot:I

    if-ne v1, v6, :cond_1

    .line 295
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v18, v4

    move v4, v15

    move-object/from16 v19, v5

    move v5, v7

    const/16 v16, 0x0

    move v6, v14

    move/from16 v20, v7

    move-object/from16 v7, v18

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->drawHpBar(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$DrawActor;Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Enemy;FFFLcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;)V

    goto :goto_3

    .line 294
    :cond_1
    move-object/from16 v18, v4

    move-object/from16 v19, v5

    move/from16 v20, v7

    const/16 v16, 0x0

    goto :goto_2

    :cond_2
    move-object/from16 v18, v4

    move-object/from16 v19, v5

    move/from16 v20, v7

    const/16 v16, 0x0

    goto :goto_3

    .line 293
    :cond_3
    move-object/from16 v18, v4

    move-object/from16 v19, v5

    move/from16 v20, v7

    const/16 v16, 0x0

    :goto_3
    move-object/from16 v4, v18

    move-object/from16 v5, v19

    move/from16 v7, v20

    goto :goto_1

    .line 298
    :cond_4
    move-object/from16 v19, v5

    const/16 v16, 0x0

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 299
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x7

    const/16 v2, 0x11

    const/4 v3, 0x2

    invoke-static {v3, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->getWidth()I

    move-result v0

    int-to-float v3, v0

    iget-object v5, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object/from16 v0, p1

    move v4, v12

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 300
    const/high16 v7, 0x41400000    # 12.0f

    invoke-direct {v8, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v3

    const/high16 v0, 0x41b80000    # 23.0f

    invoke-direct {v8, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v4

    const/high16 v5, 0x41600000    # 14.0f

    const/4 v6, -0x1

    const-string v2, "BATTLEDEX"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 301
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v1, 0x18

    const/16 v2, 0x1d

    const/16 v3, 0xeb

    const/16 v4, 0x10

    invoke-static {v3, v4, v1, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->getWidth()I

    move-result v0

    int-to-float v3, v0

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->getHeight()I

    move-result v0

    int-to-float v4, v0

    iget-object v5, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move v1, v11

    move v2, v12

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 302
    const/high16 v0, 0x42980000    # 76.0f

    invoke-direct {v8, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v0

    sub-float/2addr v13, v0

    const/high16 v0, 0x43ac0000    # 344.0f

    invoke-direct {v8, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v0

    div-float/2addr v13, v0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, v13}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const v1, 0x3f266666    # 0.65f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->textScale:F

    .line 303
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->enemies:Ljava/util/List;

    invoke-interface {v10}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/high16 v1, 0x41e00000    # 28.0f

    if-eqz v0, :cond_5

    invoke-direct {v8, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v0

    add-float v3, v11, v0

    invoke-direct {v8, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v0

    add-float v4, v12, v0

    const/high16 v5, 0x41600000    # 14.0f

    const/4 v6, -0x1

    const-string v2, "Battle ending"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    return-void

    .line 304
    :cond_5
    iget v0, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->selectedEnemy:I

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v2

    const/4 v13, 0x1

    sub-int/2addr v2, v13

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->selectedEnemy:I

    iget v0, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->selectedEnemy:I

    invoke-interface {v10, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v14, v0

    check-cast v14, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Enemy;

    .line 305
    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move/from16 v6, v16

    :cond_6
    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Enemy;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Enemy;->id:I

    iget v3, v14, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Enemy;->id:I

    if-ne v2, v3, :cond_6

    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    .line 306
    :cond_7
    invoke-direct {v8, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v0

    add-float/2addr v11, v0

    invoke-direct {v8, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v0

    iget v2, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->textScale:F

    mul-float/2addr v0, v2

    add-float/2addr v12, v0

    invoke-direct {v8, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v0

    iget v1, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->textScale:F

    mul-float v15, v0, v1

    const/16 v0, 0xc3

    const/16 v1, 0xcb

    const/16 v2, 0xac

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v17

    .line 307
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, v14, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Enemy;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "  x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/high16 v5, 0x41700000    # 15.0f

    const/4 v6, -0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v11

    move v4, v12

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    add-float/2addr v12, v15

    .line 308
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "LVL "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v14, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Enemy;->level:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "    ENEMY "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->selectedEnemy:I

    add-int/2addr v1, v13

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, " / "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/high16 v5, 0x41300000    # 11.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v4, v12

    move-object v7, v6

    move/from16 v6, v17

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    add-float/2addr v12, v15

    .line 309
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HP   "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v14, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Enemy;->hp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v14, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Enemy;->maxHp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/high16 v5, 0x41400000    # 12.0f

    const/4 v6, -0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v4, v12

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    add-float/2addr v12, v15

    .line 310
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "AP   "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v14, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Enemy;->ap:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v14, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Enemy;->maxAp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v4, v12

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    const v0, 0x3fb33333    # 1.4f

    mul-float v7, v15, v0

    add-float/2addr v12, v7

    .line 311
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "PWR "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v14, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Enemy;->power:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "   DEF "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v14, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Enemy;->defense:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/high16 v5, 0x41300000    # 11.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v4, v12

    move/from16 v6, v17

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    add-float/2addr v12, v15

    .line 312
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "AGI "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v14, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Enemy;->speed:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v4, v12

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    add-float/2addr v12, v7

    .line 313
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->dex:[Lorg/json/JSONObject;

    if-nez v0, :cond_8

    move-object/from16 v14, v19

    goto :goto_5

    :cond_8
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->dex:[Lorg/json/JSONObject;

    iget v1, v14, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Enemy;->id:I

    aget-object v5, v0, v1

    move-object v14, v5

    .line 314
    :goto_5
    if-eqz v14, :cond_b

    .line 315
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "EXP EACH   "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "xp"

    invoke-virtual {v14, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/high16 v5, 0x41400000    # 12.0f

    const/4 v6, -0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v11

    move v4, v12

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    add-float/2addr v12, v15

    .line 316
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Zenny EACH   "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "zenny"

    invoke-virtual {v14, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v4, v12

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    add-float/2addr v12, v7

    .line 317
    const-string v2, "POSSIBLE DROPS"

    const/high16 v5, 0x41300000    # 11.0f

    move v4, v12

    move/from16 v6, v17

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    add-float v4, v12, v15

    .line 318
    const-string v0, "drops"

    invoke-virtual {v14, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    .line 319
    if-eqz v7, :cond_a

    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_7

    .line 320
    :cond_9
    move v12, v4

    move/from16 v14, v16

    :goto_6
    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v14, v0, :cond_b

    invoke-virtual {v7, v14}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v2

    const/high16 v5, 0x41400000    # 12.0f

    const/4 v6, -0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v11

    move v4, v12

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    add-float/2addr v12, v15

    add-int/lit8 v14, v14, 0x1

    goto :goto_6

    .line 319
    :cond_a
    :goto_7
    const/high16 v5, 0x41400000    # 12.0f

    const/4 v6, -0x1

    const-string v2, "None"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v11

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 322
    :cond_b
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v0

    if-le v0, v13, :cond_c

    .line 323
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x42580000    # 54.0f

    invoke-direct {v8, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v1

    sub-float/2addr v0, v1

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v2, 0x42

    const/16 v3, 0x4f

    const/16 v4, 0x26

    invoke-static {v4, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    new-instance v1, Landroid/graphics/RectF;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x41400000    # 12.0f

    invoke-direct {v8, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v4

    sub-float/2addr v2, v4

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->getHeight()I

    move-result v4

    int-to-float v4, v4

    invoke-direct {v8, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v3

    sub-float/2addr v4, v3

    invoke-direct {v1, v11, v0, v2, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v0, 0x40a00000    # 5.0f

    invoke-direct {v8, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v2

    invoke-direct {v8, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v0

    iget-object v3, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v9, v1, v2, v0, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 324
    const/high16 v0, 0x41200000    # 10.0f

    invoke-direct {v8, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v0

    add-float v3, v11, v0

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x41d80000    # 27.0f

    invoke-direct {v8, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v1

    sub-float v4, v0, v1

    const/high16 v5, 0x41400000    # 12.0f

    const/4 v6, -0x1

    const-string v2, "NEXT ENEMY"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 326
    :cond_c
    return-void
.end method

.method private drawDetail(Landroid/graphics/Canvas;ZFLcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;)V
    .locals 4

    .line 216
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->detail:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;

    if-nez v0, :cond_0

    return-void

    .line 217
    :cond_0
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->panX:F

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;->bounds:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->x:I

    iget v3, p4, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->x:I

    sub-int/2addr v2, v3

    int-to-float v2, v2

    mul-float/2addr v2, p3

    add-float/2addr v1, v2

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->panY:F

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;->bounds:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->y:I

    iget p4, p4, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->y:I

    sub-int/2addr v3, p4

    int-to-float p4, v3

    mul-float/2addr p4, p3

    add-float/2addr v2, p4

    .line 218
    if-eqz p2, :cond_1

    iget-object p2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;->front:Landroid/graphics/Bitmap;

    goto :goto_0

    :cond_1
    iget-object p2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;->back:Landroid/graphics/Bitmap;

    :goto_0
    new-instance p4, Landroid/graphics/RectF;

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;->bounds:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->width:I

    int-to-float v3, v3

    mul-float/2addr v3, p3

    add-float/2addr v3, v1

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;->bounds:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->height:I

    int-to-float v0, v0

    mul-float/2addr v0, p3

    add-float/2addr v0, v2

    invoke-direct {p4, v1, v2, v3, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0, p4, p3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 219
    return-void
.end method

.method private drawEntrances(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;F)V
    .locals 11

    .line 344
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->entrances:Lorg/json/JSONArray;

    if-nez v0, :cond_0

    return-void

    .line 345
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    const/high16 v0, 0x42100000    # 36.0f

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/4 v3, 0x0

    invoke-virtual {p1, v3, v0, v1, v2}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 346
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 347
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->entrances:Lorg/json/JSONArray;

    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_6

    .line 348
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->entrances:Lorg/json/JSONArray;

    invoke-virtual {v3, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-nez v3, :cond_1

    goto/16 :goto_2

    .line 349
    :cond_1
    const-string v4, "x"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    const-string v5, "y"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p2, v4, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->contains(II)Z

    move-result v5

    if-nez v5, :cond_2

    goto/16 :goto_2

    .line 350
    :cond_2
    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->panX:F

    iget v6, p2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->x:I

    sub-int/2addr v4, v6

    int-to-float v4, v4

    mul-float/2addr v4, p3

    add-float/2addr v5, v4

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->panY:F

    add-int/lit8 v3, v3, -0x8

    iget v6, p2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->y:I

    sub-int/2addr v3, v6

    int-to-float v3, v3

    mul-float/2addr v3, p3

    add-float/2addr v4, v3

    .line 351
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const/4 v7, 0x1

    if-eqz v6, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [F

    aget v8, v6, v1

    sub-float v8, v5, v8

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v8

    const/high16 v9, 0x41400000    # 12.0f

    invoke-direct {p0, v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v10

    cmpg-float v8, v8, v10

    if-gez v8, :cond_3

    aget v6, v6, v7

    sub-float v6, v4, v6

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    invoke-direct {p0, v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v8

    cmpg-float v6, v6, v8

    if-gez v6, :cond_3

    move v3, v7

    goto :goto_1

    :cond_4
    move v3, v1

    .line 352
    :goto_1
    if-eqz v3, :cond_5

    goto :goto_2

    :cond_5
    const/4 v3, 0x2

    new-array v6, v3, [F

    aput v5, v6, v1

    aput v4, v6, v7

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 353
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v7, 0xeb

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v7, 0x7

    const/16 v8, 0x11

    invoke-static {v3, v7, v8}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-virtual {v6, v3}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v3, 0x41000000    # 8.0f

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v3

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v5, v4, v3, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 354
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v6, 0xff

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v6, 0xe0

    const/16 v7, 0xf5

    const/16 v8, 0x56

    invoke-static {v8, v6, v7}, Landroid/graphics/Color;->rgb(III)I

    move-result v6

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v6, 0x41300000    # 11.0f

    invoke-direct {p0, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v6

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 355
    const/high16 v3, 0x40800000    # 4.0f

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v3

    add-float/2addr v4, v3

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    const-string v6, "E"

    invoke-virtual {p1, v6, v5, v4, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 347
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 356
    :cond_6
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 357
    return-void
.end method

.method private drawHpBar(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$DrawActor;Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Enemy;FFFLcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;)V
    .locals 17

    .line 329
    move-object/from16 v0, p0

    move-object/from16 v7, p1

    move-object/from16 v1, p2

    move-object/from16 v8, p3

    move-object/from16 v2, p7

    const/high16 v3, 0x42300000    # 44.0f

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v3

    const/high16 v4, 0x42980000    # 76.0f

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v4

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;->width:I

    int-to-float v5, v5

    mul-float v5, v5, p6

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v9

    .line 330
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$DrawActor;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;->x:I

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;->x:I

    add-int/2addr v3, v4

    int-to-float v3, v3

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;->width:I

    int-to-float v4, v4

    const/high16 v10, 0x40000000    # 2.0f

    div-float/2addr v4, v10

    add-float/2addr v3, v4

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->x:I

    int-to-float v4, v4

    sub-float/2addr v3, v4

    mul-float v3, v3, p6

    add-float v3, p4, v3

    .line 331
    invoke-direct {v0, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v4

    add-float v4, p4, v4

    const/high16 v5, 0x43700000    # 240.0f

    mul-float v5, v5, p6

    add-float v5, p4, v5

    sub-float/2addr v5, v9

    invoke-direct {v0, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v6

    sub-float/2addr v5, v6

    div-float v11, v9, v10

    sub-float/2addr v3, v11

    invoke-static {v5, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v12

    .line 332
    const/high16 v3, 0x41500000    # 13.0f

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v3

    add-float v3, p5, v3

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$DrawActor;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;->y:I

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;->y:I

    add-int/2addr v4, v1

    iget v1, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->y:I

    sub-int/2addr v4, v1

    int-to-float v1, v4

    mul-float v1, v1, p6

    add-float v1, p5, v1

    const/high16 v2, 0x41000000    # 8.0f

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v2

    sub-float/2addr v1, v2

    invoke-static {v3, v1}, Ljava/lang/Math;->max(FF)F

    move-result v13

    .line 333
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v2, 0xff

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v2, 0x17

    const/16 v3, 0x1b

    const/16 v4, 0x12

    invoke-static {v4, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 334
    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v0, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v1

    sub-float v2, v12, v1

    invoke-direct {v0, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v1

    sub-float v3, v13, v1

    add-float v15, v12, v9

    invoke-direct {v0, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v1

    add-float v4, v15, v1

    const/high16 v1, 0x40a00000    # 5.0f

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v1

    add-float v5, v13, v1

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 335
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v2, 0x19

    const/16 v3, 0x1c

    const/16 v4, 0x4b

    invoke-static {v4, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v6, 0x40800000    # 4.0f

    invoke-direct {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v1

    add-float v5, v13, v1

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v12

    move v3, v13

    move-object/from16 v16, v4

    move v4, v15

    move v15, v6

    move-object/from16 v6, v16

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 336
    iget v1, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Enemy;->maxHp:I

    const/4 v2, 0x0

    if-lez v1, :cond_0

    iget v1, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Enemy;->hp:I

    int-to-float v1, v1

    iget v3, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Enemy;->maxHp:I

    int-to-float v3, v3

    div-float/2addr v1, v3

    invoke-static {v14, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 337
    :cond_0
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v3, 0x2d

    const/16 v4, 0x31

    const/16 v5, 0xe3

    invoke-static {v5, v3, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    mul-float/2addr v9, v2

    add-float v4, v12, v9

    invoke-direct {v0, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v1

    add-float v5, v13, v1

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v12

    move v3, v13

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 338
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Enemy;->hp:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " / "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Enemy;->maxHp:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 339
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v3, 0x41100000    # 9.0f

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    invoke-direct {v0, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 340
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v3, -0x1000000

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    add-float/2addr v12, v11

    const/high16 v2, 0x40400000    # 3.0f

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v3

    sub-float v3, v13, v3

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v12, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 341
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v4, -0x1

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v2

    sub-float/2addr v13, v2

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v12, v13, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 342
    return-void
.end method

.method private groups()Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Enemy;",
            ">;"
        }
    .end annotation

    .line 274
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/16 v1, 0x80

    new-array v1, v1, [Z

    .line 275
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->enemies:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Enemy;

    iget v4, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Enemy;->id:I

    aget-boolean v4, v1, v4

    if-nez v4, :cond_0

    iget v4, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Enemy;->id:I

    const/4 v5, 0x1

    aput-boolean v5, v1, v4

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private isWorldMap()Z
    .locals 1

    .line 220
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    iget-boolean v0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->battle:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->map:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static synthetic lambda$poll$2(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$DrawActor;)I
    .locals 0

    .line 130
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$DrawActor;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;

    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;->y:I

    return p0
.end method

.method static synthetic lambda$poll$3(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$DrawActor;)I
    .locals 0

    .line 157
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$DrawActor;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;

    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;->y:I

    return p0
.end method

.method private name(I)Ljava/lang/String;
    .locals 1

    .line 327
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->label(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private panelLeft()F
    .locals 4

    .line 277
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x437a0000    # 250.0f

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    const v3, 0x3eae147b    # 0.34f

    mul-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    sub-float/2addr v0, v1

    return v0
.end method

.method private poll(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;)V
    .locals 17

    .line 118
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->session:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;

    if-eq v0, v2, :cond_0

    return-void

    .line 120
    :cond_0
    const-wide/16 v3, 0x15e

    :try_start_0
    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->counts:[I

    invoke-virtual {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->readScene([I)Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    move-result-object v0

    .line 121
    if-nez v0, :cond_3

    .line 122
    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->status:Ljava/lang/String;

    const-string v5, "Game menu"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->status:Ljava/lang/String;

    const-string v5, "Loading"

    invoke-virtual {v0, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    iget-wide v7, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->lastValid:J

    sub-long/2addr v5, v7

    cmp-long v0, v5, v3

    if-lez v0, :cond_2

    :cond_1
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->status:Ljava/lang/String;

    invoke-direct {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v2, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->publish(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;)V

    :cond_2
    return-void

    .line 124
    :cond_3
    iget-boolean v5, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->battle:Z

    const/4 v12, 0x0

    if-eqz v5, :cond_8

    .line 125
    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->battleLast:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    if-eqz v5, :cond_4

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->battleLast:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->vram:[B

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->vram:[B

    invoke-static {v5, v6}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v5

    if-eqz v5, :cond_4

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->battleLast:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->palette:[B

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->palette:[B

    invoke-static {v5, v6}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v5

    if-eqz v5, :cond_4

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->battleLast:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->io:[B

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->io:[B

    invoke-static {v5, v6}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v5

    if-eqz v5, :cond_4

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->battleLast:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->cameraX:I

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->cameraX:I

    if-ne v5, v6, :cond_4

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->battleLast:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->cameraY:I

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->cameraY:I

    if-eq v5, v6, :cond_5

    .line 127
    :cond_4
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaBattle;->arena(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Raster;

    move-result-object v6

    new-array v7, v12, [I

    invoke-direct {v5, v6, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Raster;[I)V

    iput-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->battleScene:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;

    .line 128
    :cond_5
    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->battleLast:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 129
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->actors:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_6
    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_7

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;

    iget-object v8, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->templates:[B

    invoke-static {v0, v7, v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->sprite(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;[B)Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;

    move-result-object v8

    if-eqz v8, :cond_6

    new-instance v9, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$DrawActor;

    invoke-direct {v9, v7, v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$DrawActor;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;)V

    invoke-interface {v5, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 130
    :cond_7
    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$$ExternalSyntheticLambda0;

    invoke-direct {v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v6}, Ljava/util/Comparator;->comparingInt(Ljava/util/function/ToIntFunction;)Ljava/util/Comparator;

    move-result-object v6

    invoke-static {v5, v6}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 131
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    iput-wide v6, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->lastValid:J

    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iget-object v7, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->battleScene:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;

    iget-object v8, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->dex:[Lorg/json/JSONObject;

    invoke-direct {v6, v0, v7, v5, v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;Ljava/util/List;[Lorg/json/JSONObject;)V

    invoke-direct {v1, v2, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->publish(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;)V

    return-void

    .line 133
    :cond_8
    invoke-static {v2, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->bankMatches(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;)Z

    move-result v5

    if-nez v5, :cond_9

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    const-string v5, "Loading map"

    invoke-direct {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v2, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->publish(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;)V

    return-void

    .line 134
    :cond_9
    const/4 v5, 0x0

    iput-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->battleLast:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    iput-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->battleScene:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;

    .line 135
    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->banks:[Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;

    iget v7, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->bank:I

    aget-object v13, v6, v7

    .line 136
    invoke-virtual {v13, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->captureWorld(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;)Z

    move-result v14

    .line 137
    invoke-virtual {v13, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->animatedTiles(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;)[I

    move-result-object v15

    .line 138
    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->last:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    const/4 v7, 0x1

    if-eqz v6, :cond_b

    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->last:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    iget v6, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->map:I

    iget v8, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->map:I

    if-ne v6, v8, :cond_b

    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->last:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    iget v6, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->bank:I

    iget v8, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->bank:I

    if-eq v6, v8, :cond_a

    goto :goto_1

    :cond_a
    move v6, v12

    goto :goto_2

    :cond_b
    :goto_1
    move v6, v7

    .line 139
    :goto_2
    if-eqz v6, :cond_c

    invoke-virtual {v13, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->bounds(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;

    move-result-object v8

    goto :goto_3

    :cond_c
    iget-object v8, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->scene:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;

    iget-object v8, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;->bounds:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;

    .line 140
    :goto_3
    iget v9, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->x:I

    iget v10, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->y:I

    invoke-virtual {v8, v9, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->contains(II)Z

    move-result v9

    if-nez v9, :cond_d

    invoke-virtual {v13, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->bounds(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;

    move-result-object v8

    goto :goto_4

    :cond_d
    move v7, v6

    :goto_4
    move-object v11, v8

    .line 141
    if-nez v7, :cond_f

    if-nez v14, :cond_f

    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->last:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    invoke-static {v6, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->sameMapResources(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;)Z

    move-result v6

    if-eqz v6, :cond_f

    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->scene:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;->animated:[I

    invoke-static {v6, v15}, Ljava/util/Arrays;->equals([I[I)Z

    move-result v6

    if-nez v6, :cond_e

    goto :goto_5

    :cond_e
    move-object v12, v11

    goto :goto_6

    .line 142
    :cond_f
    :goto_5
    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->treasures:[[Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Treasure;

    iget v7, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->map:I

    aget-object v10, v6, v7

    iget-object v9, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->opened:[I

    move-object v6, v13

    move-object v7, v0

    move-object v8, v11

    move-object/from16 v16, v9

    move-object v9, v15

    move-object v12, v11

    move-object/from16 v11, v16

    invoke-virtual/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->render(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;[I[Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Treasure;[I)Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Raster;

    move-result-object v6

    .line 143
    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;

    invoke-direct {v7, v6, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Raster;[I)V

    iput-object v7, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->scene:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;

    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->last:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    .line 145
    :goto_6
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->getContext()Landroid/content/Context;

    move-result-object v6

    iget-object v7, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->client:Ljava/lang/Object;

    invoke-static {v6, v7, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1DrWarp;->poll(Landroid/content/Context;Ljava/lang/Object;Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;)V

    .line 146
    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->map:I

    if-nez v6, :cond_10

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->requestedDetail:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;

    move-object v8, v6

    goto :goto_7

    :cond_10
    move-object v8, v5

    .line 147
    :goto_7
    if-nez v8, :cond_11

    iput-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->detail:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;

    iput-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->detailLast:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    goto :goto_8

    .line 148
    :cond_11
    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->detail:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;

    if-eqz v5, :cond_12

    if-nez v14, :cond_12

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->detail:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;->bounds:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;

    invoke-static {v5, v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->sameBounds(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;)Z

    move-result v5

    if-eqz v5, :cond_12

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->detailLast:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    invoke-static {v5, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->sameMapResources(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;)Z

    move-result v5

    if-eqz v5, :cond_12

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->detail:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;->animated:[I

    invoke-static {v5, v15}, Ljava/util/Arrays;->equals([I[I)Z

    move-result v5

    if-nez v5, :cond_13

    .line 149
    :cond_12
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;

    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->treasures:[[Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Treasure;

    iget v7, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->map:I

    aget-object v10, v6, v7

    iget-object v11, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->opened:[I

    move-object v6, v13

    move-object v7, v0

    move-object v9, v15

    invoke-virtual/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->render(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;[I[Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Treasure;[I)Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Raster;

    move-result-object v6

    invoke-direct {v5, v6, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Raster;[I)V

    iput-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->detail:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;

    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->detailLast:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    .line 151
    :cond_13
    :goto_8
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 152
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->actors:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_9
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_16

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;

    .line 153
    iget v8, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;->x:I

    iget v9, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;->y:I

    invoke-virtual {v12, v8, v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->contains(II)Z

    move-result v8

    if-nez v8, :cond_14

    goto :goto_9

    .line 154
    :cond_14
    iget-object v8, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->templates:[B

    invoke-static {v0, v7, v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->sprite(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;[B)Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;

    move-result-object v8

    .line 155
    if-eqz v8, :cond_15

    new-instance v9, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$DrawActor;

    invoke-direct {v9, v7, v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$DrawActor;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;)V

    invoke-interface {v5, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 156
    :cond_15
    goto :goto_9

    .line 157
    :cond_16
    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$$ExternalSyntheticLambda1;

    invoke-direct {v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {v6}, Ljava/util/Comparator;->comparingInt(Ljava/util/function/ToIntFunction;)Ljava/util/Comparator;

    move-result-object v6

    invoke-static {v5, v6}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 158
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    iget-object v7, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->areas:[Lorg/json/JSONObject;

    iget v8, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->map:I

    aget-object v7, v7, v8

    const-string v8, "pickups"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    .line 159
    const/4 v8, 0x0

    :goto_a
    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v8, v9, :cond_18

    .line 160
    invoke-virtual {v7, v8}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    const-string v10, "flag"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v10

    const-string v11, "x"

    invoke-virtual {v9, v11}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v11

    const-string v13, "y"

    invoke-virtual {v9, v13}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v9

    .line 161
    iget-boolean v13, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->showHidden:Z

    if-eqz v13, :cond_17

    invoke-virtual {v12, v11, v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->contains(II)Z

    move-result v13

    if-eqz v13, :cond_17

    invoke-virtual {v0, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->collected(I)Z

    move-result v10

    if-nez v10, :cond_17

    new-instance v10, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Pickup;

    const/16 v13, 0x10

    invoke-direct {v10, v11, v9, v13}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Pickup;-><init>(III)V

    invoke-interface {v6, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 159
    :cond_17
    add-int/lit8 v8, v8, 0x1

    goto :goto_a

    .line 163
    :cond_18
    iget-boolean v7, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->showPickups:Z

    if-eqz v7, :cond_1a

    iget-object v7, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->treasures:[[Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Treasure;

    iget v8, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->map:I

    aget-object v7, v7, v8

    array-length v8, v7

    const/4 v9, 0x0

    :goto_b
    if-ge v9, v8, :cond_1a

    aget-object v10, v7, v9

    iget v11, v10, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Treasure;->x:I

    iget v13, v10, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Treasure;->y:I

    invoke-virtual {v12, v11, v13}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->contains(II)Z

    move-result v11

    if-eqz v11, :cond_19

    iget v11, v10, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Treasure;->flagByte:I

    iget v13, v10, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Treasure;->flagBit:I

    invoke-virtual {v0, v11, v13}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->treasureCollected(II)Z

    move-result v11

    if-nez v11, :cond_19

    new-instance v11, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Pickup;

    iget v13, v10, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Treasure;->x:I

    iget v14, v10, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Treasure;->y:I

    iget v10, v10, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Treasure;->width:I

    invoke-direct {v11, v13, v14, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Pickup;-><init>(III)V

    invoke-interface {v6, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_19
    add-int/lit8 v9, v9, 0x1

    goto :goto_b

    .line 164
    :cond_1a
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7

    iput-wide v7, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->lastValid:J

    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iget-object v8, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->scene:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;

    invoke-direct {v7, v0, v8, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;Ljava/util/List;Ljava/util/List;)V

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->detail:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;

    iput-object v5, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->detail:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;

    .line 165
    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->areas:[Lorg/json/JSONObject;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->map:I

    aget-object v0, v5, v0

    const-string v5, "exits"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    iput-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->entrances:Lorg/json/JSONArray;

    invoke-direct {v1, v2, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->publish(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_c

    .line 166
    :catch_0
    move-exception v0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    iget-wide v7, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->lastValid:J

    sub-long/2addr v5, v7

    cmp-long v0, v5, v3

    if-lez v0, :cond_1b

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    const-string v3, "Connection interrupted"

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v2, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->publish(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;)V

    goto :goto_d

    :cond_1b
    :goto_c
    nop

    .line 167
    :goto_d
    return-void
.end method

.method private publish(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;)V
    .locals 2

    .line 177
    iput-object p2, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    .line 178
    iget-object p2, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->queued:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p2, v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result p2

    if-eqz p2, :cond_0

    new-instance p2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$$ExternalSyntheticLambda3;

    invoke-direct {p2, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$$ExternalSyntheticLambda3;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;)V

    invoke-virtual {p0, p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->postOnAnimation(Ljava/lang/Runnable;)V

    .line 182
    :cond_0
    return-void
.end method

.method private refreshSettings()V
    .locals 3

    .line 369
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "pixelnavigator_settings"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 370
    const-string v1, "game.breath_of_fire_gba.show_hidden_items"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->showHidden:Z

    .line 371
    const-string v1, "game.breath_of_fire_gba.show_pickup_items"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->showPickups:Z

    .line 372
    const-string v1, "game.breath_of_fire_gba.show_entrances"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->showEntrances:Z

    .line 373
    return-void
.end method

.method private requestWorldDetail(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;F)V
    .locals 6

    .line 206
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->isWorldMap()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->zoom:F

    const/high16 v2, 0x3f800000    # 1.0f

    cmpg-float v0, v0, v2

    if-gtz v0, :cond_0

    goto/16 :goto_1

    .line 207
    :cond_0
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->x:I

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->panX:F

    neg-float v2, v2

    div-float/2addr v2, p2

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    double-to-int v2, v2

    add-int/lit8 v2, v2, -0x10

    and-int/lit8 v2, v2, -0x8

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 208
    iget v2, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->y:I

    const/high16 v3, 0x42100000    # 36.0f

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v3

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->panY:F

    sub-float/2addr v3, v4

    div-float/2addr v3, p2

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->floor(D)D

    move-result-wide v3

    double-to-int v3, v3

    add-int/lit8 v3, v3, -0x10

    and-int/lit8 v3, v3, -0x8

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 209
    iget v3, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->x:I

    iget v4, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->width:I

    add-int/2addr v3, v4

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->getWidth()I

    move-result v4

    int-to-float v4, v4

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->panX:F

    sub-float/2addr v4, v5

    div-float/2addr v4, p2

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-int v4, v4

    add-int/lit8 v4, v4, 0x17

    and-int/lit8 v4, v4, -0x8

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 210
    iget v4, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->y:I

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->height:I

    add-int/2addr v4, p1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->getHeight()I

    move-result p1

    int-to-float p1, p1

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->panY:F

    sub-float/2addr p1, v5

    div-float/2addr p1, p2

    float-to-double p1, p1

    invoke-static {p1, p2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide p1

    double-to-int p1, p1

    add-int/lit8 p1, p1, 0x17

    and-int/lit8 p1, p1, -0x8

    invoke-static {v4, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 211
    if-le v3, v0, :cond_4

    if-le p1, v2, :cond_4

    sub-int/2addr v3, v0

    sub-int/2addr p1, v2

    invoke-static {v3, p1}, Ljava/lang/Math;->max(II)I

    move-result p2

    const/16 v4, 0x1000

    if-le p2, v4, :cond_1

    goto :goto_0

    .line 212
    :cond_1
    new-instance p2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;

    invoke-direct {p2, v0, v2, v3, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;-><init>(IIII)V

    .line 213
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->requestedDetail:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->requestedDetail:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->sameBounds(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;)Z

    move-result p1

    if-nez p1, :cond_3

    :cond_2
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->requestedDetail:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;

    .line 214
    :cond_3
    return-void

    .line 211
    :cond_4
    :goto_0
    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->requestedDetail:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;

    return-void

    .line 206
    :cond_5
    :goto_1
    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->requestedDetail:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;

    return-void
.end method

.method private static sameBounds(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;)Z
    .locals 2

    .line 204
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->x:I

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->x:I

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->y:I

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->y:I

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->width:I

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->width:I

    if-ne v0, v1, :cond_0

    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->height:I

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->height:I

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static sameMapResources(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;)Z
    .locals 4

    .line 169
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->tiles:[B

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->tiles:[B

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->low:[B

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->low:[B

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->patches:[B

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->patches:[B

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->changes:[B

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->changes:[B

    .line 170
    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->grid:[B

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->grid:[B

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->treasureFlags:[B

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->treasureFlags:[B

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->palette:[B

    .line 171
    const/16 v1, 0x200

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v0

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->palette:[B

    invoke-static {v2, v1}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->globals:[B

    const/16 v1, 0x176

    aget-byte v0, v0, v1

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->globals:[B

    aget-byte v1, v2, v1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->globals:[B

    const/16 v1, 0x1e8c

    aget-byte v0, v0, v1

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->globals:[B

    aget-byte v1, v2, v1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->globals:[B

    .line 173
    const/16 v1, 0x132

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->globals:[B

    const/16 v3, 0xe2

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v2

    sub-int/2addr v0, v2

    and-int/lit16 v0, v0, 0x1fff

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->globals:[B

    invoke-static {v2, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v1

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->globals:[B

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v2

    sub-int/2addr v1, v2

    and-int/lit16 v1, v1, 0x1fff

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->globals:[B

    .line 174
    const/16 v1, 0x136

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v0

    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->globals:[B

    const/16 v2, 0xe6

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result p0

    sub-int/2addr v0, p0

    const p0, 0xffff

    and-int/2addr v0, p0

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->globals:[B

    invoke-static {v3, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result v1

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->globals:[B

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;->half([BI)I

    move-result p1

    sub-int/2addr v1, p1

    and-int/2addr p0, v1

    if-ne v0, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 169
    :goto_0
    return p0
.end method

.method private saveWorldZoom()V
    .locals 3

    .line 222
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->isWorldMap()Z

    move-result v0

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->worldZoom:F

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->zoom:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    goto :goto_0

    .line 223
    :cond_0
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->zoom:F

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->worldZoom:F

    .line 224
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "pixelnavigator_settings"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "game.breath_of_fire_gba.world_map_zoom"

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->worldZoom:F

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 225
    return-void

    .line 222
    :cond_1
    :goto_0
    return-void
.end method

.method private scale()F
    .locals 5

    .line 227
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    const/high16 v1, 0x3f800000    # 1.0f

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->zoom:F

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;->bounds:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->width:I

    int-to-float v3, v3

    div-float/2addr v2, v3

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x42100000    # 36.0f

    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v4

    sub-float/2addr v3, v4

    invoke-static {v1, v3}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;->bounds:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->height:I

    int-to-float v3, v3

    div-float/2addr v1, v3

    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    mul-float/2addr v1, v0

    :goto_0
    return v1
.end method

.method private text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V
    .locals 2

    .line 279
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v1, 0xff

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->textScale:F

    mul-float/2addr p5, v1

    invoke-direct {p0, p5}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result p5

    invoke-virtual {v0, p5}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p5, p6}, Landroid/graphics/Paint;->setColor(I)V

    .line 280
    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, p5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 281
    return-void
.end method


# virtual methods
.method public hasDetectedGame()Z
    .locals 1

    .line 366
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public hudTelemetry()Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;
    .locals 8

    .line 375
    new-instance v6, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->message:Ljava/lang/String;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    const-string v2, ""

    if-nez v0, :cond_0

    move-object v3, v2

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    iget-boolean v0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->battle:Z

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->battleNames()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->map:I

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->name(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " X "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->x:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " Y "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->y:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    move-object v3, v0

    :goto_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    if-nez v0, :cond_2

    move-object v4, v2

    goto :goto_3

    :cond_2
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    iget-boolean v0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->battle:Z

    if-eqz v0, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->enemies:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->enemies:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v4, 0x1

    if-ne v2, v4, :cond_3

    const-string v2, " Enemy"

    goto :goto_2

    :cond_3
    const-string v2, " Enemies"

    goto :goto_2

    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->items:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " Items Unclaimed"

    :goto_2
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v4, v0

    :goto_3
    const/4 v0, 0x0

    new-array v5, v0, [Z

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v7

    move-object v0, v6

    move-object v2, v3

    move-object v3, v4

    move-object v4, v5

    move-object v5, v7

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[ZLjava/util/List;)V

    return-object v6
.end method

.method synthetic lambda$onAttachedToWindow$0$com-chimeragaming-pixelnavigator-games-breathoffiregba-Bof1GbaTrackingView(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;)V
    .locals 0

    .line 104
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->poll(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;)V

    return-void
.end method

.method synthetic lambda$onAttachedToWindow$1$com-chimeragaming-pixelnavigator-games-breathoffiregba-Bof1GbaTrackingView(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;)V
    .locals 20

    .line 84
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v0, "UTF-8"

    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    new-instance v4, Ljava/lang/String;

    const-string v5, "maps/catalog.json"

    invoke-direct {v1, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->asset(Ljava/lang/String;)[B

    move-result-object v5

    invoke-direct {v4, v5, v0}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v3, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 85
    const-string v4, "banks"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    .line 86
    const/4 v5, 0x0

    move v6, v5

    :goto_0
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v7

    const/4 v8, 0x4

    if-ge v6, v7, :cond_2

    .line 87
    invoke-virtual {v4, v6}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    iget-object v9, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->banks:[Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;

    new-instance v10, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;

    const-string v11, "file"

    invoke-virtual {v7, v11}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-direct {v1, v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->asset(Ljava/lang/String;)[B

    move-result-object v11

    invoke-direct {v10, v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;-><init>([B)V

    aput-object v10, v9, v6

    .line 88
    iget-object v9, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->counts:[I

    iget-object v10, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->banks:[Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;

    aget-object v10, v10, v6

    iget-object v10, v10, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;->layout:[I

    array-length v10, v10

    aput v10, v9, v6

    .line 89
    const-string v9, "pointers"

    invoke-virtual {v7, v9}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    move v9, v5

    :goto_1
    if-ge v9, v8, :cond_1

    iget-object v10, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->pointers:[[J

    aget-object v10, v10, v6

    invoke-virtual {v7, v9}, Lorg/json/JSONArray;->getLong(I)J

    move-result-wide v11

    const/4 v13, 0x2

    if-ge v9, v13, :cond_0

    goto :goto_2

    :cond_0
    move v13, v5

    :goto_2
    int-to-long v13, v13

    add-long/2addr v11, v13

    aput-wide v11, v10, v9

    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 86
    :cond_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 91
    :cond_2
    const-string v4, "maps"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    move v6, v5

    :goto_3
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v6, v7, :cond_4

    .line 92
    iget-object v7, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->areas:[Lorg/json/JSONObject;

    invoke-virtual {v4, v6}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    aput-object v9, v7, v6

    iget-object v7, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->areas:[Lorg/json/JSONObject;

    aget-object v7, v7, v6

    const-string v9, "treasures"

    invoke-virtual {v7, v9}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    .line 93
    iget-object v9, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->treasures:[[Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Treasure;

    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v10

    new-array v10, v10, [Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Treasure;

    aput-object v10, v9, v6

    .line 94
    move v9, v5

    :goto_4
    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v10

    if-ge v9, v10, :cond_3

    .line 95
    invoke-virtual {v7, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    iget-object v11, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->treasures:[[Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Treasure;

    aget-object v11, v11, v6

    new-instance v19, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Treasure;

    const-string v12, "x"

    invoke-virtual {v10, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v13

    const-string v12, "y"

    invoke-virtual {v10, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v14

    const-string v12, "flagByte"

    invoke-virtual {v10, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v15

    const-string v12, "flagBit"

    invoke-virtual {v10, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v16

    const-string v12, "wide"

    invoke-virtual {v10, v12}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v17

    const-string v12, "openedTiles"

    invoke-virtual {v10, v12}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v18

    move-object/from16 v12, v19

    invoke-direct/range {v12 .. v18}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Treasure;-><init>(IIIIZZ)V

    aput-object v19, v11, v9

    .line 94
    add-int/lit8 v9, v9, 0x1

    goto :goto_4

    .line 91
    :cond_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    .line 98
    :cond_4
    const-string v4, "openedChestTiles"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    move v4, v5

    :goto_5
    if-ge v4, v8, :cond_5

    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->opened:[I

    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->getInt(I)I

    move-result v7

    aput v7, v6, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    .line 99
    :cond_5
    const-string v3, "sprites/templates.bin"

    invoke-direct {v1, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->asset(Ljava/lang/String;)[B

    move-result-object v3

    iput-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->templates:[B

    .line 100
    new-instance v3, Lorg/json/JSONObject;

    new-instance v4, Ljava/lang/String;

    const-string v6, "battle/enemies.json"

    invoke-direct {v1, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->asset(Ljava/lang/String;)[B

    move-result-object v6

    invoke-direct {v4, v6, v0}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v3, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v0, "enemies"

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 101
    move v3, v5

    :goto_6
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_6

    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->dex:[Lorg/json/JSONObject;

    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    aput-object v6, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    .line 102
    :cond_6
    const-string v0, "com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    new-array v3, v5, [Ljava/lang/Class;

    invoke-virtual {v0, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    new-array v3, v5, [Ljava/lang/Object;

    invoke-virtual {v0, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->client:Ljava/lang/Object;

    .line 103
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->session:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;

    if-eq v0, v2, :cond_7

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->close()V

    return-void

    :cond_7
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->client:Ljava/lang/Object;

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;-><init>(Ljava/lang/Object;)V

    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;

    .line 104
    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$$ExternalSyntheticLambda2;

    invoke-direct {v5, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$$ExternalSyntheticLambda2;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;)V

    sget-object v10, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v6, 0x0

    const-wide/16 v8, 0xc

    invoke-interface/range {v4 .. v10}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 105
    goto :goto_7

    :catch_0
    move-exception v0

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    const-string v3, "Map package unavailable"

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v2, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->publish(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;)V

    .line 106
    :goto_7
    return-void
.end method

.method synthetic lambda$publish$4$com-chimeragaming-pixelnavigator-games-breathoffiregba-Bof1GbaTrackingView(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;)V
    .locals 3

    .line 179
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->queued:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->session:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;

    if-eq v1, p1, :cond_0

    return-void

    .line 180
    :cond_0
    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->apply(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;)V

    .line 181
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 3

    .line 81
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$1;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->session:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;

    .line 82
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$$ExternalSyntheticLambda4;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 107
    return-void
.end method

.method public onCompanionSettingsChanged()V
    .locals 0

    .line 374
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->refreshSettings()V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->invalidate()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 365
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->saveWorldZoom()V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->session:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->session:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Session;->close()V

    :cond_0
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 16

    .line 235
    move-object/from16 v0, p0

    move-object/from16 v7, p1

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    const/high16 v2, 0x40000000    # 2.0f

    if-nez v1, :cond_1

    .line 236
    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->embedded:Z

    if-nez v1, :cond_0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    const v3, -0x333334

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v3, 0x41900000    # 18.0f

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->message:Ljava/lang/String;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v2

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v3, v4, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_0
    return-void

    .line 238
    :cond_1
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    iget-boolean v1, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->battle:Z

    if-eqz v1, :cond_2

    invoke-direct/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->drawBattle(Landroid/graphics/Canvas;)V

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->postInvalidateOnAnimation()V

    return-void

    .line 239
    :cond_2
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;->bounds:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->scale()F

    move-result v3

    .line 240
    invoke-direct {v0, v1, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->requestWorldDetail(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;F)V

    .line 241
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v5, 0xff

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v6, 0x0

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 242
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    const/high16 v4, 0x42100000    # 36.0f

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v8

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->getWidth()I

    move-result v9

    int-to-float v9, v9

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->getHeight()I

    move-result v10

    int-to-float v10, v10

    const/4 v11, 0x0

    invoke-virtual {v7, v11, v8, v9, v10}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 243
    new-instance v8, Landroid/graphics/RectF;

    iget v9, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->panX:F

    iget v10, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->panY:F

    iget v11, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->panX:F

    iget v12, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->width:I

    int-to-float v12, v12

    mul-float/2addr v12, v3

    add-float/2addr v11, v12

    iget v12, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->panY:F

    iget v13, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->height:I

    int-to-float v13, v13

    mul-float/2addr v13, v3

    add-float/2addr v12, v13

    invoke-direct {v8, v9, v10, v11, v12}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 244
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iget-object v9, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;

    iget-object v9, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;->back:Landroid/graphics/Bitmap;

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v11, 0x0

    invoke-virtual {v7, v9, v11, v8, v10}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 245
    invoke-direct {v0, v7, v6, v3, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->drawDetail(Landroid/graphics/Canvas;ZFLcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;)V

    .line 246
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->actors:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_3

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$DrawActor;

    .line 247
    iget v10, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->panX:F

    iget-object v12, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$DrawActor;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;

    iget v12, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;->x:I

    iget-object v13, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;

    iget v13, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;->x:I

    add-int/2addr v12, v13

    iget v13, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->x:I

    sub-int/2addr v12, v13

    int-to-float v12, v12

    mul-float/2addr v12, v3

    add-float/2addr v10, v12

    iget v12, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->panY:F

    iget-object v13, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$DrawActor;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;

    iget v13, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;->y:I

    iget-object v14, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;

    iget v14, v14, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;->y:I

    add-int/2addr v13, v14

    iget v14, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->y:I

    sub-int/2addr v13, v14

    int-to-float v13, v13

    mul-float/2addr v13, v3

    add-float/2addr v12, v13

    .line 248
    iget-object v13, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$DrawActor;->image:Landroid/graphics/Bitmap;

    new-instance v14, Landroid/graphics/RectF;

    iget-object v15, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;

    iget v15, v15, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;->width:I

    int-to-float v15, v15

    mul-float/2addr v15, v3

    add-float/2addr v15, v10

    iget-object v9, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;

    iget v9, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;->height:I

    int-to-float v9, v9

    mul-float/2addr v9, v3

    add-float/2addr v9, v12

    invoke-direct {v14, v10, v12, v15, v9}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v13, v11, v14, v9}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 249
    goto :goto_0

    .line 250
    :cond_3
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 251
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->detail:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;

    if-eqz v6, :cond_4

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->detail:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;->bounds:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;

    iget v9, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->panX:F

    iget v10, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->x:I

    iget v12, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->x:I

    sub-int/2addr v10, v12

    int-to-float v10, v10

    mul-float/2addr v10, v3

    add-float/2addr v9, v10

    iget v10, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->panY:F

    iget v12, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->y:I

    iget v13, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->y:I

    sub-int/2addr v12, v13

    int-to-float v12, v12

    mul-float/2addr v12, v3

    add-float/2addr v10, v12

    iget v12, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->width:I

    int-to-float v12, v12

    mul-float/2addr v12, v3

    add-float/2addr v12, v9

    iget v6, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->height:I

    int-to-float v6, v6

    mul-float/2addr v6, v3

    add-float/2addr v6, v10

    invoke-virtual {v7, v9, v10, v12, v6}, Landroid/graphics/Canvas;->clipOutRect(FFFF)Z

    .line 252
    :cond_4
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;->front:Landroid/graphics/Bitmap;

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v6, v11, v8, v9}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 253
    const/4 v6, 0x1

    invoke-direct {v0, v7, v6, v3, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->drawDetail(Landroid/graphics/Canvas;ZFLcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;)V

    .line 254
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    long-to-double v8, v8

    const-wide v10, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v8, v10

    const-wide v10, 0x407c200000000000L    # 450.0

    div-double/2addr v8, v10

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    const-wide/high16 v10, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v8, v10

    add-double/2addr v8, v10

    double-to-float v6, v8

    .line 255
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v9, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v9, 0x3fc00000    # 1.5f

    invoke-direct {v0, v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v9

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v9, 0x42c80000    # 100.0f

    mul-float v10, v6, v9

    add-float/2addr v10, v9

    float-to-int v9, v10

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 256
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iget-object v8, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->actors:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_1
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    const/high16 v11, 0x41200000    # 10.0f

    if-eqz v10, :cond_6

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$DrawActor;

    iget-object v12, v10, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$DrawActor;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;

    iget-boolean v12, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;->player:Z

    if-eqz v12, :cond_5

    .line 257
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v13, 0xe0

    const/16 v14, 0xf5

    const/16 v15, 0x56

    invoke-static {v15, v13, v14}, Landroid/graphics/Color;->rgb(III)I

    move-result v13

    invoke-virtual {v12, v13}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v12, v9}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 258
    iget v12, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->panX:F

    iget-object v13, v10, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$DrawActor;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;

    iget v13, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;->x:I

    iget-object v14, v10, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;

    iget v14, v14, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;->x:I

    add-int/2addr v13, v14

    int-to-float v13, v13

    iget-object v14, v10, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;

    iget v14, v14, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;->width:I

    int-to-float v14, v14

    div-float/2addr v14, v2

    add-float/2addr v13, v14

    iget v14, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->x:I

    int-to-float v14, v14

    sub-float/2addr v13, v14

    mul-float/2addr v13, v3

    add-float/2addr v12, v13

    .line 259
    iget v13, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->panY:F

    iget-object v14, v10, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$DrawActor;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;

    iget v14, v14, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;->y:I

    iget-object v15, v10, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;

    iget v15, v15, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;->y:I

    add-int/2addr v14, v15

    int-to-float v14, v14

    iget-object v15, v10, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;

    iget v15, v15, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;->height:I

    int-to-float v15, v15

    div-float/2addr v15, v2

    add-float/2addr v14, v15

    iget v15, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->y:I

    int-to-float v15, v15

    sub-float/2addr v14, v15

    mul-float/2addr v14, v3

    add-float/2addr v13, v14

    .line 260
    invoke-direct {v0, v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v11

    iget-object v14, v10, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;

    iget v14, v14, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;->width:I

    iget-object v10, v10, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;

    iget v10, v10, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;->height:I

    invoke-static {v14, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    int-to-float v10, v10

    mul-float/2addr v10, v3

    div-float/2addr v10, v2

    invoke-static {v11, v10}, Ljava/lang/Math;->max(FF)F

    move-result v10

    mul-float v11, v6, v2

    invoke-direct {v0, v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v11

    add-float/2addr v10, v11

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v12, v13, v10, v11}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 256
    :cond_5
    goto :goto_1

    .line 262
    :cond_6
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v10, 0xd2

    const/16 v12, 0x46

    invoke-static {v5, v10, v12}, Landroid/graphics/Color;->rgb(III)I

    move-result v10

    invoke-virtual {v8, v10}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 263
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iget-object v8, v8, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->items:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_2
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_7

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Pickup;

    iget v10, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->panX:F

    iget v12, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Pickup;->x:I

    int-to-float v12, v12

    iget v13, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Pickup;->width:I

    int-to-float v13, v13

    div-float/2addr v13, v2

    add-float/2addr v12, v13

    iget v13, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->x:I

    int-to-float v13, v13

    sub-float/2addr v12, v13

    mul-float/2addr v12, v3

    add-float/2addr v10, v12

    iget v12, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->panY:F

    iget v13, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Pickup;->y:I

    add-int/lit8 v13, v13, 0x8

    iget v14, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->y:I

    sub-int/2addr v13, v14

    int-to-float v13, v13

    mul-float/2addr v13, v3

    add-float/2addr v12, v13

    const/high16 v13, 0x40e00000    # 7.0f

    invoke-direct {v0, v13}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v13

    iget v9, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Pickup;->width:I

    int-to-float v9, v9

    div-float/2addr v9, v2

    mul-float/2addr v9, v3

    invoke-static {v13, v9}, Ljava/lang/Math;->max(FF)F

    move-result v9

    mul-float v13, v6, v2

    invoke-direct {v0, v13}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v13

    add-float/2addr v9, v13

    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v10, v12, v9, v13}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_2

    .line 264
    :cond_7
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 265
    iget-boolean v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->showEntrances:Z

    if-eqz v2, :cond_8

    invoke-direct {v0, v7, v1, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->drawEntrances(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;F)V

    .line 266
    :cond_8
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x7

    const/16 v3, 0x11

    const/4 v5, 0x2

    invoke-static {v5, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->getWidth()I

    move-result v1

    int-to-float v5, v1

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v6

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object/from16 v1, p1

    move v4, v5

    move v5, v6

    move-object v6, v8

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 267
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x41600000    # 14.0f

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 268
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->map:I

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->name(I)Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x41400000    # 12.0f

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v3

    const/high16 v4, 0x41b80000    # 23.0f

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v5

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v3, v5, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 269
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    invoke-direct {v0, v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v3, 0xbf

    const/16 v5, 0xcc

    const/16 v6, 0xa2

    invoke-static {v6, v3, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 270
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v3, 0x43b40000    # 360.0f

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v3

    cmpl-float v1, v1, v3

    if-lez v1, :cond_9

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v2

    sub-float/2addr v1, v2

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v2

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->paint:Landroid/graphics/Paint;

    const-string v4, "Pinch to zoom - double-tap to fit"

    invoke-virtual {v7, v4, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 271
    :cond_9
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->postInvalidateOnAnimation()V

    .line 272
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 233
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->following:Z

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->center()V

    :cond_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 359
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    const/4 v1, 0x1

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    iget-boolean v0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->battle:Z

    if-eqz v0, :cond_3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-ne v0, v1, :cond_2

    .line 360
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->panelLeft()F

    move-result v2

    cmpl-float v0, v0, v2

    if-ltz v0, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    const/high16 v2, 0x42700000    # 60.0f

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->dp(F)F

    move-result v2

    sub-float/2addr v0, v2

    cmpl-float p1, p1, v0

    if-ltz p1, :cond_1

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->enemies:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-le p1, v1, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->selectedEnemy:I

    add-int/2addr v0, v1

    rem-int/2addr v0, p1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->selectedEnemy:I

    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->invalidate()V

    :cond_1
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->performClick()Z

    :cond_2
    return v1

    .line 361
    :cond_3
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->gestures:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 362
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-eq v0, v1, :cond_4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v2, 0x3

    if-ne v0, v2, :cond_5

    :cond_4
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->saveWorldZoom()V

    .line 363
    :cond_5
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-ne p1, v1, :cond_6

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->performClick()Z

    :cond_6
    return v1
.end method

.method public performClick()Z
    .locals 1

    .line 364
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    const/4 v0, 0x1

    return v0
.end method

.method public setHudEmbedded(Z)V
    .locals 0

    .line 367
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;->embedded:Z

    return-void
.end method
