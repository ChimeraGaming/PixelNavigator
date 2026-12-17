.class public final Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;
.super Landroid/view/View;
.source "GoldenSunTrackingView.java"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;,
        Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$WorldMarker;,
        Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;,
        Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$DrawActor;
    }
.end annotation


# static fields
.field private static final WORLD_CROP_X:I = 0x770


# instance fields
.field private volatile active:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;

.field private detected:Z

.field private embedded:Z

.field private following:Z

.field private final gestures:Landroid/view/GestureDetector;

.field private itemLabel:Ljava/lang/String;

.field private itemLabelUntil:J

.field private message:Ljava/lang/String;

.field private final paint:Landroid/graphics/Paint;

.field private panX:F

.field private panY:F

.field private final pinch:Landroid/view/ScaleGestureDetector;

.field private shown:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;

.field private shownBattle:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;

.field private shownWorld:Landroid/graphics/Bitmap;

.field private worldX:F

.field private worldY:F

.field private worldZoom:F

.field private zoom:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 53
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 39
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->paint:Landroid/graphics/Paint;

    .line 47
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->following:Z

    .line 48
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->zoom:F

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->worldZoom:F

    .line 49
    const-string v0, "Waiting for gameplay"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->message:Ljava/lang/String;

    .line 50
    const-string v0, ""

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->itemLabel:Ljava/lang/String;

    .line 53
    const/4 v0, 0x7

    const/16 v1, 0x11

    const/4 v2, 0x2

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->setBackgroundColor(I)V

    .line 54
    new-instance v0, Landroid/view/ScaleGestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$1;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    .line 63
    new-instance v0, Landroid/view/GestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$2;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$2;-><init>(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->gestures:Landroid/view/GestureDetector;

    .line 70
    return-void
.end method

.method static synthetic access$000(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;)F
    .locals 0

    .line 37
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->scale()F

    move-result p0

    return p0
.end method

.method static synthetic access$100(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;)Landroid/graphics/Bitmap;
    .locals 0

    .line 37
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shownWorld:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static synthetic access$200(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;)F
    .locals 0

    .line 37
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->worldZoom:F

    return p0
.end method

.method static synthetic access$202(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;F)F
    .locals 0

    .line 37
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->worldZoom:F

    return p1
.end method

.method static synthetic access$300(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;)F
    .locals 0

    .line 37
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->zoom:F

    return p0
.end method

.method static synthetic access$302(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;F)F
    .locals 0

    .line 37
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->zoom:F

    return p1
.end method

.method static synthetic access$402(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;Z)Z
    .locals 0

    .line 37
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->following:Z

    return p1
.end method

.method static synthetic access$500(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;)F
    .locals 0

    .line 37
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->panX:F

    return p0
.end method

.method static synthetic access$502(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;F)F
    .locals 0

    .line 37
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->panX:F

    return p1
.end method

.method static synthetic access$524(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;F)F
    .locals 1

    .line 37
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->panX:F

    sub-float/2addr v0, p1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->panX:F

    return v0
.end method

.method static synthetic access$600(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;)F
    .locals 0

    .line 37
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->panY:F

    return p0
.end method

.method static synthetic access$602(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;F)F
    .locals 0

    .line 37
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->panY:F

    return p1
.end method

.method static synthetic access$624(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;F)F
    .locals 1

    .line 37
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->panY:F

    sub-float/2addr v0, p1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->panY:F

    return v0
.end method

.method static synthetic access$700(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;)Landroid/view/ScaleGestureDetector;
    .locals 0

    .line 37
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    return-object p0
.end method

.method static synthetic access$800(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->center()V

    return-void
.end method

.method static synthetic access$900(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;Landroid/view/MotionEvent;)Z
    .locals 0

    .line 37
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->tapItem(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method private static blit([I[BII[IIIIIZIII)V
    .locals 20

    .line 263
    move/from16 v0, p2

    move/from16 v1, p5

    move/from16 v2, p7

    move/from16 v3, p8

    neg-int v4, v3

    const/4 v5, 0x0

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    :goto_0
    move/from16 v6, p6

    if-ge v4, v6, :cond_2

    add-int v7, v3, v4

    move/from16 v8, p3

    if-ge v7, v8, :cond_2

    neg-int v9, v2

    invoke-static {v5, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    :goto_1
    if-ge v9, v1, :cond_1

    add-int v10, v2, v9

    if-ge v10, v0, :cond_1

    .line 264
    mul-int v10, v4, v1

    add-int/2addr v10, v9

    aget v10, p4, v10

    ushr-int/lit8 v11, v10, 0x18

    if-nez v11, :cond_0

    goto :goto_2

    :cond_0
    mul-int v11, v7, v0

    add-int/2addr v11, v2

    add-int/2addr v11, v9

    .line 265
    invoke-static {v10}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBlend;->nativeColor(I)I

    move-result v12

    aget v13, p0, v11

    const/4 v14, 0x4

    aget-byte v15, p1, v11

    move/from16 v16, p9

    move/from16 v17, p10

    move/from16 v18, p11

    move/from16 v19, p12

    invoke-static/range {v12 .. v19}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBlend;->color(IIIIZIII)I

    move-result v10

    aput v10, p0, v11

    const/4 v10, 0x4

    aput-byte v10, p1, v11

    .line 263
    :goto_2
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 267
    :cond_2
    return-void
.end method

.method private center()V
    .locals 6

    .line 364
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shownWorld:Landroid/graphics/Bitmap;

    const/high16 v1, 0x40000000    # 2.0f

    if-eqz v0, :cond_2

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->scale()F

    move-result v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shownWorld:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->getWidth()I

    move-result v3

    int-to-float v3, v3

    cmpg-float v2, v2, v3

    if-gtz v2, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shownWorld:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v0

    sub-float/2addr v2, v3

    div-float/2addr v2, v1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v1

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->worldX:F

    const/high16 v4, 0x44ee0000    # 1904.0f

    sub-float/2addr v3, v4

    mul-float/2addr v3, v0

    sub-float/2addr v2, v3

    :goto_0
    iput v2, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->panX:F

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shownWorld:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    cmpg-float v2, v2, v3

    if-gtz v2, :cond_1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shownWorld:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v0

    sub-float/2addr v2, v3

    div-float/2addr v2, v1

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v1

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->worldY:F

    mul-float/2addr v1, v0

    sub-float/2addr v2, v1

    :goto_1
    iput v2, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->panY:F

    return-void

    .line 365
    :cond_2
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;

    if-nez v0, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->terrain:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->scale()F

    move-result v2

    .line 366
    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->width:I

    int-to-float v3, v3

    mul-float/2addr v3, v2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->getWidth()I

    move-result v4

    int-to-float v4, v4

    cmpg-float v3, v3, v4

    if-gtz v3, :cond_4

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->getWidth()I

    move-result v3

    int-to-float v3, v3

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->width:I

    int-to-float v4, v4

    mul-float/2addr v4, v2

    sub-float/2addr v3, v4

    div-float/2addr v3, v1

    goto :goto_2

    :cond_4
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v1

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->x:F

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->x:I

    int-to-float v5, v5

    sub-float/2addr v4, v5

    mul-float/2addr v4, v2

    sub-float/2addr v3, v4

    :goto_2
    iput v3, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->panX:F

    .line 367
    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->height:I

    int-to-float v3, v3

    mul-float/2addr v3, v2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->getHeight()I

    move-result v4

    int-to-float v4, v4

    cmpg-float v3, v3, v4

    if-gtz v3, :cond_5

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->height:I

    int-to-float v0, v0

    mul-float/2addr v0, v2

    sub-float/2addr v3, v0

    div-float/2addr v3, v1

    goto :goto_3

    :cond_5
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->y:F

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->y:I

    int-to-float v0, v0

    sub-float/2addr v1, v0

    mul-float/2addr v1, v2

    sub-float/2addr v3, v1

    :goto_3
    iput v3, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->panY:F

    .line 368
    return-void
.end method

.method private chestSprite(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;)Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$DrawActor;
    .locals 24

    .line 347
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    iget-boolean v2, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;->chest:Z

    const/4 v3, 0x0

    if-nez v2, :cond_0

    return-object v3

    .line 348
    :cond_0
    iget-boolean v2, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;->claimed:Z

    if-eqz v2, :cond_1

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->chestOpen:Landroid/graphics/Bitmap;

    goto :goto_0

    :cond_1
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->chestClosed:Landroid/graphics/Bitmap;

    .line 349
    :goto_0
    if-nez v2, :cond_6

    :try_start_0
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "games/golden_sun/chest_"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-boolean v5, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;->claimed:Z

    if-eqz v5, :cond_2

    const-string v5, "open"

    goto :goto_1

    :cond_2
    const-string v5, "closed"

    :goto_1
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ".png"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 350
    :try_start_1
    invoke-static {v2}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 351
    iget-boolean v5, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;->claimed:Z

    if-eqz v5, :cond_3

    iput-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->chestOpen:Landroid/graphics/Bitmap;

    goto :goto_2

    :cond_3
    iput-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->chestClosed:Landroid/graphics/Bitmap;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 352
    :goto_2
    if-eqz v2, :cond_4

    :try_start_2
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :cond_4
    move-object v2, v4

    goto :goto_4

    .line 349
    :catchall_0
    move-exception v0

    move-object v1, v0

    if-eqz v2, :cond_5

    :try_start_3
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v0

    move-object v2, v0

    :try_start_4
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5
    :goto_3
    throw v1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 352
    :catch_0
    move-exception v0

    return-object v3

    .line 353
    :cond_6
    :goto_4
    if-nez v2, :cond_7

    return-object v3

    .line 354
    :cond_7
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;

    move-object v4, v0

    iget v5, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;->x:F

    iget v6, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;->y:F

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v17

    const/16 v22, 0x1

    const/16 v23, 0x1

    const/16 v7, 0x20

    const/16 v8, 0x20

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/high16 v11, 0x3f800000    # 1.0f

    const/high16 v12, 0x3f800000    # 1.0f

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x1

    const/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    invoke-direct/range {v4 .. v23}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;-><init>(FFIIIIFFIZIZLjava/util/List;ZFZIZZ)V

    .line 355
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$DrawActor;

    invoke-direct {v1, v0, v2}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$DrawActor;-><init>(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;Landroid/graphics/Bitmap;)V

    return-object v1
.end method

.method private static compose(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;[[BLjava/util/List;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 34
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;",
            "[[B",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$DrawActor;",
            ">;",
            "Landroid/graphics/Bitmap;",
            ")",
            "Landroid/graphics/Bitmap;"
        }
    .end annotation

    .line 230
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->terrain:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->width:I

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->height:I

    mul-int/2addr v2, v3

    .line 231
    new-array v15, v2, [I

    new-array v14, v2, [B

    const/4 v3, 0x5

    invoke-static {v14, v3}, Ljava/util/Arrays;->fill([BB)V

    .line 232
    const/16 v3, 0x100

    new-array v13, v3, [I

    const/4 v12, 0x0

    move v4, v12

    :goto_0
    if-ge v4, v3, :cond_0

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->palette:[B

    mul-int/lit8 v6, v4, 0x2

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->half([BI)I

    move-result v5

    and-int/lit16 v5, v5, 0x7fff

    aput v5, v13, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 233
    :cond_0
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->io:[B

    const/16 v4, 0x50

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->half([BI)I

    move-result v24

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->io:[B

    const/16 v4, 0x52

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->half([BI)I

    move-result v25

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->io:[B

    const/16 v3, 0x54

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->half([BI)I

    move-result v0

    .line 234
    aget v16, v13, v12

    const/16 v19, 0x5

    const/16 v20, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x5

    move/from16 v21, v24

    move/from16 v22, v25

    move/from16 v23, v0

    invoke-static/range {v16 .. v23}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBlend;->color(IIIIZIII)I

    move-result v3

    invoke-static {v15, v3}, Ljava/util/Arrays;->fill([II)V

    .line 235
    const/4 v11, 0x3

    move v10, v11

    :goto_1
    if-ltz v10, :cond_a

    .line 236
    move v3, v12

    :goto_2
    if-ge v3, v11, :cond_3

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->priority:[I

    aget v4, v4, v3

    if-ne v4, v10, :cond_2

    .line 237
    aget-object v4, p1, v3

    rsub-int/lit8 v5, v3, 0x3

    .line 238
    move v6, v12

    :goto_3
    if-ge v6, v2, :cond_2

    aget-byte v7, v4, v6

    and-int/lit16 v7, v7, 0xff

    if-nez v7, :cond_1

    goto :goto_4

    :cond_1
    aget v16, v13, v7

    aget v17, v15, v6

    aget-byte v19, v14, v6

    const/16 v20, 0x0

    move/from16 v18, v5

    move/from16 v21, v24

    move/from16 v22, v25

    move/from16 v23, v0

    invoke-static/range {v16 .. v23}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBlend;->color(IIIIZIII)I

    move-result v7

    aput v7, v15, v6

    int-to-byte v7, v5

    aput-byte v7, v14, v6

    :goto_4
    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    .line 236
    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 240
    :cond_3
    const/4 v9, 0x2

    if-ne v10, v9, :cond_5

    if-eqz p3, :cond_5

    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v26

    :goto_5
    invoke-interface/range {v26 .. v26}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface/range {v26 .. v26}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$DrawActor;

    iget-object v4, v3, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$DrawActor;->actor:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;

    iget-boolean v4, v4, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->shadow:Z

    if-eqz v4, :cond_4

    .line 241
    const/16 v4, 0x80

    new-array v7, v4, [I

    const/16 v22, 0x10

    const/16 v23, 0x8

    const/16 v18, 0x0

    const/16 v19, 0x10

    const/16 v20, 0x0

    const/16 v21, 0x0

    move-object/from16 v16, p3

    move-object/from16 v17, v7

    invoke-virtual/range {v16 .. v23}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 242
    iget v5, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->width:I

    iget v6, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->height:I

    iget-object v4, v3, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$DrawActor;->actor:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->x:F

    iget v8, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->x:I

    int-to-float v8, v8

    sub-float/2addr v4, v8

    float-to-int v4, v4

    add-int/lit8 v16, v4, -0x8

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$DrawActor;->actor:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->shadowY:F

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->y:I

    int-to-float v4, v4

    sub-float/2addr v3, v4

    float-to-int v3, v3

    add-int/lit8 v17, v3, -0x8

    const/16 v8, 0x10

    const/16 v19, 0x8

    move-object v3, v15

    move-object v4, v14

    move/from16 v20, v9

    move/from16 v9, v19

    move/from16 v27, v10

    move/from16 v10, v16

    move/from16 v16, v11

    move/from16 v11, v17

    move/from16 v12, v18

    move-object/from16 v17, v13

    move/from16 v13, v24

    move-object/from16 v18, v14

    move/from16 v14, v25

    move-object/from16 p0, v15

    move v15, v0

    invoke-static/range {v3 .. v15}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->blit([I[BII[IIIIIZIII)V

    goto :goto_6

    .line 240
    :cond_4
    move/from16 v20, v9

    move/from16 v27, v10

    move/from16 v16, v11

    move-object/from16 v17, v13

    move-object/from16 v18, v14

    move-object/from16 p0, v15

    :goto_6
    const/4 v12, 0x0

    move-object/from16 v15, p0

    move/from16 v11, v16

    move-object/from16 v13, v17

    move-object/from16 v14, v18

    move/from16 v9, v20

    move/from16 v10, v27

    goto :goto_5

    :cond_5
    move/from16 v20, v9

    move/from16 v27, v10

    move/from16 v16, v11

    move-object/from16 v17, v13

    move-object/from16 v18, v14

    move-object/from16 p0, v15

    .line 244
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v19

    :goto_7
    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_9

    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$DrawActor;

    .line 245
    iget-object v4, v3, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$DrawActor;->actor:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;

    iget v5, v4, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->priority:I

    move/from16 v15, v27

    if-eq v5, v15, :cond_6

    move/from16 v27, v15

    goto :goto_7

    .line 246
    :cond_6
    iget v5, v4, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->scaleX:F

    const/high16 v6, 0x41000000    # 8.0f

    invoke-static {v6, v5}, Ljava/lang/Math;->min(FF)F

    move-result v5

    const/high16 v7, 0x3d800000    # 0.0625f

    invoke-static {v7, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    iget v8, v4, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->scaleY:F

    invoke-static {v6, v8}, Ljava/lang/Math;->min(FF)F

    move-result v6

    invoke-static {v7, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    .line 247
    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$DrawActor;->image:Landroid/graphics/Bitmap;

    .line 248
    const/high16 v7, 0x3f800000    # 1.0f

    cmpl-float v8, v5, v7

    if-nez v8, :cond_7

    cmpl-float v7, v6, v7

    if-nez v7, :cond_7

    iget v7, v4, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->rotation:I

    if-nez v7, :cond_7

    iget-boolean v7, v4, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->flip:Z

    if-nez v7, :cond_7

    iget v5, v4, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->x:F

    iget v6, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->x:I

    int-to-float v6, v6

    sub-float/2addr v5, v6

    float-to-int v5, v5

    iget v6, v4, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->width:I

    div-int/lit8 v6, v6, 0x2

    sub-int/2addr v5, v6

    iget v6, v4, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->offsetX:I

    add-int/2addr v5, v6

    iget v6, v4, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->y:F

    iget v7, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->y:I

    int-to-float v7, v7

    sub-float/2addr v6, v7

    float-to-int v6, v6

    iget v7, v4, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->height:I

    sub-int/2addr v6, v7

    iget v7, v4, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->offsetY:I

    add-int/2addr v6, v7

    move v10, v5

    move v11, v6

    const/4 v14, 0x0

    goto :goto_8

    .line 250
    :cond_7
    iget v7, v4, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->width:I

    int-to-float v7, v7

    mul-float/2addr v7, v5

    float-to-double v7, v7

    iget v9, v4, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->height:I

    int-to-float v9, v9

    mul-float/2addr v9, v6

    float-to-double v9, v9

    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v7

    double-to-int v7, v7

    mul-int/lit8 v7, v7, 0x2

    add-int/lit8 v7, v7, 0x8

    .line 251
    sget-object v8, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v7, v7, v8}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v8

    new-instance v9, Landroid/graphics/Canvas;

    invoke-direct {v9, v8}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    new-instance v10, Landroid/graphics/Paint;

    invoke-direct {v10}, Landroid/graphics/Paint;-><init>()V

    const/4 v14, 0x0

    invoke-virtual {v10, v14}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 252
    int-to-float v11, v7

    const/high16 v12, 0x40000000    # 2.0f

    div-float/2addr v11, v12

    invoke-virtual {v9, v11, v11}, Landroid/graphics/Canvas;->translate(FF)V

    iget v11, v4, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->rotation:I

    int-to-float v11, v11

    const/high16 v13, 0x43b40000    # 360.0f

    mul-float/2addr v11, v13

    const/high16 v13, 0x47800000    # 65536.0f

    div-float/2addr v11, v13

    invoke-virtual {v9, v11}, Landroid/graphics/Canvas;->rotate(F)V

    iget-boolean v11, v4, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->flip:Z

    if-eqz v11, :cond_8

    neg-float v5, v5

    :cond_8
    invoke-virtual {v9, v5, v6}, Landroid/graphics/Canvas;->scale(FF)V

    iget v5, v4, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->width:I

    neg-int v5, v5

    int-to-float v5, v5

    div-float/2addr v5, v12

    iget v6, v4, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->offsetX:I

    int-to-float v6, v6

    add-float/2addr v5, v6

    iget v6, v4, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->height:I

    neg-int v6, v6

    iget v11, v4, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->offsetY:I

    add-int/2addr v6, v11

    int-to-float v6, v6

    invoke-virtual {v9, v3, v5, v6, v10}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 253
    iget v3, v4, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->x:F

    iget v5, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->x:I

    int-to-float v5, v5

    sub-float/2addr v3, v5

    float-to-int v3, v3

    div-int/lit8 v7, v7, 0x2

    sub-int/2addr v3, v7

    iget v5, v4, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->y:F

    iget v6, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->y:I

    int-to-float v6, v6

    sub-float/2addr v5, v6

    float-to-int v5, v5

    sub-int/2addr v5, v7

    move v10, v3

    move v11, v5

    move-object v3, v8

    .line 255
    :goto_8
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    mul-int/2addr v5, v6

    new-array v7, v5, [I

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v29

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v32

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v33

    const/16 v28, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    move-object/from16 v26, v3

    move-object/from16 v27, v7

    invoke-virtual/range {v26 .. v33}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 256
    iget v5, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->width:I

    iget v6, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->height:I

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    iget-boolean v12, v4, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->semi:Z

    move-object/from16 v3, p0

    move-object/from16 v4, v18

    move/from16 v13, v24

    move/from16 v21, v14

    move/from16 v14, v25

    move/from16 v22, v15

    move v15, v0

    invoke-static/range {v3 .. v15}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->blit([I[BII[IIIIIZIII)V

    .line 257
    move/from16 v27, v22

    goto/16 :goto_7

    .line 235
    :cond_9
    move/from16 v22, v27

    const/16 v21, 0x0

    add-int/lit8 v10, v22, -0x1

    move-object/from16 v15, p0

    move/from16 v11, v16

    move-object/from16 v13, v17

    move-object/from16 v14, v18

    move/from16 v12, v21

    goto/16 :goto_1

    .line 259
    :cond_a
    move/from16 v21, v12

    move-object/from16 p0, v15

    :goto_9
    if-ge v12, v2, :cond_b

    move-object/from16 v0, p0

    aget v3, v0, v12

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBlend;->argb(I)I

    move-result v3

    aput v3, v0, v12

    add-int/lit8 v12, v12, 0x1

    goto :goto_9

    .line 260
    :cond_b
    move-object/from16 v0, p0

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->width:I

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->height:I

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v2, v1, v3}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method private drawWorldIcon(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFF)V
    .locals 4

    .line 417
    if-nez p2, :cond_0

    return-void

    .line 418
    :cond_0
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-static {v0, p5}, Ljava/lang/Math;->max(FF)F

    move-result p5

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, p5

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    .line 419
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v2, 0xff

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 420
    new-instance v1, Landroid/graphics/RectF;

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr p5, v2

    sub-float v3, p3, p5

    div-float/2addr v0, v2

    sub-float v2, p4, v0

    add-float/2addr p3, p5

    add-float/2addr p4, v0

    invoke-direct {v1, v3, v2, p3, p4}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->paint:Landroid/graphics/Paint;

    const/4 p4, 0x0

    invoke-virtual {p1, p2, p4, v1, p3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 421
    return-void
.end method

.method private fit()F
    .locals 3

    .line 361
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shownWorld:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shownWorld:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shownWorld:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    :goto_0
    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;

    if-nez v0, :cond_1

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->terrain:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->width:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->terrain:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->height:I

    goto :goto_0

    :goto_1
    return v0
.end method

.method static synthetic lambda$poll$3(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$DrawActor;)D
    .locals 2

    .line 163
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$DrawActor;->actor:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;

    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->y:F

    float-to-double v0, p0

    return-wide v0
.end method

.method static synthetic lambda$sprite$5(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Layer;Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Layer;)I
    .locals 0

    .line 282
    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Layer;->priority:I

    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Layer;->priority:I

    invoke-static {p1, p0}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method private loadWorldAssets(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;)V
    .locals 12

    .line 108
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 109
    :try_start_0
    new-instance v1, Ljava/util/zip/ZipInputStream;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    const-string v3, "games/golden_sun/resources.zip"

    invoke-virtual {v2, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 110
    :goto_0
    :try_start_1
    invoke-virtual {v1}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    .line 111
    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "world/"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_0

    goto :goto_0

    .line 112
    :cond_0
    new-instance v4, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v4}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v5, 0x2000

    new-array v5, v5, [B

    .line 113
    :goto_1
    invoke-virtual {v1, v5}, Ljava/util/zip/ZipInputStream;->read([B)I

    move-result v6

    const/4 v7, -0x1

    if-eq v6, v7, :cond_1

    invoke-virtual {v4, v5, v3, v6}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_1

    .line 114
    :cond_1
    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 115
    goto :goto_0

    .line 116
    :cond_2
    const-string v2, "world/terrain.png"

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    const-string v4, "world/landmarks.json"

    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    .line 117
    if-eqz v2, :cond_8

    if-nez v4, :cond_3

    goto/16 :goto_4

    .line 118
    :cond_3
    new-instance v5, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v5}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    sget-object v6, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    iput-object v6, v5, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    iput-boolean v3, v5, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    .line 119
    array-length v6, v2

    invoke-static {v2, v3, v6, v5}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->worldMap:Landroid/graphics/Bitmap;

    .line 120
    const-string v2, "world/icons/player.png"

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    .line 121
    if-eqz v2, :cond_4

    array-length v5, v2

    invoke-static {v2, v3, v5}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->worldPlayer:Landroid/graphics/Bitmap;

    .line 122
    :cond_4
    new-instance v2, Lorg/json/JSONArray;

    new-instance v5, Ljava/lang/String;

    const-string v6, "UTF-8"

    invoke-direct {v5, v4, v6}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v2, v5}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 123
    move v4, v3

    :goto_2
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_7

    .line 124
    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    const-string v6, "slot"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    .line 125
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "world/icons/"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ".png"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    .line 126
    if-nez v6, :cond_5

    goto :goto_3

    .line 127
    :cond_5
    array-length v7, v6

    invoke-static {v6, v3, v7}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v6

    .line 128
    if-eqz v6, :cond_6

    iget-object v7, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->worldMarkers:Ljava/util/List;

    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$WorldMarker;

    const-string v9, "x"

    invoke-virtual {v5, v9}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v9

    double-to-float v9, v9

    const-string v10, "y"

    invoke-virtual {v5, v10}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v10

    double-to-float v5, v10

    invoke-direct {v8, v9, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$WorldMarker;-><init>(FFLandroid/graphics/Bitmap;)V

    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 123
    :cond_6
    :goto_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 130
    :cond_7
    :try_start_2
    invoke-virtual {v1}, Ljava/util/zip/ZipInputStream;->close()V

    goto :goto_6

    :cond_8
    :goto_4
    invoke-virtual {v1}, Ljava/util/zip/ZipInputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 117
    return-void

    .line 109
    :catchall_0
    move-exception v0

    :try_start_3
    invoke-virtual {v1}, Ljava/util/zip/ZipInputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_5

    :catchall_1
    move-exception v1

    :try_start_4
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_5
    throw v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 130
    :catch_0
    move-exception v0

    const/4 v0, 0x0

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->worldMap:Landroid/graphics/Bitmap;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->worldMarkers:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 131
    :goto_6
    return-void
.end method

.method private static location(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;I)Ljava/lang/String;
    .locals 2

    .line 358
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->area:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->area:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, -0x1

    .line 359
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x3

    if-ne p0, v1, :cond_1

    const-string p0, "Vale"

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Map "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_1
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " ("

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static palette([BI)[I
    .locals 7

    .line 197
    const/16 v0, 0x100

    new-array v1, v0, [I

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    add-int v3, p1, v2

    mul-int/lit8 v3, v3, 0x2

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->half([BI)I

    move-result v3

    and-int/lit8 v4, v3, 0x1f

    shr-int/lit8 v5, v3, 0x5

    and-int/lit8 v5, v5, 0x1f

    shr-int/lit8 v3, v3, 0xa

    and-int/lit8 v3, v3, 0x1f

    shl-int/lit8 v6, v4, 0x3

    shr-int/lit8 v4, v4, 0x2

    or-int/2addr v4, v6

    shl-int/lit8 v4, v4, 0x10

    const/high16 v6, -0x1000000

    or-int/2addr v4, v6

    shl-int/lit8 v6, v5, 0x3

    shr-int/lit8 v5, v5, 0x2

    or-int/2addr v5, v6

    shl-int/lit8 v5, v5, 0x8

    or-int/2addr v4, v5

    shl-int/lit8 v5, v3, 0x3

    shr-int/lit8 v3, v3, 0x2

    or-int/2addr v3, v5

    or-int/2addr v3, v4

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method private pickupSprites(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;)Ljava/util/List;
    .locals 38
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;",
            "Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$DrawActor;",
            ">;"
        }
    .end annotation

    .line 309
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->oam:[B

    .line 310
    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->pickupTerrain:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;

    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->terrain:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;

    if-eq v5, v6, :cond_0

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->pickupCache:Ljava/util/Map;

    invoke-interface {v5}, Ljava/util/Map;->clear()V

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->terrain:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;

    iput-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->pickupTerrain:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;

    .line 311
    :cond_0
    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->items:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_1

    return-object v3

    .line 312
    :cond_1
    if-eqz v4, :cond_19

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->objVram:[B

    if-nez v5, :cond_2

    goto/16 :goto_9

    .line 313
    :cond_2
    nop

    .line 314
    const/4 v6, 0x0

    :goto_0
    const/16 v7, 0x80

    const/4 v8, 0x2

    if-ge v6, v7, :cond_4

    .line 315
    mul-int/lit8 v9, v6, 0x8

    invoke-static {v4, v9}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->half([BI)I

    move-result v10

    add-int/lit8 v9, v9, 0x4

    invoke-static {v4, v9}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->half([BI)I

    move-result v9

    and-int/lit16 v9, v9, 0x3ff

    .line 316
    shr-int/lit8 v10, v10, 0x8

    and-int/lit8 v10, v10, 0x3

    if-eq v10, v8, :cond_3

    iget-object v10, v2, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;

    iget v10, v10, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->objTile:I

    if-ne v9, v10, :cond_3

    goto :goto_1

    .line 314
    :cond_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_4
    const/4 v6, -0x1

    .line 318
    :goto_1
    if-gez v6, :cond_7

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->items:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_5
    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;

    invoke-direct {v0, v1, v4}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->chestSprite(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;)Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$DrawActor;

    move-result-object v4

    if-eqz v4, :cond_5

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_6
    return-object v3

    .line 319
    :cond_7
    mul-int/lit8 v9, v6, 0x8

    add-int/lit8 v10, v9, 0x2

    invoke-static {v4, v10}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->half([BI)I

    move-result v10

    and-int/lit16 v10, v10, 0x1ff

    invoke-static {v4, v9}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->half([BI)I

    move-result v9

    and-int/lit16 v9, v9, 0xff

    .line 320
    const/16 v11, 0x100

    if-lt v10, v11, :cond_8

    add-int/lit16 v10, v10, -0x200

    :cond_8
    const/16 v12, 0xa0

    if-lt v9, v12, :cond_9

    add-int/lit16 v9, v9, -0x100

    .line 321
    :cond_9
    iget-object v13, v2, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->items:Ljava/util/List;

    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :cond_a
    :goto_3
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_18

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;

    .line 322
    iget-boolean v15, v14, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;->chest:Z

    if-eqz v15, :cond_b

    invoke-direct {v0, v1, v14}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->chestSprite(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;)Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$DrawActor;

    move-result-object v14

    if-eqz v14, :cond_a

    invoke-interface {v3, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 323
    :cond_b
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    iget v5, v14, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;->flag:I

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v15, ":"

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v12, v14, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;->x:F

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v12, v14, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;->y:F

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 324
    const/4 v12, 0x0

    :goto_4
    if-ge v12, v7, :cond_12

    .line 325
    if-ne v12, v6, :cond_c

    move-object/from16 v17, v4

    goto/16 :goto_5

    :cond_c
    mul-int/lit8 v7, v12, 0x8

    invoke-static {v4, v7}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->half([BI)I

    move-result v15

    add-int/lit8 v11, v7, 0x2

    invoke-static {v4, v11}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->half([BI)I

    move-result v11

    add-int/lit8 v7, v7, 0x4

    invoke-static {v4, v7}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->half([BI)I

    move-result v7

    .line 326
    shr-int/lit8 v16, v15, 0x8

    move-object/from16 v17, v4

    and-int/lit8 v4, v16, 0x3

    if-eq v4, v8, :cond_11

    and-int/lit16 v4, v15, 0x2000

    if-eqz v4, :cond_11

    const v4, 0xc000

    and-int v16, v15, v4

    if-nez v16, :cond_11

    and-int/2addr v4, v11

    const v8, 0x8000

    if-eq v4, v8, :cond_d

    goto/16 :goto_5

    .line 327
    :cond_d
    and-int/lit16 v4, v11, 0x1ff

    and-int/lit16 v8, v15, 0xff

    const/16 v11, 0x100

    if-lt v4, v11, :cond_e

    add-int/lit16 v4, v4, -0x200

    :cond_e
    const/16 v15, 0xa0

    if-lt v8, v15, :cond_f

    add-int/lit16 v8, v8, -0x100

    .line 328
    :cond_f
    iget-object v11, v2, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;

    iget v11, v11, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->x:F

    iget-object v15, v2, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;

    iget v15, v15, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->width:I

    int-to-float v15, v15

    const/high16 v18, 0x40000000    # 2.0f

    div-float v15, v15, v18

    sub-float/2addr v11, v15

    iget-object v15, v2, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;

    iget v15, v15, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->offsetX:I

    int-to-float v15, v15

    add-float/2addr v11, v15

    int-to-float v4, v4

    add-float/2addr v11, v4

    int-to-float v4, v10

    sub-float/2addr v11, v4

    .line 329
    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->y:F

    iget-object v15, v2, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;

    iget v15, v15, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->height:I

    int-to-float v15, v15

    sub-float/2addr v4, v15

    iget-object v15, v2, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;

    iget v15, v15, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->offsetY:I

    int-to-float v15, v15

    add-float/2addr v4, v15

    int-to-float v8, v8

    add-float/2addr v4, v8

    int-to-float v8, v9

    sub-float/2addr v4, v8

    .line 330
    const/high16 v8, 0x41800000    # 16.0f

    add-float v19, v11, v8

    iget v11, v14, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;->x:F

    sub-float v11, v19, v11

    invoke-static {v11}, Ljava/lang/Math;->abs(F)F

    move-result v11

    const/high16 v15, 0x41400000    # 12.0f

    cmpl-float v11, v11, v15

    if-gtz v11, :cond_11

    const/high16 v11, 0x42000000    # 32.0f

    add-float v20, v4, v11

    iget v4, v14, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;->y:F

    sub-float v4, v20, v4

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    cmpl-float v4, v4, v8

    if-lez v4, :cond_10

    goto :goto_5

    .line 331
    :cond_10
    and-int/lit16 v4, v7, 0x3ff

    move/from16 v35, v4

    .line 332
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;

    move-object/from16 v18, v4

    shr-int/lit8 v7, v7, 0xa

    and-int/lit8 v29, v7, 0x3

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v31

    const/16 v36, 0x1

    const/16 v37, 0x1

    const/16 v21, 0x20

    const/16 v22, 0x20

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/high16 v25, 0x3f800000    # 1.0f

    const/high16 v26, 0x3f800000    # 1.0f

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v30, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    invoke-direct/range {v18 .. v37}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;-><init>(FFIIIIFFIZIZLjava/util/List;ZFZIZZ)V

    .line 333
    iget-object v7, v2, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->objVram:[B

    invoke-direct {v0, v1, v4, v7}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->sprite(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;[B)Landroid/graphics/Bitmap;

    move-result-object v7

    .line 334
    if-eqz v7, :cond_13

    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$DrawActor;

    invoke-direct {v8, v4, v7}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$DrawActor;-><init>(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;Landroid/graphics/Bitmap;)V

    goto :goto_6

    .line 324
    :cond_11
    :goto_5
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v4, v17

    const/16 v7, 0x80

    const/4 v8, 0x2

    const/16 v11, 0x100

    goto/16 :goto_4

    :cond_12
    move-object/from16 v17, v4

    .line 337
    :cond_13
    const/4 v8, 0x0

    :goto_6
    if-eqz v8, :cond_14

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->pickupCache:Ljava/util/Map;

    invoke-interface {v4, v5, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v3, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_8

    .line 339
    :cond_14
    iget-boolean v4, v14, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;->claimed:Z

    if-eqz v4, :cond_15

    const/4 v15, 0x0

    goto :goto_7

    :cond_15
    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->pickupCache:Ljava/util/Map;

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    move-object v15, v4

    check-cast v15, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$DrawActor;

    .line 340
    :goto_7
    invoke-direct {v0, v1, v14}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->chestSprite(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;)Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$DrawActor;

    move-result-object v4

    .line 341
    if-eqz v15, :cond_16

    invoke-interface {v3, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_8

    :cond_16
    if-eqz v4, :cond_17

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 343
    :cond_17
    :goto_8
    move-object/from16 v4, v17

    const/16 v7, 0x80

    const/4 v8, 0x2

    const/16 v11, 0x100

    const/16 v12, 0xa0

    goto/16 :goto_3

    .line 344
    :cond_18
    return-object v3

    .line 312
    :cond_19
    :goto_9
    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->items:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1a
    :goto_a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;

    invoke-direct {v0, v1, v4}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->chestSprite(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;)Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$DrawActor;

    move-result-object v4

    if-eqz v4, :cond_1a

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_a

    :cond_1b
    return-object v3
.end method

.method private poll(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;)V
    .locals 12

    .line 138
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;

    if-eq v0, p1, :cond_0

    return-void

    .line 139
    :cond_0
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->battleReader:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;->read()Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;

    move-result-object v0

    .line 140
    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iput-wide v2, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->lastValid:J

    iput-boolean v1, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->waiting:Z

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;

    invoke-direct {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;-><init>(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;)V

    iput-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->queue(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;)V

    return-void

    .line 141
    :cond_1
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->worldReader:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunWorldState;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunWorldState;->read()Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunWorldState$Snapshot;

    move-result-object v0

    .line 142
    if-eqz v0, :cond_3

    .line 143
    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->worldMap:Landroid/graphics/Bitmap;

    if-nez v2, :cond_2

    const-string v0, "World map resources unavailable"

    invoke-direct {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->waiting(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;Ljava/lang/String;)V

    return-void

    .line 144
    :cond_2
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iput-wide v2, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->lastValid:J

    iput-boolean v1, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->waiting:Z

    .line 145
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->worldMap:Landroid/graphics/Bitmap;

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunWorldState$Snapshot;->x:F

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunWorldState$Snapshot;->y:F

    invoke-direct {v1, v2, v3, v0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;-><init>(Landroid/graphics/Bitmap;FF)V

    iput-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->queue(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;)V

    return-void

    .line 147
    :cond_3
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->read()Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;

    move-result-object v0

    .line 148
    if-nez v0, :cond_4

    const-string v0, "Waiting for gameplay"

    invoke-direct {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->waiting(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;Ljava/lang/String;)V

    return-void

    .line 150
    :cond_4
    :try_start_0
    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->terrain:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->terrain:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;

    if-eq v2, v3, :cond_5

    .line 151
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->terrain:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->terrainPlanes(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;)[[B

    move-result-object v2

    iput-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->planes:[[B

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->terrain:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;

    iput-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->terrain:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;

    .line 153
    :cond_5
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->palette:[B

    const/16 v3, 0x100

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->palette([BI)[I

    move-result-object v2

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->palette:[I

    invoke-static {v2, v3}, Ljava/util/Arrays;->equals([I[I)Z

    move-result v3

    .line 154
    const/4 v4, 0x1

    xor-int/2addr v3, v4

    if-eqz v3, :cond_6

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->cache:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->clear()V

    iput-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->palette:[I

    .line 155
    :cond_6
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 156
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->actors:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_8

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;

    .line 157
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->objVram:[B

    invoke-direct {p0, p1, v6, v7}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->sprite(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;[B)Landroid/graphics/Bitmap;

    move-result-object v7

    .line 158
    if-eqz v7, :cond_7

    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$DrawActor;

    invoke-direct {v8, v6, v7}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$DrawActor;-><init>(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;Landroid/graphics/Bitmap;)V

    invoke-interface {v3, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 159
    :cond_7
    goto :goto_0

    .line 160
    :cond_8
    invoke-direct {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->pickupSprites(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;)Ljava/util/List;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 161
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move v6, v1

    :cond_9
    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_a

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$DrawActor;

    iget-object v7, v7, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$DrawActor;->actor:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;

    iget-boolean v7, v7, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->player:Z

    if-eqz v7, :cond_9

    move v6, v4

    goto :goto_1

    .line 162
    :cond_a
    if-nez v6, :cond_b

    const-string v0, "Sprite resources unavailable"

    invoke-direct {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->waiting(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;Ljava/lang/String;)V

    return-void

    .line 163
    :cond_b
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$$ExternalSyntheticLambda3;

    invoke-direct {v5}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$$ExternalSyntheticLambda3;-><init>()V

    invoke-static {v5}, Ljava/util/Comparator;->comparingDouble(Ljava/util/function/ToDoubleFunction;)Ljava/util/Comparator;

    move-result-object v5

    invoke-static {v3, v5}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 164
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    iput-wide v5, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->lastValid:J

    iput-boolean v1, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->waiting:Z

    .line 165
    nop

    .line 166
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->shadow:[B

    if-eqz v5, :cond_f

    const/16 v5, 0x80

    new-array v5, v5, [I

    move v6, v1

    :goto_2
    const/16 v7, 0x10

    const/16 v8, 0x8

    if-ge v6, v8, :cond_e

    move v8, v1

    :goto_3
    if-ge v8, v7, :cond_d

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->shadow:[B

    div-int/lit8 v10, v8, 0x8

    mul-int/lit8 v10, v10, 0x40

    mul-int/lit8 v11, v6, 0x8

    add-int/2addr v10, v11

    rem-int/lit8 v11, v8, 0x8

    add-int/2addr v10, v11

    aget-byte v9, v9, v10

    and-int/lit16 v9, v9, 0xff

    mul-int/lit8 v10, v6, 0x10

    add-int/2addr v10, v8

    if-nez v9, :cond_c

    move v9, v1

    goto :goto_4

    :cond_c
    aget v9, v2, v9

    :goto_4
    aput v9, v5, v10

    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    :cond_d
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_e
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v5, v7, v8, v2}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    goto :goto_5

    :cond_f
    const/4 v2, 0x0

    .line 167
    :goto_5
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->palette:[B

    invoke-static {v5}, Ljava/util/Arrays;->hashCode([B)I

    move-result v5

    mul-int/lit8 v5, v5, 0x1f

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->io:[B

    const/16 v7, 0x50

    invoke-static {v6, v7}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->half([BI)I

    move-result v6

    mul-int/lit8 v6, v6, 0x11

    add-int/2addr v5, v6

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->io:[B

    const/16 v7, 0x52

    invoke-static {v6, v7}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->half([BI)I

    move-result v6

    mul-int/lit8 v6, v6, 0x7

    add-int/2addr v5, v6

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->io:[B

    const/16 v7, 0x54

    invoke-static {v6, v7}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->half([BI)I

    move-result v6

    add-int/2addr v5, v6

    .line 168
    mul-int/lit8 v5, v5, 0x1f

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->terrain:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;

    invoke-static {v6}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v6

    add-int/2addr v5, v6

    .line 169
    mul-int/lit8 v5, v5, 0x1f

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->shadow:[B

    invoke-static {v6}, Ljava/util/Arrays;->hashCode([B)I

    move-result v6

    add-int/2addr v5, v6

    .line 170
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_6
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_13

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$DrawActor;

    iget-object v8, v7, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$DrawActor;->actor:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;

    mul-int/lit8 v5, v5, 0x1f

    iget v9, v8, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->x:F

    invoke-static {v9}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v9

    add-int/2addr v5, v9

    mul-int/lit8 v5, v5, 0x1f

    iget v9, v8, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->y:F

    invoke-static {v9}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v9

    add-int/2addr v5, v9

    mul-int/lit8 v5, v5, 0x1f

    iget v9, v8, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->scaleX:F

    invoke-static {v9}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v9

    add-int/2addr v5, v9

    mul-int/lit8 v5, v5, 0x1f

    iget v9, v8, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->scaleY:F

    invoke-static {v9}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v9

    add-int/2addr v5, v9

    mul-int/lit8 v5, v5, 0x1f

    iget v9, v8, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->shadowY:F

    invoke-static {v9}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v9

    add-int/2addr v5, v9

    mul-int/lit8 v5, v5, 0x1f

    iget v9, v8, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->rotation:I

    add-int/2addr v5, v9

    mul-int/lit8 v5, v5, 0x1f

    iget v9, v8, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->priority:I

    add-int/2addr v5, v9

    mul-int/lit8 v5, v5, 0x1f

    iget v9, v8, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->offsetX:I

    add-int/2addr v5, v9

    mul-int/lit8 v5, v5, 0x1f

    iget v9, v8, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->offsetY:I

    add-int/2addr v5, v9

    mul-int/lit8 v5, v5, 0x1f

    iget-boolean v9, v8, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->flip:Z

    if-eqz v9, :cond_10

    move v9, v4

    goto :goto_7

    :cond_10
    move v9, v1

    :goto_7
    add-int/2addr v5, v9

    iget-boolean v9, v8, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->shadow:Z

    if-eqz v9, :cond_11

    const/4 v9, 0x2

    goto :goto_8

    :cond_11
    move v9, v1

    :goto_8
    add-int/2addr v5, v9

    iget-boolean v8, v8, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->semi:Z

    if-eqz v8, :cond_12

    const/4 v8, 0x4

    goto :goto_9

    :cond_12
    move v8, v1

    :goto_9
    add-int/2addr v5, v8

    mul-int/lit8 v5, v5, 0x1f

    iget-object v7, v7, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$DrawActor;->image:Landroid/graphics/Bitmap;

    invoke-static {v7}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v7

    add-int/2addr v5, v7

    goto :goto_6

    .line 171
    :cond_13
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->scene:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_14

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->signature:I

    if-eq v5, v1, :cond_15

    :cond_14
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->planes:[[B

    invoke-static {v0, v1, v3, v2}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->compose(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;[[BLjava/util/List;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->scene:Landroid/graphics/Bitmap;

    iput v5, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->signature:I

    .line 172
    :cond_15
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->scene:Landroid/graphics/Bitmap;

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->map:I

    invoke-static {p1, v3}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->location(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v0, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;-><init>(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;Landroid/graphics/Bitmap;Ljava/lang/String;)V

    iput-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;

    .line 173
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->queue(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 174
    goto :goto_a

    :catch_0
    move-exception v0

    const-string v0, "Waiting for field map"

    invoke-direct {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->waiting(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;Ljava/lang/String;)V

    .line 175
    :goto_a
    return-void
.end method

.method private queue(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;)V
    .locals 3

    .line 177
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->queued:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$$ExternalSyntheticLambda2;-><init>(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->postOnAnimation(Ljava/lang/Runnable;)V

    .line 195
    :cond_0
    return-void
.end method

.method public static renderTerrain(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;)[Landroid/graphics/Bitmap;
    .locals 1

    .line 200
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->palette:[B

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->renderTerrain(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;[B)[Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method private static renderTerrain(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;[B)[Landroid/graphics/Bitmap;
    .locals 10

    .line 203
    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->palette([BI)[I

    move-result-object p1

    const/4 v1, 0x3

    new-array v2, v1, [Landroid/graphics/Bitmap;

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->terrainPlanes(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;)[[B

    move-result-object v3

    .line 204
    move v4, v0

    :goto_0
    if-ge v4, v1, :cond_2

    .line 205
    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->width:I

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->height:I

    mul-int/2addr v5, v6

    new-array v6, v5, [I

    aget-object v7, v3, v4

    .line 206
    move v8, v0

    :goto_1
    if-ge v8, v5, :cond_1

    aget-byte v9, v7, v8

    and-int/lit16 v9, v9, 0xff

    if-nez v9, :cond_0

    move v9, v0

    goto :goto_2

    :cond_0
    aget v9, p1, v9

    :goto_2
    aput v9, v6, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 207
    :cond_1
    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->width:I

    iget v7, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->height:I

    sget-object v8, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v6, v5, v7, v8}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v5

    aput-object v5, v2, v4

    .line 204
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 209
    :cond_2
    return-object v2
.end method

.method private resource(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;Ljava/lang/String;)[B
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 103
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->open:Ljava/lang/reflect/Method;

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->store:Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->pack:Ljava/lang/Object;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "games/golden_sun/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v2, p1, p2, v3}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/InputStream;

    :try_start_0
    new-instance p2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p2}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 104
    const/16 v0, 0x2000

    :try_start_1
    new-array v0, v0, [B

    :goto_0
    invoke-virtual {p1, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    const/4 v2, 0x0

    invoke-virtual {p2, v0, v2, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 105
    :try_start_2
    invoke-virtual {p2}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 104
    :cond_1
    return-object v0

    .line 103
    :catchall_0
    move-exception v0

    :try_start_3
    invoke-virtual {p2}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p2

    :try_start_4
    invoke-virtual {v0, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p2

    if-eqz p1, :cond_2

    :try_start_5
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p1

    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_2
    throw p2
.end method

.method private scale()F
    .locals 2

    .line 362
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->fit()F

    move-result v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shownWorld:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->worldZoom:F

    goto :goto_0

    :cond_0
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->zoom:F

    :goto_0
    mul-float/2addr v0, v1

    return v0
.end method

.method private sprite(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;[B)Landroid/graphics/Bitmap;
    .locals 16

    .line 269
    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v0, p3

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->width:I

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->height:I

    iget v5, v2, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->objTile:I

    const/16 v6, 0x20

    mul-int/2addr v5, v6

    .line 270
    const/16 v7, 0x3a

    const/16 v8, 0x8

    if-eqz v0, :cond_5

    iget-boolean v10, v2, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->nativeFrame:Z

    if-eqz v10, :cond_5

    iget-boolean v10, v2, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->obj8bpp:Z

    if-eqz v10, :cond_5

    if-lez v3, :cond_5

    if-lez v4, :cond_5

    rem-int/lit8 v10, v3, 0x8

    if-nez v10, :cond_5

    rem-int/lit8 v10, v4, 0x8

    if-nez v10, :cond_5

    if-ltz v5, :cond_5

    mul-int v10, v3, v4

    add-int v11, v5, v10

    array-length v12, v0

    if-gt v11, v12, :cond_5

    .line 272
    new-array v2, v10, [B

    .line 273
    const/4 v6, 0x0

    :goto_0
    if-ge v6, v4, :cond_1

    const/4 v11, 0x0

    :goto_1
    if-ge v11, v3, :cond_0

    .line 274
    mul-int v12, v6, v3

    add-int/2addr v12, v11

    div-int/lit8 v13, v6, 0x8

    div-int/lit8 v14, v3, 0x8

    mul-int/2addr v13, v14

    div-int/lit8 v14, v11, 0x8

    add-int/2addr v13, v14

    mul-int/lit8 v13, v13, 0x40

    add-int/2addr v13, v5

    rem-int/lit8 v14, v6, 0x8

    mul-int/2addr v14, v8

    add-int/2addr v13, v14

    rem-int/lit8 v14, v11, 0x8

    add-int/2addr v13, v14

    aget-byte v13, v0, v13

    aput-byte v13, v2, v12

    .line 273
    add-int/lit8 v11, v11, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 275
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "v:"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([B)I

    move-result v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 276
    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->cache:Ljava/util/Map;

    invoke-interface {v5, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/Bitmap;

    if-eqz v5, :cond_2

    return-object v5

    .line 277
    :cond_2
    new-array v5, v10, [I

    .line 278
    const/4 v6, 0x0

    :goto_2
    if-ge v6, v10, :cond_4

    aget-byte v7, v2, v6

    and-int/lit16 v7, v7, 0xff

    if-nez v7, :cond_3

    const/4 v7, 0x0

    goto :goto_3

    :cond_3
    iget-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->palette:[I

    aget v7, v8, v7

    :goto_3
    aput v7, v5, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 279
    :cond_4
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v5, v3, v4, v2}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->cache:Ljava/util/Map;

    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v2

    .line 281
    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->width:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->height:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 282
    new-instance v4, Ljava/util/ArrayList;

    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->layers:Ljava/util/List;

    invoke-direct {v4, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$$ExternalSyntheticLambda4;-><init>()V

    invoke-static {v4, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 283
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Layer;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v10

    iget-wide v11, v5, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Layer;->frame:J

    invoke-virtual {v10, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v10

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Layer;->swap:I

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_4

    .line 284
    :cond_6
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->cache:Ljava/util/Map;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    if-eqz v0, :cond_7

    return-object v0

    .line 285
    :cond_7
    iget v0, v2, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->width:I

    iget v5, v2, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->height:I

    mul-int/2addr v5, v0

    new-array v7, v5, [I

    .line 286
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    const/4 v11, 0x0

    :goto_5
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v12, 0x1

    if-eqz v0, :cond_14

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v13, v0

    check-cast v13, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Layer;

    .line 287
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->frames:Ljava/util/Map;

    iget-wide v14, v13, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Layer;->frame:J

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    invoke-interface {v0, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v14, v0

    check-cast v14, [B

    .line 288
    if-nez v14, :cond_8

    iget-boolean v0, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->installed:Z

    if-eqz v0, :cond_8

    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "sprites/"

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v15, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v9, "%08x"
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    move-object/from16 p3, v7

    :try_start_1
    iget-wide v6, v13, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Layer;->frame:J

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v15, v9, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ".bin"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    move-object/from16 v6, p0

    :try_start_2
    invoke-direct {v6, v1, v0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->resource(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;Ljava/lang/String;)[B

    move-result-object v14

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->frames:Ljava/util/Map;

    iget-wide v8, v13, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Layer;->frame:J

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-interface {v0, v8, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_6

    :catch_0
    move-exception v0

    goto :goto_6

    :catch_1
    move-exception v0

    move-object/from16 v6, p0

    goto :goto_6

    :catch_2
    move-exception v0

    :cond_8
    move-object/from16 v6, p0

    move-object/from16 p3, v7

    .line 289
    :goto_6
    if-eqz v14, :cond_13

    array-length v0, v14

    if-eq v0, v5, :cond_9

    const/16 v7, 0x8

    goto/16 :goto_c

    .line 290
    :cond_9
    const/4 v0, 0x0

    :goto_7
    array-length v8, v14

    if-ge v0, v8, :cond_12

    .line 291
    aget-byte v8, v14, v0

    and-int/lit16 v8, v8, 0xff

    if-nez v8, :cond_a

    const/16 v7, 0x8

    goto :goto_b

    .line 292
    :cond_a
    iget v9, v13, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Layer;->swap:I

    .line 293
    const/4 v11, 0x7

    const/16 v15, 0xf

    if-eq v9, v11, :cond_f

    const/16 v7, 0x8

    if-ne v9, v7, :cond_b

    goto :goto_8

    .line 294
    :cond_b
    const/16 v11, 0xe

    if-ne v9, v11, :cond_c

    move v8, v12

    goto :goto_9

    .line 295
    :cond_c
    if-ne v9, v15, :cond_d

    const/4 v8, 0x0

    goto :goto_9

    .line 296
    :cond_d
    if-lez v9, :cond_10

    const/16 v11, 0x9

    if-lt v9, v11, :cond_e

    const/16 v11, 0xc

    if-gt v9, v11, :cond_e

    add-int/lit8 v9, v9, -0x2

    :cond_e
    mul-int/lit16 v9, v9, 0x100

    add-int/2addr v9, v8

    iget-object v11, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->swaps:[B

    array-length v11, v11

    if-ge v9, v11, :cond_10

    iget-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->swaps:[B

    aget-byte v8, v8, v9

    and-int/lit16 v8, v8, 0xff

    goto :goto_9

    .line 293
    :cond_f
    const/16 v7, 0x8

    :goto_8
    move v8, v15

    .line 297
    :cond_10
    :goto_9
    if-nez v8, :cond_11

    const/4 v8, 0x0

    goto :goto_a

    :cond_11
    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->palette:[I

    aget v8, v9, v8

    :goto_a
    aput v8, p3, v0

    .line 290
    :goto_b
    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    .line 299
    :cond_12
    const/16 v7, 0x8

    move v8, v7

    move v11, v12

    const/16 v6, 0x20

    move-object/from16 v7, p3

    goto/16 :goto_5

    .line 289
    :cond_13
    const/16 v7, 0x8

    .line 286
    :goto_c
    move v8, v7

    const/16 v6, 0x20

    move-object/from16 v7, p3

    goto/16 :goto_5

    .line 300
    :cond_14
    move-object/from16 v6, p0

    move-object/from16 p3, v7

    if-nez v11, :cond_15

    const/4 v0, 0x0

    return-object v0

    .line 301
    :cond_15
    iget v0, v2, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->width:I

    const/16 v7, 0x20

    if-ne v0, v7, :cond_19

    iget v0, v2, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->height:I

    if-ne v0, v7, :cond_19

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v0

    if-ne v0, v12, :cond_19

    const/4 v7, 0x0

    invoke-interface {v4, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Layer;

    iget-wide v7, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Layer;->frame:J

    const-wide/32 v9, 0x82c50cc

    cmp-long v0, v7, v9

    if-nez v0, :cond_19

    .line 302
    new-array v0, v5, [I

    .line 303
    const/4 v7, 0x0

    :goto_d
    const/16 v4, 0x20

    if-ge v7, v4, :cond_18

    const/4 v5, 0x0

    :goto_e
    if-ge v5, v4, :cond_17

    mul-int/lit8 v8, v7, 0x20

    const/16 v9, 0x10

    if-ge v5, v9, :cond_16

    add-int/lit8 v9, v5, 0x1

    const/16 v10, 0x1f

    invoke-static {v10, v9}, Ljava/lang/Math;->min(II)I

    move-result v9

    const/4 v10, 0x0

    goto :goto_f

    :cond_16
    add-int/lit8 v9, v5, -0x1

    const/4 v10, 0x0

    invoke-static {v10, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    :goto_f
    add-int/2addr v9, v8

    add-int/2addr v8, v5

    aget v8, p3, v8

    aput v8, v0, v9

    add-int/lit8 v5, v5, 0x1

    goto :goto_e

    :cond_17
    const/4 v10, 0x0

    add-int/lit8 v7, v7, 0x1

    goto :goto_d

    .line 304
    :cond_18
    move-object v7, v0

    goto :goto_10

    .line 306
    :cond_19
    move-object/from16 v7, p3

    :goto_10
    iget v0, v2, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->width:I

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->height:I

    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v7, v0, v2, v4}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->cache:Ljava/util/Map;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method private tapItem(Landroid/view/MotionEvent;)Z
    .locals 13

    .line 423
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;

    const/4 v2, 0x0

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shownBattle:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;

    if-nez v1, :cond_5

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shownWorld:Landroid/graphics/Bitmap;

    if-nez v1, :cond_5

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 424
    :cond_0
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->scale()F

    move-result v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    const/high16 v4, 0x41b00000    # 22.0f

    mul-float/2addr v3, v4

    float-to-double v3, v3

    .line 425
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->items:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const/4 v6, 0x0

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;

    iget-boolean v8, v7, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;->claimed:Z

    if-eqz v8, :cond_2

    :cond_1
    :goto_1
    goto :goto_0

    :cond_2
    iget v8, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->panX:F

    iget v9, v7, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;->x:F

    iget-object v10, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;

    iget-object v10, v10, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;

    iget-object v10, v10, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->terrain:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;

    iget v10, v10, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->x:I

    int-to-float v10, v10

    sub-float/2addr v9, v10

    mul-float/2addr v9, v1

    add-float/2addr v8, v9

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v9

    sub-float/2addr v8, v9

    float-to-double v8, v8

    iget v10, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->panY:F

    iget v11, v7, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;->y:F

    iget-object v12, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;

    iget-object v12, v12, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;

    iget-object v12, v12, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->terrain:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;

    iget v12, v12, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->y:I

    int-to-float v12, v12

    sub-float/2addr v11, v12

    mul-float/2addr v11, v1

    add-float/2addr v10, v11

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v11

    sub-float/2addr v10, v11

    float-to-double v10, v10

    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v8

    cmpg-double v10, v8, v3

    if-gez v10, :cond_1

    move-object v6, v7

    move-wide v3, v8

    goto :goto_1

    .line 426
    :cond_3
    if-nez v6, :cond_4

    return v2

    :cond_4
    iget-object p1, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->battlePanel:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;

    invoke-virtual {p1, v6}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->itemName(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->itemLabel:Ljava/lang/String;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x7d0

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->itemLabelUntil:J

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->invalidate()V

    new-instance p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$$ExternalSyntheticLambda6;

    invoke-direct {p1, p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$$ExternalSyntheticLambda6;-><init>(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;)V

    invoke-virtual {p0, p1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->postDelayed(Ljava/lang/Runnable;J)Z

    const/4 p1, 0x1

    return p1

    .line 423
    :cond_5
    :goto_2
    return v2
.end method

.method private static terrainPlanes(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;)[[B
    .locals 18

    .line 212
    move-object/from16 v0, p0

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->width:I

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->height:I

    mul-int/2addr v1, v2

    const/4 v2, 0x2

    new-array v3, v2, [I

    const/4 v4, 0x1

    aput v1, v3, v4

    const/4 v1, 0x0

    const/4 v5, 0x3

    aput v5, v3, v1

    sget-object v6, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    invoke-static {v6, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[B

    .line 213
    move v6, v1

    :goto_0
    if-ge v6, v5, :cond_8

    .line 214
    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    .line 215
    move v8, v1

    :goto_1
    iget v9, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->height:I

    if-ge v8, v9, :cond_7

    move v9, v1

    :goto_2
    iget v10, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->width:I

    if-ge v9, v10, :cond_6

    .line 216
    iget v10, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->x:I

    add-int/2addr v10, v9

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->startX:[I

    aget v11, v11, v6

    add-int/2addr v10, v11

    iget v11, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->y:I

    add-int/2addr v11, v8

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->startY:[I

    aget v12, v12, v6

    add-int/2addr v11, v12

    .line 217
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->grid:[B

    shr-int/lit8 v13, v11, 0x4

    and-int/lit8 v13, v13, 0x7f

    mul-int/lit16 v13, v13, 0x80

    shr-int/lit8 v14, v10, 0x4

    and-int/lit8 v14, v14, 0x7f

    add-int/2addr v13, v14

    mul-int/lit8 v13, v13, 0x4

    invoke-static {v12, v13}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->half([BI)I

    move-result v12

    and-int/lit16 v12, v12, 0xfff

    .line 218
    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->meta:[B

    const/16 v14, 0x8

    mul-int/2addr v12, v14

    shr-int/lit8 v15, v11, 0x3

    and-int/2addr v15, v4

    mul-int/lit8 v15, v15, 0x4

    add-int/2addr v12, v15

    shr-int/lit8 v15, v10, 0x3

    and-int/2addr v15, v4

    mul-int/2addr v15, v2

    add-int/2addr v12, v15

    invoke-static {v13, v12}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->half([BI)I

    move-result v12

    .line 219
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-interface {v7, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, [B

    .line 220
    if-nez v13, :cond_5

    const/16 v13, 0x40

    new-array v13, v13, [B

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->charBase:[I

    aget v15, v15, v6

    and-int/lit16 v1, v12, 0x3ff

    mul-int/lit8 v1, v1, 0x20

    add-int/2addr v15, v1

    shr-int/lit8 v1, v12, 0xc

    mul-int/lit8 v1, v1, 0x10

    .line 221
    const/4 v2, 0x0

    :goto_3
    if-ge v2, v14, :cond_4

    const/4 v5, 0x0

    :goto_4
    if-ge v5, v14, :cond_3

    and-int/lit16 v14, v12, 0x400

    if-nez v14, :cond_0

    move v14, v5

    goto :goto_5

    :cond_0
    rsub-int/lit8 v14, v5, 0x7

    :goto_5
    and-int/lit16 v4, v12, 0x800

    if-nez v4, :cond_1

    move v4, v2

    goto :goto_6

    :cond_1
    rsub-int/lit8 v4, v2, 0x7

    :goto_6
    move/from16 v16, v10

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->tiles:[B

    mul-int/lit8 v4, v4, 0x4

    add-int/2addr v4, v15

    div-int/lit8 v17, v14, 0x2

    add-int v4, v4, v17

    aget-byte v4, v10, v4

    and-int/lit16 v4, v4, 0xff

    const/4 v10, 0x1

    and-int/2addr v14, v10

    mul-int/lit8 v14, v14, 0x4

    shr-int/2addr v4, v14

    and-int/lit8 v4, v4, 0xf

    mul-int/lit8 v14, v2, 0x8

    add-int/2addr v14, v5

    if-nez v4, :cond_2

    const/4 v4, 0x0

    goto :goto_7

    :cond_2
    add-int/2addr v4, v1

    :goto_7
    int-to-byte v4, v4

    aput-byte v4, v13, v14

    add-int/lit8 v5, v5, 0x1

    move v4, v10

    move/from16 v10, v16

    const/16 v14, 0x8

    goto :goto_4

    :cond_3
    move/from16 v16, v10

    move v10, v4

    add-int/lit8 v2, v2, 0x1

    move/from16 v10, v16

    const/4 v5, 0x3

    const/16 v14, 0x8

    goto :goto_3

    .line 222
    :cond_4
    move/from16 v16, v10

    move v10, v4

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v7, v1, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_8

    .line 220
    :cond_5
    move/from16 v16, v10

    move v10, v4

    .line 224
    :goto_8
    aget-object v1, v3, v6

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->width:I

    mul-int/2addr v2, v8

    add-int/2addr v2, v9

    and-int/lit8 v4, v11, 0x7

    const/4 v5, 0x3

    shl-int/2addr v4, v5

    and-int/lit8 v11, v16, 0x7

    add-int/2addr v4, v11

    aget-byte v4, v13, v4

    aput-byte v4, v1, v2

    .line 215
    add-int/lit8 v9, v9, 0x1

    move v4, v10

    const/4 v1, 0x0

    const/4 v2, 0x2

    goto/16 :goto_2

    :cond_6
    move v10, v4

    add-int/lit8 v8, v8, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x2

    goto/16 :goto_1

    .line 213
    :cond_7
    move v10, v4

    add-int/lit8 v6, v6, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x2

    goto/16 :goto_0

    .line 227
    :cond_8
    return-object v3
.end method

.method private static unclaimed(Ljava/util/List;)I
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;",
            ">;)I"
        }
    .end annotation

    .line 434
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;

    iget-boolean v1, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;->claimed:Z

    if-nez v1, :cond_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method private waiting(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;Ljava/lang/String;)V
    .locals 4

    .line 133
    iget-wide v0, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->lastValid:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->lastValid:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x1f4

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    return-void

    .line 134
    :cond_0
    iget-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->waiting:Z

    if-eqz v0, :cond_1

    return-void

    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->waiting:Z

    .line 135
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->post(Ljava/lang/Runnable;)Z

    .line 136
    return-void
.end method


# virtual methods
.method public hasDetectedGame()Z
    .locals 1

    .line 431
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->detected:Z

    return v0
.end method

.method public hudTelemetry()Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;
    .locals 10

    .line 435
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->items:Ljava/util/List;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->unclaimed(Ljava/util/List;)I

    move-result v0

    :goto_0
    new-instance v8, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->message:Ljava/lang/String;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shownBattle:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;

    const-string v4, ""

    if-eqz v2, :cond_1

    const-string v2, "BattleDex"

    :goto_1
    move-object v5, v2

    goto :goto_2

    :cond_1
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shownWorld:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_2

    const-string v2, "World Map"

    goto :goto_1

    :cond_2
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;

    if-nez v2, :cond_3

    move-object v5, v4

    goto :goto_2

    :cond_3
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->location:Ljava/lang/String;

    goto :goto_1

    :goto_2
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shownBattle:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;

    const/4 v6, 0x1

    if-eqz v2, :cond_5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shownBattle:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;->enemies:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shownBattle:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;->enemies:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ne v2, v6, :cond_4

    const-string v2, " enemy"

    goto :goto_3

    :cond_4
    const-string v2, " enemies"

    :goto_3
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    goto :goto_5

    :cond_5
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shownWorld:Landroid/graphics/Bitmap;

    const-string v7, "  Y "

    const-string v9, "X "

    if-eqz v2, :cond_6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->worldX:F

    const/high16 v4, 0x40000000    # 2.0f

    mul-float/2addr v2, v4

    float-to-int v2, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->worldY:F

    mul-float/2addr v2, v4

    :goto_4
    float-to-int v2, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    :goto_5
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_7

    :cond_6
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;

    if-nez v2, :cond_7

    move-object v0, v4

    goto :goto_7

    :cond_7
    if-nez v0, :cond_8

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->x:F

    float-to-int v2, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->y:F

    goto :goto_4

    :cond_8
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    if-ne v0, v6, :cond_9

    const-string v0, " Item Unclaimed"

    goto :goto_6

    :cond_9
    const-string v0, " Items Unclaimed"

    :goto_6
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    goto :goto_5

    :goto_7
    new-array v6, v1, [Z

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v7

    move-object v2, v8

    move-object v4, v5

    move-object v5, v0

    invoke-direct/range {v2 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[ZLjava/util/List;)V

    return-object v8
.end method

.method synthetic lambda$onAttachedToWindow$0$com-chimeragaming-pixelnavigator-games-goldensun-GoldenSunTrackingView(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;)V
    .locals 0

    .line 98
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->poll(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;)V

    return-void
.end method

.method synthetic lambda$onAttachedToWindow$1$com-chimeragaming-pixelnavigator-games-goldensun-GoldenSunTrackingView(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;)V
    .locals 11

    .line 76
    const-string v0, "UTF-8"

    const-string v1, "catalog.json"

    const-string v2, "sprites/"

    const-string v3, "INSTANCE"

    const-string v4, "sprite-colorswaps.bin"

    const/4 v5, 0x0

    :try_start_0
    const-string v6, "com.chimeragaming.pixelnavigator.assets.GameAssetPackRegistry"

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    .line 77
    const-string v7, "find"

    const-class v8, Landroid/content/Context;

    const-class v9, Ljava/lang/String;

    filled-new-array {v8, v9}, [Ljava/lang/Class;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    invoke-virtual {v6, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6

    const/4 v8, 0x0

    invoke-virtual {v6, v8}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->getContext()Landroid/content/Context;

    move-result-object v9

    const-string v10, "golden_sun"

    filled-new-array {v9, v10}, [Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v7, v6, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->pack:Ljava/lang/Object;

    .line 78
    const-string v6, "com.chimeragaming.pixelnavigator.assets.GameAssetPackStore"

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, v8}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->store:Ljava/lang/Object;

    .line 79
    const-string v3, "open"

    const-class v7, Landroid/content/Context;

    const-string v8, "com.chimeragaming.pixelnavigator.assets.GameAssetPack"

    invoke-static {v8}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v8

    const-class v9, Ljava/lang/String;

    const-class v10, Ljava/lang/String;

    filled-new-array {v7, v8, v9, v10}, [Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v6, v3, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    iput-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->open:Ljava/lang/reflect/Method;

    .line 80
    new-instance v3, Lorg/json/JSONObject;

    new-instance v6, Ljava/lang/String;

    invoke-direct {p0, p1, v1}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->resource(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;Ljava/lang/String;)[B

    move-result-object v7

    invoke-direct {v6, v7, v0}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v3, v6}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iput-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->catalog:Lorg/json/JSONObject;

    invoke-direct {p0, p1, v4}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->resource(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;Ljava/lang/String;)[B

    move-result-object v3

    iput-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->swaps:[B

    const/4 v3, 0x1

    iput-boolean v3, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->installed:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 81
    :catch_0
    move-exception v3

    :try_start_1
    iput-boolean v5, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->installed:Z

    :goto_0
    nop

    .line 82
    iget-boolean v3, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->installed:Z

    if-nez v3, :cond_5

    new-instance v3, Ljava/util/zip/ZipInputStream;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v6

    const-string v7, "games/golden_sun/resources.zip"

    invoke-virtual {v6, v7}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v6

    invoke-direct {v3, v6}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 83
    :goto_1
    :try_start_2
    invoke-virtual {v3}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v6

    if-eqz v6, :cond_4

    .line 84
    invoke-virtual {v6}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v6

    .line 85
    invoke-virtual {v6, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_0

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_0

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_0

    goto :goto_1

    .line 86
    :cond_0
    new-instance v7, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v7}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v8, 0x2000

    new-array v8, v8, [B

    :goto_2
    invoke-virtual {v3, v8}, Ljava/util/zip/ZipInputStream;->read([B)I

    move-result v9

    const/4 v10, -0x1

    if-eq v9, v10, :cond_1

    invoke-virtual {v7, v8, v5, v9}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_2

    .line 87
    :cond_1
    invoke-virtual {v7}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v7

    .line 88
    invoke-virtual {v6, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_2

    iget-object v8, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->frames:Ljava/util/Map;

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v9

    add-int/lit8 v9, v9, -0x4

    const/16 v10, 0x8

    invoke-virtual {v6, v10, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    const/16 v9, 0x10

    invoke-static {v6, v9}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v8, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    .line 89
    :cond_2
    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    iput-object v7, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->swaps:[B

    goto :goto_3

    .line 90
    :cond_3
    new-instance v6, Lorg/json/JSONObject;

    new-instance v8, Ljava/lang/String;

    invoke-direct {v8, v7, v0}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v6, v8}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iput-object v6, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->catalog:Lorg/json/JSONObject;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 91
    :goto_3
    goto :goto_1

    .line 92
    :cond_4
    :try_start_3
    invoke-virtual {v3}, Ljava/util/zip/ZipInputStream;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_5

    .line 82
    :catchall_0
    move-exception v0

    :try_start_4
    invoke-virtual {v3}, Ljava/util/zip/ZipInputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v1

    :try_start_5
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4
    throw v0

    .line 93
    :cond_5
    :goto_5
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->catalog:Lorg/json/JSONObject;

    const-string v1, "maps"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 94
    move v1, v5

    :goto_6
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_6

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->area:Ljava/util/Map;

    const-string v4, "id"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v6, "area"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v3, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 95
    :cond_6
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->loadWorldAssets(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;)V

    .line 96
    const-string v0, "com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    new-array v1, v5, [Ljava/lang/Class;

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    new-array v1, v5, [Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->client:Ljava/lang/Object;

    .line 97
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;

    if-eq v1, p1, :cond_7

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->close()V

    return-void

    .line 98
    :cond_7
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;

    invoke-direct {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;-><init>(Ljava/lang/Object;)V

    iput-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunWorldState;

    invoke-direct {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunWorldState;-><init>(Ljava/lang/Object;)V

    iput-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->worldReader:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunWorldState;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;

    invoke-direct {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;-><init>(Ljava/lang/Object;)V

    iput-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->battleReader:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;-><init>(Landroid/content/Context;)V

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->battlePanel:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$$ExternalSyntheticLambda5;

    invoke-direct {v3, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$$ExternalSyntheticLambda5;-><init>(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;)V

    sget-object v8, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x8

    invoke-interface/range {v2 .. v8}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    .line 99
    goto :goto_7

    :catch_1
    move-exception v0

    const-string v0, "Map resources unavailable"

    invoke-direct {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->waiting(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;Ljava/lang/String;)V

    .line 100
    :goto_7
    return-void
.end method

.method synthetic lambda$queue$4$com-chimeragaming-pixelnavigator-games-goldensun-GoldenSunTrackingView(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;)V
    .locals 9

    .line 178
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->queued:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 179
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;

    if-ne v1, p1, :cond_11

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 180
    :cond_0
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->battle:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shownBattle:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;

    if-nez v1, :cond_1

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->battlePanel:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->enter()V

    :cond_1
    iget-object p1, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->battle:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shownBattle:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;

    iput-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->detected:Z

    const-string p1, "Battle"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->invalidate()V

    return-void

    .line 181
    :cond_2
    iget-object p1, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->world:Landroid/graphics/Bitmap;

    const-string v1, "Live"

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    if-eqz p1, :cond_8

    .line 182
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shownWorld:Landroid/graphics/Bitmap;

    if-nez p1, :cond_3

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->worldZoom:F

    iput-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->following:Z

    .line 183
    :cond_3
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->worldX:F

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->worldX:F

    cmpl-float p1, p1, v4

    if-nez p1, :cond_4

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->worldY:F

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->worldY:F

    cmpl-float p1, p1, v4

    if-eqz p1, :cond_5

    :cond_4
    move v2, v3

    .line 184
    :cond_5
    iget-object p1, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->world:Landroid/graphics/Bitmap;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shownWorld:Landroid/graphics/Bitmap;

    iget p1, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->worldX:F

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->worldX:F

    iget p1, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->worldY:F

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->worldY:F

    iput-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;

    iput-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shownBattle:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;

    iput-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->detected:Z

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->message:Ljava/lang/String;

    .line 185
    if-eqz v2, :cond_6

    iput-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->following:Z

    .line 186
    :cond_6
    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->following:Z

    if-eqz p1, :cond_7

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->center()V

    :cond_7
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->invalidate()V

    return-void

    .line 188
    :cond_8
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;

    if-nez p1, :cond_9

    move-object p1, v5

    goto :goto_0

    :cond_9
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->terrain:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;

    :goto_0
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->terrain:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;

    .line 189
    if-eqz p1, :cond_b

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;

    iget-object v7, v7, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;

    iget v7, v7, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->map:I

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;

    iget v8, v8, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->map:I

    if-ne v7, v8, :cond_b

    iget v7, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->x:I

    iget v8, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->x:I

    if-ne v7, v8, :cond_b

    iget v7, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->y:I

    iget v8, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->y:I

    if-ne v7, v8, :cond_b

    iget v7, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->width:I

    iget v8, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->width:I

    if-ne v7, v8, :cond_b

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->height:I

    iget v6, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->height:I

    if-eq p1, v6, :cond_a

    goto :goto_1

    :cond_a
    move p1, v2

    goto :goto_2

    :cond_b
    :goto_1
    move p1, v3

    .line 190
    :goto_2
    if-nez p1, :cond_c

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;

    iget v6, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->x:F

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;

    iget-object v7, v7, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;

    iget v7, v7, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->x:F

    cmpl-float v6, v6, v7

    if-nez v6, :cond_c

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;

    iget v6, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->y:F

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;

    iget-object v7, v7, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;

    iget v7, v7, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->y:F

    cmpl-float v6, v6, v7

    if-eqz v6, :cond_d

    :cond_c
    move v2, v3

    .line 191
    :cond_d
    if-eqz p1, :cond_e

    iput-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->following:Z

    const-string p1, ""

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->itemLabel:Ljava/lang/String;

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->zoom:F

    .line 192
    :cond_e
    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;

    iput-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shownWorld:Landroid/graphics/Bitmap;

    iput-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shownBattle:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;

    iput-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->detected:Z

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->message:Ljava/lang/String;

    .line 193
    if-eqz v2, :cond_f

    iput-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->following:Z

    :cond_f
    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->following:Z

    if-eqz p1, :cond_10

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->center()V

    :cond_10
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->invalidate()V

    .line 194
    return-void

    .line 179
    :cond_11
    :goto_3
    return-void
.end method

.method synthetic lambda$tapItem$6$com-chimeragaming-pixelnavigator-games-goldensun-GoldenSunTrackingView()V
    .locals 0

    .line 426
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->invalidate()V

    return-void
.end method

.method synthetic lambda$waiting$2$com-chimeragaming-pixelnavigator-games-goldensun-GoldenSunTrackingView(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;Ljava/lang/String;)V
    .locals 1

    .line 135
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;

    if-ne v0, p1, :cond_0

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->detected:Z

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->invalidate()V

    :cond_0
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 3

    .line 72
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;-><init>(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$1;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;

    .line 73
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 101
    return-void
.end method

.method public onCompanionSettingsChanged()V
    .locals 0

    .line 433
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->invalidate()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 430
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->close()V

    :cond_0
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 19

    .line 377
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    iget-boolean v0, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->detected:Z

    const/high16 v8, 0x41900000    # 18.0f

    const/high16 v9, 0x40000000    # 2.0f

    if-eqz v0, :cond_b

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;

    if-nez v0, :cond_0

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shownBattle:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;

    if-nez v0, :cond_0

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shownWorld:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 380
    :cond_0
    iget-object v10, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shownBattle:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;

    if-eqz v0, :cond_1

    if-eqz v10, :cond_1

    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->battlePanel:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;

    if-eqz v0, :cond_1

    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->battlePanel:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->getWidth()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->getHeight()I

    move-result v2

    iget-object v3, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shownBattle:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;

    invoke-virtual {v0, v7, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->draw(Landroid/graphics/Canvas;IILcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;)V

    return-void

    .line 381
    :cond_1
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shownWorld:Landroid/graphics/Bitmap;

    const/high16 v11, -0x1000000

    const/4 v12, -0x1

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/16 v13, 0xff

    if-eqz v0, :cond_5

    .line 382
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->scale()F

    move-result v14

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v12}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v13}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->paint:Landroid/graphics/Paint;

    cmpg-float v1, v14, v1

    if-gez v1, :cond_2

    const/4 v1, 0x1

    goto :goto_0

    :cond_2
    move v1, v3

    :goto_0
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 383
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->panX:F

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->panY:F

    invoke-virtual {v7, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    invoke-virtual {v7, v14, v14}, Landroid/graphics/Canvas;->scale(FF)V

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shownWorld:Landroid/graphics/Bitmap;

    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v0, v2, v2, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 384
    if-eqz v10, :cond_4

    .line 385
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 386
    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->worldMarkers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_1
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/high16 v1, 0x44ee0000    # 1904.0f

    if-eqz v0, :cond_3

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$WorldMarker;

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$WorldMarker;->image:Landroid/graphics/Bitmap;

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$WorldMarker;->x:F

    sub-float/2addr v3, v1

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$WorldMarker;->y:F

    div-float v5, v8, v14

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->drawWorldIcon(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFF)V

    goto :goto_1

    .line 387
    :cond_3
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->worldX:F

    sub-float v3, v0, v1

    .line 388
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v11}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x40800000    # 4.0f

    div-float/2addr v1, v14

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->worldY:F

    const/high16 v1, 0x41800000    # 16.0f

    div-float/2addr v1, v14

    iget-object v2, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v3, v0, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 389
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v2, 0x6d

    const/16 v4, 0xdf

    invoke-static {v2, v4, v13}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->paint:Landroid/graphics/Paint;

    div-float/2addr v9, v14

    invoke-virtual {v0, v9}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->worldY:F

    iget-object v2, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v3, v0, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 390
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 391
    iget-object v2, v10, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->worldPlayer:Landroid/graphics/Bitmap;

    iget v4, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->worldY:F

    const/high16 v0, 0x41e00000    # 28.0f

    div-float v5, v0, v14

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->drawWorldIcon(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFF)V

    .line 393
    :cond_4
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    return-void

    .line 395
    :cond_5
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->terrain:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->scale()F

    move-result v4

    iget-object v5, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v5, v3}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    iget-object v5, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v5, v13}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 396
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    iget v5, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->panX:F

    iget v8, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->panY:F

    invoke-virtual {v7, v5, v8}, Landroid/graphics/Canvas;->translate(FF)V

    invoke-virtual {v7, v4, v4}, Landroid/graphics/Canvas;->scale(FF)V

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->width:I

    iget v8, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->height:I

    invoke-virtual {v7, v3, v3, v5, v8}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    .line 397
    iget-object v3, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->scene:Landroid/graphics/Bitmap;

    iget-object v5, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v3, v2, v2, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 398
    iget-object v2, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v2, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v3, 0x40400000    # 3.0f

    div-float v5, v3, v4

    invoke-static {v1, v5}, Ljava/lang/Math;->max(FF)F

    move-result v8

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v2, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v8, 0xcf

    const/16 v10, 0x41

    invoke-static {v13, v8, v10}, Landroid/graphics/Color;->rgb(III)I

    move-result v14

    invoke-virtual {v2, v14}, Landroid/graphics/Paint;->setColor(I)V

    .line 399
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v14

    long-to-double v14, v14

    const-wide v16, 0x400921fb54442d18L    # Math.PI

    mul-double v14, v14, v16

    const-wide v16, 0x407c200000000000L    # 450.0

    div-double v14, v14, v16

    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v14

    const-wide/high16 v16, 0x3fe0000000000000L    # 0.5

    mul-double v14, v14, v16

    add-double v14, v14, v16

    double-to-float v2, v14

    .line 400
    const/high16 v14, 0x41500000    # 13.0f

    div-float/2addr v14, v4

    const/high16 v15, 0x40e00000    # 7.0f

    invoke-static {v15, v14}, Ljava/lang/Math;->max(FF)F

    move-result v14

    const/high16 v15, 0x40a00000    # 5.0f

    mul-float/2addr v15, v2

    div-float/2addr v15, v4

    add-float/2addr v14, v15

    .line 401
    iget-object v15, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;

    iget-object v15, v15, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;

    iget-object v15, v15, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->items:Ljava/util/List;

    invoke-interface {v15}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_2
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_7

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v1, v16

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;

    .line 402
    iget-boolean v12, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;->claimed:Z

    if-eqz v12, :cond_6

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v12, -0x1

    goto :goto_2

    .line 403
    :cond_6
    iget v12, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;->x:F

    iget v9, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->x:I

    int-to-float v9, v9

    sub-float/2addr v12, v9

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;->y:F

    iget v9, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->y:I

    int-to-float v9, v9

    sub-float/2addr v1, v9

    .line 404
    iget-object v9, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v9, v11}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v9, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v11, 0xd7

    invoke-virtual {v9, v11}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v9, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v11, 0x40c00000    # 6.0f

    div-float/2addr v11, v4

    invoke-static {v3, v11}, Ljava/lang/Math;->max(FF)F

    move-result v11

    invoke-virtual {v9, v11}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v9, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v12, v1, v14, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 405
    iget-object v9, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->paint:Landroid/graphics/Paint;

    invoke-static {v13, v8, v10}, Landroid/graphics/Color;->rgb(III)I

    move-result v11

    invoke-virtual {v9, v11}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v9, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v11, 0x42820000    # 65.0f

    mul-float/2addr v11, v2

    const/high16 v18, 0x433e0000    # 190.0f

    add-float v11, v11, v18

    float-to-int v11, v11

    invoke-virtual {v9, v11}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v9, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v11, 0x40000000    # 2.0f

    invoke-static {v11, v5}, Ljava/lang/Math;->max(FF)F

    move-result v8

    invoke-virtual {v9, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v8, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v12, v1, v14, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 406
    const/high16 v1, 0x3f800000    # 1.0f

    const/16 v8, 0xcf

    const/high16 v9, 0x40000000    # 2.0f

    const/high16 v11, -0x1000000

    const/4 v12, -0x1

    goto :goto_2

    .line 407
    :cond_7
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v13}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 408
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 409
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->items:Ljava/util/List;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->unclaimed(Ljava/util/List;)I

    move-result v0

    if-lez v0, :cond_8

    const-wide/16 v0, 0x32

    invoke-virtual {v6, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->postInvalidateDelayed(J)V

    .line 410
    :cond_8
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->itemLabel:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_a

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v4, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->itemLabelUntil:J

    cmp-long v0, v0, v4

    if-gez v0, :cond_a

    .line 411
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x41c00000    # 24.0f

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 412
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->paint:Landroid/graphics/Paint;

    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->itemLabel:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3f59999a    # 0.85f

    mul-float/2addr v1, v2

    cmpl-float v1, v0, v1

    if-lez v1, :cond_9

    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->paint:Landroid/graphics/Paint;

    iget-object v4, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v4}, Landroid/graphics/Paint;->getTextSize()F

    move-result v4

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->getWidth()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v4, v5

    mul-float/2addr v4, v2

    div-float/2addr v4, v0

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 413
    :cond_9
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v1, -0x1000000

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v4, 0x40000000    # 2.0f

    invoke-virtual {v0, v3, v2, v4, v1}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->itemLabel:Ljava/lang/String;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v4

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v4

    iget-object v3, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->clearShadowLayer()V

    .line 415
    :cond_a
    return-void

    .line 378
    :cond_b
    :goto_3
    iget-boolean v0, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->embedded:Z

    if-nez v0, :cond_c

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->paint:Landroid/graphics/Paint;

    const v1, -0x333334

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v1, v8

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->message:Ljava/lang/String;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    iget-object v2, v6, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v0, v1, v3, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_c
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 4

    .line 370
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shownWorld:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->following:Z

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->center()V

    :cond_0
    return-void

    .line 371
    :cond_1
    const/4 v0, 0x0

    if-lez p3, :cond_5

    if-gtz p4, :cond_2

    goto :goto_1

    :cond_2
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shownWorld:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_3

    int-to-float v1, p3

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shownWorld:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    int-to-float v2, p4

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shownWorld:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    :goto_0
    int-to-float v3, v3

    div-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->zoom:F

    mul-float/2addr v1, v2

    goto :goto_2

    :cond_3
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;

    if-nez v1, :cond_4

    goto :goto_1

    :cond_4
    int-to-float v1, p3

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->terrain:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->width:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    int-to-float v2, p4

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->terrain:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;->height:I

    goto :goto_0

    :cond_5
    :goto_1
    move v1, v0

    .line 372
    :goto_2
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 373
    cmpl-float p1, v1, v0

    if-lez p1, :cond_6

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->fit()F

    move-result p1

    div-float/2addr v1, p1

    const/high16 p1, 0x43800000    # 256.0f

    invoke-static {p1, v1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-static {p2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->zoom:F

    .line 374
    :cond_6
    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->following:Z

    if-eqz p1, :cond_7

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->center()V

    .line 375
    :cond_7
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 428
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->shownBattle:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-eqz v0, :cond_1

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->battlePanel:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;

    if-eqz v1, :cond_1

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$Session;->battlePanel:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattlePanel;->touch(Landroid/view/MotionEvent;)Z

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->invalidate()V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-ne p1, v2, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->performClick()Z

    :cond_0
    return v2

    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->gestures:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-ne p1, v2, :cond_2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->performClick()Z

    :cond_2
    return v2
.end method

.method public performClick()Z
    .locals 1

    .line 429
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    const/4 v0, 0x1

    return v0
.end method

.method public setHudEmbedded(Z)V
    .locals 0

    .line 432
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;->embedded:Z

    return-void
.end method
