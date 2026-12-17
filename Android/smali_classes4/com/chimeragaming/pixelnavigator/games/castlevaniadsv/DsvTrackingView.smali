.class public final Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;
.super Landroid/view/View;
.source "DsvTrackingView.java"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;,
        Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;,
        Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;,
        Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$ObjectArt;,
        Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$GatePlacement;
    }
.end annotation


# instance fields
.field private volatile active:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;

.field private actors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;",
            ">;"
        }
    .end annotation
.end field

.field private bitmap:Landroid/graphics/Bitmap;

.field private current:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;

.field private defeated:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private detected:Z

.field private embedded:Z

.field private enemyMode:I

.field private final enemyToggle:Landroid/graphics/RectF;

.field private following:Z

.field private final gameId:Ljava/lang/String;

.field private gateStates:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;",
            ">;"
        }
    .end annotation
.end field

.field private final gestures:Landroid/view/GestureDetector;

.field private final harmony:Z

.field private final itemToggle:Landroid/graphics/RectF;

.field private message:Ljava/lang/String;

.field private objectArt:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$ObjectArt;",
            ">;"
        }
    .end annotation
.end field

.field private overlay:Landroid/graphics/Bitmap;

.field private final paint:Landroid/graphics/Paint;

.field private panX:F

.field private panY:F

.field private final pinch:Landroid/view/ScaleGestureDetector;

