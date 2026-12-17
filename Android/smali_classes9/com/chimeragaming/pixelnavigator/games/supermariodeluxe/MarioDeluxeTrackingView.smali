.class public final Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;
.super Landroid/view/View;
.source "MarioDeluxeTrackingView.java"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;,
        Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;
    }
.end annotation


# static fields
.field private static final PACKAGE:Ljava/lang/String; = "games/super_mario_bros_deluxe/maps/super_mario_bros_deluxe_maps_v1.1.zip"


# instance fields
.field private volatile active:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;

.field private final actorFrames:[[Landroid/graphics/Bitmap;

.field private castleFlag:Landroid/graphics/Bitmap;

.field private current:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

.field private detail:Ljava/lang/String;

.field private detected:Z

.field private embedded:Z

.field private facingLeft:Z

.field private following:Z

.field private final gestures:Landroid/view/GestureDetector;

.field private final itemIcons:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private lastMoveAt:J

.field private levelZoom:F

.field private mario:Landroid/graphics/Bitmap;

.field private final marioFrames:[[Landroid/graphics/Bitmap;

.field private message:Ljava/lang/String;

.field private final paint:Landroid/graphics/Paint;

.field private panX:F

.field private panY:F

.field private final pinch:Landroid/view/ScaleGestureDetector;

.field private poleFlag:Landroid/graphics/Bitmap;

.field private final preferences:Landroid/content/SharedPreferences;

.field private selectedMap:Landroid/graphics/Bitmap;

.field private worldMap:Landroid/graphics/Bitmap;

.field private worldView:Z

.field private worldZoom:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 5

    .line 39
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 21
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->paint:Landroid/graphics/Paint;

    .line 26
    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->worldView:Z

    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->following:Z

    .line 27
    const-string v0, "Waiting for Super Mario Bros. Deluxe"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->message:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->detail:Ljava/lang/String;

    .line 30
    const/4 v0, 0x2

    new-array v2, v0, [I

    const/4 v3, 0x4

    aput v3, v2, v1

    const/4 v3, 0x0

    aput v0, v2, v3

    const-class v4, Landroid/graphics/Bitmap;

    invoke-static {v4, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[Landroid/graphics/Bitmap;

    iput-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->marioFrames:[[Landroid/graphics/Bitmap;

    .line 31
    new-array v2, v0, [I

    aput v0, v2, v1

    const/16 v1, 0x100

    aput v1, v2, v3

    const-class v1, Landroid/graphics/Bitmap;

    invoke-static {v1, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[Landroid/graphics/Bitmap;

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->actorFrames:[[Landroid/graphics/Bitmap;

    .line 32
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->itemIcons:Ljava/util/HashMap;

    .line 39
    const/4 v1, 0x7

    const/16 v2, 0x11

    invoke-static {v0, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->setBackgroundColor(I)V

    .line 40
    const-string v0, "pixelnavigator_settings"

    invoke-virtual {p1, v0, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->preferences:Landroid/content/SharedPreferences;

    .line 41
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->preferences:Landroid/content/SharedPreferences;

    const-string v1, "mario_deluxe.level_zoom"

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->levelZoom:F

    .line 42
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->preferences:Landroid/content/SharedPreferences;

    const-string v1, "mario_deluxe.world_zoom"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->worldZoom:F

    .line 43
    new-instance v0, Landroid/view/ScaleGestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$1;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    .line 56
    new-instance v0, Landroid/view/GestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$2;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$2;-><init>(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->gestures:Landroid/view/GestureDetector;

    .line 70
    return-void
.end method

.method static synthetic access$000(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;)F
    .locals 0

    .line 19
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->scale()F

    move-result p0

    return p0
.end method

.method static synthetic access$100(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;)Z
    .locals 0

    .line 19
    iget-boolean p0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->worldView:Z

    return p0
.end method

.method static synthetic access$200(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;)F
    .locals 0

    .line 19
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->worldZoom:F

    return p0
.end method

.method static synthetic access$202(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;F)F
    .locals 0

    .line 19
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->worldZoom:F

    return p1
.end method

.method static synthetic access$300(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;)Landroid/content/SharedPreferences;
    .locals 0

    .line 19
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->preferences:Landroid/content/SharedPreferences;

    return-object p0
.end method

.method static synthetic access$400(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;)F
    .locals 0

    .line 19
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->levelZoom:F

    return p0
.end method

.method static synthetic access$402(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;F)F
    .locals 0

    .line 19
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->levelZoom:F

    return p1
.end method

.method static synthetic access$500(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;)F
    .locals 0

    .line 19
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->panX:F

    return p0
.end method

.method static synthetic access$502(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;F)F
    .locals 0

    .line 19
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->panX:F

    return p1
.end method

.method static synthetic access$524(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;F)F
    .locals 1

    .line 19
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->panX:F

    sub-float/2addr v0, p1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->panX:F

    return v0
.end method

.method static synthetic access$600(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;)F
    .locals 0

    .line 19
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->panY:F

    return p0
.end method

.method static synthetic access$602(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;F)F
    .locals 0

    .line 19
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->panY:F

    return p1
.end method

.method static synthetic access$624(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;F)F
    .locals 1

    .line 19
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->panY:F

    sub-float/2addr v0, p1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->panY:F

    return v0
.end method

.method static synthetic access$700(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;)V
    .locals 0

    .line 19
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->center()V

    return-void
.end method

.method static synthetic access$802(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;Z)Z
    .locals 0

    .line 19
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->following:Z

    return p1
.end method

.method static synthetic access$900(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;)Landroid/view/ScaleGestureDetector;
    .locals 0

    .line 19
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    return-object p0
.end method

.method private static actorLabel(I)Ljava/lang/String;
    .locals 0

    .line 416
    sparse-switch p0, :sswitch_data_0

    .line 420
    const-string p0, ""

    return-object p0

    :sswitch_0
    const-string p0, "BOO"

    return-object p0

    .line 419
    :sswitch_1
    const-string p0, "BEETLE"

    return-object p0

    :sswitch_2
    const-string p0, "SPINY"

    return-object p0

    :sswitch_3
    const-string p0, "EGG"

    return-object p0

    :sswitch_4
    const-string p0, "LAKITU"

    return-object p0

    .line 418
    :sswitch_5
    const-string p0, "BLOOPER"

    return-object p0

    .line 420
    :sswitch_6
    const-string p0, "PARA"

    return-object p0

    :sswitch_7
    const-string p0, "BILL"

    return-object p0

    :sswitch_8
    const-string p0, "TOAD"

    return-object p0

    .line 418
    :sswitch_9
    const-string p0, "BOWSER"

    return-object p0

    .line 417
    :sswitch_a
    const-string p0, "PLANT"

    return-object p0

    .line 418
    :sswitch_b
    const-string p0, "HAMMER"

    return-object p0

    .line 417
    :sswitch_c
    const-string p0, "CHEEP"

    return-object p0

    .line 416
    :sswitch_d
    const-string p0, "GOOMBA"

    return-object p0

    :sswitch_e
    const-string p0, "KOOPA"

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        0x2 -> :sswitch_e
        0x3 -> :sswitch_e
        0x4 -> :sswitch_d
        0x5 -> :sswitch_c
        0x6 -> :sswitch_c
        0x7 -> :sswitch_c
        0x8 -> :sswitch_c
        0x17 -> :sswitch_b
        0x19 -> :sswitch_a
        0x1a -> :sswitch_9
        0x1c -> :sswitch_8
        0x25 -> :sswitch_7
        0x26 -> :sswitch_6
        0x2c -> :sswitch_5
        0x2e -> :sswitch_4
        0x2f -> :sswitch_3
        0x30 -> :sswitch_2
        0x31 -> :sswitch_1
        0x46 -> :sswitch_0
        0x47 -> :sswitch_a
    .end sparse-switch
.end method

.method private apply(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;)V
    .locals 7

    .line 234
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    if-nez v0, :cond_2

    iget v3, p1, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->stage:I

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->stage:I

    if-ne v3, v4, :cond_2

    iget v3, p1, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->sublevel:I

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->sublevel:I

    if-ne v3, v4, :cond_2

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->group:Ljava/lang/String;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->group:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    goto :goto_1

    :cond_1
    move v3, v1

    goto :goto_2

    :cond_2
    :goto_1
    move v3, v2

    .line 235
    :goto_2
    const/16 v4, 0xb

    if-nez v0, :cond_4

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->mode:I

    if-ne v0, v4, :cond_4

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->x:I

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->x:I

    if-eq v0, v5, :cond_4

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->x:I

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->x:I

    if-ge v0, v5, :cond_3

    move v0, v2

    goto :goto_3

    :cond_3
    move v0, v1

    :goto_3
    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->facingLeft:Z

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    iput-wide v5, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->lastMoveAt:J

    .line 236
    :cond_4
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->mode:I

    const/4 v5, 0x3

    if-eq v0, v5, :cond_6

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->mode:I

    const/4 v5, 0x5

    if-eq v0, v5, :cond_6

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->mode:I

    const/4 v5, 0x7

    if-eq v0, v5, :cond_6

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->mode:I

    const/16 v5, 0x8

    if-eq v0, v5, :cond_6

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->mode:I

    const/16 v5, 0x3c

    if-ne v0, v5, :cond_5

    goto :goto_4

    :cond_5
    move v0, v1

    goto :goto_5

    :cond_6
    :goto_4
    move v0, v2

    .line 237
    :goto_5
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->detected:Z

    iget v5, p1, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->mode:I

    if-ne v5, v4, :cond_7

    const-string v5, "Live"

    goto :goto_6

    :cond_7
    if-eqz v0, :cond_8

    const-string v5, "World map"

    goto :goto_6

    :cond_8
    const-string v5, "Paused"

    :goto_6
    iput-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->message:Ljava/lang/String;

    .line 238
    iget-boolean v5, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->worldView:Z

    .line 239
    if-eqz v0, :cond_9

    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->worldView:Z

    goto :goto_7

    .line 240
    :cond_9
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->mode:I

    if-ne v0, v4, :cond_a

    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->worldView:Z

    .line 241
    :cond_a
    :goto_7
    if-eqz v3, :cond_b

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->map:Landroid/graphics/Bitmap;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->selectedMap:Landroid/graphics/Bitmap;

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->overview:Landroid/graphics/Bitmap;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->worldMap:Landroid/graphics/Bitmap;

    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->following:Z

    const-string v0, ""

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->detail:Ljava/lang/String;

    .line 242
    :cond_b
    if-nez v3, :cond_d

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->worldView:Z

    if-eq v5, v0, :cond_c

    goto :goto_8

    .line 243
    :cond_c
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->worldView:Z

    if-nez v0, :cond_e

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->mode:I

    if-ne p1, v4, :cond_e

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->center()V

    goto :goto_9

    .line 242
    :cond_d
    :goto_8
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->center()V

    .line 244
    :cond_e
    :goto_9
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->invalidate()V

    .line 245
    return-void
.end method

.method private center()V
    .locals 7

    .line 256
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->getWidth()I

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 257
    :cond_0
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->scale()F

    move-result v0

    .line 258
    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->worldView:Z

    const/high16 v2, 0x42080000    # 34.0f

    const/high16 v3, 0x41b00000    # 22.0f

    const/high16 v4, 0x40000000    # 2.0f

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->worldMap:Landroid/graphics/Bitmap;

    if-nez v1, :cond_1

    return-void

    .line 259
    :cond_1
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->worldMap:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v5, v0

    sub-float/2addr v1, v5

    div-float/2addr v1, v4

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->panX:F

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->dp(F)F

    move-result v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->dp(F)F

    move-result v2

    sub-float/2addr v3, v2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->worldMap:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v0

    sub-float/2addr v3, v2

    div-float/2addr v3, v4

    add-float/2addr v1, v3

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->panY:F

    return-void

    .line 260
    :cond_2
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->selectedMap:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

    if-nez v1, :cond_3

    goto :goto_1

    .line 261
    :cond_3
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->selectedMap:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v0

    .line 262
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->getWidth()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v4

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

    iget v6, v6, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->x:I

    add-int/lit8 v6, v6, 0x8

    int-to-float v6, v6

    mul-float/2addr v6, v0

    sub-float/2addr v5, v6

    .line 263
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->getWidth()I

    move-result v6

    int-to-float v6, v6

    cmpg-float v6, v1, v6

    if-gtz v6, :cond_4

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->getWidth()I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v5, v1

    div-float/2addr v5, v4

    goto :goto_0

    :cond_4
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->getWidth()I

    move-result v6

    int-to-float v6, v6

    sub-float/2addr v6, v1

    invoke-static {v6, v5}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const/4 v5, 0x0

    invoke-static {v5, v1}, Ljava/lang/Math;->min(FF)F

    move-result v5

    :goto_0
    iput v5, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->panX:F

    .line 264
    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->dp(F)F

    move-result v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->dp(F)F

    move-result v2

    sub-float/2addr v3, v2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->selectedMap:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v0

    sub-float/2addr v3, v2

    div-float/2addr v3, v4

    add-float/2addr v1, v3

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->panY:F

    .line 265
    return-void

    .line 260
    :cond_5
    :goto_1
    return-void
.end method

.method private dp(F)F
    .locals 1

    .line 249
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    return p1
.end method

.method private drawActor(Landroid/graphics/Canvas;Lorg/json/JSONObject;FZ)V
    .locals 11

    .line 441
    if-nez p2, :cond_0

    return-void

    :cond_0
    const-string v0, "id"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->actorLabel(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    return-void

    .line 442
    :cond_1
    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    .line 443
    const/4 v2, -0x1

    const-string v3, "y"

    const-string v4, "x"

    if-ltz v0, :cond_4

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->actorFrames:[[Landroid/graphics/Bitmap;

    array-length v5, v5

    if-ge v0, v5, :cond_4

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->actorFrames:[[Landroid/graphics/Bitmap;

    aget-object v5, v5, v0

    const/4 v6, 0x0

    aget-object v5, v5, v6

    if-eqz v5, :cond_4

    .line 444
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7

    const-wide/16 v9, 0xbe

    div-long/2addr v7, v9

    long-to-int v1, v7

    rem-int/lit8 v1, v1, 0x2

    .line 445
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->actorFrames:[[Landroid/graphics/Bitmap;

    aget-object v5, v5, v0

    aget-object v1, v5, v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->actorFrames:[[Landroid/graphics/Bitmap;

    aget-object v0, v1, v0

    aget-object v1, v0, v6

    .line 446
    :cond_2
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->panX:F

    invoke-virtual {p2, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    add-int/lit8 v4, v4, -0x10

    int-to-float v4, v4

    mul-float/2addr v4, p3

    add-float/2addr v0, v4

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->panY:F

    invoke-virtual {p2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p2

    add-int/lit8 p2, p2, -0x20

    int-to-float p2, p2

    mul-float/2addr p2, p3

    add-float/2addr v4, p2

    .line 447
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p2, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v2, 0xff

    if-eqz p4, :cond_3

    move p4, v2

    goto :goto_0

    :cond_3
    const/16 p4, 0xb9

    :goto_0
    invoke-virtual {p2, p4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 448
    new-instance p2, Landroid/graphics/RectF;

    const/high16 p4, 0x42800000    # 64.0f

    mul-float/2addr p3, p4

    add-float p4, v0, p3

    add-float/2addr p3, v4

    invoke-direct {p2, v0, v4, p4, p3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->paint:Landroid/graphics/Paint;

    const/4 p4, 0x0

    invoke-virtual {p1, v1, p4, p2, p3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 449
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 450
    return-void

    .line 452
    :cond_4
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->panX:F

    invoke-virtual {p2, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    add-int/lit8 v4, v4, 0x8

    int-to-float v4, v4

    mul-float/2addr v4, p3

    add-float/2addr v0, v4

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->panY:F

    invoke-virtual {p2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p2

    add-int/lit8 p2, p2, -0x8

    int-to-float p2, p2

    mul-float/2addr p2, p3

    add-float/2addr v4, p2

    .line 453
    const/4 p2, 0x0

    cmpg-float p2, v0, p2

    if-ltz p2, :cond_7

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->getWidth()I

    move-result p2

    int-to-float p2, p2

    cmpl-float p2, v0, p2

    if-gtz p2, :cond_7

    const/high16 p2, 0x42100000    # 36.0f

    invoke-direct {p0, p2}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->dp(F)F

    move-result p2

    cmpg-float p2, v4, p2

    if-ltz p2, :cond_7

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->getHeight()I

    move-result p2

    int-to-float p2, p2

    const/high16 p3, 0x41c00000    # 24.0f

    invoke-direct {p0, p3}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->dp(F)F

    move-result p3

    sub-float/2addr p2, p3

    cmpl-float p2, v4, p2

    if-lez p2, :cond_5

    goto/16 :goto_2

    .line 454
    :cond_5
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->paint:Landroid/graphics/Paint;

    if-eqz p4, :cond_6

    const/16 p3, 0x26

    const/16 p4, 0x1f

    const/16 v3, 0x86

    invoke-static {v3, p3, p4}, Landroid/graphics/Color;->rgb(III)I

    move-result p3

    goto :goto_1

    :cond_6
    const/16 p3, 0x2e

    const/16 p4, 0x22

    invoke-static {p3, p4, p4}, Landroid/graphics/Color;->rgb(III)I

    move-result p3

    :goto_1
    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 455
    const/high16 p2, 0x41500000    # 13.0f

    invoke-direct {p0, p2}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->dp(F)F

    move-result p2

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p3

    int-to-float p3, p3

    const p4, 0x4059999a    # 3.4f

    invoke-direct {p0, p4}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->dp(F)F

    move-result p4

    mul-float/2addr p3, p4

    invoke-static {p2, p3}, Ljava/lang/Math;->max(FF)F

    move-result p2

    .line 456
    new-instance p3, Landroid/graphics/RectF;

    sub-float p4, v0, p2

    const/high16 v3, 0x40000000    # 2.0f

    sub-float/2addr p4, v3

    const/high16 v5, 0x41300000    # 11.0f

    invoke-direct {p0, v5}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->dp(F)F

    move-result v5

    sub-float v5, v4, v5

    add-float/2addr p2, v0

    add-float/2addr p2, v3

    const/high16 v6, 0x40800000    # 4.0f

    invoke-direct {p0, v6}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->dp(F)F

    move-result v7

    add-float/2addr v7, v4

    invoke-direct {p3, p4, v5, p2, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-direct {p0, v6}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->dp(F)F

    move-result p2

    invoke-direct {p0, v6}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->dp(F)F

    move-result p4

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p3, p2, p4, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 457
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p2, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 p3, 0x41100000    # 9.0f

    invoke-direct {p0, p3}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->dp(F)F

    move-result p3

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->paint:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 458
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p2

    div-float/2addr p2, v3

    sub-float/2addr v0, p2

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v4, p2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 459
    return-void

    .line 453
    :cond_7
    :goto_2
    return-void
.end method

.method private drawActors(Landroid/graphics/Canvas;Lorg/json/JSONArray;Lorg/json/JSONArray;F)V
    .locals 11

    .line 423
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p2, :cond_5

    move v2, v1

    :goto_0
    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_5

    .line 424
    invoke-virtual {p2, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-nez v3, :cond_0

    goto/16 :goto_3

    .line 425
    :cond_0
    const-string v4, "x"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v5

    .line 426
    const-string v6, "id"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v7

    .line 427
    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

    iget v8, v8, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->mode:I

    const/16 v9, 0xb

    if-ne v8, v9, :cond_1

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

    iget-boolean v8, v8, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->liveValid:Z

    if-eqz v8, :cond_1

    const/16 v8, 0x19

    if-eq v7, v8, :cond_1

    const/16 v8, 0x47

    if-eq v7, v8, :cond_1

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

    iget v8, v8, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->cameraX:I

    add-int/lit8 v8, v8, -0x10

    if-lt v5, v8, :cond_1

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

    iget v8, v8, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->cameraX:I

    add-int/lit16 v8, v8, 0xb0

    if-ge v5, v8, :cond_1

    goto :goto_3

    .line 428
    :cond_1
    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

    iget v8, v8, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->mode:I

    if-ne v8, v9, :cond_4

    if-eqz p3, :cond_4

    .line 429
    nop

    .line 430
    move v8, v1

    :goto_1
    invoke-virtual {p3}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v8, v9, :cond_3

    .line 431
    invoke-virtual {p3, v8}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    .line 432
    if-eqz v9, :cond_2

    invoke-virtual {v9, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v10

    if-ne v10, v7, :cond_2

    invoke-virtual {v9, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v9

    sub-int/2addr v9, v5

    invoke-static {v9}, Ljava/lang/Math;->abs(I)I

    move-result v9

    const/16 v10, 0xc0

    if-ge v9, v10, :cond_2

    move v4, v0

    goto :goto_2

    .line 430
    :cond_2
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_3
    move v4, v1

    .line 434
    :goto_2
    if-eqz v4, :cond_4

    goto :goto_3

    .line 436
    :cond_4
    invoke-direct {p0, p1, v3, p4, v1}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->drawActor(Landroid/graphics/Canvas;Lorg/json/JSONObject;FZ)V

    .line 423
    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 438
    :cond_5
    if-eqz p3, :cond_6

    :goto_4
    invoke-virtual {p3}, Lorg/json/JSONArray;->length()I

    move-result p2

    if-ge v1, p2, :cond_6

    invoke-virtual {p3, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p2

    invoke-direct {p0, p1, p2, p4, v0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->drawActor(Landroid/graphics/Canvas;Lorg/json/JSONObject;FZ)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 439
    :cond_6
    return-void
.end method

.method private drawCaption(Landroid/graphics/Canvas;)V
    .locals 9

    .line 461
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x7

    const/16 v2, 0x11

    const/4 v3, 0x2

    invoke-static {v3, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->getWidth()I

    move-result v0

    int-to-float v4, v0

    const/high16 v0, 0x420c0000    # 35.0f

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->dp(F)F

    move-result v5

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 462
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v2, 0x60

    const/16 v3, 0x8e

    const/16 v4, 0x2d

    invoke-static {v4, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v1, 0x42080000    # 34.0f

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->dp(F)F

    move-result v4

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->getWidth()I

    move-result v1

    int-to-float v5, v1

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->dp(F)F

    move-result v6

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 463
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->stage:I

    div-int/lit8 v1, v1, 0x4

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->stage:I

    rem-int/lit8 v1, v1, 0x4

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 464
    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->worldView:Z

    if-eqz v1, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "World "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->stage:I

    div-int/lit8 v1, v1, 0x4

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Level "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    :goto_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 465
    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->worldView:Z

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->sublevel:I

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->stage:I

    if-eq v1, v2, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "  Room "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->sublevel:I

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 466
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->message:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/high16 v0, 0x41400000    # 12.0f

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->dp(F)F

    move-result v4

    const/high16 v1, 0x41c00000    # 24.0f

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->dp(F)F

    move-result v5

    const/4 v6, -0x1

    const/high16 v7, 0x41600000    # 14.0f

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->label(Landroid/graphics/Canvas;Ljava/lang/String;FFIF)V

    .line 467
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->detail:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->detail:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->dp(F)F

    move-result v5

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x41100000    # 9.0f

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->dp(F)F

    move-result v1

    sub-float v6, v0, v1

    const/4 v7, -0x1

    const/high16 v8, 0x41400000    # 12.0f

    move-object v2, p0

    move-object v3, p1

    invoke-direct/range {v2 .. v8}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->label(Landroid/graphics/Canvas;Ljava/lang/String;FFIF)V

    .line 468
    :cond_2
    return-void
.end method

.method private drawFlag(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;IIF)V
    .locals 3

    .line 323
    if-nez p2, :cond_0

    return-void

    .line 324
    :cond_0
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->panX:F

    int-to-float p3, p3

    mul-float/2addr p3, p5

    add-float/2addr v0, p3

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->panY:F

    int-to-float p4, p4

    mul-float/2addr p4, p5

    add-float/2addr p3, p4

    .line 325
    const/high16 p4, 0x41800000    # 16.0f

    mul-float/2addr p5, p4

    add-float p4, v0, p5

    const/4 v1, 0x0

    cmpg-float v1, p4, v1

    if-ltz v1, :cond_2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    cmpl-float v1, v0, v1

    if-gtz v1, :cond_2

    add-float/2addr p5, p3

    const/high16 v1, 0x420c0000    # 35.0f

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->dp(F)F

    move-result v1

    cmpg-float v1, p5, v1

    if-ltz v1, :cond_2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x41c00000    # 24.0f

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->dp(F)F

    move-result v2

    sub-float/2addr v1, v2

    cmpl-float v1, p3, v1

    if-lez v1, :cond_1

    goto :goto_0

    .line 326
    :cond_1
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 327
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1, v0, p3, p4, p5}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->paint:Landroid/graphics/Paint;

    const/4 p4, 0x0

    invoke-virtual {p1, p2, p4, v1, p3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 328
    return-void

    .line 325
    :cond_2
    :goto_0
    return-void
.end method

.method private drawFlags(Landroid/graphics/Canvas;Lorg/json/JSONArray;Lorg/json/JSONArray;F)V
    .locals 16

    .line 308
    move-object/from16 v6, p0

    move-object/from16 v7, p2

    move-object/from16 v8, p3

    .line 309
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->mode:I

    const/16 v1, 0xb

    const/16 v9, 0x9

    const-string v10, "id"

    const-string v11, "y"

    const-string v12, "x"

    const/4 v13, 0x0

    if-ne v0, v1, :cond_3

    if-eqz v8, :cond_3

    move v14, v13

    move v15, v14

    :goto_0
    invoke-virtual/range {p3 .. p3}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v14, v0, :cond_4

    .line 310
    invoke-virtual {v8, v14}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    .line 311
    if-nez v0, :cond_0

    goto :goto_1

    .line 312
    :cond_0
    invoke-virtual {v0, v10}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    .line 313
    if-ne v1, v9, :cond_1

    iget-object v2, v6, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->poleFlag:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    add-int/lit8 v3, v1, -0x10

    invoke-virtual {v0, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 v4, v0, -0x10

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->drawFlag(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;IIF)V

    const/4 v15, 0x1

    goto :goto_1

    .line 314
    :cond_1
    const/16 v2, 0xa

    if-ne v1, v2, :cond_2

    iget-object v2, v6, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->castleFlag:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v0, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 v4, v0, -0x10

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->drawFlag(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;IIF)V

    .line 309
    :cond_2
    :goto_1
    add-int/lit8 v14, v14, 0x1

    goto :goto_0

    .line 316
    :cond_3
    move v15, v13

    :cond_4
    if-nez v15, :cond_6

    if-eqz v7, :cond_6

    :goto_2
    invoke-virtual/range {p2 .. p2}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v13, v0, :cond_6

    .line 317
    invoke-virtual {v7, v13}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    .line 318
    if-eqz v0, :cond_5

    invoke-virtual {v0, v10}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    if-ne v1, v9, :cond_5

    .line 319
    iget-object v2, v6, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->poleFlag:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    add-int/lit8 v3, v1, -0x8

    invoke-virtual {v0, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 v4, v0, -0x10

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->drawFlag(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;IIF)V

    .line 316
    :cond_5
    add-int/lit8 v13, v13, 0x1

    goto :goto_2

    .line 321
    :cond_6
    return-void
.end method

.method private drawItems(Landroid/graphics/Canvas;Lorg/json/JSONArray;F)V
    .locals 11

    .line 330
    if-nez p2, :cond_0

    return-void

    .line 331
    :cond_0
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_9

    .line 332
    invoke-virtual {p2, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    if-nez v2, :cond_1

    goto/16 :goto_4

    .line 333
    :cond_1
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

    invoke-static {v3, v2}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->liveItemTile(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;Lorg/json/JSONObject;)I

    move-result v3

    .line 334
    const-string v4, "tile"

    const/4 v5, -0x1

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    .line 335
    const-string v6, "y"

    const-string v7, "x"

    const/4 v8, 0x1

    if-ltz v3, :cond_2

    if-eq v3, v4, :cond_2

    .line 336
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->tileAtlas:Landroid/graphics/Bitmap;

    if-eqz v4, :cond_8

    .line 337
    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    .line 338
    new-instance v6, Landroid/graphics/Rect;

    rem-int/lit8 v7, v3, 0x10

    mul-int/lit8 v9, v7, 0x10

    div-int/lit8 v3, v3, 0x10

    mul-int/lit8 v10, v3, 0x10

    add-int/2addr v7, v8

    mul-int/lit8 v7, v7, 0x10

    add-int/2addr v3, v8

    mul-int/lit8 v3, v3, 0x10

    invoke-direct {v6, v9, v10, v7, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 339
    new-instance v3, Landroid/graphics/RectF;

    iget v7, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->panX:F

    int-to-float v8, v4

    mul-float/2addr v8, p3

    add-float/2addr v7, v8

    iget v8, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->panY:F

    int-to-float v9, v2

    mul-float/2addr v9, p3

    add-float/2addr v8, v9

    iget v9, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->panX:F

    add-int/lit8 v4, v4, 0x10

    int-to-float v4, v4

    mul-float/2addr v4, p3

    add-float/2addr v9, v4

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->panY:F

    add-int/lit8 v2, v2, 0x10

    int-to-float v2, v2

    mul-float/2addr v2, p3

    add-float/2addr v4, v2

    invoke-direct {v3, v7, v8, v9, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 340
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->tileAtlas:Landroid/graphics/Bitmap;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v6, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 341
    goto/16 :goto_4

    .line 344
    :cond_2
    const-string v3, "kind"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    .line 345
    const/4 v4, 0x4

    if-eq v3, v4, :cond_8

    const/16 v9, 0xb

    if-ne v3, v9, :cond_3

    goto/16 :goto_4

    .line 346
    :cond_3
    const-string v3, "name"

    const-string v9, ""

    invoke-virtual {v2, v3, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 348
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v9

    sparse-switch v9, :sswitch_data_0

    :cond_4
    goto :goto_1

    :sswitch_0
    const-string v4, "Mushroom / Fire Flower"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    const/4 v8, 0x2

    goto :goto_2

    :sswitch_1
    const-string v8, "1-Up Mushroom"

    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    move v8, v4

    goto :goto_2

    :sswitch_2
    const-string v4, "Vine"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    const/4 v8, 0x6

    goto :goto_2

    :sswitch_3
    const-string v4, "Star"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    const/4 v8, 0x3

    goto :goto_2

    :sswitch_4
    const-string v4, "Coin"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    move v8, v0

    goto :goto_2

    :sswitch_5
    const-string v4, "Multiple coins"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    goto :goto_2

    :sswitch_6
    const-string v4, "Poison Mushroom"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    const/4 v8, 0x5

    goto :goto_2

    :goto_1
    move v8, v5

    :goto_2
    packed-switch v8, :pswitch_data_0

    .line 356
    goto/16 :goto_4

    .line 355
    :pswitch_0
    const-string v3, "vine"

    goto :goto_3

    .line 354
    :pswitch_1
    const-string v3, "poison"

    goto :goto_3

    .line 353
    :pswitch_2
    const-string v3, "one_up"

    goto :goto_3

    .line 352
    :pswitch_3
    const-string v3, "star"

    goto :goto_3

    .line 351
    :pswitch_4
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->playerSize:I

    if-nez v3, :cond_5

    const-string v3, "mushroom"

    goto :goto_3

    :cond_5
    const-string v3, "flower"

    goto :goto_3

    .line 350
    :pswitch_5
    const-string v3, "multiple_coins"

    goto :goto_3

    .line 349
    :pswitch_6
    const-string v3, "coin"

    .line 358
    :goto_3
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->itemIcons:Ljava/util/HashMap;

    invoke-virtual {v4, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/Bitmap;

    if-nez v3, :cond_6

    goto/16 :goto_4

    .line 359
    :cond_6
    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->panX:F

    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v7, p3

    add-float/2addr v4, v7

    iget v7, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->panY:F

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, p3

    add-float/2addr v7, v2

    .line 360
    const/high16 v2, 0x41800000    # 16.0f

    mul-float/2addr v2, p3

    add-float v6, v4, v2

    const/4 v8, 0x0

    cmpg-float v8, v6, v8

    if-ltz v8, :cond_8

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->getWidth()I

    move-result v8

    int-to-float v8, v8

    cmpl-float v8, v4, v8

    if-gtz v8, :cond_8

    add-float/2addr v2, v7

    const/high16 v8, 0x42100000    # 36.0f

    invoke-direct {p0, v8}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->dp(F)F

    move-result v8

    cmpg-float v8, v2, v8

    if-ltz v8, :cond_8

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->getHeight()I

    move-result v8

    int-to-float v8, v8

    const/high16 v9, 0x41c00000    # 24.0f

    invoke-direct {p0, v9}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->dp(F)F

    move-result v9

    sub-float/2addr v8, v9

    cmpl-float v8, v7, v8

    if-lez v8, :cond_7

    goto :goto_4

    .line 361
    :cond_7
    new-instance v8, Landroid/graphics/RectF;

    invoke-direct {v8, v4, v7, v6, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 362
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v4, 0x31

    const/16 v6, 0xf

    const/16 v7, 0x5d

    invoke-static {v7, v4, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v8, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 363
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v4, 0xa0

    const/16 v6, 0x43

    const/16 v7, 0xe9

    invoke-static {v7, v4, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 364
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4, p3}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v8, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 365
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 366
    const/4 v2, 0x0

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v2, v8, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 331
    :cond_8
    :goto_4
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 368
    :cond_9
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x6e537d90 -> :sswitch_6
        -0x59af21ee -> :sswitch_5
        0x2022b1 -> :sswitch_4
        0x277a72 -> :sswitch_3
        0x28afca -> :sswitch_2
        0x100cf8a1 -> :sswitch_1
        0x67ab076c -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private drawLevel(Landroid/graphics/Canvas;)V
    .locals 13

    .line 282
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->selectedMap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    return-void

    .line 283
    :cond_0
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->scale()F

    move-result v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 284
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    const/high16 v1, 0x420c0000    # 35.0f

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->dp(F)F

    move-result v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->getWidth()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->getHeight()I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x41c00000    # 24.0f

    invoke-direct {p0, v5}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->dp(F)F

    move-result v5

    sub-float/2addr v4, v5

    const/4 v5, 0x0

    invoke-virtual {p1, v5, v1, v3, v4}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 285
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->selectedMap:Landroid/graphics/Bitmap;

    new-instance v3, Landroid/graphics/RectF;

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->panX:F

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->panY:F

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->panX:F

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->selectedMap:Landroid/graphics/Bitmap;

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v7, v0

    add-float/2addr v6, v7

    iget v7, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->panY:F

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->selectedMap:Landroid/graphics/Bitmap;

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    int-to-float v8, v8

    mul-float/2addr v8, v0

    add-float/2addr v7, v8

    invoke-direct {v3, v4, v5, v6, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {p1, v1, v5, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 286
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->entry:Lorg/json/JSONObject;

    .line 287
    const-string v3, "objects"

    if-eqz v1, :cond_1

    const-string v4, "items"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    invoke-direct {p0, p1, v4, v0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->drawItems(Landroid/graphics/Canvas;Lorg/json/JSONArray;F)V

    .line 288
    const-string v4, "pipes"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    invoke-direct {p0, p1, v4, v0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->drawPipes(Landroid/graphics/Canvas;Lorg/json/JSONArray;F)V

    .line 289
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->liveSprites:Lorg/json/JSONArray;

    invoke-direct {p0, p1, v4, v6, v0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->drawActors(Landroid/graphics/Canvas;Lorg/json/JSONArray;Lorg/json/JSONArray;F)V

    .line 290
    :cond_1
    if-nez v1, :cond_2

    move-object v1, v5

    goto :goto_0

    :cond_2
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    :goto_0
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->liveSprites:Lorg/json/JSONArray;

    invoke-direct {p0, p1, v1, v3, v0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->drawFlags(Landroid/graphics/Canvas;Lorg/json/JSONArray;Lorg/json/JSONArray;F)V

    .line 291
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->liveSprites:Lorg/json/JSONArray;

    invoke-direct {p0, p1, v1, v0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->drawLiveItems(Landroid/graphics/Canvas;Lorg/json/JSONArray;F)V

    .line 292
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->mode:I

    const/16 v3, 0xb

    if-ne v1, v3, :cond_b

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->mario:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_b

    .line 293
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->panX:F

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->x:I

    add-int/lit8 v3, v3, 0x8

    int-to-float v3, v3

    mul-float/2addr v3, v0

    add-float/2addr v1, v3

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->panY:F

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->y:I

    add-int/lit8 v4, v4, 0x21

    int-to-float v4, v4

    mul-float/2addr v4, v0

    add-float/2addr v3, v4

    .line 294
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->playerSize:I

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-eqz v4, :cond_3

    move v4, v7

    goto :goto_1

    :cond_3
    move v4, v6

    .line 295
    :goto_1
    const/high16 v8, 0x41800000    # 16.0f

    mul-float/2addr v0, v8

    const/high16 v8, 0x41a00000    # 20.0f

    invoke-direct {p0, v8}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->dp(F)F

    move-result v8

    invoke-static {v0, v8}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const/high16 v8, 0x40000000    # 2.0f

    if-eqz v4, :cond_4

    mul-float v9, v0, v8

    goto :goto_2

    :cond_4
    move v9, v0

    .line 296
    :goto_2
    new-instance v10, Landroid/graphics/RectF;

    div-float/2addr v0, v8

    sub-float v8, v1, v0

    sub-float v9, v3, v9

    add-float/2addr v0, v1

    invoke-direct {v10, v8, v9, v0, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 297
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    iget-wide v11, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->lastMoveAt:J

    sub-long/2addr v8, v11

    const-wide/16 v11, 0xa0

    cmp-long v0, v8, v11

    if-gez v0, :cond_5

    move v0, v7

    goto :goto_3

    :cond_5
    move v0, v6

    .line 298
    :goto_3
    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

    iget v8, v8, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->playerState:I

    if-eq v8, v7, :cond_7

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

    iget v8, v8, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->playerState:I

    const/16 v9, 0xd

    if-ne v8, v9, :cond_6

    goto :goto_4

    :cond_6
    if-eqz v0, :cond_8

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    const-wide/16 v11, 0x6e

    div-long/2addr v8, v11

    long-to-int v0, v8

    rem-int/lit8 v0, v0, 0x2

    add-int/lit8 v6, v0, 0x1

    goto :goto_5

    :cond_7
    :goto_4
    const/4 v6, 0x3

    .line 299
    :cond_8
    :goto_5
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->marioFrames:[[Landroid/graphics/Bitmap;

    aget-object v0, v0, v4

    aget-object v0, v0, v6

    .line 300
    if-nez v0, :cond_9

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->mario:Landroid/graphics/Bitmap;

    .line 301
    :cond_9
    iget-boolean v4, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->facingLeft:Z

    if-eqz v4, :cond_a

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    const/high16 v4, -0x40800000    # -1.0f

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-virtual {p1, v4, v6, v1, v3}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 302
    :cond_a
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v5, v10, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 303
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->facingLeft:Z

    if-eqz v0, :cond_b

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 305
    :cond_b
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 306
    return-void
.end method

.method private drawLiveItems(Landroid/graphics/Canvas;Lorg/json/JSONArray;F)V
    .locals 11

    .line 378
    if-eqz p2, :cond_8

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->mode:I

    const/16 v1, 0xb

    if-eq v0, v1, :cond_0

    goto/16 :goto_4

    .line 379
    :cond_0
    const/4 v0, 0x0

    move v2, v0

    :goto_0
    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_7

    .line 380
    invoke-virtual {p2, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-nez v3, :cond_1

    goto/16 :goto_3

    .line 382
    :cond_1
    const-string v4, "id"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v5

    const/4 v6, -0x1

    if-ne v5, v1, :cond_2

    const-string v5, "coin"

    goto :goto_1

    .line 383
    :cond_2
    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v5

    const/16 v7, 0xc

    if-ne v5, v7, :cond_6

    .line 384
    const-string v5, "itemType"

    invoke-virtual {v3, v5, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    packed-switch v5, :pswitch_data_0

    .line 390
    :pswitch_0
    goto/16 :goto_3

    .line 389
    :pswitch_1
    const-string v5, "poison"

    goto :goto_1

    .line 388
    :pswitch_2
    const-string v5, "one_up"

    goto :goto_1

    .line 387
    :pswitch_3
    const-string v5, "star"

    goto :goto_1

    .line 386
    :pswitch_4
    const-string v5, "flower"

    goto :goto_1

    .line 385
    :pswitch_5
    const-string v5, "mushroom"

    .line 393
    :goto_1
    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->itemIcons:Ljava/util/HashMap;

    invoke-virtual {v7, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/Bitmap;

    if-nez v5, :cond_3

    goto :goto_3

    .line 394
    :cond_3
    iget v7, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->panX:F

    const-string v8, "x"

    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v8

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    if-ne v4, v1, :cond_4

    const/4 v4, 0x4

    goto :goto_2

    :cond_4
    move v4, v0

    :goto_2
    sub-int/2addr v8, v4

    int-to-float v4, v8

    mul-float/2addr v4, p3

    add-float/2addr v7, v4

    .line 395
    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->panY:F

    const-string v8, "y"

    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, p3

    add-float/2addr v4, v3

    .line 396
    const/high16 v3, 0x41800000    # 16.0f

    mul-float/2addr v3, p3

    add-float v8, v7, v3

    const/4 v9, 0x0

    cmpg-float v9, v8, v9

    if-ltz v9, :cond_6

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->getWidth()I

    move-result v9

    int-to-float v9, v9

    cmpl-float v9, v7, v9

    if-gtz v9, :cond_6

    add-float/2addr v3, v4

    const/high16 v9, 0x420c0000    # 35.0f

    invoke-direct {p0, v9}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->dp(F)F

    move-result v9

    cmpg-float v9, v3, v9

    if-ltz v9, :cond_6

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->getHeight()I

    move-result v9

    int-to-float v9, v9

    const/high16 v10, 0x41c00000    # 24.0f

    invoke-direct {p0, v10}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->dp(F)F

    move-result v10

    sub-float/2addr v9, v10

    cmpl-float v9, v4, v9

    if-lez v9, :cond_5

    goto :goto_3

    .line 397
    :cond_5
    iget-object v9, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v9, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 398
    new-instance v6, Landroid/graphics/RectF;

    invoke-direct {v6, v7, v4, v8, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {p1, v5, v4, v6, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 379
    :cond_6
    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 400
    :cond_7
    return-void

    .line 378
    :cond_8
    :goto_4
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method private drawPipes(Landroid/graphics/Canvas;Lorg/json/JSONArray;F)V
    .locals 7

    .line 402
    if-nez p2, :cond_0

    return-void

    .line 403
    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_5

    .line 404
    invoke-virtual {p2, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    if-nez v1, :cond_1

    goto/16 :goto_2

    .line 405
    :cond_1
    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->panX:F

    const-string v3, "x"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, p3

    add-float/2addr v2, v3

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->panY:F

    const-string v4, "y"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    add-int/lit8 v4, v4, -0x6

    int-to-float v4, v4

    mul-float/2addr v4, p3

    add-float/2addr v3, v4

    .line 406
    const/4 v4, 0x0

    cmpg-float v4, v2, v4

    if-ltz v4, :cond_4

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->getWidth()I

    move-result v4

    int-to-float v4, v4

    cmpl-float v4, v2, v4

    if-gtz v4, :cond_4

    const/high16 v4, 0x42100000    # 36.0f

    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->dp(F)F

    move-result v4

    cmpg-float v4, v3, v4

    if-ltz v4, :cond_4

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->getHeight()I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x41c00000    # 24.0f

    invoke-direct {p0, v5}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->dp(F)F

    move-result v5

    sub-float/2addr v4, v5

    cmpl-float v4, v3, v4

    if-lez v4, :cond_2

    goto/16 :goto_2

    .line 407
    :cond_2
    const-string v4, "direction"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v4, "right"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 408
    new-instance v4, Landroid/graphics/Path;

    invoke-direct {v4}, Landroid/graphics/Path;-><init>()V

    .line 409
    const/high16 v5, 0x40a00000    # 5.0f

    if-eqz v1, :cond_3

    invoke-direct {p0, v5}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->dp(F)F

    move-result v1

    sub-float v1, v2, v1

    invoke-direct {p0, v5}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->dp(F)F

    move-result v6

    sub-float v6, v3, v6

    invoke-virtual {v4, v1, v6}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-direct {p0, v5}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->dp(F)F

    move-result v1

    add-float/2addr v1, v2

    invoke-virtual {v4, v1, v3}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-direct {p0, v5}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->dp(F)F

    move-result v1

    sub-float/2addr v2, v1

    invoke-direct {p0, v5}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->dp(F)F

    move-result v1

    add-float/2addr v3, v1

    invoke-virtual {v4, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_1

    .line 410
    :cond_3
    invoke-direct {p0, v5}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->dp(F)F

    move-result v1

    sub-float v1, v2, v1

    invoke-direct {p0, v5}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->dp(F)F

    move-result v6

    sub-float v6, v3, v6

    invoke-virtual {v4, v1, v6}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-direct {p0, v5}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->dp(F)F

    move-result v1

    add-float/2addr v1, v2

    invoke-direct {p0, v5}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->dp(F)F

    move-result v6

    sub-float v6, v3, v6

    invoke-virtual {v4, v1, v6}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-direct {p0, v5}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->dp(F)F

    move-result v1

    add-float/2addr v3, v1

    invoke-virtual {v4, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 411
    :goto_1
    invoke-virtual {v4}, Landroid/graphics/Path;->close()V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v2, -0x1000000

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 412
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->dp(F)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v2, -0x10000

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 403
    :cond_4
    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    .line 414
    :cond_5
    return-void
.end method

.method private drawWorld(Landroid/graphics/Canvas;)V
    .locals 8

    .line 275
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->worldMap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    return-void

    .line 276
    :cond_0
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->scale()F

    move-result v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 277
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    const/high16 v1, 0x420c0000    # 35.0f

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->dp(F)F

    move-result v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    const/4 v4, 0x0

    invoke-virtual {p1, v4, v1, v2, v3}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 278
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->worldMap:Landroid/graphics/Bitmap;

    new-instance v2, Landroid/graphics/RectF;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->panX:F

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->panY:F

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->panX:F

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->worldMap:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, v0

    add-float/2addr v5, v6

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->panY:F

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->worldMap:Landroid/graphics/Bitmap;

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v7, v0

    add-float/2addr v6, v7

    invoke-direct {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {p1, v1, v3, v2, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 279
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 280
    return-void
.end method

.method private static key(Ljava/lang/String;I)Ljava/lang/String;
    .locals 1

    .line 99
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ":"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private label(Landroid/graphics/Canvas;Ljava/lang/String;FFIF)V
    .locals 1

    .line 470
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->paint:Landroid/graphics/Paint;

    invoke-direct {p0, p6}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->dp(F)F

    move-result p6

    invoke-virtual {p5, p6}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->paint:Landroid/graphics/Paint;

    const-string p6, "sans-serif-medium"

    const/4 v0, 0x0

    invoke-static {p6, v0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p6

    invoke-virtual {p5, p6}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 471
    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, p5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 472
    return-void
.end method

.method private static liveItemTile(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;Lorg/json/JSONObject;)I
    .locals 5

    .line 370
    const/4 v0, -0x1

    if-eqz p0, :cond_5

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->tilePages:[[B

    if-nez v1, :cond_0

    goto :goto_2

    .line 371
    :cond_0
    const-string v1, "x"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    const-string v2, "y"

    invoke-virtual {p1, v2, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    .line 372
    if-ltz v1, :cond_4

    if-ltz p1, :cond_4

    const/16 v2, 0x100

    if-lt p1, v2, :cond_1

    goto :goto_1

    .line 373
    :cond_1
    div-int/lit16 v3, v1, 0x100

    .line 374
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->tilePages:[[B

    array-length v4, v4

    if-ge v3, v4, :cond_3

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->tilePages:[[B

    aget-object v4, v4, v3

    if-nez v4, :cond_2

    goto :goto_0

    .line 375
    :cond_2
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->tilePages:[[B

    aget-object p0, p0, v3

    div-int/lit8 p1, p1, 0x10

    mul-int/lit8 p1, p1, 0x10

    rem-int/2addr v1, v2

    div-int/lit8 v1, v1, 0x10

    add-int/2addr p1, v1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    return p0

    .line 374
    :cond_3
    :goto_0
    return v0

    .line 372
    :cond_4
    :goto_1
    return v0

    .line 370
    :cond_5
    :goto_2
    return v0
.end method

.method private loadSpriteFrames()V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 101
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 102
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "games/super_mario_bros_deluxe/maps/super_mario_bros_deluxe_maps_v1.1.zip"

    invoke-direct {v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 104
    :cond_0
    :goto_0
    :try_start_0
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v3, 0x2

    const-string v4, ".png"

    const/4 v5, 0x4

    const/4 v6, 0x0

    if-eqz v2, :cond_a

    .line 105
    :try_start_1
    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v2

    .line 106
    invoke-virtual {v2, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    const-string v4, "maps/mario"

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v7, "maps/items/"

    const-string v8, "maps/actors/"

    if-nez v4, :cond_1

    :try_start_2
    invoke-virtual {v2, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_1

    invoke-virtual {v2, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "maps/flags/"

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_1

    goto :goto_0

    .line 107
    :cond_1
    new-instance v4, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v4}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v9, 0x1000

    new-array v9, v9, [B

    .line 108
    :goto_1
    invoke-virtual {v1, v9}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->read([B)I

    move-result v10

    const/4 v11, -0x1

    if-eq v10, v11, :cond_2

    invoke-virtual {v4, v9, v6, v10}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_1

    .line 109
    :cond_2
    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    .line 110
    array-length v9, v4

    invoke-static {v4, v6, v9}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 111
    if-nez v4, :cond_3

    goto :goto_0

    .line 112
    :cond_3
    const-string v9, "maps/flags/pole.png"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_4

    iput-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->poleFlag:Landroid/graphics/Bitmap;

    goto :goto_0

    .line 113
    :cond_4
    const-string v9, "maps/flags/castle.png"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5

    iput-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->castleFlag:Landroid/graphics/Bitmap;

    goto :goto_0

    .line 114
    :cond_5
    invoke-virtual {v2, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_6

    .line 115
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->itemIcons:Ljava/util/HashMap;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v6

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v7

    sub-int/2addr v7, v5

    invoke-virtual {v2, v6, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 116
    goto/16 :goto_0

    .line 118
    :cond_6
    invoke-virtual {v2, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_7

    invoke-virtual {v0, v2, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_0

    .line 119
    :cond_7
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v7

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v8

    sub-int/2addr v8, v5

    invoke-virtual {v2, v7, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 120
    const/16 v5, 0x5f

    invoke-virtual {v2, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const/4 v7, 0x1

    if-ge v5, v7, :cond_8

    goto/16 :goto_0

    .line 122
    :cond_8
    :try_start_3
    invoke-virtual {v2, v6, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    .line 123
    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v2, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 124
    if-ltz v6, :cond_0

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->actorFrames:[[Landroid/graphics/Bitmap;

    array-length v5, v5

    if-ge v6, v5, :cond_0

    if-ltz v2, :cond_0

    if-lt v2, v3, :cond_9

    goto/16 :goto_0

    .line 125
    :cond_9
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->actorFrames:[[Landroid/graphics/Bitmap;

    aget-object v3, v3, v6

    aput-object v4, v3, v2
    :try_end_3
    .catch Ljava/lang/NumberFormatException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_2

    .line 126
    :catch_0
    move-exception v2

    :goto_2
    nop

    .line 127
    goto/16 :goto_0

    .line 128
    :cond_a
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->close()V

    .line 129
    const-string v1, "maps/mario.png"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->mario:Landroid/graphics/Bitmap;

    .line 130
    move v1, v6

    :goto_3
    if-ge v1, v3, :cond_f

    move v2, v6

    :goto_4
    if-ge v2, v5, :cond_e

    .line 131
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    if-nez v1, :cond_b

    const-string v8, "small"

    goto :goto_5

    :cond_b
    const-string v8, "big"

    :goto_5
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "_"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    if-nez v2, :cond_c

    const-string v8, "idle"

    goto :goto_6

    :cond_c
    const/4 v8, 0x3

    if-ne v2, v8, :cond_d

    const-string v8, "jump"

    goto :goto_6

    :cond_d
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "walk_"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    add-int/lit8 v9, v2, -0x1

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    :goto_6
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 132
    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->marioFrames:[[Landroid/graphics/Bitmap;

    aget-object v8, v8, v1

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "maps/mario_"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/graphics/Bitmap;

    aput-object v7, v8, v2

    .line 130
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_e
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 134
    :cond_f
    return-void

    .line 102
    :catchall_0
    move-exception v0

    :try_start_4
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_7

    :catchall_1
    move-exception v1

    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_7
    throw v0
.end method

.method private static mapXFloor(I)I
    .locals 1

    .line 248
    add-int/lit16 p0, p0, -0x100

    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private poll(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;)V
    .locals 43

    .line 148
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;

    if-ne v2, v0, :cond_2e

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->isShown()Z

    move-result v2

    if-nez v2, :cond_0

    goto/16 :goto_19

    .line 150
    :cond_0
    :try_start_0
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 151
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;->pair:Ljava/lang/reflect/Constructor;

    const-wide/16 v4, 0x134

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    const/16 v7, 0x10

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array {v6, v8}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 152
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;->pair:Ljava/lang/reflect/Constructor;

    const-wide/32 v8, 0xc160

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    const/16 v10, 0xa0

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    filled-new-array {v6, v11}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 153
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;->pair:Ljava/lang/reflect/Constructor;

    const-wide/32 v11, 0xffa7

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    const/16 v13, 0x14

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    filled-new-array {v6, v14}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 154
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;->pair:Ljava/lang/reflect/Constructor;

    const-wide/32 v14, 0xff70

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    const/4 v14, 0x1

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    filled-new-array {v6, v15}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 155
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;->pair:Ljava/lang/reflect/Constructor;

    const-wide/32 v16, 0xd000

    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    const/16 v15, 0x5a

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    filled-new-array {v6, v13}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 156
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;->pair:Ljava/lang/reflect/Constructor;

    const-wide/32 v19, 0xd11d

    invoke-static/range {v19 .. v20}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    const/16 v13, 0xf

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    filled-new-array {v6, v15}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 157
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;->pair:Ljava/lang/reflect/Constructor;

    const-wide/32 v21, 0xc1c1

    invoke-static/range {v21 .. v22}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    filled-new-array {v6, v15}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 158
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;->read:Ljava/lang/reflect/Method;

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;->client:Ljava/lang/Object;

    const-wide/16 v23, 0xb4

    invoke-static/range {v23 .. v24}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    filled-new-array {v2, v15}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v3, v6, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    .line 159
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    .line 160
    if-eqz v3, :cond_2c

    array-length v6, v3

    if-lt v6, v7, :cond_2c

    const/4 v6, 0x0

    aget-byte v8, v3, v6

    const/16 v9, 0x4d

    if-ne v8, v9, :cond_2c

    aget-byte v8, v3, v14

    const/16 v9, 0x41

    if-ne v8, v9, :cond_2c

    const/4 v8, 0x2

    aget-byte v9, v3, v8

    const/16 v11, 0x52

    if-ne v9, v11, :cond_2c

    const/4 v9, 0x3

    aget-byte v11, v3, v9

    const/16 v12, 0x49

    if-ne v11, v12, :cond_2c

    const/4 v11, 0x4

    aget-byte v3, v3, v11

    const/16 v12, 0x4f

    if-eq v3, v12, :cond_1

    goto/16 :goto_17

    .line 163
    :cond_1
    if-eqz v4, :cond_2b

    array-length v3, v4

    if-lt v3, v10, :cond_2b

    if-eqz v5, :cond_2b

    array-length v3, v5

    const/16 v10, 0x14

    if-ge v3, v10, :cond_2

    goto/16 :goto_16

    .line 164
    :cond_2
    const/16 v3, 0xe

    invoke-static {v5, v3}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->u([BI)I

    move-result v3

    invoke-static {v4, v9}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->u([BI)I

    move-result v10

    invoke-static {v4, v8}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->u([BI)I

    move-result v12

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->u([BI)I

    move-result v15

    invoke-static {v5, v14}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->u([BI)I

    move-result v18

    const/16 v11, 0x8

    shl-int/lit8 v18, v18, 0x8

    or-int v15, v15, v18

    .line 165
    invoke-static {v5, v8}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->u([BI)I

    move-result v18

    invoke-static {v5, v9}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->u([BI)I

    move-result v26

    shl-int/lit8 v26, v26, 0x8

    or-int v30, v18, v26

    const/16 v7, 0x11

    invoke-static {v5, v7}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->u([BI)I

    move-result v7

    const/16 v8, 0x12

    invoke-static {v5, v8}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->u([BI)I

    move-result v8

    shl-int/2addr v8, v11

    or-int v31, v7, v8

    const/16 v7, 0x13

    invoke-static {v5, v7}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->u([BI)I

    move-result v32

    .line 166
    const-wide/32 v7, 0xff70

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-interface {v2, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [B

    invoke-static/range {v19 .. v20}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-interface {v2, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [B

    invoke-static/range {v21 .. v22}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v2, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    .line 167
    if-eqz v5, :cond_3

    array-length v9, v5

    if-lez v9, :cond_3

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->u([BI)I

    move-result v5

    and-int/lit8 v5, v5, 0x7

    if-gt v5, v14, :cond_3

    move v5, v14

    goto :goto_0

    :cond_3
    move v5, v6

    .line 168
    :goto_0
    new-instance v9, Lorg/json/JSONArray;

    invoke-direct {v9}, Lorg/json/JSONArray;-><init>()V

    .line 169
    if-eqz v5, :cond_d

    if-eqz v7, :cond_d

    array-length v6, v7

    const/16 v11, 0x5a

    if-lt v6, v11, :cond_d

    const/16 v6, 0xb

    if-ne v3, v6, :cond_d

    .line 170
    const/4 v6, 0x0

    :goto_1
    if-ge v6, v13, :cond_c

    .line 171
    invoke-static {v7, v6}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->u([BI)I

    move-result v11

    add-int/lit8 v13, v6, 0xf

    invoke-static {v7, v13}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->u([BI)I

    move-result v13

    .line 172
    if-nez v11, :cond_5

    const/16 v11, 0xa

    if-ne v13, v11, :cond_4

    goto :goto_3

    :cond_4
    :goto_2
    move-object/from16 v20, v2

    move-object/from16 v21, v7

    const/16 v7, 0xf

    goto/16 :goto_5

    :cond_5
    :goto_3
    if-eqz v13, :cond_b

    if-eq v13, v14, :cond_b

    const/16 v11, 0xd

    if-eq v13, v11, :cond_b

    const/16 v11, 0xe

    if-eq v13, v11, :cond_b

    const/16 v11, 0x1d

    if-ne v13, v11, :cond_6

    goto :goto_2

    .line 173
    :cond_6
    add-int/lit8 v11, v6, 0x1e

    invoke-static {v7, v11}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->u([BI)I

    move-result v11

    add-int/lit8 v14, v6, 0x2d

    invoke-static {v7, v14}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->u([BI)I

    move-result v14

    const/16 v16, 0x8

    shl-int/lit8 v14, v14, 0x8

    or-int/2addr v11, v14

    .line 174
    add-int/lit8 v14, v6, 0x3c

    invoke-static {v7, v14}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->u([BI)I

    move-result v14

    move-object/from16 v20, v2

    add-int/lit8 v2, v6, 0x4b

    invoke-static {v7, v2}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->u([BI)I

    move-result v2

    const/16 v16, 0x8

    shl-int/lit8 v2, v2, 0x8

    or-int/2addr v2, v14

    .line 175
    invoke-static {v15}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->mapXFloor(I)I

    move-result v14

    if-lt v11, v14, :cond_a

    add-int/lit16 v14, v15, 0x200

    if-gt v11, v14, :cond_a

    const/16 v14, 0xff

    if-le v2, v14, :cond_7

    move-object/from16 v21, v7

    const/16 v7, 0xf

    goto :goto_5

    .line 176
    :cond_7
    new-instance v14, Lorg/json/JSONObject;

    invoke-direct {v14}, Lorg/json/JSONObject;-><init>()V

    move-object/from16 v21, v7

    const-string v7, "x"

    invoke-virtual {v14, v7, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v7, "y"

    invoke-virtual {v14, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "id"

    invoke-virtual {v14, v2, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 177
    const/16 v2, 0xc

    if-ne v13, v2, :cond_8

    if-eqz v8, :cond_8

    array-length v2, v8

    const/16 v7, 0xf

    if-lt v2, v7, :cond_9

    const-string v2, "itemType"

    invoke-static {v8, v6}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->u([BI)I

    move-result v11

    invoke-virtual {v14, v2, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    goto :goto_4

    :cond_8
    const/16 v7, 0xf

    .line 178
    :cond_9
    :goto_4
    invoke-virtual {v9, v14}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_5

    .line 175
    :cond_a
    move-object/from16 v21, v7

    const/16 v7, 0xf

    goto :goto_5

    .line 172
    :cond_b
    move-object/from16 v20, v2

    move-object/from16 v21, v7

    const/16 v7, 0xf

    .line 170
    :goto_5
    add-int/lit8 v6, v6, 0x1

    move v13, v7

    move-object/from16 v2, v20

    move-object/from16 v7, v21

    const/4 v14, 0x1

    goto/16 :goto_1

    :cond_c
    move-object/from16 v20, v2

    move-object/from16 v21, v7

    goto :goto_6

    .line 169
    :cond_d
    move-object/from16 v20, v2

    move-object/from16 v21, v7

    .line 181
    :goto_6
    const/4 v2, 0x0

    invoke-static {v4, v2}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->u([BI)I

    move-result v4

    if-nez v4, :cond_e

    const-string v2, "original"

    goto :goto_7

    :cond_e
    const-string v2, "super_players"

    .line 182
    :goto_7
    const-string v4, "original"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_f

    const/16 v4, 0x20

    goto :goto_8

    :cond_f
    const/16 v4, 0x34

    :goto_8
    if-lt v10, v4, :cond_10

    return-void

    .line 183
    :cond_10
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;->rooms:Ljava/util/Map;

    invoke-static {v2, v12}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->key(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/json/JSONObject;

    .line 184
    if-nez v4, :cond_11

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;->levels:Ljava/util/Map;

    invoke-static {v2, v10}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->key(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/json/JSONObject;

    .line 185
    :cond_11
    if-nez v4, :cond_12

    return-void

    .line 186
    :cond_12
    const-string v6, "id"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    invoke-static {v2, v6}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->key(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    .line 187
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;->maps:Ljava/util/Map;

    invoke-interface {v7, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/graphics/Bitmap;

    .line 188
    if-nez v7, :cond_16

    const-string v7, "image"

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v1, v7}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->readPackage(Ljava/lang/String;)[B

    move-result-object v7

    if-nez v7, :cond_13

    return-void

    .line 189
    :cond_13
    array-length v8, v7

    const/4 v11, 0x0

    invoke-static {v7, v11, v8}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v7

    if-nez v7, :cond_14

    return-void

    .line 190
    :cond_14
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;->maps:Ljava/util/Map;

    invoke-interface {v8}, Ljava/util/Map;->size()I

    move-result v8

    const/4 v11, 0x3

    if-le v8, v11, :cond_15

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;->maps:Ljava/util/Map;

    invoke-interface {v8}, Ljava/util/Map;->clear()V

    :cond_15
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;->maps:Ljava/util/Map;

    invoke-interface {v8, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v34, v7

    goto :goto_9

    .line 188
    :cond_16
    move-object/from16 v34, v7

    .line 191
    :goto_9
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;->tileAtlases:Ljava/util/Map;

    invoke-interface {v7, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/graphics/Bitmap;

    .line 192
    if-nez v7, :cond_18

    const-string v8, "image"

    invoke-virtual {v4, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v11, "^maps/"

    const-string v13, "maps/tiles/"

    invoke-virtual {v8, v11, v13}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v1, v8}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->readPackage(Ljava/lang/String;)[B

    move-result-object v8

    .line 193
    if-eqz v8, :cond_18

    array-length v7, v8

    const/4 v11, 0x0

    invoke-static {v8, v11, v7}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v7

    .line 194
    if-eqz v7, :cond_18

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;->tileAtlases:Ljava/util/Map;

    invoke-interface {v8}, Ljava/util/Map;->size()I

    move-result v8

    const/4 v11, 0x3

    if-le v8, v11, :cond_17

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;->tileAtlases:Ljava/util/Map;

    invoke-interface {v8}, Ljava/util/Map;->clear()V

    :cond_17
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;->tileAtlases:Ljava/util/Map;

    invoke-interface {v8, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 195
    :cond_18
    move-object/from16 v35, v7

    .line 196
    const/16 v7, 0xb

    const/4 v8, 0x0

    if-ne v3, v7, :cond_23

    .line 197
    const-string v7, "screens"

    const/4 v11, 0x0

    invoke-virtual {v4, v7, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    .line 198
    if-lez v7, :cond_22

    const/16 v11, 0x20

    if-gt v7, v11, :cond_22

    .line 199
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;->tileKey:Ljava/lang/String;

    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_19

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;->tilePages:[[B

    if-eqz v8, :cond_19

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;->tilePages:[[B

    array-length v8, v8

    if-eq v8, v7, :cond_1a

    .line 200
    :cond_19
    iput-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;->tileKey:Ljava/lang/String;

    new-array v6, v7, [[B

    iput-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;->tilePages:[[B

    .line 202
    :cond_1a
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 203
    add-int/lit8 v8, v7, -0x1

    div-int/lit16 v11, v15, 0x100

    const/4 v13, 0x0

    invoke-static {v13, v11}, Ljava/lang/Math;->max(II)I

    move-result v11

    invoke-static {v8, v11}, Ljava/lang/Math;->min(II)I

    move-result v11

    .line 204
    add-int/lit8 v14, v11, -0x2

    invoke-static {v13, v14}, Ljava/lang/Math;->max(II)I

    move-result v14

    :goto_a
    add-int/lit8 v13, v11, 0x2

    invoke-static {v8, v13}, Ljava/lang/Math;->min(II)I

    move-result v13

    const-wide/16 v27, 0x100

    const-wide/32 v36, 0x14000

    move/from16 v17, v8

    if-gt v14, v13, :cond_1b

    .line 205
    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;->pair:Ljava/lang/reflect/Constructor;

    move-object/from16 v22, v9

    int-to-long v8, v14

    mul-long v8, v8, v27

    add-long v8, v8, v36

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    const/16 v9, 0x100

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array {v8, v9}, [Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v13, v8}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 204
    add-int/lit8 v14, v14, 0x1

    move/from16 v8, v17

    move-object/from16 v9, v22

    goto :goto_a

    .line 206
    :cond_1b
    move-object/from16 v22, v9

    const/4 v8, 0x0

    :goto_b
    if-ge v8, v7, :cond_1e

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v9

    const/16 v13, 0x8

    if-ge v9, v13, :cond_1e

    .line 207
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;->tilePages:[[B

    aget-object v9, v9, v8

    if-nez v9, :cond_1d

    sub-int v9, v8, v11

    invoke-static {v9}, Ljava/lang/Math;->abs(I)I

    move-result v9

    const/4 v14, 0x2

    if-gt v9, v14, :cond_1c

    move/from16 v17, v11

    goto :goto_c

    .line 208
    :cond_1c
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;->pair:Ljava/lang/reflect/Constructor;

    int-to-long v13, v8

    mul-long v13, v13, v27

    add-long v13, v13, v36

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    move/from16 v17, v11

    const/16 v14, 0x100

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    filled-new-array {v13, v11}, [Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_c

    .line 207
    :cond_1d
    move/from16 v17, v11

    .line 206
    :goto_c
    add-int/lit8 v8, v8, 0x1

    move/from16 v11, v17

    goto :goto_b

    .line 210
    :cond_1e
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;->read:Ljava/lang/reflect/Method;

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;->client:Ljava/lang/Object;

    invoke-static/range {v23 .. v24}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    filled-new-array {v6, v11}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v8, v9, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map;

    .line 211
    const/4 v8, 0x0

    :goto_d
    if-ge v8, v7, :cond_21

    .line 212
    int-to-long v13, v8

    mul-long v13, v13, v27

    add-long v13, v13, v36

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v6, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [B

    .line 213
    if-eqz v9, :cond_1f

    array-length v11, v9

    const/16 v13, 0x100

    if-ne v11, v13, :cond_20

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;->tilePages:[[B

    aput-object v9, v11, v8

    goto :goto_e

    :cond_1f
    const/16 v13, 0x100

    .line 211
    :cond_20
    :goto_e
    add-int/lit8 v8, v8, 0x1

    goto :goto_d

    .line 215
    :cond_21
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;->tilePages:[[B

    invoke-virtual {v6}, [[B->clone()Ljava/lang/Object;

    move-result-object v6

    move-object v8, v6

    check-cast v8, [[B

    goto :goto_f

    .line 198
    :cond_22
    move-object/from16 v22, v9

    goto :goto_f

    .line 217
    :cond_23
    move-object/from16 v22, v9

    const-string v6, ""

    iput-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;->tileKey:Ljava/lang/String;

    const/4 v6, 0x0

    iput-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;->tilePages:[[B

    :goto_f
    move-object/from16 v36, v8

    .line 218
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;->levels:Ljava/util/Map;

    invoke-static {v2, v10}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->key(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/json/JSONObject;

    .line 219
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;->worlds:Ljava/util/Map;

    invoke-static {v2, v10}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->key(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/graphics/Bitmap;

    .line 220
    if-nez v7, :cond_25

    if-eqz v6, :cond_25

    const-string v8, "worldImage"

    invoke-virtual {v6, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v1, v6}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->readPackage(Ljava/lang/String;)[B

    move-result-object v6

    .line 221
    if-eqz v6, :cond_25

    array-length v7, v6

    const/4 v8, 0x0

    invoke-static {v6, v8, v7}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v6

    .line 222
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;->worlds:Ljava/util/Map;

    invoke-interface {v7}, Ljava/util/Map;->size()I

    move-result v7

    const/4 v8, 0x3

    if-le v7, v8, :cond_24

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;->worlds:Ljava/util/Map;

    invoke-interface {v7}, Ljava/util/Map;->clear()V

    :cond_24
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;->worlds:Ljava/util/Map;

    invoke-static {v2, v10}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->key(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v7, v8, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v37, v6

    goto :goto_10

    .line 223
    :cond_25
    move-object/from16 v37, v7

    :goto_10
    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

    if-eqz v5, :cond_26

    if-eqz v21, :cond_26

    move-object/from16 v7, v21

    array-length v5, v7

    const/16 v7, 0x5a

    if-lt v5, v7, :cond_26

    const/16 v40, 0x1

    goto :goto_11

    :cond_26
    const/16 v40, 0x0

    .line 225
    :goto_11
    if-eqz v20, :cond_28

    move-object/from16 v5, v20

    array-length v7, v5

    const/16 v8, 0x10

    if-ge v7, v8, :cond_27

    goto :goto_12

    :cond_27
    const/4 v7, 0x4

    invoke-static {v5, v7}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->u([BI)I

    move-result v7

    move/from16 v41, v7

    goto :goto_13

    :cond_28
    move-object/from16 v5, v20

    :goto_12
    const/16 v41, 0x0

    :goto_13
    if-eqz v5, :cond_2a

    array-length v7, v5

    const/16 v8, 0x10

    if-ge v7, v8, :cond_29

    goto :goto_14

    :cond_29
    const/4 v7, 0x0

    invoke-static {v5, v7}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->u([BI)I

    move-result v5

    move/from16 v42, v5

    goto :goto_15

    :cond_2a
    :goto_14
    const/16 v42, 0x0

    :goto_15
    move-object/from16 v25, v6

    move-object/from16 v26, v2

    move/from16 v27, v10

    move/from16 v28, v12

    move/from16 v29, v15

    move/from16 v33, v3

    move-object/from16 v38, v4

    move-object/from16 v39, v22

    invoke-direct/range {v25 .. v42}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;-><init>(Ljava/lang/String;IIIIIIILandroid/graphics/Bitmap;Landroid/graphics/Bitmap;[[BLandroid/graphics/Bitmap;Lorg/json/JSONObject;Lorg/json/JSONArray;ZII)V

    .line 226
    iput-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

    .line 227
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;->queued:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v2

    if-eqz v2, :cond_2d

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$$ExternalSyntheticLambda1;

    invoke-direct {v2, v1, v0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;)V

    invoke-virtual {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->postOnAnimation(Ljava/lang/Runnable;)V

    goto :goto_18

    .line 163
    :cond_2b
    :goto_16
    return-void

    .line 161
    :cond_2c
    :goto_17
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1, v0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;)V

    invoke-virtual {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 230
    :catch_0
    move-exception v0

    :cond_2d
    :goto_18
    nop

    .line 231
    return-void

    .line 148
    :cond_2e
    :goto_19
    return-void
.end method

.method private readPackage(Ljava/lang/String;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 136
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "games/super_mario_bros_deluxe/maps/super_mario_bros_deluxe_maps_v1.1.zip"

    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 138
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 139
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 140
    :goto_0
    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_1

    const/4 v3, 0x0

    invoke-virtual {p1, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 141
    :cond_1
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 143
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->close()V

    .line 141
    return-object p1

    .line 143
    :cond_2
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->close()V

    .line 144
    const/4 p1, 0x0

    return-object p1

    .line 136
    :catchall_0
    move-exception p1

    :try_start_1
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p1
.end method

.method private scale()F
    .locals 3

    .line 251
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->worldView:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->worldMap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    return v0

    .line 252
    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x41c00000    # 24.0f

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->dp(F)F

    move-result v1

    sub-float/2addr v0, v1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->worldMap:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x42500000    # 52.0f

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->dp(F)F

    move-result v2

    sub-float/2addr v1, v2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->worldMap:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 253
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->worldZoom:F

    mul-float/2addr v0, v1

    return v0

    .line 254
    :cond_1
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x428c0000    # 70.0f

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->dp(F)F

    move-result v1

    sub-float/2addr v0, v1

    const/high16 v1, 0x43960000    # 300.0f

    div-float/2addr v0, v1

    const v1, 0x3f8ccccd    # 1.1f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const v1, 0x4059999a    # 3.4f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->levelZoom:F

    mul-float/2addr v0, v1

    return v0
.end method

.method private static u([BI)I
    .locals 0

    .line 247
    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    return p0
.end method


# virtual methods
.method public hasDetectedGame()Z
    .locals 1

    .line 480
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->detected:Z

    return v0
.end method

.method public hudTelemetry()Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;
    .locals 13

    .line 484
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->message:Ljava/lang/String;

    new-array v6, v1, [Z

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v7

    const-string v4, ""

    const-string v5, ""

    move-object v2, v0

    invoke-direct/range {v2 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[ZLjava/util/List;)V

    return-object v0

    .line 485
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->entry:Lorg/json/JSONObject;

    .line 486
    const-string v2, "items"

    if-nez v0, :cond_1

    move v3, v1

    goto :goto_0

    :cond_1
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v3

    :goto_0
    if-nez v0, :cond_2

    move v4, v1

    goto :goto_1

    :cond_2
    const-string v4, "objects"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v4

    .line 487
    :goto_1
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->group:Ljava/lang/String;

    const-string v6, "original"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    const-string v5, "Original 1985"

    goto :goto_2

    :cond_3
    const-string v5, "For Super Players"

    .line 488
    :goto_2
    iget-boolean v6, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->worldView:Z

    if-eqz v6, :cond_4

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->message:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " | World "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->stage:I

    div-int/lit8 v3, v3, 0x4

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    new-array v11, v1, [Z

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v12

    const-string v10, ""

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[ZLjava/util/List;)V

    return-object v0

    .line 489
    :cond_4
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

    iget v6, v6, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->sublevel:I

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

    iget v7, v7, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->stage:I

    if-ne v6, v7, :cond_5

    const-string v6, ""

    goto :goto_3

    :cond_5
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, " Room "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

    iget v7, v7, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->sublevel:I

    invoke-static {v7}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v7

    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v7, v8}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 490
    :goto_3
    nop

    .line 491
    if-eqz v0, :cond_7

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

    iget-object v7, v7, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->tilePages:[[B

    if-eqz v7, :cond_7

    .line 492
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 493
    move v2, v1

    move v7, v3

    :goto_4
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v2, v8, :cond_8

    .line 494
    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    .line 495
    if-eqz v8, :cond_6

    iget-object v9, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

    invoke-static {v9, v8}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->liveItemTile(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;Lorg/json/JSONObject;)I

    move-result v9

    .line 496
    if-ltz v9, :cond_6

    const-string v10, "tile"

    const/4 v11, -0x1

    invoke-virtual {v8, v10, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v8

    if-eq v9, v8, :cond_6

    add-int/lit8 v7, v7, -0x1

    .line 493
    :cond_6
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 499
    :cond_7
    move v7, v3

    :cond_8
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " | Level "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->stage:I

    div-int/lit8 v2, v2, 0x4

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "-"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->stage:I

    rem-int/lit8 v2, v2, 0x4

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " | Items "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " / NPCs "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 500
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->message:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "X "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->x:I

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, "  Y "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->y:I

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-array v6, v1, [Z

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v7

    move-object v2, v0

    invoke-direct/range {v2 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[ZLjava/util/List;)V

    return-object v0
.end method

.method synthetic lambda$onAttachedToWindow$0$com-chimeragaming-pixelnavigator-games-supermariodeluxe-MarioDeluxeTrackingView(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;)V
    .locals 0

    .line 94
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->poll(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;)V

    return-void
.end method

.method synthetic lambda$onAttachedToWindow$1$com-chimeragaming-pixelnavigator-games-supermariodeluxe-MarioDeluxeTrackingView(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;)V
    .locals 1

    .line 95
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;

    if-ne v0, p1, :cond_0

    const-string p1, "Mario maps unavailable"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->invalidate()V

    :cond_0
    return-void
.end method

.method synthetic lambda$onAttachedToWindow$2$com-chimeragaming-pixelnavigator-games-supermariodeluxe-MarioDeluxeTrackingView(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;)V
    .locals 9

    .line 76
    const-string v0, "UTF-8"

    const/16 v1, 0xa

    :try_start_0
    invoke-static {v1}, Landroid/os/Process;->setThreadPriority(I)V

    .line 77
    const-string v1, "maps/catalog.json"

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->readPackage(Ljava/lang/String;)[B

    move-result-object v1

    .line 78
    if-eqz v1, :cond_2

    .line 79
    new-instance v2, Lorg/json/JSONObject;

    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v1, v0}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v3, "levels"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 80
    const/4 v3, 0x0

    move v4, v3

    :goto_0
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v6, "id"

    const-string v7, "group"

    if-ge v4, v5, :cond_0

    .line 81
    :try_start_1
    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 82
    iget-object v8, p1, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;->levels:Ljava/util/Map;

    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    invoke-static {v7, v6}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->key(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v8, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 84
    :cond_0
    new-instance v2, Lorg/json/JSONObject;

    new-instance v4, Ljava/lang/String;

    invoke-direct {v4, v1, v0}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v2, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v0, "sublevels"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 85
    if-eqz v0, :cond_1

    move v1, v3

    :goto_1
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 86
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 87
    iget-object v4, p1, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;->rooms:Ljava/util/Map;

    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v8

    invoke-static {v5, v8}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->key(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 85
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 89
    :cond_1
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->loadSpriteFrames()V

    .line 90
    const-string v0, "com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 91
    new-array v1, v3, [Ljava/lang/Class;

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;->client:Ljava/lang/Object;

    .line 92
    const-string v1, "readBatch"

    const-class v2, Ljava/util/List;

    sget-object v3, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v2, v3}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;->read:Ljava/lang/reflect/Method;

    .line 93
    const-string v0, "kotlin.Pair"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/Object;

    const-class v2, Ljava/lang/Object;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;->pair:Ljava/lang/reflect/Constructor;

    .line 94
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$$ExternalSyntheticLambda3;-><init>(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;)V

    sget-object v7, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0xc

    invoke-interface/range {v1 .. v7}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    .line 95
    goto :goto_2

    .line 78
    :cond_2
    new-instance v0, Ljava/io/IOException;

    const-string v1, "No Mario map package"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 95
    :catch_0
    move-exception v0

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$$ExternalSyntheticLambda4;-><init>(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->post(Ljava/lang/Runnable;)Z

    .line 96
    :goto_2
    return-void
.end method

.method synthetic lambda$poll$3$com-chimeragaming-pixelnavigator-games-supermariodeluxe-MarioDeluxeTrackingView(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;)V
    .locals 1

    .line 161
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;

    if-ne v0, p1, :cond_0

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->detected:Z

    const-string p1, "Start Super Mario Bros. Deluxe"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->invalidate()V

    :cond_0
    return-void
.end method

.method synthetic lambda$poll$4$com-chimeragaming-pixelnavigator-games-supermariodeluxe-MarioDeluxeTrackingView(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;)V
    .locals 3

    .line 228
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;->queued:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;

    if-ne v1, p1, :cond_0

    if-eqz v0, :cond_0

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->apply(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;)V

    .line 229
    :cond_0
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 3

    .line 73
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;-><init>(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$1;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;

    .line 74
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, v0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$$ExternalSyntheticLambda2;-><init>(Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 97
    return-void
.end method

.method public onCompanionSettingsChanged()V
    .locals 0

    .line 482
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->invalidate()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 479
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Session;->close()V

    :cond_0
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 8

    .line 269
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 270
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->embedded:Z

    if-nez v0, :cond_0

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->message:Ljava/lang/String;

    const/high16 v0, 0x41900000    # 18.0f

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->dp(F)F

    move-result v4

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float v5, v0, v1

    const v6, -0x333334

    const/high16 v7, 0x41900000    # 18.0f

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->label(Landroid/graphics/Canvas;Ljava/lang/String;FFIF)V

    :cond_0
    return-void

    .line 271
    :cond_1
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->worldView:Z

    if-eqz v0, :cond_2

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->drawWorld(Landroid/graphics/Canvas;)V

    goto :goto_0

    :cond_2
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->drawLevel(Landroid/graphics/Canvas;)V

    .line 272
    :goto_0
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->drawCaption(Landroid/graphics/Canvas;)V

    .line 273
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 266
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->following:Z

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->center()V

    :cond_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 475
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->gestures:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 476
    const/4 p1, 0x1

    return p1
.end method

.method public performClick()Z
    .locals 1

    .line 478
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    const/4 v0, 0x1

    return v0
.end method

.method public setHudEmbedded(Z)V
    .locals 0

    .line 481
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;->embedded:Z

    return-void
.end method
