.class public final Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;
.super Landroid/view/View;
.source "Legacy2TrackingView.java"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;,
        Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Area;,
        Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DoorImage;,
        Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;,
        Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;,
        Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Update;
    }
.end annotation


# static fields
.field private static final BASE:Ljava/lang/String; = "games/dragon_ball_z_legacy_of_goku_ii/"


# instance fields
.field private volatile active:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;

.field private actors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;",
            ">;"
        }
    .end annotation
.end field

.field private area:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Area;

.field private detected:Z

.field private embedded:Z

.field private following:Z

.field private final gestures:Landroid/view/GestureDetector;

.field private map:Landroid/graphics/Bitmap;

.field private message:Ljava/lang/String;

.field private final paint:Landroid/graphics/Paint;

.field private panX:F

.field private panY:F

.field private final pinch:Landroid/view/ScaleGestureDetector;

.field private state:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;

.field private zoom:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 52
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 39
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->paint:Landroid/graphics/Paint;

    .line 43
    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->following:Z

    .line 47
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->actors:Ljava/util/List;

    .line 48
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->zoom:F

    .line 49
    const-string v0, "Waiting for gameplay"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->message:Ljava/lang/String;

    .line 53
    const/16 v0, 0xf

    const/16 v1, 0x17

    const/4 v2, 0x2

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->setBackgroundColor(I)V

    .line 54
    new-instance v0, Landroid/view/ScaleGestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$1;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    .line 64
    new-instance v0, Landroid/view/GestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$2;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$2;-><init>(Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->gestures:Landroid/view/GestureDetector;

    .line 74
    return-void
.end method

.method static synthetic access$000(Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;)F
    .locals 0

    .line 37
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->scale()F

    move-result p0

    return p0
.end method

.method static synthetic access$100(Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;)F
    .locals 0

    .line 37
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->zoom:F

    return p0
.end method

.method static synthetic access$102(Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;F)F
    .locals 0

    .line 37
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->zoom:F

    return p1
.end method

.method static synthetic access$200(Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;)F
    .locals 0

    .line 37
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->panX:F

    return p0
.end method

.method static synthetic access$202(Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;F)F
    .locals 0

    .line 37
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->panX:F

    return p1
.end method

.method static synthetic access$224(Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;F)F
    .locals 1

    .line 37
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->panX:F

    sub-float/2addr v0, p1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->panX:F

    return v0
.end method

.method static synthetic access$300(Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;)F
    .locals 0

    .line 37
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->panY:F

    return p0
.end method

.method static synthetic access$302(Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;F)F
    .locals 0

    .line 37
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->panY:F

    return p1
.end method

.method static synthetic access$324(Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;F)F
    .locals 1

    .line 37
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->panY:F

    sub-float/2addr v0, p1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->panY:F

    return v0
.end method

.method static synthetic access$402(Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;Z)Z
    .locals 0

    .line 37
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->following:Z

    return p1
.end method

.method static synthetic access$500(Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;)Landroid/view/ScaleGestureDetector;
    .locals 0

    .line 37
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    return-object p0
.end method

.method static synthetic access$600(Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->center()V

    return-void
.end method

.method private apply(Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Area;Landroid/graphics/Bitmap;Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;",
            "Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Area;",
            "Landroid/graphics/Bitmap;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;",
            ">;)V"
        }
    .end annotation

    .line 171
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->state:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->state:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;

    iget-wide v2, v0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;->map:J

    iget-wide v4, p1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;->map:J

    cmp-long v0, v2, v4

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->state:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;->x:F

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;->x:F

    cmpl-float v0, v0, v2

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->state:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;->y:F

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;->y:F

    cmpl-float v0, v0, v2

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v1

    .line 173
    :goto_1
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->area:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Area;

    if-eq v2, p2, :cond_2

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->area:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Area;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->map:Landroid/graphics/Bitmap;

    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->following:Z

    .line 174
    :cond_2
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->state:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->actors:Ljava/util/List;

    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->detected:Z

    const-string p1, "Live"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->message:Ljava/lang/String;

    .line 175
    if-eqz v0, :cond_3

    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->following:Z

    .line 176
    :cond_3
    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->following:Z

    if-eqz p1, :cond_4

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->center()V

    .line 177
    :cond_4
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->invalidate()V

    .line 178
    return-void
.end method

.method private bitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 109
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "games/dragon_ball_z_legacy_of_goku_ii/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    .line 110
    :try_start_0
    invoke-static {p1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 111
    if-eqz v0, :cond_1

    .line 112
    nop

    .line 113
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 112
    :cond_0
    return-object v0

    .line 111
    :cond_1
    :try_start_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Invalid game artwork"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 109
    :catchall_0
    move-exception v0

    if-eqz p1, :cond_2

    :try_start_2
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_0
    throw v0
.end method

.method private center()V
    .locals 7

    .line 183
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->area:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Area;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->state:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 184
    :cond_0
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->scale()F

    move-result v0

    .line 185
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->zoom:F

    const v2, 0x3f8020c5    # 1.001f

    cmpg-float v1, v1, v2

    const/high16 v2, 0x40000000    # 2.0f

    if-gtz v1, :cond_1

    .line 186
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->area:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Area;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Area;->width:I

    int-to-float v3, v3

    mul-float/2addr v3, v0

    sub-float/2addr v1, v3

    div-float/2addr v1, v2

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->panX:F

    .line 187
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->area:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Area;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Area;->height:I

    int-to-float v3, v3

    mul-float/2addr v3, v0

    sub-float/2addr v1, v3

    div-float/2addr v1, v2

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->panY:F

    goto :goto_0

    .line 189
    :cond_1
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->state:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;->x:F

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->state:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;->y:F

    .line 190
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->actors:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;

    iget-object v6, v5, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;->actor:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;

    iget-boolean v6, v6, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;->player:Z

    if-eqz v6, :cond_2

    .line 191
    iget-object v4, v5, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;->x:I

    int-to-float v4, v4

    iget-object v6, v5, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;

    iget v6, v6, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;->width:I

    int-to-float v6, v6

    div-float/2addr v6, v2

    add-float/2addr v4, v6

    add-float/2addr v1, v4

    iget-object v4, v5, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;->y:I

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;->height:I

    add-int/2addr v4, v5

    int-to-float v4, v4

    add-float/2addr v3, v4

    .line 193
    :cond_3
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->getWidth()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v2

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->area:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Area;

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Area;->x:I

    int-to-float v5, v5

    sub-float/2addr v1, v5

    mul-float/2addr v1, v0

    sub-float/2addr v4, v1

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->panX:F

    .line 194
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->area:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Area;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Area;->y:I

    int-to-float v2, v2

    sub-float/2addr v3, v2

    mul-float/2addr v3, v0

    sub-float/2addr v1, v3

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->panY:F

    .line 196
    :goto_0
    return-void

    .line 183
    :cond_4
    :goto_1
    return-void
.end method

.method private static doorBitmap([B[I)Landroid/graphics/Bitmap;
    .locals 7

    .line 163
    const/16 v0, 0x200

    new-array v0, v0, [I

    .line 164
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/16 v3, 0x10

    const/16 v4, 0x20

    if-ge v2, v3, :cond_2

    move v3, v1

    :goto_1
    if-ge v3, v4, :cond_1

    .line 165
    div-int/lit8 v5, v2, 0x8

    mul-int/lit8 v5, v5, 0x4

    div-int/lit8 v6, v3, 0x8

    add-int/2addr v5, v6

    mul-int/lit8 v5, v5, 0x40

    rem-int/lit8 v6, v2, 0x8

    mul-int/lit8 v6, v6, 0x8

    add-int/2addr v5, v6

    rem-int/lit8 v6, v3, 0x8

    add-int/2addr v5, v6

    aget-byte v5, p0, v5

    and-int/lit16 v5, v5, 0xff

    .line 166
    mul-int/lit8 v6, v2, 0x20

    add-int/2addr v6, v3

    if-nez v5, :cond_0

    move v5, v1

    goto :goto_2

    :cond_0
    aget v5, p1, v5

    :goto_2
    aput v5, v0, v6

    .line 164
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 168
    :cond_2
    sget-object p0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v4, v3, p0}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method private dp(F)F
    .locals 1

    .line 179
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    return p1
.end method

.method private enemyCount()I
    .locals 3

    .line 241
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->state:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;->actors:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;->hp:I

    if-lez v2, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method private fit()F
    .locals 3

    .line 180
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->area:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Area;

    if-nez v0, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->area:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Area;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Area;->width:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->area:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Area;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Area;->height:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const v1, 0x3ca3d70a    # 0.02f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    :goto_0
    return v0
.end method

.method private healthBounds(Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;)Landroid/graphics/RectF;
    .locals 5

    .line 235
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->scale()F

    move-result v0

    .line 236
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->panX:F

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;->actor:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;->x:F

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;->x:I

    int-to-float v3, v3

    add-float/2addr v2, v3

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;->width:I

    int-to-float v3, v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    add-float/2addr v2, v3

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->area:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Area;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Area;->x:I

    int-to-float v3, v3

    sub-float/2addr v2, v3

    mul-float/2addr v2, v0

    add-float/2addr v1, v2

    .line 237
    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->panY:F

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;->actor:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;->y:F

    iget-object v4, p1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;->y:I

    int-to-float v4, v4

    add-float/2addr v3, v4

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;->visibleTop:I

    int-to-float p1, p1

    add-float/2addr v3, p1

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->area:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Area;

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Area;->y:I

    int-to-float p1, p1

    sub-float/2addr v3, p1

    mul-float/2addr v3, v0

    add-float/2addr v2, v3

    const/high16 p1, 0x40e00000    # 7.0f

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->dp(F)F

    move-result p1

    sub-float/2addr v2, p1

    .line 238
    new-instance p1, Landroid/graphics/RectF;

    const/high16 v0, 0x41800000    # 16.0f

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->dp(F)F

    move-result v3

    sub-float v3, v1, v3

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->dp(F)F

    move-result v0

    add-float/2addr v1, v0

    const/high16 v0, 0x40800000    # 4.0f

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->dp(F)F

    move-result v0

    add-float/2addr v0, v2

    invoke-direct {p1, v3, v2, v1, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object p1
.end method

.method private itemCount()I
    .locals 3

    .line 240
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->actors:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;

    iget-boolean v2, v2, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;->item:Z

    if-eqz v2, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method private json(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 76
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "games/dragon_ball_z_legacy_of_goku_ii/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    .line 77
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 78
    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 79
    :goto_0
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 80
    :cond_0
    new-instance v1, Lorg/json/JSONObject;

    const-string v2, "UTF-8"

    invoke-virtual {v0, v2}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 81
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 80
    :cond_1
    return-object v1

    .line 76
    :catchall_0
    move-exception v0

    if-eqz p1, :cond_2

    :try_start_1
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    throw v0
.end method

.method static synthetic lambda$poll$4(Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;)D
    .locals 2

    .line 151
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;->actor:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;->depth:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;->actor:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;->y:F

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;->y:I

    int-to-float v1, v1

    add-float/2addr v0, v1

    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;

    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;->height:I

    int-to-float p0, p0

    add-float/2addr v0, p0

    float-to-double v0, v0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;->actor:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;

    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;->depth:F

    float-to-double v0, p0

    :goto_0
    return-wide v0
.end method

.method private poll(Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;)V
    .locals 9

    .line 120
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;

    if-eq v0, p1, :cond_0

    return-void

    .line 121
    :cond_0
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->read()Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;

    move-result-object v0

    .line 122
    if-nez v0, :cond_1

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->isPaused()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-wide v1, p1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;->lastValid:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-eqz v1, :cond_1

    .line 123
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->post(Ljava/lang/Runnable;)Z

    .line 124
    return-void

    .line 126
    :cond_1
    if-nez v0, :cond_2

    const/4 v1, 0x0

    goto :goto_0

    :cond_2
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;->maps:Ljava/util/Map;

    iget-wide v2, v0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;->map:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Area;

    .line 127
    :goto_0
    if-eqz v1, :cond_e

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;->frames:Ljava/util/Map;

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;

    iget-wide v3, v3, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;->frame:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    goto/16 :goto_4

    .line 129
    :cond_3
    :try_start_0
    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;->loaded:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Area;

    if-eq v2, v1, :cond_5

    .line 130
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Area;->file:Ljava/lang/String;

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->bitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;->map:Landroid/graphics/Bitmap;

    .line 131
    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Area;->width:I

    if-ne v2, v3, :cond_4

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Area;->height:I

    if-ne v2, v3, :cond_4

    .line 132
    iput-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;->loaded:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Area;

    goto :goto_1

    .line 131
    :cond_4
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Invalid map dimensions"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 134
    :cond_5
    :goto_1
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 135
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;->actors:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;

    .line 136
    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Area;->circles:Ljava/util/Set;

    iget-wide v6, v4, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;->frame:J

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    goto :goto_2

    .line 137
    :cond_6
    iget-object v5, v4, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;->graphics:[B

    if-eqz v5, :cond_9

    .line 138
    iget-object v5, p1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;->doors:Ljava/util/Map;

    iget-wide v6, v4, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;->frame:J

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DoorImage;

    .line 139
    if-eqz v5, :cond_7

    iget-object v6, v5, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DoorImage;->graphics:[B

    iget-object v7, v4, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;->graphics:[B

    invoke-static {v6, v7}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v6

    if-nez v6, :cond_8

    .line 140
    :cond_7
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DoorImage;

    iget-object v6, v4, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;->graphics:[B

    iget-object v7, v4, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;->graphics:[B

    iget-object v8, p1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;->palette:[I

    invoke-static {v7, v8}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->doorBitmap([B[I)Landroid/graphics/Bitmap;

    move-result-object v7

    invoke-direct {v5, v6, v7}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DoorImage;-><init>([BLandroid/graphics/Bitmap;)V

    iget-object v6, p1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;->doors:Ljava/util/Map;

    iget-wide v7, v4, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;->frame:J

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-interface {v6, v7, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 142
    :cond_8
    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;

    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;

    invoke-direct {v7}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;-><init>()V

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DoorImage;->image:Landroid/graphics/Bitmap;

    invoke-direct {v6, v4, v7, v5}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;-><init>(Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;Landroid/graphics/Bitmap;)V

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 143
    goto :goto_2

    .line 145
    :cond_9
    iget-object v5, p1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;->frames:Ljava/util/Map;

    iget-wide v6, v4, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;->frame:J

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;

    .line 146
    if-nez v5, :cond_a

    goto :goto_2

    .line 147
    :cond_a
    iget-object v6, p1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;->cache:Ljava/util/Map;

    iget-object v7, v5, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;->file:Ljava/lang/String;

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/graphics/Bitmap;

    .line 148
    if-nez v6, :cond_b

    iget-object v6, v5, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;->file:Ljava/lang/String;

    invoke-direct {p0, v6}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->bitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v6

    iget-object v7, p1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;->cache:Ljava/util/Map;

    iget-object v8, v5, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;->file:Ljava/lang/String;

    invoke-interface {v7, v8, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 149
    :cond_b
    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;

    invoke-direct {v7, v4, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;-><init>(Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;Landroid/graphics/Bitmap;)V

    invoke-interface {v2, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 150
    goto/16 :goto_2

    .line 151
    :cond_c
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$$ExternalSyntheticLambda1;

    invoke-direct {v3}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {v3}, Ljava/util/Comparator;->comparingDouble(Ljava/util/function/ToDoubleFunction;)Ljava/util/Comparator;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 152
    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;->map:Landroid/graphics/Bitmap;

    .line 153
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    iput-wide v4, p1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;->lastValid:J

    .line 154
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Update;

    invoke-direct {v4, v0, v1, v3, v2}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Update;-><init>(Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Area;Landroid/graphics/Bitmap;Ljava/util/List;)V

    iput-object v4, p1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Update;

    .line 155
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;->queued:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_d

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$$ExternalSyntheticLambda2;-><init>(Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->postOnAnimation(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 160
    :cond_d
    goto :goto_3

    :catch_0
    move-exception v0

    const-string v0, "Map artwork unavailable"

    invoke-direct {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->waiting(Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;Ljava/lang/String;)V

    .line 161
    :goto_3
    return-void

    .line 127
    :cond_e
    :goto_4
    const-string v0, "Waiting for gameplay"

    invoke-direct {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->waiting(Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;Ljava/lang/String;)V

    return-void
.end method

.method private scale()F
    .locals 2

    .line 181
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->fit()F

    move-result v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->zoom:F

    mul-float/2addr v0, v1

    return v0
.end method

.method private waiting(Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;Ljava/lang/String;)V
    .locals 4

    .line 116
    iget-wide v0, p1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;->lastValid:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;->lastValid:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x1f4

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    return-void

    .line 117
    :cond_0
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$$ExternalSyntheticLambda4;-><init>(Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->post(Ljava/lang/Runnable;)Z

    .line 118
    return-void
.end method


# virtual methods
.method public hasDetectedGame()Z
    .locals 1

    .line 245
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->detected:Z

    return v0
.end method

.method public hudTelemetry()Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;
    .locals 8

    .line 249
    new-instance v6, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->message:Ljava/lang/String;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->state:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;

    const-string v2, ""

    if-nez v0, :cond_0

    move-object v3, v2

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->state:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;

    iget-boolean v0, v0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;->world:Z

    if-eqz v0, :cond_1

    const-string v0, "World map"

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Items "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->itemCount()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "  \u00b7  Enemies "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->enemyCount()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    move-object v3, v0

    .line 250
    :goto_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->state:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;

    if-nez v0, :cond_2

    move-object v4, v2

    goto :goto_2

    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "X "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->state:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;->x:F

    float-to-int v2, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "  Y "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->state:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;->y:F

    float-to-int v2, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v4, v0

    :goto_2
    const/4 v0, 0x0

    new-array v5, v0, [Z

    .line 251
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v7

    move-object v0, v6

    move-object v2, v3

    move-object v3, v4

    move-object v4, v5

    move-object v5, v7

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[ZLjava/util/List;)V

    .line 249
    return-object v6
.end method

.method synthetic lambda$onAttachedToWindow$0$com-chimeragaming-pixelnavigator-games-legacy2-Legacy2TrackingView(Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;)V
    .locals 0

    .line 104
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->poll(Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;)V

    return-void
.end method

.method synthetic lambda$onAttachedToWindow$1$com-chimeragaming-pixelnavigator-games-legacy2-Legacy2TrackingView(Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;)V
    .locals 9

    .line 88
    :try_start_0
    const-string v0, "maps/catalog.json"

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->json(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "maps"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 89
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_0

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Area;

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Area;-><init>(Lorg/json/JSONObject;)V

    iget-object v4, p1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;->maps:Ljava/util/Map;

    iget-wide v5, v3, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Area;->pointer:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v4, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 90
    :cond_0
    const-string v0, "sprites/catalog.json"

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->json(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 91
    const-string v2, "palette"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 92
    move v3, v1

    :goto_1
    const/16 v4, 0x100

    if-ge v3, v4, :cond_1

    iget-object v4, p1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;->palette:[I

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->getLong(I)J

    move-result-wide v5

    long-to-int v5, v5

    aput v5, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 93
    :cond_1
    const-string v2, "frames"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 94
    invoke-virtual {v2}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v3

    .line 95
    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/16 v5, 0x10

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    iget-object v6, p1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;->frames:Ljava/util/Map;

    invoke-static {v4, v5}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-direct {v7, v4}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;-><init>(Lorg/json/JSONObject;)V

    invoke-interface {v6, v5, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    .line 96
    :cond_2
    const-string v2, "objects"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v2}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v3

    .line 97
    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    iget-object v6, p1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;->frames:Ljava/util/Map;

    invoke-static {v4, v5}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-direct {v8, v4}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;-><init>(Lorg/json/JSONObject;)V

    invoke-interface {v6, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    .line 98
    :cond_3
    const-string v2, "pickups"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v2

    .line 99
    :goto_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    iget-object v4, p1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;->frames:Ljava/util/Map;

    invoke-static {v3, v5}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-direct {v7, v3}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;-><init>(Lorg/json/JSONObject;)V

    invoke-interface {v4, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4

    .line 100
    :cond_4
    const-string v0, "com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 101
    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;->client:Ljava/lang/Object;

    .line 102
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;

    if-eq v1, p1, :cond_5

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;->close()V

    return-void

    .line 103
    :cond_5
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;

    invoke-direct {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;-><init>(Ljava/lang/Object;)V

    iput-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;

    .line 104
    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$$ExternalSyntheticLambda5;

    invoke-direct {v3, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$$ExternalSyntheticLambda5;-><init>(Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;)V

    sget-object v8, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x8

    invoke-interface/range {v2 .. v8}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 105
    goto :goto_5

    :catch_0
    move-exception v0

    const-string v0, "Map package unavailable"

    invoke-direct {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->waiting(Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;Ljava/lang/String;)V

    .line 106
    :goto_5
    return-void
.end method

.method synthetic lambda$poll$3$com-chimeragaming-pixelnavigator-games-legacy2-Legacy2TrackingView(Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;)V
    .locals 1

    .line 123
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;

    if-ne v0, p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->state:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->detected:Z

    const-string p1, "Paused"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->invalidate()V

    :cond_0
    return-void
.end method

.method synthetic lambda$poll$5$com-chimeragaming-pixelnavigator-games-legacy2-Legacy2TrackingView(Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;)V
    .locals 3

    .line 156
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Update;

    .line 157
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;->queued:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 158
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;

    if-ne v1, p1, :cond_0

    if-eqz v0, :cond_0

    iget-object p1, v0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Update;->area:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Area;

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Update;->map:Landroid/graphics/Bitmap;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Update;->actors:Ljava/util/List;

    invoke-direct {p0, p1, v1, v2, v0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->apply(Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Area;Landroid/graphics/Bitmap;Ljava/util/List;)V

    .line 159
    :cond_0
    return-void
.end method

.method synthetic lambda$waiting$2$com-chimeragaming-pixelnavigator-games-legacy2-Legacy2TrackingView(Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;Ljava/lang/String;)V
    .locals 1

    .line 117
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;

    if-ne v0, p1, :cond_0

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->detected:Z

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->state:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->actors:Ljava/util/List;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->invalidate()V

    :cond_0
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 3

    .line 84
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 85
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;-><init>(Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$1;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;

    .line 86
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, v0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$$ExternalSyntheticLambda3;-><init>(Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 107
    return-void
.end method

.method public onCompanionSettingsChanged()V
    .locals 0

    .line 247
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->invalidate()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 244
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Session;->close()V

    :cond_0
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 14

    .line 199
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 200
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->detected:Z

    const/high16 v1, 0x40000000    # 2.0f

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->map:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->state:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;

    if-nez v0, :cond_0

    goto/16 :goto_6

    .line 204
    :cond_0
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->scale()F

    move-result v0

    .line 205
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->paint:Landroid/graphics/Paint;

    const/16 v3, 0xff

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->paint:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 206
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->map:Landroid/graphics/Bitmap;

    new-instance v4, Landroid/graphics/RectF;

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->panX:F

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->panY:F

    iget v7, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->panX:F

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->area:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Area;

    iget v8, v8, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Area;->width:I

    int-to-float v8, v8

    mul-float/2addr v8, v0

    add-float/2addr v7, v8

    iget v8, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->panY:F

    iget-object v9, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->area:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Area;

    iget v9, v9, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Area;->height:I

    int-to-float v9, v9

    mul-float/2addr v9, v0

    add-float/2addr v8, v9

    invoke-direct {v4, v5, v6, v7, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->paint:Landroid/graphics/Paint;

    const/4 v6, 0x0

    invoke-virtual {p1, v2, v6, v4, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 207
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->state:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;

    iget-boolean v2, v2, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;->world:Z

    if-eqz v2, :cond_1

    const/high16 v2, 0x3f000000    # 0.5f

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->dp(F)F

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    goto :goto_0

    :cond_1
    move v2, v0

    .line 208
    :goto_0
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->actors:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/16 v7, 0xf5

    if-eqz v5, :cond_7

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;

    .line 210
    iget v8, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->panX:F

    iget-object v9, v5, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;->actor:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;

    iget v9, v9, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;->x:F

    iget-object v10, v5, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;

    iget v10, v10, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;->x:I

    int-to-float v10, v10

    add-float/2addr v9, v10

    iget-object v10, v5, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;

    iget v10, v10, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;->width:I

    int-to-float v10, v10

    div-float/2addr v10, v1

    add-float/2addr v9, v10

    iget-object v10, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->area:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Area;

    iget v10, v10, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Area;->x:I

    int-to-float v10, v10

    sub-float/2addr v9, v10

    mul-float/2addr v9, v0

    add-float/2addr v8, v9

    .line 211
    iget v9, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->panY:F

    iget-object v10, v5, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;->actor:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;

    iget v10, v10, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;->y:F

    iget-object v11, v5, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;

    iget v11, v11, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;->y:I

    int-to-float v11, v11

    add-float/2addr v10, v11

    iget-object v11, v5, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;

    iget v11, v11, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;->height:I

    int-to-float v11, v11

    add-float/2addr v10, v11

    iget-object v11, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->area:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Area;

    iget v11, v11, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Area;->y:I

    int-to-float v11, v11

    sub-float/2addr v10, v11

    mul-float/2addr v10, v0

    add-float/2addr v9, v10

    .line 212
    iget-object v10, v5, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;->actor:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;

    iget-boolean v10, v10, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;->player:Z

    if-nez v10, :cond_2

    iget-object v10, v5, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;

    iget-boolean v10, v10, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;->item:Z

    if-eqz v10, :cond_6

    .line 213
    :cond_2
    iget-object v10, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->paint:Landroid/graphics/Paint;

    iget-object v11, v5, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;->actor:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;

    iget-boolean v11, v11, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;->player:Z

    if-eqz v11, :cond_3

    const/16 v11, 0x56

    const/16 v12, 0xe0

    invoke-static {v11, v12, v7}, Landroid/graphics/Color;->rgb(III)I

    move-result v7

    goto :goto_2

    :cond_3
    const/16 v7, 0xd2

    const/16 v11, 0x46

    invoke-static {v3, v7, v11}, Landroid/graphics/Color;->rgb(III)I

    move-result v7

    :goto_2
    invoke-virtual {v10, v7}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->paint:Landroid/graphics/Paint;

    sget-object v10, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v10}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v10, 0x3fc00000    # 1.5f

    invoke-direct {p0, v10}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->dp(F)F

    move-result v10

    invoke-virtual {v7, v10}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 214
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v10

    long-to-double v10, v10

    const-wide v12, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v10, v12

    const-wide v12, 0x407c200000000000L    # 450.0

    div-double/2addr v10, v12

    invoke-static {v10, v11}, Ljava/lang/Math;->sin(D)D

    move-result-wide v10

    const-wide/high16 v12, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v10, v12

    add-double/2addr v10, v12

    double-to-float v7, v10

    .line 215
    iget-object v10, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v11, 0x42c80000    # 100.0f

    mul-float/2addr v11, v7

    const/high16 v12, 0x42b40000    # 90.0f

    add-float/2addr v11, v12

    float-to-int v11, v11

    invoke-virtual {v10, v11}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 216
    iget-object v10, v5, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;->actor:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;

    iget-boolean v10, v10, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;->player:Z

    const/high16 v11, 0x40400000    # 3.0f

    if-eqz v10, :cond_4

    const/high16 v10, 0x41100000    # 9.0f

    mul-float/2addr v7, v11

    add-float/2addr v7, v10

    invoke-direct {p0, v7}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->dp(F)F

    move-result v7

    goto :goto_3

    :cond_4
    const/high16 v10, 0x41000000    # 8.0f

    invoke-direct {p0, v10}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->dp(F)F

    move-result v10

    iget-object v12, v5, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;

    iget v12, v12, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;->width:I

    iget-object v13, v5, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;

    iget v13, v13, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;->height:I

    invoke-static {v12, v13}, Ljava/lang/Math;->max(II)I

    move-result v12

    int-to-float v12, v12

    mul-float/2addr v12, v2

    div-float/2addr v12, v1

    invoke-static {v10, v12}, Ljava/lang/Math;->max(FF)F

    move-result v10

    mul-float/2addr v7, v11

    add-float/2addr v7, v1

    invoke-direct {p0, v7}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->dp(F)F

    move-result v7

    add-float/2addr v7, v10

    .line 217
    :goto_3
    iget-object v10, v5, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;->actor:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;

    iget-boolean v10, v10, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;->player:Z

    if-eqz v10, :cond_5

    move v10, v9

    goto :goto_4

    :cond_5
    iget-object v10, v5, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;

    iget v10, v10, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;->height:I

    int-to-float v10, v10

    mul-float/2addr v10, v2

    div-float/2addr v10, v1

    sub-float v10, v9, v10

    :goto_4
    iget-object v11, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v8, v10, v7, v11}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 218
    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->paint:Landroid/graphics/Paint;

    sget-object v10, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v10}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 220
    :cond_6
    iget-object v7, v5, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;

    iget v7, v7, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;->width:I

    int-to-float v7, v7

    mul-float/2addr v7, v2

    div-float/2addr v7, v1

    sub-float/2addr v8, v7

    iget-object v7, v5, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;

    iget v7, v7, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;->height:I

    int-to-float v7, v7

    mul-float/2addr v7, v2

    sub-float/2addr v9, v7

    .line 221
    iget-object v7, v5, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;->image:Landroid/graphics/Bitmap;

    new-instance v10, Landroid/graphics/RectF;

    iget-object v11, v5, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;

    iget v11, v11, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;->width:I

    int-to-float v11, v11

    mul-float/2addr v11, v2

    add-float/2addr v11, v8

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$Art;->height:I

    int-to-float v5, v5

    mul-float/2addr v5, v2

    add-float/2addr v5, v9

    invoke-direct {v10, v8, v9, v11, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v7, v6, v10, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 222
    goto/16 :goto_1

    .line 225
    :cond_7
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->actors:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_8
    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;

    .line 226
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;->actor:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;

    iget-boolean v2, v2, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;->player:Z

    if-nez v2, :cond_8

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;->actor:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;->hp:I

    if-lez v2, :cond_8

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;->actor:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;->maxHp:I

    if-gtz v2, :cond_9

    goto :goto_5

    .line 227
    :cond_9
    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->healthBounds(Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;)Landroid/graphics/RectF;

    move-result-object v2

    .line 228
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->paint:Landroid/graphics/Paint;

    const/16 v4, 0x10

    const/16 v5, 0xc

    invoke-static {v5, v5, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget v3, v2, Landroid/graphics/RectF;->left:F

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->dp(F)F

    move-result v5

    sub-float v9, v3, v5

    iget v3, v2, Landroid/graphics/RectF;->top:F

    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->dp(F)F

    move-result v5

    sub-float v10, v3, v5

    iget v3, v2, Landroid/graphics/RectF;->right:F

    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->dp(F)F

    move-result v5

    add-float v11, v3, v5

    iget v3, v2, Landroid/graphics/RectF;->bottom:F

    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->dp(F)F

    move-result v4

    add-float v12, v3, v4

    iget-object v13, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->paint:Landroid/graphics/Paint;

    move-object v8, p1

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 229
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->paint:Landroid/graphics/Paint;

    const/16 v4, 0x1f

    const/16 v5, 0x1e

    const/16 v6, 0x4f

    invoke-static {v6, v4, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 230
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->paint:Landroid/graphics/Paint;

    const/16 v4, 0x4a

    const/16 v5, 0x35

    invoke-static {v7, v4, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 231
    iget v9, v2, Landroid/graphics/RectF;->left:F

    iget v10, v2, Landroid/graphics/RectF;->top:F

    iget v3, v2, Landroid/graphics/RectF;->left:F

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v4

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;->actor:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;->hp:I

    int-to-float v5, v5

    mul-float/2addr v4, v5

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView$DrawActor;->actor:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;->maxHp:I

    int-to-float v1, v1

    div-float/2addr v4, v1

    add-float v11, v3, v4

    iget v12, v2, Landroid/graphics/RectF;->bottom:F

    iget-object v13, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 232
    goto/16 :goto_5

    .line 233
    :cond_a
    return-void

    .line 201
    :cond_b
    :goto_6
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->embedded:Z

    if-nez v0, :cond_c

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->paint:Landroid/graphics/Paint;

    const v2, -0x333334

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x41900000    # 18.0f

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->dp(F)F

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v3, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 202
    :cond_c
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 197
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->following:Z

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->center()V

    :cond_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 242
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->gestures:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->performClick()Z

    :cond_0
    return v0
.end method

.method public performClick()Z
    .locals 1

    .line 243
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    const/4 v0, 0x1

    return v0
.end method

.method public setHudEmbedded(Z)V
    .locals 0

    .line 246
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2TrackingView;->embedded:Z

    return-void
.end method