.field private platformFrames:[Landroid/graphics/Bitmap;

.field private platformState:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;

.field private position:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;

.field private scale:F

.field private showItems:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .line 62
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 40
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->paint:Landroid/graphics/Paint;

    .line 44
    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->following:Z

    .line 45
    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->showItems:Z

    .line 46
    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->enemyMode:I

    .line 47
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->itemToggle:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->enemyToggle:Landroid/graphics/RectF;

    .line 51
    const/4 v0, 0x0

    new-array v0, v0, [Landroid/graphics/Bitmap;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->platformFrames:[Landroid/graphics/Bitmap;

    .line 53
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->gateStates:Ljava/util/List;

    .line 54
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->objectArt:Ljava/util/Map;

    .line 55
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->actors:Ljava/util/List;

    .line 56
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->defeated:Ljava/util/Set;

    .line 58
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->scale:F

    .line 59
    const-string v0, "Waiting for gameplay"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->message:Ljava/lang/String;

    .line 63
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->gameId:Ljava/lang/String;

    .line 64
    const-string v0, "castlevania_harmony_of_dissonance"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    iput-boolean p2, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->harmony:Z

    .line 65
    const/16 p2, 0xf

    const/16 v0, 0x17

    const/4 v1, 0x2

    invoke-static {v1, p2, v0}, Landroid/graphics/Color;->rgb(III)I

    move-result p2

    invoke-virtual {p0, p2}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->setBackgroundColor(I)V

    .line 66
    new-instance p2, Landroid/view/ScaleGestureDetector;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$1;

    invoke-direct {v0, p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;)V

    invoke-direct {p2, p1, v0}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    .line 72
    new-instance p2, Landroid/view/GestureDetector;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$2;

    invoke-direct {v0, p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$2;-><init>(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;)V

    invoke-direct {p2, p1, v0}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->gestures:Landroid/view/GestureDetector;

    .line 102
    return-void
.end method

.method private acceptPosition(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;)V
    .locals 4

    .line 305
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->position:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->position:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;

    iget-wide v0, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->room:J

    iget-wide v2, p1, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->room:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->position:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->x:F

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->x:F

    sub-float/2addr v0, v1

    .line 306
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3c23d70a    # 0.01f

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->position:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->y:F

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->y:F

    sub-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    .line 307
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->following:Z

    .line 308
    :cond_1
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->position:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;

    .line 309
    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->following:Z

    if-eqz p1, :cond_2

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->centerPlayer()V

    .line 310
    :cond_2
    return-void
.end method

.method static synthetic access$000(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;)F
    .locals 0

    .line 37
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->scale:F

    return p0
.end method

.method static synthetic access$002(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;F)F
    .locals 0

    .line 37
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->scale:F

    return p1
.end method

.method static synthetic access$100(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;FFF)V
    .locals 0

    .line 37
    invoke-direct {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->zoomTo(FFF)V

    return-void
.end method

.method static synthetic access$1000(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;)Landroid/graphics/RectF;
    .locals 0

    .line 37
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->enemyToggle:Landroid/graphics/RectF;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;)I
    .locals 0

    .line 37
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->enemyMode:I

    return p0
.end method

.method static synthetic access$1102(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;I)I
    .locals 0

    .line 37
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->enemyMode:I

    return p1
.end method

.method static synthetic access$1200(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;)Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;
    .locals 0

    .line 37
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;

    return-object p0
.end method

.method static synthetic access$1300(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;)Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;
    .locals 0

    .line 37
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->position:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;

    return-object p0
.end method

.method static synthetic access$1400(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;)Ljava/util/List;
    .locals 0

    .line 37
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->displayedMarkers()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1500(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;)Z
    .locals 0

    .line 37
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->visible(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$200(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;)Landroid/view/ScaleGestureDetector;
    .locals 0

    .line 37
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    return-object p0
.end method

.method static synthetic access$300(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;)F
    .locals 0

    .line 37
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->panX:F

    return p0
.end method

.method static synthetic access$324(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;F)F
    .locals 1

    .line 37
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->panX:F

    sub-float/2addr v0, p1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->panX:F

    return v0
.end method

.method static synthetic access$400(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;)F
    .locals 0

    .line 37
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->panY:F

    return p0
.end method

.method static synthetic access$424(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;F)F
    .locals 1

    .line 37
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->panY:F

    sub-float/2addr v0, p1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->panY:F

    return v0
.end method

.method static synthetic access$502(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;Z)Z
    .locals 0

    .line 37
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->following:Z

    return p1
.end method

.method static synthetic access$600(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;)F
    .locals 0

    .line 37
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->defaultScale()F

    move-result p0

    return p0
.end method

.method static synthetic access$700(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->centerPlayer()V

    return-void
.end method

.method static synthetic access$800(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;)Landroid/graphics/RectF;
    .locals 0

    .line 37
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->itemToggle:Landroid/graphics/RectF;

    return-object p0
.end method

.method static synthetic access$900(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;)Z
    .locals 0

    .line 37
    iget-boolean p0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->showItems:Z

    return p0
.end method

.method static synthetic access$902(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;Z)Z
    .locals 0

    .line 37
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->showItems:Z

    return p1
.end method

.method private available(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;)Z
    .locals 2

    .line 490
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->position:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->position:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->flag:I

    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->collected(I)Z

    move-result v0

    if-nez v0, :cond_2

    iget-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->hardMode:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->position:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;

    iget-boolean v0, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->hardMode:Z

    if-eqz v0, :cond_2

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->position:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;

    iget-boolean v0, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->julius:Z

    if-eqz v0, :cond_1

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->flag:I

    if-gez p1, :cond_2

    :cond_1
    const/4 p1, 0x1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private centerPlayer()V
    .locals 5

    .line 317
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->position:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->bitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    goto :goto_0

    .line 318
    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->scale:F

    mul-float/2addr v1, v2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->position:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->x:F

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->scale:F

    mul-float/2addr v2, v3

    invoke-static {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->place(FFF)F

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->panX:F

    .line 319
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->mapTop()F

    move-result v0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->mapHeight()F

    move-result v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->scale:F

    mul-float/2addr v2, v3

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->position:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->y:F

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->scale:F

    mul-float/2addr v3, v4

    invoke-static {v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->place(FFF)F

    move-result v1

    add-float/2addr v0, v1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->panY:F

    .line 320
    return-void

    .line 317
    :cond_1
    :goto_0
    return-void
.end method

.method private defaultScale()F
    .locals 3

    .line 312
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->bitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    return v0

    .line 314
    :cond_0
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->mapHeight()F

    move-result v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const v1, 0x3dcccccd    # 0.1f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0
.end method

.method private displayedMarkers()Ljava/util/List;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;",
            ">;"
        }
    .end annotation

    .line 463
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 464
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;

    const/4 v2, 0x1

    if-eqz v1, :cond_c

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;->markers:[Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;

    array-length v3, v1

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v3, :cond_c

    aget-object v6, v1, v5

    .line 465
    iget-boolean v7, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->enemy:Z

    if-eqz v7, :cond_5

    .line 466
    nop

    .line 467
    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->actors:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_1

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;

    iget-boolean v9, v8, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->enemy:Z

    if-eqz v9, :cond_0

    iget v8, v8, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->uniqueId:I

    iget v9, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->uniqueId:I

    if-ne v8, v9, :cond_0

    move v7, v2

    goto :goto_1

    :cond_1
    move v7, v4

    .line 468
    :goto_1
    iget v8, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->enemyMode:I

    const/4 v9, 0x2

    if-eq v8, v9, :cond_2

    iget-boolean v8, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->harmony:Z

    if-nez v8, :cond_b

    iget v8, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->enemyMode:I

    if-ne v8, v2, :cond_b

    if-nez v7, :cond_b

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->defeated:Ljava/util/Set;

    iget v8, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->uniqueId:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_b

    .line 469
    :cond_2
    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->position:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;

    if-eqz v7, :cond_b

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->position:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;

    iget v8, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->bossFlag:I

    invoke-virtual {v7, v8}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->bossDefeated(I)Z

    move-result v7

    if-nez v7, :cond_b

    iget v7, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->conditionType:I

    const/16 v8, 0xa

    if-ne v7, v8, :cond_3

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->position:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;

    iget v8, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->conditionFlag:I

    .line 470
    invoke-virtual {v7, v8}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->bossDefeated(I)Z

    move-result v7

    if-eqz v7, :cond_b

    :cond_3
    iget v7, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->conditionType:I

    const/16 v8, 0xb

    if-ne v7, v8, :cond_4

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->position:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;

    iget v8, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->conditionFlag:I

    .line 471
    invoke-virtual {v7, v8}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->event(I)Z

    move-result v7

    if-eqz v7, :cond_b

    :cond_4
    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_5

    .line 475
    :cond_5
    nop

    .line 476
    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->actors:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_2
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_8

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;

    iget-boolean v9, v8, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->enemy:Z

    if-nez v9, :cond_7

    iget-boolean v9, v8, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->candle:Z

    iget-boolean v10, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->candle:Z

    if-ne v9, v10, :cond_7

    iget-boolean v9, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->candle:Z

    if-eqz v9, :cond_6

    iget v8, v8, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->uniqueId:I

    iget v9, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->uniqueId:I

    if-ne v8, v9, :cond_7

    goto :goto_3

    :cond_6
    iget v9, v8, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->x:F

    iget v10, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->x:F

    sub-float/2addr v9, v10

    .line 478
    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v9

    const/high16 v10, 0x41800000    # 16.0f

    cmpg-float v9, v9, v10

    if-gez v9, :cond_7

    iget v8, v8, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->y:F

    iget v9, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->y:F

    sub-float/2addr v8, v9

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v8

    const/high16 v9, 0x41c00000    # 24.0f

    cmpg-float v8, v8, v9

    if-gez v8, :cond_7

    :goto_3
    move v7, v2

    goto :goto_4

    .line 476
    :cond_7
    goto :goto_2

    :cond_8
    move v7, v4

    .line 479
    :goto_4
    if-eqz v7, :cond_9

    goto :goto_5

    .line 481
    :cond_9
    iget-boolean v7, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->candle:Z

    if-eqz v7, :cond_a

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->position:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;

    if-eqz v7, :cond_a

    iget v7, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->x:F

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->position:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;

    iget v8, v8, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->cameraX:F

    const/high16 v9, 0x42000000    # 32.0f

    sub-float/2addr v8, v9

    cmpl-float v7, v7, v8

    if-ltz v7, :cond_a

    iget v7, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->x:F

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->position:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;

    iget v8, v8, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->cameraX:F

    const/high16 v10, 0x43880000    # 272.0f

    add-float/2addr v8, v10

    cmpg-float v7, v7, v8

    if-gtz v7, :cond_a

    iget v7, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->y:F

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->position:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;

    iget v8, v8, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->cameraY:F

    sub-float/2addr v8, v9

    cmpl-float v7, v7, v8

    if-ltz v7, :cond_a

    iget v7, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->y:F

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->position:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;

    iget v8, v8, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->cameraY:F

    const/high16 v9, 0x43400000    # 192.0f

    add-float/2addr v8, v9

    cmpg-float v7, v7, v8

    if-gtz v7, :cond_a

    .line 483
    goto :goto_5

    .line 484
    :cond_a
    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 464
    :cond_b
    :goto_5
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    .line 486
    :cond_c
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->actors:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_d
    :goto_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;

    iget-boolean v4, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->enemy:Z

    if-eqz v4, :cond_e

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->enemyMode:I

    if-ne v4, v2, :cond_d

    :cond_e
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 487
    :cond_f
    return-object v0
.end method

.method private drawEnemyStatus(Landroid/graphics/Canvas;F)V
    .locals 16

    .line 422
    move-object/from16 v0, p0

    move-object/from16 v7, p1

    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->harmony:Z

    if-nez v1, :cond_9

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->enemyMode:I

    if-eqz v1, :cond_9

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->position:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;

    if-nez v1, :cond_0

    goto/16 :goto_3

    .line 423
    :cond_0
    nop

    .line 424
    nop

    .line 425
    nop

    .line 426
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->actors:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v8, 0x0

    const/4 v2, 0x0

    const v3, 0x7f7fffff    # Float.MAX_VALUE

    move-object v9, v2

    move v2, v8

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;

    iget-boolean v5, v4, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->enemy:Z

    if-eqz v5, :cond_3

    iget v5, v4, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->hp:I

    if-lez v5, :cond_3

    .line 427
    iget v5, v4, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->x:F

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->position:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;

    iget v6, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->x:F

    sub-float/2addr v5, v6

    float-to-double v5, v5

    iget v10, v4, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->y:F

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->position:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;

    iget v11, v11, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->y:F

    sub-float/2addr v10, v11

    float-to-double v10, v10

    invoke-static {v5, v6, v10, v11}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v5

    double-to-float v5, v5

    .line 428
    if-eqz v9, :cond_2

    iget-boolean v6, v4, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->boss:Z

    if-eqz v6, :cond_1

    if-eqz v2, :cond_2

    :cond_1
    iget-boolean v6, v4, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->boss:Z

    if-ne v6, v2, :cond_3

    cmpg-float v6, v5, v3

    if-gez v6, :cond_3

    .line 429
    :cond_2
    iget-boolean v2, v4, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->boss:Z

    move-object v9, v4

    move v3, v5

    .line 426
    :cond_3
    goto :goto_0

    .line 432
    :cond_4
    if-nez v9, :cond_5

    return-void

    .line 433
    :cond_5
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->enemyToggle:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    const/high16 v2, 0x41000000    # 8.0f

    mul-float v10, p2, v2

    add-float v11, v1, v10

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x41200000    # 10.0f

    mul-float v2, v2, p2

    sub-float v12, v1, v2

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->enemyToggle:Landroid/graphics/RectF;

    iget v13, v1, Landroid/graphics/RectF;->top:F

    .line 434
    sub-float v14, v12, v11

    const/high16 v1, 0x42700000    # 60.0f

    mul-float v1, v1, p2

    cmpg-float v1, v14, v1

    if-gez v1, :cond_6

    return-void

    .line 435
    :cond_6
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x7

    const/16 v3, 0x11

    const/4 v4, 0x2

    invoke-static {v4, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->enemyToggle:Landroid/graphics/RectF;

    iget v5, v1, Landroid/graphics/RectF;->bottom:F

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v11

    move v3, v13

    move v4, v12

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 436
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v15, 0xff

    const/16 v6, 0x5f

    invoke-static {v15, v6, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x41400000    # 12.0f

    mul-float v2, v2, p2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 437
    iget-object v1, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->name:Ljava/lang/String;

    .line 438
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "HP "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->hp:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " / "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->maxHp:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 439
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v3

    sub-float v3, v14, v3

    const/high16 v4, 0x41600000    # 14.0f

    mul-float v4, v4, p2

    sub-float/2addr v3, v4

    .line 440
    :goto_1
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x1

    if-le v4, v5, :cond_7

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v4, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v4

    cmpl-float v4, v4, v3

    if-lez v4, :cond_7

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v4, v5

    invoke-virtual {v1, v8, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    .line 441
    :cond_7
    const/high16 v3, 0x40800000    # 4.0f

    mul-float v3, v3, p2

    add-float v8, v11, v3

    const/high16 v4, 0x41700000    # 15.0f

    mul-float v4, v4, p2

    add-float/2addr v4, v13

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v8, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 442
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    sub-float v5, v12, v3

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v2, v5, v4, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 443
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v2, 0x41

    const/16 v3, 0x1d

    invoke-static {v2, v3, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v1, 0x41b00000    # 22.0f

    mul-float v1, v1, p2

    add-float v11, v13, v1

    const/high16 v1, 0x41e80000    # 29.0f

    mul-float v1, v1, p2

    add-float v12, v13, v1

    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v8

    move v3, v11

    move v4, v5

    move v5, v12

    move v7, v6

    move-object v6, v13

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 444
    iget v1, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->maxHp:I

    if-gtz v1, :cond_8

    const/4 v1, 0x0

    goto :goto_2

    :cond_8
    iget v1, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->hp:I

    int-to-float v1, v1

    iget v2, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->maxHp:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 445
    :goto_2
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->paint:Landroid/graphics/Paint;

    invoke-static {v15, v7, v7}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    sub-float/2addr v14, v10

    mul-float/2addr v14, v1

    add-float v4, v8, v14

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v8

    move v3, v11

    move v5, v12

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 447
    return-void

    .line 422
    :cond_9
    :goto_3
    return-void
.end method

.method private drawToggle(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;ZI)V
    .locals 4

    .line 495
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x7

    const/16 v2, 0x11

    const/4 v3, 0x2

    invoke-static {v3, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x40a00000    # 5.0f

    invoke-virtual {p1, p2, v1, v1, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 496
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x40000000    # 2.0f

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 497
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->paint:Landroid/graphics/Paint;

    if-eqz p4, :cond_0

    goto :goto_0

    :cond_0
    const p5, -0x777778

    :goto_0
    invoke-virtual {v0, p5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v1, v1, p4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 498
    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->paint:Landroid/graphics/Paint;

    sget-object p5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p4, p5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object p5

    invoke-virtual {p5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p5

    iget p5, p5, Landroid/util/DisplayMetrics;->density:F

    const/high16 v0, 0x41500000    # 13.0f

    mul-float/2addr p5, v0

    invoke-virtual {p4, p5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 499
    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->paint:Landroid/graphics/Paint;

    sget-object p5, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p4, p5}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 500
    invoke-virtual {p2}, Landroid/graphics/RectF;->centerX()F

    move-result p4

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerY()F

    move-result p2

    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p5}, Landroid/graphics/Paint;->ascent()F

    move-result p5

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->descent()F

    move-result v0

    add-float/2addr p5, v0

    div-float/2addr p5, v2

    sub-float/2addr p2, p5

    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p3, p4, p2, p5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 501
    return-void
.end method

.method static synthetic lambda$onDetachedFromWindow$4(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;)V
    .locals 1

    .line 524
    :try_start_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;->client:Ljava/lang/Object;

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;->client:Ljava/lang/Object;

    check-cast p0, Ljava/lang/AutoCloseable;

    invoke-interface {p0}, Ljava/lang/AutoCloseable;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 525
    :catch_0
    move-exception p0

    :cond_0
    :goto_0
    nop

    .line 526
    return-void
.end method

.method private loadCatalog(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;)V
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 122
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "games/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->gameId:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "/maps/catalog.json"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 123
    :try_start_0
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 124
    const/16 v3, 0x2000

    new-array v3, v3, [B

    .line 125
    :goto_0
    invoke-virtual {v0, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    const/4 v5, -0x1

    const/4 v6, 0x0

    if-eq v4, v5, :cond_0

    invoke-virtual {v1, v3, v6, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 126
    :cond_0
    new-instance v3, Lorg/json/JSONObject;

    const-string v4, "UTF-8"

    invoke-virtual {v1, v4}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    .line 127
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 128
    :cond_1
    const-string v0, "rooms"

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 129
    move v1, v6

    :goto_1
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v1, v4, :cond_2

    .line 130
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    invoke-direct {v4, v5}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;-><init>(Lorg/json/JSONObject;)V

    .line 131
    iget-object v5, p1, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;->rooms:Ljava/util/Map;

    iget-wide v7, v4, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;->pointer:J

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-interface {v5, v7, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 129
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 133
    :cond_2
    const-string v0, "enemies"

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 134
    move v1, v6

    :goto_2
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    const-string v5, "/"

    if-ge v1, v4, :cond_6

    .line 135
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 136
    const-string v7, "id"

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    .line 137
    iget-object v8, p1, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;->enemyUpdates:Ljava/util/Map;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const-string v10, "update"

    invoke-virtual {v4, v10}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-interface {v8, v9, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 138
    iget-object v8, p1, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;->enemyNames:Ljava/util/Map;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const-string v10, "name"

    invoke-virtual {v4, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-interface {v8, v9, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 139
    iget-object v8, p1, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;->enemyHp:Ljava/util/Map;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const-string v10, "hp"

    invoke-virtual {v4, v10}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v8, v9, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 140
    const-string v8, "icon"

    const-string v9, ""

    invoke-virtual {v4, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 141
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_5

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-object v10, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->gameId:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v4}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v4

    .line 142
    :try_start_1
    invoke-static {v4}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v5

    .line 143
    if-eqz v5, :cond_3

    .line 144
    iget-object v8, p1, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;->enemyIcons:Ljava/util/Map;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v8, v7, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 145
    if-eqz v4, :cond_5

    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    goto :goto_4

    .line 143
    :cond_3
    :try_start_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Invalid enemy sprite"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 141
    :catchall_0
    move-exception p1

    if-eqz v4, :cond_4

    :try_start_3
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v0

    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_3
    throw p1

    .line 134
    :cond_5
    :goto_4
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_2

    .line 147
    :cond_6
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;->rooms:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;->markers:[Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;

    array-length v4, v1

    move v7, v6

    :goto_5
    if-ge v7, v4, :cond_7

    aget-object v8, v1, v7

    .line 148
    iget-boolean v9, v8, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->enemy:Z

    if-eqz v9, :cond_8

    iget-object v9, p1, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;->enemyIcons:Ljava/util/Map;

    iget v10, v8, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->enemyId:I

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v9, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/graphics/Bitmap;

    iput-object v9, v8, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->icon:Landroid/graphics/Bitmap;

    .line 147
    :cond_8
    add-int/lit8 v7, v7, 0x1

    goto :goto_5

    .line 149
    :cond_9
    const-string v0, "pickups"

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 150
    move v1, v6

    :goto_6
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    const-string v7, "subtype"

    if-ge v1, v4, :cond_f

    .line 151
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 152
    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;

    invoke-direct {v8, v4}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;-><init>(Lorg/json/JSONObject;)V

    .line 153
    iget-object v9, v8, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->iconFile:Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_e

    .line 154
    iget-object v9, p1, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;->icons:Ljava/util/Map;

    iget-object v10, v8, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->iconFile:Ljava/lang/String;

    invoke-interface {v9, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/graphics/Bitmap;

    .line 155
    if-nez v9, :cond_d

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-virtual {v9}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    iget-object v11, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->gameId:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    iget-object v11, v8, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->iconFile:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v9

    .line 156
    :try_start_4
    invoke-static {v9}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v10

    .line 157
    if-eqz v10, :cond_b

    .line 158
    iget-object v11, p1, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;->icons:Ljava/util/Map;

    iget-object v12, v8, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->iconFile:Ljava/lang/String;

    invoke-interface {v11, v12, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 159
    if-eqz v9, :cond_a

    invoke-virtual {v9}, Ljava/io/InputStream;->close()V

    .line 160
    :cond_a
    move-object v9, v10

    goto :goto_8

    .line 157
    :cond_b
    :try_start_5
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Invalid pickup icon"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 155
    :catchall_2
    move-exception p1

    if-eqz v9, :cond_c

    :try_start_6
    invoke-virtual {v9}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    goto :goto_7

    :catchall_3
    move-exception v0

    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_c
    :goto_7
    throw p1

    .line 160
    :cond_d
    :goto_8
    iput-object v9, v8, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->icon:Landroid/graphics/Bitmap;

    .line 162
    :cond_e
    iget-object v9, p1, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;->pickups:Ljava/util/Map;

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    const/high16 v10, 0x10000

    mul-int/2addr v7, v10

    const-string v10, "index"

    invoke-virtual {v4, v10}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    add-int/2addr v7, v4

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v9, v4, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 150
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_6

    .line 164
    :cond_f
    const-string v0, "objects"

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 165
    move v1, v6

    :goto_9
    if-eqz v0, :cond_14

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v1, v3, :cond_14

    .line 166
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 167
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$ObjectArt;

    invoke-direct {v4, v3}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$ObjectArt;-><init>(Lorg/json/JSONObject;)V

    .line 168
    const-string v8, "frames"

    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    .line 169
    move v9, v6

    :goto_a
    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v10

    if-ge v9, v10, :cond_13

    .line 170
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-virtual {v10}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    iget-object v12, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->gameId:Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v8, v9}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v10

    .line 171
    :try_start_7
    iget-object v11, v4, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$ObjectArt;->frames:[Landroid/graphics/Bitmap;

    invoke-static {v10}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v12

    aput-object v12, v11, v9

    .line 172
    iget-object v11, v4, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$ObjectArt;->frames:[Landroid/graphics/Bitmap;

    aget-object v11, v11, v9
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    if-eqz v11, :cond_11

    .line 173
    if-eqz v10, :cond_10

    invoke-virtual {v10}, Ljava/io/InputStream;->close()V

    .line 169
    :cond_10
    add-int/lit8 v9, v9, 0x1

    goto :goto_a

    .line 172
    :cond_11
    :try_start_8
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Invalid gate sprite"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 170
    :catchall_4
    move-exception p1

    if-eqz v10, :cond_12

    :try_start_9
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    goto :goto_b

    :catchall_5
    move-exception v0

    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_12
    :goto_b
    throw p1

    .line 175
    :cond_13
    iget-object v8, p1, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;->objects:Ljava/util/Map;

    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v8, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 165
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_9

    .line 177
    :cond_14
    return-void

    .line 122
    :catchall_6
    move-exception p1

    if-eqz v0, :cond_15

    :try_start_a
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_7

    goto :goto_c

    :catchall_7
    move-exception v0

    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_15
    :goto_c
    throw p1
.end method

.method private mapHeight()F
    .locals 2

    .line 323
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->mapTop()F

    move-result v1

    sub-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0
.end method

.method private mapTop()F
    .locals 2

    .line 321
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x42580000    # 54.0f

    mul-float/2addr v0, v1

    return v0
.end method

.method private pickupName(II)Ljava/lang/String;
    .locals 9

    .line 449
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->harmony:Z

    if-nez v0, :cond_0

    const/16 v0, 0xfe

    if-ne p1, v0, :cond_0

    const-string p1, "Boss recovery orb"

    return-object p1

    .line 450
    :cond_0
    if-nez p1, :cond_3

    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->harmony:Z

    if-eqz p1, :cond_2

    if-nez p2, :cond_1

    const-string p1, "Small heart"

    goto :goto_0

    :cond_1
    const-string p1, "Big heart"

    goto :goto_0

    :cond_2
    const-string p1, "MP recovery"

    :goto_0
    return-object p1

    .line 451
    :cond_3
    const/4 v0, 0x6

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-ne p1, v2, :cond_6

    .line 452
    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->harmony:Z

    const/4 v3, 0x4

    const/16 v4, 0x64

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v7, 0x7

    const/4 v8, 0x5

    if-eqz p1, :cond_4

    new-array p1, v7, [I

    aput v2, p1, v6

    aput v8, p1, v2

    const/16 v2, 0x19

    aput v2, p1, v1

    aput v4, p1, v5

    const/16 v1, 0xfa

    aput v1, p1, v3

    const/16 v1, 0x190

    aput v1, p1, v8

    aput v1, p1, v0

    goto :goto_1

    :cond_4
    new-array p1, v7, [I

    aput v2, p1, v6

    const/16 v6, 0xa

    aput v6, p1, v2

    const/16 v2, 0x32

    aput v2, p1, v1

    aput v4, p1, v5

    const/16 v1, 0x1f4

    aput v1, p1, v3

    const/16 v1, 0x3e8

    aput v1, p1, v8

    const/16 v1, 0x7d0

    aput v1, p1, v0

    .line 453
    :goto_1
    array-length v0, p1

    if-ge p2, v0, :cond_5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "$"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget p1, p1, p2

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_5
    const-string p1, "Money"

    :goto_2
    return-object p1

    .line 455
    :cond_6
    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->harmony:Z

    if-eqz v2, :cond_8

    if-ne p1, v1, :cond_8

    .line 456
    const-string v7, "Sacred Fist"

    const-string v8, "Knife"

    const-string v3, "Holy Book"

    const-string v4, "Cross"

    const-string v5, "Axe"

    const-string v6, "Holy Water"

    filled-new-array/range {v3 .. v8}, [Ljava/lang/String;

    move-result-object p1

    .line 457
    if-ge p2, v0, :cond_7

    aget-object p1, p1, p2

    goto :goto_3

    :cond_7
    const-string p1, "Subweapon"

    :goto_3
    return-object p1

    .line 459
    :cond_8
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->harmony:Z

    if-eqz v0, :cond_a

    const/16 v0, 0x9

    if-ne p1, v0, :cond_a

    if-nez p2, :cond_9

    const-string p1, "Life max up"

    goto :goto_4

    :cond_9
    const-string p1, "Heart max up"

    :goto_4
    return-object p1

    .line 460
    :cond_a
    const/4 p1, 0x0

    return-object p1
.end method

.method private static place(FFF)F
    .locals 2

    .line 326
    cmpg-float v0, p1, p0

    const/high16 v1, 0x40000000    # 2.0f

    if-gtz v0, :cond_0

    sub-float/2addr p0, p1

    div-float/2addr p0, v1

    goto :goto_0

    :cond_0
    sub-float p1, p0, p1

    div-float/2addr p0, v1

    sub-float/2addr p0, p2

    const/4 p2, 0x0

    invoke-static {p2, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    :goto_0
    return p0
.end method

.method private poll(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;)V
    .locals 19

    .line 184
    move-object/from16 v12, p0

    move-object/from16 v3, p1

    const-string v1, "Room map unavailable"

    const-string v0, "/"

    const-string v2, "games/"

    iget-object v4, v12, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;

    if-ne v4, v3, :cond_32

    iget-object v4, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;->client:Ljava/lang/Object;

    if-nez v4, :cond_0

    goto/16 :goto_1a

    .line 185
    :cond_0
    iget-object v4, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;->client:Ljava/lang/Object;

    iget-boolean v5, v12, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->harmony:Z

    invoke-static {v4, v5}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates;->frame(Ljava/lang/Object;Z)Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;

    move-result-object v4

    .line 186
    const/4 v5, 0x0

    if-nez v4, :cond_1

    move-object v6, v5

    goto :goto_0

    :cond_1
    iget-object v6, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;->rooms:Ljava/util/Map;

    iget-wide v7, v4, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->room:J

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;

    .line 187
    :goto_0
    const-string v7, "Waiting for gameplay"

    if-eqz v6, :cond_31

    iget v8, v4, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->x:F

    const/high16 v9, -0x3e000000    # -32.0f

    cmpg-float v8, v8, v9

    if-ltz v8, :cond_31

    iget v8, v4, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->y:F

    cmpg-float v8, v8, v9

    if-ltz v8, :cond_31

    iget v8, v4, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->x:F

    iget v9, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;->width:I

    add-int/lit8 v9, v9, 0x20

    int-to-float v9, v9

    cmpl-float v8, v8, v9

    if-gtz v8, :cond_31

    iget v8, v4, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->y:F

    iget v9, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;->height:I

    add-int/lit8 v9, v9, 0x20

    int-to-float v9, v9

    cmpl-float v8, v8, v9

    if-lez v8, :cond_2

    goto/16 :goto_19

    .line 193
    :cond_2
    iget-object v8, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;->loadedRoom:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;

    if-eq v8, v6, :cond_18

    .line 194
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v4

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v10, v12, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->gameId:Ljava/lang/String;

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v10, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;->file:Ljava/lang/String;

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 195
    :try_start_1
    invoke-static {v4}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v8

    .line 196
    if-eqz v8, :cond_15

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    iget v11, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;->width:I

    if-ne v10, v11, :cond_15

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    iget v11, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;->height:I

    if-eq v10, v11, :cond_3

    goto/16 :goto_a

    .line 200
    :cond_3
    iput-object v8, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;->loadedBitmap:Landroid/graphics/Bitmap;

    .line 201
    iput-object v5, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;->loadedOverlay:Landroid/graphics/Bitmap;

    .line 202
    iget-object v8, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;->overlay:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_6

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v8

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    iget-object v11, v12, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->gameId:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    iget-object v11, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;->overlay:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v8
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_6

    .line 203
    :try_start_2
    invoke-static {v8}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v10

    iput-object v10, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;->loadedOverlay:Landroid/graphics/Bitmap;

    .line 204
    iget-object v10, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;->loadedOverlay:Landroid/graphics/Bitmap;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v10, :cond_4

    .line 205
    if-eqz v8, :cond_6

    :try_start_3
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_6

    goto :goto_2

    .line 204
    :cond_4
    :try_start_4
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Invalid platform layer"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 202
    :catchall_0
    move-exception v0

    move-object v2, v0

    if-eqz v8, :cond_5

    :try_start_5
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    move-object v6, v0

    :try_start_6
    invoke-virtual {v2, v6}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5
    :goto_1
    throw v2

    .line 206
    :cond_6
    :goto_2
    iget-object v8, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;->platformFiles:[Ljava/lang/String;

    array-length v8, v8

    new-array v8, v8, [Landroid/graphics/Bitmap;

    iput-object v8, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;->loadedPlatformFrames:[Landroid/graphics/Bitmap;

    .line 207
    const/4 v8, 0x0

    :goto_3
    iget-object v10, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;->platformFiles:[Ljava/lang/String;

    array-length v10, v10

    if-ge v8, v10, :cond_a

    .line 208
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-virtual {v10}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    iget-object v13, v12, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->gameId:Ljava/lang/String;

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    iget-object v13, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;->platformFiles:[Ljava/lang/String;

    aget-object v13, v13, v8

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v10
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    .line 209
    :try_start_7
    iget-object v11, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;->loadedPlatformFrames:[Landroid/graphics/Bitmap;

    invoke-static {v10}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v13

    aput-object v13, v11, v8

    .line 210
    iget-object v11, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;->loadedPlatformFrames:[Landroid/graphics/Bitmap;

    aget-object v11, v11, v8
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    if-eqz v11, :cond_8

    .line 211
    if-eqz v10, :cond_7

    :try_start_8
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    .line 207
    :cond_7
    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    .line 210
    :cond_8
    :try_start_9
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Invalid platform sprite"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    .line 208
    :catchall_2
    move-exception v0

    move-object v2, v0

    if-eqz v10, :cond_9

    :try_start_a
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception v0

    move-object v6, v0

    :try_start_b
    invoke-virtual {v2, v6}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_9
    :goto_4
    throw v2

    .line 213
    :cond_a
    iget-object v8, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;->markers:[Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;

    array-length v10, v8

    const/4 v11, 0x0

    :goto_5
    if-ge v11, v10, :cond_11

    aget-object v13, v8, v11

    .line 214
    iget-object v14, v13, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->iconFile:Ljava/lang/String;

    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-nez v14, :cond_10

    iget-object v14, v13, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->icon:Landroid/graphics/Bitmap;

    if-eqz v14, :cond_b

    goto :goto_8

    .line 215
    :cond_b
    iget-object v14, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;->icons:Ljava/util/Map;

    iget-object v15, v13, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->iconFile:Ljava/lang/String;

    invoke-interface {v14, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Landroid/graphics/Bitmap;

    .line 216
    if-nez v14, :cond_f

    .line 217
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->getContext()Landroid/content/Context;

    move-result-object v14

    invoke-virtual {v14}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v14

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    iget-object v9, v12, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->gameId:Ljava/lang/String;

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-object v15, v13, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->iconFile:Ljava/lang/String;

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v14, v9}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v9
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    .line 218
    :try_start_c
    invoke-static {v9}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v14
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    .line 219
    if-eqz v9, :cond_c

    :try_start_d
    invoke-virtual {v9}, Ljava/io/InputStream;->close()V

    .line 220
    :cond_c
    if-eqz v14, :cond_d

    .line 221
    iget-object v9, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;->icons:Ljava/util/Map;

    iget-object v15, v13, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->iconFile:Ljava/lang/String;

    invoke-interface {v9, v15, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_7

    .line 220
    :cond_d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Invalid item icon"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_6

    .line 217
    :catchall_4
    move-exception v0

    move-object v2, v0

    if-eqz v9, :cond_e

    :try_start_e
    invoke-virtual {v9}, Ljava/io/InputStream;->close()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_5

    goto :goto_6

    :catchall_5
    move-exception v0

    move-object v6, v0

    :try_start_f
    invoke-virtual {v2, v6}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_e
    :goto_6
    throw v2

    .line 223
    :cond_f
    :goto_7
    iput-object v14, v13, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->icon:Landroid/graphics/Bitmap;

    .line 213
    :cond_10
    :goto_8
    add-int/lit8 v11, v11, 0x1

    goto :goto_5

    .line 225
    :cond_11
    iput-object v6, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;->loadedRoom:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_6

    .line 226
    if-eqz v4, :cond_12

    :try_start_10
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_0

    .line 230
    :cond_12
    nop

    .line 232
    iget-object v0, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;->client:Ljava/lang/Object;

    iget-boolean v1, v12, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->harmony:Z

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates;->frame(Ljava/lang/Object;Z)Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;

    move-result-object v0

    .line 233
    if-eqz v0, :cond_14

    iget-wide v1, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->room:J

    iget-wide v8, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;->pointer:J

    cmp-long v1, v1, v8

    if-eqz v1, :cond_13

    goto :goto_9

    :cond_13
    move-object v10, v0

    goto :goto_c

    :cond_14
    :goto_9
    invoke-direct {v12, v3, v7}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->waiting(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;Ljava/lang/String;)V

    return-void

    .line 197
    :cond_15
    :goto_a
    :try_start_11
    invoke-direct {v12, v3, v1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->waiting(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;Ljava/lang/String;)V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_6

    .line 226
    if-eqz v4, :cond_16

    :try_start_12
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_0

    .line 198
    :cond_16
    return-void

    .line 194
    :catchall_6
    move-exception v0

    move-object v2, v0

    if-eqz v4, :cond_17

    :try_start_13
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_7

    goto :goto_b

    :catchall_7
    move-exception v0

    move-object v4, v0

    :try_start_14
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_17
    :goto_b
    throw v2
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_14} :catch_0

    .line 226
    :catch_0
    move-exception v0

    .line 227
    iput-object v5, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;->loadedRoom:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;

    .line 228
    invoke-direct {v12, v3, v1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->waiting(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;Ljava/lang/String;)V

    .line 229
    return-void

    .line 193
    :cond_18
    move-object v10, v4

    .line 235
    :goto_c
    iget-object v0, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;->loadedBitmap:Landroid/graphics/Bitmap;

    .line 236
    iget-object v8, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;->loadedOverlay:Landroid/graphics/Bitmap;

    .line 237
    iget-object v9, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;->loadedPlatformFrames:[Landroid/graphics/Bitmap;

    .line 238
    nop

    .line 239
    iget-object v1, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;->client:Ljava/lang/Object;

    iget-boolean v2, v12, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->harmony:Z

    iget-wide v13, v10, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->room:J

    iget-object v4, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;->enemyUpdates:Ljava/util/Map;

    invoke-static {v1, v2, v13, v14, v4}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities;->read(Ljava/lang/Object;ZJLjava/util/Map;)Ljava/util/List;

    move-result-object v1

    .line 240
    if-nez v1, :cond_19

    invoke-direct {v12, v3, v7}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->waiting(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;Ljava/lang/String;)V

    return-void

    .line 241
    :cond_19
    iget-wide v13, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;->actorRoom:J

    move-object v4, v6

    iget-wide v5, v10, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->room:J

    cmp-long v5, v13, v5

    if-eqz v5, :cond_1a

    iget-wide v5, v10, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->room:J

    iput-wide v5, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;->actorRoom:J

    iget-object v5, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;->defeated:Ljava/util/Set;

    invoke-interface {v5}, Ljava/util/Set;->clear()V

    .line 242
    :cond_1a
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 243
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    .line 244
    nop

    .line 245
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v14, 0x0

    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_30

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;

    .line 246
    iget-boolean v6, v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->dead:Z

    if-eqz v6, :cond_1b

    iget-object v6, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;->defeated:Ljava/util/Set;

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->uniqueId:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v6, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-object/from16 v16, v1

    goto/16 :goto_18

    .line 247
    :cond_1b
    iget-boolean v6, v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->platform:Z

    if-eqz v6, :cond_1c

    move-object v14, v5

    goto :goto_d

    .line 248
    :cond_1c
    iget-boolean v6, v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->gate:Z

    if-eqz v6, :cond_1d

    invoke-interface {v13, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v16, v1

    goto/16 :goto_18

    .line 249
    :cond_1d
    iget-boolean v6, v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->enemy:Z

    if-nez v6, :cond_1f

    iget-boolean v6, v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->candle:Z

    if-eqz v6, :cond_1e

    goto :goto_e

    :cond_1e
    iget-object v6, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;->pickups:Ljava/util/Map;

    iget v7, v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->subtype:I

    const/high16 v15, 0x10000

    mul-int/2addr v7, v15

    iget v15, v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->index:I

    add-int/2addr v7, v15

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;

    goto :goto_f

    :cond_1f
    :goto_e
    const/4 v6, 0x0

    .line 250
    :goto_f
    nop

    .line 251
    iget-boolean v7, v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->candle:Z

    if-eqz v7, :cond_22

    .line 252
    iget-object v7, v4, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;->markers:[Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;

    array-length v15, v7

    const/4 v2, 0x0

    :goto_10
    if-ge v2, v15, :cond_21

    move-object/from16 v16, v1

    aget-object v1, v7, v2

    move-object/from16 v17, v7

    iget-boolean v7, v1, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->candle:Z

    if-eqz v7, :cond_20

    iget v7, v1, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->uniqueId:I

    move-object/from16 v18, v1

    iget v1, v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->uniqueId:I

    if-ne v7, v1, :cond_20

    .line 254
    move-object/from16 v1, v18

    goto :goto_12

    .line 252
    :cond_20
    add-int/lit8 v2, v2, 0x1

    move-object/from16 v1, v16

    move-object/from16 v7, v17

    goto :goto_10

    :cond_21
    move-object/from16 v16, v1

    goto :goto_11

    .line 251
    :cond_22
    move-object/from16 v16, v1

    .line 257
    :goto_11
    const/4 v1, 0x0

    :goto_12
    if-nez v1, :cond_23

    iget v2, v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->x:F

    goto :goto_13

    :cond_23
    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->x:F

    :goto_13
    if-nez v1, :cond_24

    iget v7, v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->y:F

    goto :goto_14

    :cond_24
    iget v7, v1, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->y:F

    .line 258
    :goto_14
    const/high16 v15, -0x3d800000    # -64.0f

    cmpg-float v17, v2, v15

    if-ltz v17, :cond_2f

    cmpg-float v15, v7, v15

    if-ltz v15, :cond_2f

    iget v15, v4, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;->width:I

    add-int/lit8 v15, v15, 0x40

    int-to-float v15, v15

    cmpl-float v2, v2, v15

    if-gtz v2, :cond_2f

    iget v2, v4, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;->height:I

    add-int/lit8 v2, v2, 0x40

    int-to-float v2, v2

    cmpl-float v2, v7, v2

    if-lez v2, :cond_25

    goto/16 :goto_18

    .line 259
    :cond_25
    iget-boolean v2, v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->enemy:Z

    if-eqz v2, :cond_26

    iget-object v2, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;->enemyNames:Ljava/util/Map;

    iget v7, v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->subtype:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v2, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    goto :goto_15

    .line 260
    :cond_26
    if-eqz v6, :cond_27

    iget-object v2, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->name:Ljava/lang/String;

    goto :goto_15

    :cond_27
    iget v2, v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->subtype:I

    iget v7, v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->index:I

    invoke-direct {v12, v2, v7}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->pickupName(II)Ljava/lang/String;

    move-result-object v2

    .line 261
    :goto_15
    iget-boolean v7, v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->candle:Z

    if-eqz v7, :cond_2b

    .line 262
    iget v2, v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->subtype:I

    iget v7, v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->index:I

    invoke-direct {v12, v2, v7}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->pickupName(II)Ljava/lang/String;

    move-result-object v2

    .line 263
    if-eqz v1, :cond_28

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->name:Ljava/lang/String;

    goto :goto_16

    :cond_28
    iget-boolean v7, v12, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->harmony:Z

    if-eqz v7, :cond_2a

    if-nez v2, :cond_29

    const-string v2, "Candle"

    goto :goto_16

    :cond_29
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "Candle: "

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_16

    :cond_2a
    const-string v2, "Candle: MP or money"

    .line 265
    :cond_2b
    :goto_16
    if-nez v2, :cond_2c

    goto :goto_18

    .line 266
    :cond_2c
    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;

    invoke-direct {v7, v5, v2, v6, v1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;-><init>(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;)V

    .line 267
    iget-boolean v1, v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->enemy:Z

    if-eqz v1, :cond_2e

    .line 268
    iget-object v1, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;->enemyIcons:Ljava/util/Map;

    iget v2, v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->subtype:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    iput-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->icon:Landroid/graphics/Bitmap;

    .line 269
    iget-object v1, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;->enemyHp:Ljava/util/Map;

    iget v2, v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->subtype:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 270
    iget v2, v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->hp:I

    if-nez v1, :cond_2d

    iget v1, v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->hp:I

    goto :goto_17

    :cond_2d
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    :goto_17
    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v7, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->maxHp:I

    .line 272
    :cond_2e
    invoke-interface {v11, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 273
    nop

    .line 245
    :cond_2f
    :goto_18
    move-object/from16 v1, v16

    goto/16 :goto_d

    .line 274
    :cond_30
    nop

    .line 275
    new-instance v15, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$$ExternalSyntheticLambda0;

    move-object v1, v15

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object v5, v0

    move-object v6, v8

    move-object v7, v9

    move-object v8, v14

    move-object v9, v13

    invoke-direct/range {v1 .. v11}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;[Landroid/graphics/Bitmap;Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;Ljava/util/List;)V

    invoke-virtual {v12, v15}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->post(Ljava/lang/Runnable;)Z

    .line 288
    return-void

    .line 189
    :cond_31
    :goto_19
    invoke-direct {v12, v3, v7}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->waiting(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;Ljava/lang/String;)V

    .line 190
    return-void

    .line 184
    :cond_32
    :goto_1a
    return-void
.end method

.method private visible(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;)Z
    .locals 3

    .line 493
    iget-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->enemy:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->enemyMode:I

    if-eqz p1, :cond_1

    :goto_0
    goto :goto_1

    :cond_0
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->showItems:Z

    if-eqz v0, :cond_1

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->available(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    move v1, v2

    :goto_1
    return v1
.end method

.method private waiting(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;Ljava/lang/String;)V
    .locals 1

    .line 180
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$$ExternalSyntheticLambda4;-><init>(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->post(Ljava/lang/Runnable;)Z

    .line 181
    return-void
.end method

.method private zoomTo(F)V
    .locals 4

    .line 291
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->mapTop()F

    move-result v2

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->mapHeight()F

    move-result v3

    div-float/2addr v3, v1

    add-float/2addr v2, v3

    invoke-direct {p0, p1, v0, v2}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->zoomTo(FFF)V

    .line 292
    return-void
.end method

.method private zoomTo(FFF)V
    .locals 2

    .line 294
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->scale:F

    .line 295
    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {v1, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const v1, 0x3dcccccd    # 0.1f

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->scale:F

    .line 296
    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->following:Z

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->centerPlayer()V

    goto :goto_0

    .line 298
    :cond_0
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->scale:F

    div-float/2addr p1, v0

    .line 299
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->panX:F

    sub-float/2addr v0, p2

    mul-float/2addr v0, p1

    add-float/2addr p2, v0

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->panX:F

    .line 300
    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->panY:F

    sub-float/2addr p2, p3

    mul-float/2addr p2, p1

    add-float/2addr p3, p2

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->panY:F

    .line 302
    :goto_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->invalidate()V

    .line 303
    return-void
.end method


# virtual methods
.method public hasDetectedGame()Z
    .locals 1

    .line 531
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->detected:Z

    return v0
.end method

.method public hudTelemetry()Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;
    .locals 8

    .line 535
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->detected:Z

    const-string v1, ""

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;

    if-eqz v0, :cond_0

    .line 536
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;->name:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "  Room "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;->room:I

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v4, v0

    goto :goto_0

    :cond_0
    move-object v4, v1

    .line 537
    :goto_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->position:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "X "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->position:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->x:F

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "  Y "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->position:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->y:F

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_1
    move-object v5, v1

    .line 538
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->message:Ljava/lang/String;

    const/4 v1, 0x0

    new-array v6, v1, [Z

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v7

    move-object v2, v0

    invoke-direct/range {v2 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[ZLjava/util/List;)V

    return-object v0
.end method

.method synthetic lambda$onAttachedToWindow$0$com-chimeragaming-pixelnavigator-games-castlevaniadsv-DsvTrackingView(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;)V
    .locals 3

    .line 110
    :try_start_0
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->loadCatalog(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;)V

    .line 111
    const-string v0, "com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    .line 112
    invoke-virtual {v0, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;->client:Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 115
    goto :goto_0

    .line 113
    :catch_0
    move-exception v0

    .line 114
    const-string v0, "Map package unavailable"

    invoke-direct {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->waiting(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;Ljava/lang/String;)V

    .line 116
    :goto_0
    return-void
.end method

.method synthetic lambda$onAttachedToWindow$1$com-chimeragaming-pixelnavigator-games-castlevaniadsv-DsvTrackingView(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;)V
    .locals 0

    .line 117
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->poll(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;)V

    return-void
.end method

.method synthetic lambda$poll$3$com-chimeragaming-pixelnavigator-games-castlevaniadsv-DsvTrackingView(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;[Landroid/graphics/Bitmap;Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;Ljava/util/List;)V
    .locals 4

    .line 276
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;

    if-eq v0, p1, :cond_0

    return-void

    .line 277
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;

    const/4 v1, 0x1

    if-eq v0, p2, :cond_2

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->bitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->scale:F

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->defaultScale()F

    move-result v2

    const v3, 0x3f8147ae    # 1.01f

    mul-float/2addr v2, v3

    cmpl-float v0, v0, v2

    if-lez v0, :cond_1

    move v0, v1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->bitmap:Landroid/graphics/Bitmap;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->overlay:Landroid/graphics/Bitmap;

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->platformFrames:[Landroid/graphics/Bitmap;

    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->following:Z

    if-nez v0, :cond_2

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->defaultScale()F

    move-result p2

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->scale:F

    .line 278
    :cond_2
    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->platformState:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;

    .line 279
    iput-object p7, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->gateStates:Ljava/util/List;

    .line 280
    iget-object p2, p1, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;->objects:Ljava/util/Map;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->objectArt:Ljava/util/Map;

    .line 281
    invoke-direct {p0, p8}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->acceptPosition(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;)V

    .line 282
    iput-object p9, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->actors:Ljava/util/List;

    .line 283
    new-instance p2, Ljava/util/HashSet;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;->defeated:Ljava/util/Set;

    invoke-direct {p2, p1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->defeated:Ljava/util/Set;

    .line 284
    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->detected:Z

    .line 285
    const-string p1, "Live"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->message:Ljava/lang/String;

    .line 286
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->invalidate()V

    .line 287
    return-void
.end method

.method synthetic lambda$waiting$2$com-chimeragaming-pixelnavigator-games-castlevaniadsv-DsvTrackingView(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;Ljava/lang/String;)V
    .locals 1

    .line 180
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;

    if-ne v0, p1, :cond_0

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->detected:Z

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->position:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->actors:Ljava/util/List;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->invalidate()V

    :cond_0
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 10

    .line 105
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 106
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;-><init>(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$1;)V

    .line 107
    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;

    .line 108
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 117
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$$ExternalSyntheticLambda2;

    invoke-direct {v4, p0, v0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$$ExternalSyntheticLambda2;-><init>(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;)V

    const-wide/16 v7, 0x10

    sget-object v9, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v5, 0x0

    invoke-interface/range {v3 .. v9}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object v1

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;->polling:Ljava/util/concurrent/ScheduledFuture;

    .line 118
    return-void
.end method

.method public onCompanionSettingsChanged()V
    .locals 0

    .line 533
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->invalidate()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 4

    .line 507
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;

    .line 508
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;

    .line 509
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->detected:Z

    .line 510
    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->position:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;

    .line 511
    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;

    .line 512
    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->bitmap:Landroid/graphics/Bitmap;

    .line 513
    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->overlay:Landroid/graphics/Bitmap;

    .line 514
    new-array v3, v2, [Landroid/graphics/Bitmap;

    iput-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->platformFrames:[Landroid/graphics/Bitmap;

    .line 515
    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->platformState:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;

    .line 516
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->gateStates:Ljava/util/List;

    .line 517
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v1

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->objectArt:Ljava/util/Map;

    .line 518
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->actors:Ljava/util/List;

    .line 519
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v1

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->defeated:Ljava/util/Set;

    .line 520
    if-eqz v0, :cond_0

    .line 521
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;->polling:Ljava/util/concurrent/ScheduledFuture;

    invoke-interface {v1, v2}, Ljava/util/concurrent/ScheduledFuture;->cancel(Z)Z

    .line 523
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$$ExternalSyntheticLambda3;

    invoke-direct {v2, v0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$$ExternalSyntheticLambda3;-><init>(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 527
    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ScheduledExecutorService;->shutdown()V

    .line 529
    :cond_0
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 530
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 22

    .line 333
    move-object/from16 v9, p0

    move-object/from16 v10, p1

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 334
    iget-boolean v0, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->detected:Z

    const/high16 v1, 0x40000000    # 2.0f

    if-eqz v0, :cond_20

    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->bitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_20

    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->position:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;

    if-nez v0, :cond_0

    goto/16 :goto_12

    .line 341
    :cond_0
    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v11, 0x0

    invoke-virtual {v0, v11}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 342
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->mapTop()F

    move-result v0

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->mapTop()F

    move-result v3

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->mapHeight()F

    move-result v4

    add-float/2addr v3, v4

    const/4 v4, 0x0

    invoke-virtual {v10, v4, v0, v2, v3}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 343
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    iget v0, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->panX:F

    iget v2, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->panY:F

    invoke-virtual {v10, v0, v2}, Landroid/graphics/Canvas;->translate(FF)V

    iget v0, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->scale:F

    iget v2, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->scale:F

    invoke-virtual {v10, v0, v2}, Landroid/graphics/Canvas;->scale(FF)V

    .line 344
    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->bitmap:Landroid/graphics/Bitmap;

    iget-object v2, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v10, v0, v4, v4, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 345
    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->overlay:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_3

    .line 346
    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->platformState:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;

    if-eqz v0, :cond_1

    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->position:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->affine:[F

    if-eqz v0, :cond_1

    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->position:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->affine:[F

    goto :goto_1

    .line 347
    :cond_1
    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;->affineType:I

    iget-object v2, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->position:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;

    iget-object v3, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;->affineType:I

    const/16 v4, 0x27

    if-ne v3, v4, :cond_2

    const/16 v3, 0x39

    goto :goto_0

    :cond_2
    const/16 v3, 0x32

    :goto_0
    invoke-virtual {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->event(I)Z

    move-result v2

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvObjects;->unloadedAffine(IZ)[F

    move-result-object v0

    .line 348
    :goto_1
    new-instance v2, Landroid/graphics/Matrix;

    invoke-direct {v2}, Landroid/graphics/Matrix;-><init>()V

    invoke-virtual {v2, v0}, Landroid/graphics/Matrix;->setValues([F)V

    .line 349
    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->overlay:Landroid/graphics/Bitmap;

    iget-object v3, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v10, v0, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 351
    :cond_3
    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->platformState:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;

    if-eqz v0, :cond_4

    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->platformState:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;

    iget-boolean v0, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->drawing:Z

    if-eqz v0, :cond_4

    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->platformState:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->spriteFrame:I

    iget-object v2, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->platformFrames:[Landroid/graphics/Bitmap;

    array-length v2, v2

    if-ge v0, v2, :cond_4

    .line 352
    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->platformFrames:[Landroid/graphics/Bitmap;

    iget-object v2, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->platformState:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->spriteFrame:I

    aget-object v0, v0, v2

    iget-object v2, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->platformState:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->x:F

    iget-object v3, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;->platformX:I

    int-to-float v3, v3

    add-float/2addr v2, v3

    iget-object v3, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->platformState:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->y:F

    iget-object v4, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;->platformY:I

    int-to-float v4, v4

    add-float/2addr v3, v4

    iget-object v4, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v10, v0, v2, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 355
    :cond_4
    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;->objects:[Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$GatePlacement;

    array-length v2, v0

    move v3, v11

    :goto_2
    const/4 v4, 0x0

    if-ge v3, v2, :cond_b

    aget-object v5, v0, v3

    .line 356
    iget-object v6, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->objectArt:Ljava/util/Map;

    iget v7, v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$GatePlacement;->subtype:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$ObjectArt;

    .line 357
    if-nez v6, :cond_5

    goto/16 :goto_4

    .line 358
    :cond_5
    nop

    .line 359
    iget-object v7, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->gateStates:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_6
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_7

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;

    iget v12, v8, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->subtype:I

    iget v13, v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$GatePlacement;->subtype:I

    if-ne v12, v13, :cond_6

    iget v12, v8, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->uniqueId:I

    iget v13, v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$GatePlacement;->uniqueId:I

    if-ne v12, v13, :cond_6

    .line 360
    move-object/from16 v19, v8

    goto :goto_3

    .line 359
    :cond_7
    move-object/from16 v19, v4

    .line 362
    :goto_3
    iget v14, v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$GatePlacement;->subtype:I

    iget v15, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$ObjectArt;->closedFrame:I

    iget v4, v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$GatePlacement;->x:I

    int-to-float v4, v4

    iget v7, v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$GatePlacement;->y:I

    int-to-float v7, v7

    iget-object v8, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->position:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;

    iget v12, v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$GatePlacement;->flag:I

    .line 363
    invoke-virtual {v8, v12}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->event(I)Z

    move-result v18

    iget-object v8, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->position:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;

    iget v8, v8, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->cameraX:F

    iget-object v12, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->position:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;

    iget v12, v12, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->cameraY:F

    .line 362
    move/from16 v16, v4

    move/from16 v17, v7

    move/from16 v20, v8

    move/from16 v21, v12

    invoke-static/range {v14 .. v21}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvObjects;->gate(IIFFZLcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;FF)Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvObjects$Pose;

    move-result-object v4

    .line 364
    if-eqz v4, :cond_a

    iget v7, v4, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvObjects$Pose;->frame:I

    iget-object v8, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$ObjectArt;->frames:[Landroid/graphics/Bitmap;

    array-length v8, v8

    if-lt v7, v8, :cond_8

    goto :goto_4

    .line 365
    :cond_8
    iget-object v7, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$ObjectArt;->frames:[Landroid/graphics/Bitmap;

    iget v8, v4, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvObjects$Pose;->frame:I

    aget-object v7, v7, v8

    .line 366
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 367
    iget-boolean v8, v4, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvObjects$Pose;->clipped:Z

    if-eqz v8, :cond_9

    iget v8, v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$GatePlacement;->x:I

    iget v12, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$ObjectArt;->x:I

    add-int/2addr v8, v12

    iget v12, v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$GatePlacement;->y:I

    add-int/lit8 v12, v12, -0x18

    iget v13, v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$GatePlacement;->x:I

    iget v14, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$ObjectArt;->x:I

    add-int/2addr v13, v14

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v14

    add-int/2addr v13, v14

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$GatePlacement;->y:I

    add-int/lit8 v5, v5, 0x18

    invoke-virtual {v10, v8, v12, v13, v5}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    .line 368
    :cond_9
    iget v5, v4, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvObjects$Pose;->x:F

    iget v8, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$ObjectArt;->x:I

    int-to-float v8, v8

    add-float/2addr v5, v8

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvObjects$Pose;->y:F

    iget v6, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$ObjectArt;->y:I

    int-to-float v6, v6

    add-float/2addr v4, v6

    iget-object v6, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v10, v7, v5, v4, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 369
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 355
    :cond_a
    :goto_4
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_2

    .line 371
    :cond_b
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 372
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v12, v0, Landroid/util/DisplayMetrics;->density:F

    .line 373
    const/high16 v0, 0x41400000    # 12.0f

    mul-float/2addr v0, v12

    const/high16 v2, 0x41a00000    # 20.0f

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 374
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->displayedMarkers()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/16 v14, 0xd0

    const/16 v15, 0x5f

    const/16 v8, 0xff

    if-eqz v3, :cond_16

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;

    .line 375
    invoke-direct {v9, v3}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->visible(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;)Z

    move-result v5

    if-nez v5, :cond_c

    goto :goto_5

    .line 376
    :cond_c
    iget v5, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->panX:F

    iget v6, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->x:F

    iget v7, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->scale:F

    mul-float/2addr v6, v7

    add-float/2addr v5, v6

    iget v6, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->panY:F

    iget v7, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->y:F

    iget v11, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->scale:F

    mul-float/2addr v7, v11

    add-float/2addr v6, v7

    .line 377
    neg-float v7, v0

    cmpg-float v11, v5, v7

    if-ltz v11, :cond_15

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->getWidth()I

    move-result v11

    int-to-float v11, v11

    add-float/2addr v11, v0

    cmpl-float v11, v5, v11

    if-gtz v11, :cond_15

    cmpg-float v7, v6, v7

    if-ltz v7, :cond_15

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->getHeight()I

    move-result v7

    int-to-float v7, v7

    add-float/2addr v7, v0

    cmpl-float v7, v6, v7

    if-lez v7, :cond_d

    goto/16 :goto_a

    .line 378
    :cond_d
    iget-object v7, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v11, -0x1000000

    invoke-virtual {v7, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 379
    iget-object v7, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->paint:Landroid/graphics/Paint;

    iget-boolean v11, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->enemy:Z

    const/16 v17, 0x6e

    if-eqz v11, :cond_e

    iget v11, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->hp:I

    if-gez v11, :cond_e

    move/from16 v11, v17

    goto :goto_6

    :cond_e
    move v11, v8

    :goto_6
    invoke-virtual {v7, v11}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 380
    div-float v7, v0, v1

    const/high16 v11, 0x40400000    # 3.0f

    add-float/2addr v11, v7

    iget-object v13, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v10, v5, v6, v11, v13}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 381
    iget-boolean v11, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->enemy:Z

    if-eqz v11, :cond_11

    iget-object v11, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->icon:Landroid/graphics/Bitmap;

    if-eqz v11, :cond_11

    .line 382
    iget v7, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->scale:F

    .line 383
    iget-object v8, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->icon:Landroid/graphics/Bitmap;

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    int-to-float v8, v8

    mul-float/2addr v8, v7

    div-float/2addr v8, v1

    iget-object v11, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->icon:Landroid/graphics/Bitmap;

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v11

    int-to-float v11, v11

    mul-float/2addr v11, v7

    div-float/2addr v11, v1

    .line 384
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {v10, v5, v6}, Landroid/graphics/Canvas;->translate(FF)V

    .line 385
    iget-boolean v5, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->flipX:Z

    const/high16 v6, -0x40800000    # -1.0f

    const/high16 v7, 0x3f800000    # 1.0f

    if-eqz v5, :cond_f

    move v5, v6

    goto :goto_7

    :cond_f
    move v5, v7

    :goto_7
    iget-boolean v13, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->flipY:Z

    if-eqz v13, :cond_10

    goto :goto_8

    :cond_10
    move v6, v7

    :goto_8
    invoke-virtual {v10, v5, v6}, Landroid/graphics/Canvas;->scale(FF)V

    .line 386
    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->icon:Landroid/graphics/Bitmap;

    new-instance v5, Landroid/graphics/RectF;

    neg-float v6, v8

    neg-float v7, v11

    invoke-direct {v5, v6, v7, v8, v11}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v6, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v10, v3, v4, v5, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 387
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 388
    goto :goto_9

    :cond_11
    iget-boolean v11, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->enemy:Z

    if-eqz v11, :cond_13

    .line 389
    new-instance v11, Landroid/graphics/Path;

    invoke-direct {v11}, Landroid/graphics/Path;-><init>()V

    .line 390
    sub-float v13, v6, v7

    invoke-virtual {v11, v5, v13}, Landroid/graphics/Path;->moveTo(FF)V

    add-float v13, v5, v7

    invoke-virtual {v11, v13, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 391
    add-float v13, v6, v7

    invoke-virtual {v11, v5, v13}, Landroid/graphics/Path;->lineTo(FF)V

    sub-float/2addr v5, v7

    invoke-virtual {v11, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v11}, Landroid/graphics/Path;->close()V

    .line 392
    iget-object v5, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->paint:Landroid/graphics/Paint;

    invoke-static {v8, v15, v15}, Landroid/graphics/Color;->rgb(III)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v5, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->paint:Landroid/graphics/Paint;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->hp:I

    if-gez v3, :cond_12

    move/from16 v8, v17

    :cond_12
    invoke-virtual {v5, v8}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 393
    iget-object v3, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v10, v11, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 394
    goto :goto_9

    .line 395
    :cond_13
    iget-object v11, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v13, 0x40

    invoke-static {v8, v14, v13}, Landroid/graphics/Color;->rgb(III)I

    move-result v8

    invoke-virtual {v11, v8}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v8, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v10, v5, v6, v7, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 396
    iget-object v8, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->icon:Landroid/graphics/Bitmap;

    if-eqz v8, :cond_14

    .line 397
    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->icon:Landroid/graphics/Bitmap;

    new-instance v8, Landroid/graphics/RectF;

    sub-float v11, v5, v7

    sub-float v13, v6, v7

    add-float/2addr v5, v7

    add-float/2addr v6, v7

    invoke-direct {v8, v11, v13, v5, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v5, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v10, v3, v4, v8, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 401
    :cond_14
    :goto_9
    const/4 v11, 0x0

    goto/16 :goto_5

    .line 377
    :cond_15
    :goto_a
    const/4 v11, 0x0

    goto/16 :goto_5

    .line 402
    :cond_16
    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v8}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 403
    iget v0, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->panX:F

    iget-object v1, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->position:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->x:F

    iget v2, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->scale:F

    mul-float/2addr v1, v2

    add-float v4, v0, v1

    iget v0, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->panY:F

    iget-object v1, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->position:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->y:F

    iget v2, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->scale:F

    mul-float/2addr v1, v2

    add-float v5, v0, v1

    .line 404
    iget-object v2, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->gameId:Ljava/lang/String;

    .line 405
    iget-boolean v0, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->harmony:Z

    const/4 v11, 0x2

    const/4 v13, 0x1

    if-eqz v0, :cond_19

    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->position:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->character:I

    if-ne v0, v13, :cond_17

    const-string v0, "simon"

    :goto_b
    move-object v3, v0

    goto :goto_d

    :cond_17
    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->position:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->character:I

    if-ne v0, v11, :cond_18

    const-string v0, "maxim"

    goto :goto_b

    :cond_18
    const-string v0, "juste"

    goto :goto_b

    .line 406
    :cond_19
    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->position:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;

    iget-boolean v0, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->julius:Z

    if-eqz v0, :cond_1a

    const-string v0, "julius"

    goto :goto_c

    :cond_1a
    const-string v0, "soma"

    :goto_c
    move-object v3, v0

    :goto_d
    iget v6, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->scale:F

    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->position:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;

    iget-boolean v7, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->flipX:Z

    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->position:Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;

    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvCoordinates$Frame;->flipY:Z

    .line 404
    move-object/from16 v0, p1

    move/from16 v17, v1

    move-object/from16 v1, p0

    move v13, v8

    move/from16 v8, v17

    invoke-static/range {v0 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/CastlevaniaPlayerMarker;->draw(Landroid/graphics/Canvas;Landroid/view/View;Ljava/lang/String;Ljava/lang/String;FFFZZ)V

    .line 407
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 408
    nop

    .line 409
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->displayedMarkers()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v6, 0x0

    :goto_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;

    .line 410
    iget-boolean v3, v2, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->enemy:Z

    if-eqz v3, :cond_1b

    add-int/lit8 v6, v6, 0x1

    goto :goto_f

    .line 411
    :cond_1b
    invoke-direct {v9, v2}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->available(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;)Z

    move-result v2

    if-eqz v2, :cond_1c

    add-int/lit8 v1, v1, 0x1

    .line 412
    :cond_1c
    :goto_f
    goto :goto_e

    .line 413
    :cond_1d
    const/high16 v0, 0x42080000    # 34.0f

    mul-float/2addr v0, v12

    const/high16 v2, 0x43040000    # 132.0f

    mul-float/2addr v2, v12

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->getWidth()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x42100000    # 36.0f

    mul-float/2addr v4, v12

    sub-float/2addr v3, v4

    const v4, 0x3e947ae1    # 0.29f

    mul-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 414
    iget-object v3, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->itemToggle:Landroid/graphics/RectF;

    const/high16 v4, 0x41200000    # 10.0f

    mul-float/2addr v4, v12

    add-float v5, v4, v2

    add-float/2addr v0, v4

    invoke-virtual {v3, v4, v4, v5, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 415
    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->enemyToggle:Landroid/graphics/RectF;

    iget-object v3, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->itemToggle:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    const/high16 v4, 0x41000000    # 8.0f

    mul-float/2addr v4, v12

    add-float/2addr v3, v4

    iget-object v5, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->itemToggle:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->top:F

    iget-object v7, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->itemToggle:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->right:F

    add-float/2addr v7, v4

    add-float/2addr v7, v2

    iget-object v2, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->itemToggle:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v0, v3, v5, v7, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 417
    iget-object v2, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->itemToggle:Landroid/graphics/RectF;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Items "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-boolean v4, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->showItems:Z

    const/16 v0, 0x40

    invoke-static {v13, v14, v0}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->drawToggle(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;ZI)V

    .line 418
    iget-object v2, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->enemyToggle:Landroid/graphics/RectF;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->enemyMode:I

    if-ne v1, v11, :cond_1e

    const-string v1, "Enemy spawns "

    goto :goto_10

    :cond_1e
    const-string v1, "Enemies "

    :goto_10
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget v0, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->enemyMode:I

    if-eqz v0, :cond_1f

    const/4 v4, 0x1

    goto :goto_11

    :cond_1f
    const/4 v4, 0x0

    :goto_11
    invoke-static {v13, v15, v15}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->drawToggle(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;ZI)V

    .line 419
    invoke-direct {v9, v10, v12}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->drawEnemyStatus(Landroid/graphics/Canvas;F)V

    .line 420
    return-void

    .line 335
    :cond_20
    :goto_12
    iget-boolean v0, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->embedded:Z

    if-nez v0, :cond_21

    .line 336
    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->paint:Landroid/graphics/Paint;

    const v2, -0x333334

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    const/high16 v3, 0x41900000    # 18.0f

    mul-float/2addr v2, v3

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 337
    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v1

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v1

    iget-object v1, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->paint:Landroid/graphics/Paint;

    const-string v3, "Waiting for a walkable area..."

    invoke-virtual {v10, v3, v0, v2, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 339
    :cond_21
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 329
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 330
    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->following:Z

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->defaultScale()F

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->scale:F

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->centerPlayer()V

    .line 331
    :cond_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 503
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->gestures:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    const/4 p1, 0x1

    return p1
.end method

.method public performClick()Z
    .locals 1

    .line 505
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    const/4 v0, 0x1

    return v0
.end method

.method public setHudEmbedded(Z)V
    .locals 0

    .line 532
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;->embedded:Z

    return-void
.end method
