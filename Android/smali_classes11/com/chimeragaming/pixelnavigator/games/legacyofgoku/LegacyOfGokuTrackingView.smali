.class public final Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;
.super Landroid/view/View;
.source "LegacyOfGokuTrackingView.java"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;,
        Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Area;,
        Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;,
        Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;,
        Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Update;
    }
.end annotation


# static fields
.field private static final BASE:Ljava/lang/String; = "games/dragon_ball_z_legacy_of_goku/"


# instance fields
.field private volatile active:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;

.field private actors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;",
            ">;"
        }
    .end annotation
.end field

.field private area:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Area;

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

.field private state:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Snapshot;

.field private zoom:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 49
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 36
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->paint:Landroid/graphics/Paint;

    .line 40
    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->following:Z

    .line 44
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->actors:Ljava/util/List;

    .line 45
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->zoom:F

    .line 46
    const-string v0, "Waiting for gameplay"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->message:Ljava/lang/String;

    .line 50
    const/16 v0, 0xf

    const/16 v1, 0x17

    const/4 v2, 0x2

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->setBackgroundColor(I)V

    .line 51
    new-instance v0, Landroid/view/ScaleGestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$1;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    .line 61
    new-instance v0, Landroid/view/GestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$2;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$2;-><init>(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->gestures:Landroid/view/GestureDetector;

    .line 71
    return-void
.end method

.method static synthetic access$000(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;)F
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->scale()F

    move-result p0

    return p0
.end method

.method static synthetic access$100(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;)F
    .locals 0

    .line 34
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->zoom:F

    return p0
.end method

.method static synthetic access$102(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;F)F
    .locals 0

    .line 34
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->zoom:F

    return p1
.end method

.method static synthetic access$200(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;)F
    .locals 0

    .line 34
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->panX:F

    return p0
.end method

.method static synthetic access$202(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;F)F
    .locals 0

    .line 34
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->panX:F

    return p1
.end method

.method static synthetic access$224(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;F)F
    .locals 1

    .line 34
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->panX:F

    sub-float/2addr v0, p1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->panX:F

    return v0
.end method

.method static synthetic access$300(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;)F
    .locals 0

    .line 34
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->panY:F

    return p0
.end method

.method static synthetic access$302(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;F)F
    .locals 0

    .line 34
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->panY:F

    return p1
.end method

.method static synthetic access$324(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;F)F
    .locals 1

    .line 34
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->panY:F

    sub-float/2addr v0, p1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->panY:F

    return v0
.end method

.method static synthetic access$402(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;Z)Z
    .locals 0

    .line 34
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->following:Z

    return p1
.end method

.method static synthetic access$500(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;)Landroid/view/ScaleGestureDetector;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    return-object p0
.end method

.method static synthetic access$600(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->center()V

    return-void
.end method

.method private apply(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Snapshot;Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Area;Landroid/graphics/Bitmap;Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Snapshot;",
            "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Area;",
            "Landroid/graphics/Bitmap;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;",
            ">;)V"
        }
    .end annotation

    .line 168
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->state:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Snapshot;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->state:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Snapshot;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Snapshot;->map:I

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Snapshot;->map:I

    if-ne v0, v2, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->state:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Snapshot;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;->x:I

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;->x:I

    if-ne v0, v2, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->state:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Snapshot;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;->y:I

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;->y:I

    if-eq v0, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v1

    .line 170
    :goto_1
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->area:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Area;

    if-eq v2, p2, :cond_2

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->area:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Area;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->map:Landroid/graphics/Bitmap;

    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->following:Z

    .line 171
    :cond_2
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->state:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Snapshot;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->actors:Ljava/util/List;

    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->detected:Z

    const-string p1, "Live"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->message:Ljava/lang/String;

    .line 172
    if-eqz v0, :cond_3

    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->following:Z

    .line 173
    :cond_3
    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->following:Z

    if-eqz p1, :cond_4

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->center()V

    .line 174
    :cond_4
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->invalidate()V

    .line 175
    return-void
.end method

.method private static art(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;)Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;
    .locals 5

    .line 160
    iget-wide v0, p1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;->callback:J

    const-wide/32 v2, 0x8005d05

    cmp-long v0, v0, v2

    if-eqz v0, :cond_4

    iget-wide v0, p1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;->callback:J

    const-wide/32 v2, 0x800d03d

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    goto :goto_1

    .line 161
    :cond_0
    iget-wide v0, p1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;->callback:J

    const-wide/32 v2, 0x800689b

    cmp-long v0, v0, v2

    if-nez v0, :cond_1

    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;->effects:Ljava/util/Map;

    iget-wide v0, p1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;->table:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;

    return-object p0

    .line 162
    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;->tables:Ljava/util/Map;

    iget-wide v1, p1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;->table:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [J

    .line 163
    if-eqz v0, :cond_3

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;->direction:I

    const/4 v2, 0x3

    if-le v1, v2, :cond_2

    goto :goto_0

    .line 164
    :cond_2
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget-wide v2, p1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;->resource:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    iget v3, p1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;->direction:I

    aget-wide v3, v0, v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;->index:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {v2, v0, p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "%08x:%08x:%d"

    invoke-static {v1, v0, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 165
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;->frames:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;

    return-object p0

    .line 163
    :cond_3
    :goto_0
    const/4 p0, 0x0

    return-object p0

    .line 160
    :cond_4
    :goto_1
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;->props:Ljava/util/Map;

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;->type:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;

    return-object p0
.end method

.method private bitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 117
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    .line 118
    :try_start_0
    invoke-static {p1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 119
    if-eqz v0, :cond_1

    .line 120
    nop

    .line 121
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 120
    :cond_0
    return-object v0

    .line 119
    :cond_1
    :try_start_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Invalid game artwork"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 117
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

    .line 180
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->area:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Area;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->state:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Snapshot;

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 181
    :cond_0
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->scale()F

    move-result v0

    .line 182
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->zoom:F

    const v2, 0x3f8020c5    # 1.001f

    cmpg-float v1, v1, v2

    const/high16 v2, 0x40000000    # 2.0f

    if-gtz v1, :cond_1

    .line 183
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->area:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Area;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Area;->width:I

    int-to-float v3, v3

    mul-float/2addr v3, v0

    sub-float/2addr v1, v3

    div-float/2addr v1, v2

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->panX:F

    .line 184
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->area:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Area;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Area;->height:I

    int-to-float v3, v3

    mul-float/2addr v3, v0

    sub-float/2addr v1, v3

    div-float/2addr v1, v2

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->panY:F

    goto :goto_0

    .line 186
    :cond_1
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->state:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Snapshot;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;->x:I

    int-to-float v1, v1

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->state:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Snapshot;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;->y:I

    int-to-float v3, v3

    .line 187
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->actors:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;

    iget-object v6, v5, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;->actor:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;

    iget-boolean v6, v6, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;->player:Z

    if-eqz v6, :cond_2

    .line 188
    iget-object v4, v5, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;->x:I

    int-to-float v4, v4

    iget-object v6, v5, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;

    iget v6, v6, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;->width:I

    int-to-float v6, v6

    div-float/2addr v6, v2

    add-float/2addr v4, v6

    add-float/2addr v1, v4

    iget-object v4, v5, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;->y:I

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;->height:I

    add-int/2addr v4, v5

    int-to-float v4, v4

    add-float/2addr v3, v4

    .line 190
    :cond_3
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->getWidth()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v2

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->area:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Area;

    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v5, 0x0

    sub-float/2addr v1, v5

    mul-float/2addr v1, v0

    sub-float/2addr v4, v1

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->panX:F

    .line 191
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->area:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Area;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    sub-float/2addr v3, v5

    mul-float/2addr v3, v0

    sub-float/2addr v1, v3

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->panY:F

    .line 193
    :goto_0
    return-void

    .line 180
    :cond_4
    :goto_1
    return-void
.end method

.method private dp(F)F
    .locals 1

    .line 176
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    return p1
.end method

.method private enemyCount()I
    .locals 3

    .line 238
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->state:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Snapshot;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Snapshot;->actors:Ljava/util/List;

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

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;->hp:I

    if-lez v2, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method private fit()F
    .locals 3

    .line 177
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->area:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Area;

    if-nez v0, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->area:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Area;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Area;->width:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->area:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Area;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Area;->height:I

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

.method private healthBounds(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;)Landroid/graphics/RectF;
    .locals 5

    .line 232
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->scale()F

    move-result v0

    .line 233
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->panX:F

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;->actor:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;->x:I

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;->x:I

    add-int/2addr v2, v3

    int-to-float v2, v2

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;->width:I

    int-to-float v3, v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    add-float/2addr v2, v3

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->area:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Area;

    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v3, 0x0

    sub-float/2addr v2, v3

    mul-float/2addr v2, v0

    add-float/2addr v1, v2

    .line 234
    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->panY:F

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;->actor:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;->y:I

    iget-object v4, p1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;->y:I

    add-int/2addr v3, v4

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;->visibleTop:I

    add-int/2addr v3, p1

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->area:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Area;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x0

    int-to-float p1, v3

    mul-float/2addr p1, v0

    add-float/2addr v2, p1

    const/high16 p1, 0x40e00000    # 7.0f

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->dp(F)F

    move-result p1

    sub-float/2addr v2, p1

    .line 235
    new-instance p1, Landroid/graphics/RectF;

    const/high16 v0, 0x41800000    # 16.0f

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->dp(F)F

    move-result v3

    sub-float v3, v1, v3

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->dp(F)F

    move-result v0

    add-float/2addr v1, v0

    const/high16 v0, 0x40800000    # 4.0f

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->dp(F)F

    move-result v0

    add-float/2addr v0, v2

    invoke-direct {p1, v3, v2, v1, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object p1
.end method

.method private itemCount()I
    .locals 3

    .line 237
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->actors:Ljava/util/List;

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

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;

    iget-boolean v2, v2, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;->item:Z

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

    .line 82
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    .line 83
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 84
    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 85
    :goto_0
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 86
    :cond_0
    new-instance v1, Lorg/json/JSONObject;

    const-string v2, "UTF-8"

    invoke-virtual {v0, v2}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 87
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 86
    :cond_1
    return-object v1

    .line 82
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

.method static synthetic lambda$poll$3(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;)I
    .locals 2

    .line 148
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;->actor:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;->y:I

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;->y:I

    add-int/2addr v0, v1

    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;

    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;->height:I

    add-int/2addr v0, p0

    return v0
.end method

.method private open(Ljava/lang/String;)Ljava/io/InputStream;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 73
    const-string v0, "games/dragon_ball_z_legacy_of_goku/"

    :try_start_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->getContext()Landroid/content/Context;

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

    return-object p1

    :catch_0
    move-exception v1

    .line 74
    const-string v1, "com.chimeragaming.pixelnavigator.assets.GameAssetPackRegistry"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 75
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

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->getContext()Landroid/content/Context;

    move-result-object v5

    const-string v6, "dragon_ball_z_legacy_of_goku"

    filled-new-array {v5, v6}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v2, v1, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 76
    const-string v2, "com.chimeragaming.pixelnavigator.assets.GameAssetPackStore"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 77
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

    .line 78
    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->getContext()Landroid/content/Context;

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

    .line 77
    return-object p1
.end method

.method private poll(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;)V
    .locals 9

    .line 128
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;

    if-eq v0, p1, :cond_0

    return-void

    .line 129
    :cond_0
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;->read()Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Snapshot;

    move-result-object v0

    .line 130
    if-nez v0, :cond_1

    const/4 v1, 0x0

    goto :goto_0

    :cond_1
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;->maps:Ljava/util/Map;

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Snapshot;->map:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Area;

    .line 131
    :goto_0
    if-eqz v1, :cond_9

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->art(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;)Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;

    move-result-object v2

    if-eqz v2, :cond_9

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Snapshot;->width:I

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Area;->width:I

    if-ne v2, v3, :cond_9

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Snapshot;->height:I

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Area;->height:I

    if-eq v2, v3, :cond_2

    goto/16 :goto_4

    .line 135
    :cond_2
    :try_start_0
    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;->loaded:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Area;

    if-eq v2, v1, :cond_4

    .line 136
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Area;->file:Ljava/lang/String;

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->bitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;->map:Landroid/graphics/Bitmap;

    .line 137
    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Area;->width:I

    if-ne v2, v3, :cond_3

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Area;->height:I

    if-ne v2, v3, :cond_3

    .line 138
    iput-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;->loaded:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Area;

    goto :goto_1

    .line 137
    :cond_3
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Invalid map dimensions"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 140
    :cond_4
    :goto_1
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 141
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Snapshot;->actors:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;

    .line 142
    invoke-static {p1, v4}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->art(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;)Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;

    move-result-object v5

    .line 143
    if-nez v5, :cond_5

    goto :goto_2

    .line 144
    :cond_5
    iget-object v6, p1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;->cache:Ljava/util/Map;

    iget-object v7, v5, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;->file:Ljava/lang/String;

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/graphics/Bitmap;

    .line 145
    if-nez v6, :cond_6

    iget-object v6, v5, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;->file:Ljava/lang/String;

    invoke-direct {p0, v6}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->bitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v6

    iget-object v7, p1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;->cache:Ljava/util/Map;

    iget-object v8, v5, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;->file:Ljava/lang/String;

    invoke-interface {v7, v8, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 146
    :cond_6
    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;

    invoke-direct {v7, v4, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;-><init>(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;Landroid/graphics/Bitmap;)V

    invoke-interface {v2, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 147
    goto :goto_2

    .line 148
    :cond_7
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$$ExternalSyntheticLambda3;

    invoke-direct {v3}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$$ExternalSyntheticLambda3;-><init>()V

    invoke-static {v3}, Ljava/util/Comparator;->comparingInt(Ljava/util/function/ToIntFunction;)Ljava/util/Comparator;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 149
    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;->map:Landroid/graphics/Bitmap;

    .line 150
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    iput-wide v4, p1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;->lastValid:J

    .line 151
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Update;

    invoke-direct {v4, v0, v1, v3, v2}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Update;-><init>(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Snapshot;Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Area;Landroid/graphics/Bitmap;Ljava/util/List;)V

    iput-object v4, p1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Update;

    .line 152
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;->queued:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_8

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$$ExternalSyntheticLambda4;-><init>(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->postOnAnimation(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 157
    :cond_8
    goto :goto_3

    :catch_0
    move-exception v0

    const-string v0, "Map artwork unavailable"

    invoke-direct {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->waiting(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;Ljava/lang/String;)V

    .line 158
    :goto_3
    return-void

    .line 132
    :cond_9
    :goto_4
    const-string v0, "Waiting for gameplay"

    invoke-direct {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->waiting(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;Ljava/lang/String;)V

    return-void
.end method

.method private scale()F
    .locals 2

    .line 178
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->fit()F

    move-result v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->zoom:F

    mul-float/2addr v0, v1

    return v0
.end method

.method private waiting(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;Ljava/lang/String;)V
    .locals 4

    .line 124
    iget-wide v0, p1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;->lastValid:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;->lastValid:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x1f4

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    return-void

    .line 125
    :cond_0
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$$ExternalSyntheticLambda2;-><init>(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->post(Ljava/lang/Runnable;)Z

    .line 126
    return-void
.end method


# virtual methods
.method public hasDetectedGame()Z
    .locals 1

    .line 242
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->detected:Z

    return v0
.end method

.method public hudTelemetry()Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;
    .locals 8

    .line 246
    new-instance v6, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->message:Ljava/lang/String;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->state:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Snapshot;

    const-string v2, ""

    if-nez v0, :cond_0

    move-object v3, v2

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Items "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->itemCount()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " / Enemies "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->enemyCount()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v3, v0

    .line 247
    :goto_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->state:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Snapshot;

    if-nez v0, :cond_1

    move-object v4, v2

    goto :goto_1

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "X "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->state:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Snapshot;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;->x:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "  Y "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->state:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Snapshot;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;->y:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v4, v0

    :goto_1
    const/4 v0, 0x0

    new-array v5, v0, [Z

    .line 248
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v7

    move-object v0, v6

    move-object v2, v3

    move-object v3, v4

    move-object v4, v5

    move-object v5, v7

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[ZLjava/util/List;)V

    .line 246
    return-object v6
.end method

.method synthetic lambda$onAttachedToWindow$0$com-chimeragaming-pixelnavigator-games-legacyofgoku-LegacyOfGokuTrackingView(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;)V
    .locals 0

    .line 112
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->poll(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;)V

    return-void
.end method

.method synthetic lambda$onAttachedToWindow$1$com-chimeragaming-pixelnavigator-games-legacyofgoku-LegacyOfGokuTrackingView(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;)V
    .locals 12

    .line 94
    :try_start_0
    const-string v0, "maps/catalog.json"

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->json(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "maps"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 95
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_0

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Area;

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Area;-><init>(Lorg/json/JSONObject;)V

    iget-object v4, p1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;->maps:Ljava/util/Map;

    iget v5, v3, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Area;->id:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 96
    :cond_0
    const-string v0, "sprites/catalog.json"

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->json(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 97
    const-string v2, "frames"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 98
    invoke-virtual {v2}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v3

    .line 99
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    iget-object v5, p1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;->frames:Ljava/util/Map;

    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    invoke-direct {v6, v7}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;-><init>(Lorg/json/JSONObject;)V

    invoke-interface {v5, v4, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 100
    :cond_1
    const-string v2, "tables"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v2}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v3

    .line 101
    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/16 v5, 0x10

    if-eqz v4, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    const/4 v7, 0x4

    new-array v8, v7, [J

    .line 102
    move v9, v1

    :goto_3
    if-ge v9, v7, :cond_2

    invoke-virtual {v6, v9}, Lorg/json/JSONArray;->getLong(I)J

    move-result-wide v10

    aput-wide v10, v8, v9

    add-int/lit8 v9, v9, 0x1

    goto :goto_3

    :cond_2
    iget-object v6, p1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;->tables:Ljava/util/Map;

    invoke-static {v4, v5}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v6, v4, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    .line 103
    :cond_3
    const-string v2, "props"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v2}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v3

    .line 104
    :goto_4
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    iget-object v6, p1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;->props:Ljava/util/Map;

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-direct {v8, v4}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;-><init>(Lorg/json/JSONObject;)V

    invoke-interface {v6, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4

    .line 105
    :cond_4
    const-string v2, "effects"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v2

    .line 106
    :goto_5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 107
    iget-object v4, p1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;->effects:Ljava/util/Map;

    const-string v6, "graphics"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v5}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;

    invoke-direct {v7, v3}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;-><init>(Lorg/json/JSONObject;)V

    invoke-interface {v4, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_5

    .line 108
    :cond_5
    const-string v0, "com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 109
    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;->client:Ljava/lang/Object;

    .line 110
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;

    if-eq v1, p1, :cond_6

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;->close()V

    return-void

    .line 111
    :cond_6
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;

    invoke-direct {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;-><init>(Ljava/lang/Object;)V

    iput-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;

    .line 112
    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;)V

    sget-object v8, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x8

    invoke-interface/range {v2 .. v8}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 113
    goto :goto_6

    :catch_0
    move-exception v0

    const-string v0, "Map package unavailable"

    invoke-direct {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->waiting(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;Ljava/lang/String;)V

    .line 114
    :goto_6
    return-void
.end method

.method synthetic lambda$poll$4$com-chimeragaming-pixelnavigator-games-legacyofgoku-LegacyOfGokuTrackingView(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;)V
    .locals 3

    .line 153
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Update;

    .line 154
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;->queued:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 155
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;

    if-ne v1, p1, :cond_0

    if-eqz v0, :cond_0

    iget-object p1, v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Snapshot;

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Update;->area:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Area;

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Update;->map:Landroid/graphics/Bitmap;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Update;->actors:Ljava/util/List;

    invoke-direct {p0, p1, v1, v2, v0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->apply(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Snapshot;Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Area;Landroid/graphics/Bitmap;Ljava/util/List;)V

    .line 156
    :cond_0
    return-void
.end method

.method synthetic lambda$waiting$2$com-chimeragaming-pixelnavigator-games-legacyofgoku-LegacyOfGokuTrackingView(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;Ljava/lang/String;)V
    .locals 1

    .line 125
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;

    if-ne v0, p1, :cond_0

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->detected:Z

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->state:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Snapshot;

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->actors:Ljava/util/List;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->invalidate()V

    :cond_0
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 3

    .line 90
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 91
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;-><init>(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$1;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;

    .line 92
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 115
    return-void
.end method

.method public onCompanionSettingsChanged()V
    .locals 0

    .line 244
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->invalidate()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 241
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Session;->close()V

    :cond_0
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 14

    .line 196
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 197
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->detected:Z

    const/high16 v1, 0x40000000    # 2.0f

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->map:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->state:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Snapshot;

    if-nez v0, :cond_0

    goto/16 :goto_5

    .line 201
    :cond_0
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->scale()F

    move-result v0

    .line 202
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v3, 0xff

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 203
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->map:Landroid/graphics/Bitmap;

    new-instance v5, Landroid/graphics/RectF;

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->panX:F

    iget v7, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->panY:F

    iget v8, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->panX:F

    iget-object v9, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->area:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Area;

    iget v9, v9, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Area;->width:I

    int-to-float v9, v9

    mul-float/2addr v9, v0

    add-float/2addr v8, v9

    iget v9, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->panY:F

    iget-object v10, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->area:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Area;

    iget v10, v10, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Area;->height:I

    int-to-float v10, v10

    mul-float/2addr v10, v0

    add-float/2addr v9, v10

    invoke-direct {v5, v6, v7, v8, v9}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v7, 0x0

    invoke-virtual {p1, v2, v7, v5, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 204
    nop

    .line 205
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->actors:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/16 v6, 0xf5

    if-eqz v5, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;

    .line 207
    iget v8, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->panX:F

    iget-object v9, v5, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;->actor:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;

    iget v9, v9, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;->x:I

    iget-object v10, v5, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;

    iget v10, v10, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;->x:I

    add-int/2addr v9, v10

    int-to-float v9, v9

    iget-object v10, v5, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;

    iget v10, v10, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;->width:I

    int-to-float v10, v10

    div-float/2addr v10, v1

    add-float/2addr v9, v10

    iget-object v10, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->area:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Area;

    invoke-static {v10}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v10, 0x0

    sub-float/2addr v9, v10

    mul-float/2addr v9, v0

    add-float/2addr v8, v9

    .line 208
    iget v9, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->panY:F

    iget-object v10, v5, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;->actor:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;

    iget v10, v10, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;->y:I

    iget-object v11, v5, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;

    iget v11, v11, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;->y:I

    add-int/2addr v10, v11

    iget-object v11, v5, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;

    iget v11, v11, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;->height:I

    add-int/2addr v10, v11

    iget-object v11, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->area:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Area;

    invoke-static {v11}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    sub-int/2addr v10, v4

    int-to-float v10, v10

    mul-float/2addr v10, v0

    add-float/2addr v9, v10

    .line 209
    iget-object v10, v5, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;->actor:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;

    iget-boolean v10, v10, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;->player:Z

    if-nez v10, :cond_1

    iget-object v10, v5, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;

    iget-boolean v10, v10, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;->item:Z

    if-eqz v10, :cond_5

    .line 210
    :cond_1
    iget-object v10, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->paint:Landroid/graphics/Paint;

    iget-object v11, v5, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;->actor:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;

    iget-boolean v11, v11, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;->player:Z

    if-eqz v11, :cond_2

    const/16 v11, 0x56

    const/16 v12, 0xe0

    invoke-static {v11, v12, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v6

    goto :goto_1

    :cond_2
    const/16 v6, 0xd2

    const/16 v11, 0x46

    invoke-static {v3, v6, v11}, Landroid/graphics/Color;->rgb(III)I

    move-result v6

    :goto_1
    invoke-virtual {v10, v6}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v10, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v6, v10}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v10, 0x3fc00000    # 1.5f

    invoke-direct {p0, v10}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->dp(F)F

    move-result v10

    invoke-virtual {v6, v10}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 211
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

    double-to-float v6, v10

    .line 212
    iget-object v10, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v11, 0x42c80000    # 100.0f

    mul-float/2addr v11, v6

    const/high16 v12, 0x42b40000    # 90.0f

    add-float/2addr v11, v12

    float-to-int v11, v11

    invoke-virtual {v10, v11}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 213
    iget-object v10, v5, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;->actor:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;

    iget-boolean v10, v10, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;->player:Z

    const/high16 v11, 0x40400000    # 3.0f

    if-eqz v10, :cond_3

    const/high16 v10, 0x41100000    # 9.0f

    mul-float/2addr v6, v11

    add-float/2addr v6, v10

    invoke-direct {p0, v6}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->dp(F)F

    move-result v6

    goto :goto_2

    :cond_3
    const/high16 v10, 0x41000000    # 8.0f

    invoke-direct {p0, v10}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->dp(F)F

    move-result v10

    iget-object v12, v5, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;

    iget v12, v12, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;->width:I

    iget-object v13, v5, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;

    iget v13, v13, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;->height:I

    invoke-static {v12, v13}, Ljava/lang/Math;->max(II)I

    move-result v12

    int-to-float v12, v12

    mul-float/2addr v12, v0

    div-float/2addr v12, v1

    invoke-static {v10, v12}, Ljava/lang/Math;->max(FF)F

    move-result v10

    mul-float/2addr v6, v11

    add-float/2addr v6, v1

    invoke-direct {p0, v6}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->dp(F)F

    move-result v6

    add-float/2addr v6, v10

    .line 214
    :goto_2
    iget-object v10, v5, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;->actor:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;

    iget-boolean v10, v10, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;->player:Z

    if-eqz v10, :cond_4

    move v10, v9

    goto :goto_3

    :cond_4
    iget-object v10, v5, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;

    iget v10, v10, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;->height:I

    int-to-float v10, v10

    mul-float/2addr v10, v0

    div-float/2addr v10, v1

    sub-float v10, v9, v10

    :goto_3
    iget-object v11, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v8, v10, v6, v11}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 215
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v6, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v10, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v6, v10}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 217
    :cond_5
    iget-object v6, v5, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;

    iget v6, v6, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;->width:I

    int-to-float v6, v6

    mul-float/2addr v6, v0

    div-float/2addr v6, v1

    sub-float/2addr v8, v6

    iget-object v6, v5, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;

    iget v6, v6, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;->height:I

    int-to-float v6, v6

    mul-float/2addr v6, v0

    sub-float/2addr v9, v6

    .line 218
    iget-object v6, v5, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;->image:Landroid/graphics/Bitmap;

    new-instance v10, Landroid/graphics/RectF;

    iget-object v11, v5, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;

    iget v11, v11, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;->width:I

    int-to-float v11, v11

    mul-float/2addr v11, v0

    add-float/2addr v11, v8

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;->height:I

    int-to-float v5, v5

    mul-float/2addr v5, v0

    add-float/2addr v5, v9

    invoke-direct {v10, v8, v9, v11, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v6, v7, v10, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 219
    goto/16 :goto_0

    .line 222
    :cond_6
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->actors:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_7
    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;

    .line 223
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;->actor:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;

    iget-boolean v2, v2, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;->player:Z

    if-nez v2, :cond_7

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;->actor:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;->hp:I

    if-lez v2, :cond_7

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;->actor:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;->maxHp:I

    if-gtz v2, :cond_8

    goto :goto_4

    .line 224
    :cond_8
    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->healthBounds(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;)Landroid/graphics/RectF;

    move-result-object v2

    .line 225
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v4, 0x10

    const/16 v5, 0xc

    invoke-static {v5, v5, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget v3, v2, Landroid/graphics/RectF;->left:F

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->dp(F)F

    move-result v5

    sub-float v8, v3, v5

    iget v3, v2, Landroid/graphics/RectF;->top:F

    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->dp(F)F

    move-result v5

    sub-float v9, v3, v5

    iget v3, v2, Landroid/graphics/RectF;->right:F

    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->dp(F)F

    move-result v5

    add-float v10, v3, v5

    iget v3, v2, Landroid/graphics/RectF;->bottom:F

    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->dp(F)F

    move-result v4

    add-float v11, v3, v4

    iget-object v12, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->paint:Landroid/graphics/Paint;

    move-object v7, p1

    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 226
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v4, 0x1f

    const/16 v5, 0x1e

    const/16 v7, 0x4f

    invoke-static {v7, v4, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 227
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v4, 0x4a

    const/16 v5, 0x35

    invoke-static {v6, v4, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 228
    iget v8, v2, Landroid/graphics/RectF;->left:F

    iget v9, v2, Landroid/graphics/RectF;->top:F

    iget v3, v2, Landroid/graphics/RectF;->left:F

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v4

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;->actor:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;->hp:I

    int-to-float v5, v5

    mul-float/2addr v4, v5

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;->actor:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;->maxHp:I

    int-to-float v1, v1

    div-float/2addr v4, v1

    add-float v10, v3, v4

    iget v11, v2, Landroid/graphics/RectF;->bottom:F

    iget-object v12, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->paint:Landroid/graphics/Paint;

    move-object v7, p1

    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 229
    goto/16 :goto_4

    .line 230
    :cond_9
    return-void

    .line 198
    :cond_a
    :goto_5
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->embedded:Z

    if-nez v0, :cond_b

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->paint:Landroid/graphics/Paint;

    const v2, -0x333334

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x41900000    # 18.0f

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->dp(F)F

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v3, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 199
    :cond_b
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 194
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->following:Z

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->center()V

    :cond_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 239
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->gestures:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->performClick()Z

    :cond_0
    return v0
.end method

.method public performClick()Z
    .locals 1

    .line 240
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    const/4 v0, 0x1

    return v0
.end method

.method public setHudEmbedded(Z)V
    .locals 0

    .line 243
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;->embedded:Z

    return-void
.end method
