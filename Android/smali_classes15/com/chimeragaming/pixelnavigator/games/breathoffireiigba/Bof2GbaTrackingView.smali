.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;
.super Landroid/view/View;
.source "Bof2GbaTrackingView.java"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$Session;
    }
.end annotation


# instance fields
.field private actors:Landroid/graphics/Bitmap;

.field private areaId:I

.field private atlas:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;

.field private battleActors:Landroid/graphics/Bitmap;

.field private battleArena:Landroid/graphics/Bitmap;

.field private final camera:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera;

.field private compactZoom:Z

.field private current:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;

.field private volatile detected:Z

.field private volatile embedded:Z

.field private fieldZoom:F

.field private fitOnGestureEnd:Z

.field private focusWorldX:F

.field private focusWorldY:F

.field private following:Z

.field private gestureActive:Z

.field private final gestures:Landroid/view/GestureDetector;

.field private items:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems;

.field private manualAnchorArea:I

.field private manualAnchorX:F

.field private manualAnchorY:F

.field private message:Ljava/lang/String;

.field private monochrome:Z

.field private nativeOrigin:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera$Position;

.field private offscreenActors:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;

.field private final paint:Landroid/graphics/Paint;

.field private panX:F

.field private panY:F

.field private pendingAreaFit:I

.field private final pinch:Landroid/view/ScaleGestureDetector;

.field private resumeWhenGestureEnds:Z

.field private roomZoomManual:Z

.field private selectedEnemy:I

.field private volatile session:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$Session;

.field private shownBattle:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Battle;

.field private worldLandmarks:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks;

.field private zoom:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 55
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 24
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    .line 27
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->camera:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera;

    .line 41
    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->areaId:I

    .line 42
    const-string v2, "Waiting for Breath of Fire II"

    iput-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->message:Ljava/lang/String;

    .line 44
    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->zoom:F

    .line 45
    iput v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->fieldZoom:F

    .line 46
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->pendingAreaFit:I

    .line 48
    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->following:Z

    .line 51
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->manualAnchorArea:I

    .line 55
    const/4 v0, 0x7

    const/16 v1, 0x11

    const/4 v2, 0x2

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->setBackgroundColor(I)V

    .line 56
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 57
    new-instance v0, Landroid/view/ScaleGestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$1;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    .line 72
    new-instance v0, Landroid/view/GestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$2;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$2;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->gestures:Landroid/view/GestureDetector;

    .line 85
    return-void
.end method

.method static synthetic access$000(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;)F
    .locals 0

    .line 23
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->scale()F

    move-result p0

    return p0
.end method

.method static synthetic access$100(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;)Landroid/view/ScaleGestureDetector;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;)F
    .locals 0

    .line 23
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->baseScale()F

    move-result p0

    return p0
.end method

.method static synthetic access$1202(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;Z)Z
    .locals 0

    .line 23
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->following:Z

    return p1
.end method

.method static synthetic access$1302(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;Z)Z
    .locals 0

    .line 23
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->resumeWhenGestureEnds:Z

    return p1
.end method

.method static synthetic access$200(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;)I
    .locals 0

    .line 23
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->areaId:I

    return p0
.end method

.method static synthetic access$300(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;)F
    .locals 0

    .line 23
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->zoom:F

    return p0
.end method

.method static synthetic access$302(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;F)F
    .locals 0

    .line 23
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->zoom:F

    return p1
.end method

.method static synthetic access$400(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;)Z
    .locals 0

    .line 23
    iget-boolean p0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->compactZoom:Z

    return p0
.end method

.method static synthetic access$502(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;Z)Z
    .locals 0

    .line 23
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->roomZoomManual:Z

    return p1
.end method

.method static synthetic access$602(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;Z)Z
    .locals 0

    .line 23
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->fitOnGestureEnd:Z

    return p1
.end method

.method static synthetic access$700(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;)F
    .locals 0

    .line 23
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->panX:F

    return p0
.end method

.method static synthetic access$702(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;F)F
    .locals 0

    .line 23
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->panX:F

    return p1
.end method

.method static synthetic access$724(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;F)F
    .locals 1

    .line 23
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->panX:F

    sub-float/2addr v0, p1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->panX:F

    return v0
.end method

.method static synthetic access$800(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;)F
    .locals 0

    .line 23
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->panY:F

    return p0
.end method

.method static synthetic access$802(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;F)F
    .locals 0

    .line 23
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->panY:F

    return p1
.end method

.method static synthetic access$824(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;F)F
    .locals 1

    .line 23
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->panY:F

    sub-float/2addr v0, p1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->panY:F

    return v0
.end method

.method static synthetic access$900(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;)V
    .locals 0

    .line 23
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->pauseFollowing()V

    return-void
.end method

.method private baseScale()F
    .locals 3

    .line 202
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x43f00000    # 480.0f

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x43a00000    # 320.0f

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 203
    const/4 v1, 0x1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-float v0, v0

    return v0
.end method

.method private battlePanelLeft()F
    .locals 4

    .line 321
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const v1, 0x438e8000    # 285.0f

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->battleUnit()F

    move-result v2

    mul-float/2addr v2, v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const v3, 0x3eb851ec    # 0.36f

    mul-float/2addr v1, v3

    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    sub-float/2addr v0, v1

    return v0
.end method

.method private battleText(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V
    .locals 3

    .line 341
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v1, 0xff

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 342
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 343
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->battleUnit()F

    move-result v1

    mul-float/2addr p5, v1

    invoke-virtual {v0, p5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 344
    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p5, p6}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, p5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 345
    return-void
.end method

.method private battleUnit()F
    .locals 3

    .line 319
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x44480000    # 800.0f

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x43f00000    # 480.0f

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const v1, 0x3f333333    # 0.7f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0
.end method

.method private drawBattlePanel(Landroid/graphics/Canvas;F)V
    .locals 23

    .line 347
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->battleUnit()F

    move-result v9

    const/high16 v0, 0x41b00000    # 22.0f

    mul-float/2addr v0, v9

    add-float v10, p2, v0

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    sub-float v11, v1, v0

    .line 348
    const/16 v0, 0xbc

    const/16 v12, 0xcc

    const/16 v1, 0xd2

    invoke-static {v0, v12, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v13

    .line 349
    new-instance v0, Landroid/graphics/RectF;

    const/high16 v2, 0x41000000    # 8.0f

    mul-float/2addr v2, v9

    add-float v3, p2, v2

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->getWidth()I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v4, v2

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->getHeight()I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v5, v2

    invoke-direct {v0, v3, v2, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 350
    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v3, 0x1d

    const/16 v4, 0x1f

    const/16 v5, 0xda

    const/16 v6, 0x18

    invoke-static {v5, v6, v3, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 351
    const/high16 v2, 0x41200000    # 10.0f

    mul-float/2addr v2, v9

    iget-object v3, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v8, v0, v2, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 352
    iget-object v3, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v3, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v14, 0x3fc00000    # 1.5f

    mul-float v4, v9, v14

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 353
    iget-object v3, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v4, 0xaa

    invoke-static {v4, v1, v1, v1}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    invoke-virtual {v3, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 354
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v8, v0, v2, v2, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 355
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 356
    iget-object v15, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->shownBattle:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Battle;

    .line 357
    const/high16 v0, 0x42280000    # 42.0f

    if-eqz v15, :cond_8

    iget-object v1, v15, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Battle;->enemies:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_6

    .line 360
    :cond_0
    iget-object v1, v15, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Battle;->enemies:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v6

    .line 361
    iget v1, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->selectedEnemy:I

    add-int/lit8 v2, v6, -0x1

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    iput v1, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->selectedEnemy:I

    .line 362
    iget-object v1, v15, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Battle;->enemies:Ljava/util/List;

    iget v2, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->selectedEnemy:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattleEnemy;

    .line 363
    iget-object v1, v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattleEnemy;->name:Ljava/lang/String;

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    mul-float v16, v9, v0

    const/high16 v17, 0x41a00000    # 20.0f

    const/16 v18, -0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v10

    move/from16 v4, v16

    move-object v14, v5

    move/from16 v5, v17

    move v12, v6

    move/from16 v6, v18

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->battleText(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 364
    const/4 v6, 0x1

    if-le v12, v6, :cond_1

    .line 365
    const/high16 v0, 0x42aa0000    # 85.0f

    mul-float/2addr v0, v9

    sub-float v3, v11, v0

    const/high16 v5, 0x41a00000    # 20.0f

    const-string v2, "<"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v4, v16

    move/from16 v19, v6

    move/from16 v6, v18

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->battleText(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 366
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->selectedEnemy:I

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/high16 v0, 0x426c0000    # 59.0f

    mul-float/2addr v0, v9

    sub-float v3, v11, v0

    const/high16 v5, 0x41600000    # 14.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v6, v13

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->battleText(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 367
    const/high16 v0, 0x41600000    # 14.0f

    mul-float/2addr v0, v9

    sub-float v3, v11, v0

    const/high16 v5, 0x41a00000    # 20.0f

    const-string v2, ">"

    move-object/from16 v0, p0

    move/from16 v6, v18

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->battleText(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 369
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HP  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v14, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattleEnemy;->hp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " / "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v14, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattleEnemy;->maxHp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/high16 v0, 0x42a40000    # 82.0f

    mul-float v4, v9, v0

    const/high16 v5, 0x41800000    # 16.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v10

    move/from16 v6, v18

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->battleText(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 370
    const/high16 v0, 0x42c00000    # 96.0f

    mul-float v6, v9, v0

    sub-float v16, v11, v10

    .line 371
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v1, 0x3e

    const/16 v2, 0x4a

    const/16 v3, 0x39

    invoke-static {v3, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 372
    const/high16 v0, 0x40e00000    # 7.0f

    mul-float/2addr v0, v9

    add-float v19, v6, v0

    iget-object v5, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move v1, v10

    move v2, v6

    move v3, v11

    move/from16 v4, v19

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 373
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v1, 0x4b

    const/16 v2, 0x74

    const/16 v3, 0xcc

    invoke-static {v1, v3, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 374
    iget v0, v14, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattleEnemy;->hp:I

    int-to-float v0, v0

    iget v1, v14, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattleEnemy;->maxHp:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    mul-float v0, v0, v16

    add-float v3, v10, v0

    iget-object v5, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move v1, v10

    move v2, v6

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 376
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v6, 0xcd

    const/16 v5, 0xe0

    const/16 v4, 0xe5

    invoke-static {v6, v5, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 377
    const/high16 v0, 0x42f00000    # 120.0f

    mul-float v2, v9, v0

    const/high16 v0, 0x42f20000    # 121.0f

    mul-float v17, v9, v0

    iget-object v3, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move v1, v10

    move-object/from16 v19, v3

    move v3, v11

    move v8, v4

    move/from16 v4, v17

    move-object/from16 v17, v15

    move v15, v5

    move-object/from16 v5, v19

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 378
    const/high16 v0, 0x40400000    # 3.0f

    div-float v16, v16, v0

    .line 379
    const/high16 v0, 0x43160000    # 150.0f

    mul-float v19, v9, v0

    const/high16 v5, 0x41500000    # 13.0f

    const-string v2, "PWR"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v10

    move/from16 v4, v19

    move/from16 v20, v12

    move v12, v6

    move v6, v13

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->battleText(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 380
    add-float v21, v10, v16

    const-string v2, "DEF"

    move/from16 v3, v21

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->battleText(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 381
    const/high16 v0, 0x40000000    # 2.0f

    mul-float v0, v0, v16

    add-float v22, v10, v0

    const-string v2, "AGI"

    move-object/from16 v0, p0

    move/from16 v3, v22

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->battleText(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 382
    iget v0, v14, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattleEnemy;->power:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const/high16 v0, 0x43310000    # 177.0f

    mul-float v19, v9, v0

    const/high16 v5, 0x41900000    # 18.0f

    move-object/from16 v0, p0

    move v3, v10

    move/from16 v4, v19

    move/from16 v6, v18

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->battleText(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 383
    iget v0, v14, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattleEnemy;->defense:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v0, p0

    move/from16 v3, v21

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->battleText(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 384
    iget v0, v14, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattleEnemy;->agility:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v0, p0

    move/from16 v3, v22

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->battleText(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 385
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    invoke-static {v12, v15, v8}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 386
    const/high16 v0, 0x434c0000    # 204.0f

    mul-float v2, v9, v0

    const/high16 v0, 0x434d0000    # 205.0f

    mul-float v4, v9, v0

    iget-object v5, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move v1, v10

    move v3, v11

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 387
    const/high16 v0, 0x43650000    # 229.0f

    mul-float v19, v9, v0

    const/high16 v5, 0x41500000    # 13.0f

    const-string v2, "EXP BASE"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v10

    move/from16 v4, v19

    move v6, v13

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->battleText(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 388
    const/high16 v0, 0x3fc00000    # 1.5f

    mul-float v16, v16, v0

    add-float v16, v10, v16

    const-string v2, "ZENNY"

    move-object/from16 v0, p0

    move/from16 v3, v16

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->battleText(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 389
    iget v0, v14, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattleEnemy;->experience:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const/high16 v0, 0x437e0000    # 254.0f

    mul-float v19, v9, v0

    const/high16 v5, 0x41900000    # 18.0f

    move-object/from16 v0, p0

    move v3, v10

    move/from16 v4, v19

    move/from16 v6, v18

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->battleText(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 390
    iget v0, v14, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattleEnemy;->zenny:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v0, p0

    move/from16 v3, v16

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->battleText(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 391
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    invoke-static {v12, v15, v8}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 392
    const/high16 v0, 0x438b0000    # 278.0f

    mul-float v2, v9, v0

    const v0, 0x438b8000    # 279.0f

    mul-float v4, v9, v0

    iget-object v5, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move v1, v10

    move v3, v11

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 393
    const v0, 0x43958000    # 299.0f

    mul-float v4, v9, v0

    const/high16 v5, 0x41600000    # 14.0f

    const-string v2, "DROPS"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v10

    move v6, v13

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->battleText(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 394
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "NORMAL  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, v14, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattleEnemy;->normalDrop:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const-string v16, "Unknown"

    if-eqz v1, :cond_2

    move-object/from16 v1, v16

    goto :goto_0

    :cond_2
    iget-object v1, v14, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattleEnemy;->normalDrop:Ljava/lang/String;

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const v0, 0x43a08000    # 321.0f

    mul-float v4, v9, v0

    const/high16 v5, 0x41400000    # 12.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v10

    move/from16 v6, v18

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->battleText(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 396
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RARE    "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, v14, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattleEnemy;->rareDrop:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3

    move-object/from16 v1, v16

    goto :goto_1

    :cond_3
    iget-object v1, v14, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattleEnemy;->rareDrop:Ljava/lang/String;

    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/high16 v0, 0x43ab0000    # 342.0f

    mul-float v4, v9, v0

    const/high16 v5, 0x41400000    # 12.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v10

    move/from16 v6, v18

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->battleText(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 398
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RATE    "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, v14, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattleEnemy;->dropChance:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4

    move-object/from16 v1, v16

    goto :goto_2

    :cond_4
    iget-object v1, v14, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattleEnemy;->dropChance:Ljava/lang/String;

    :goto_2
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const v0, 0x43b58000    # 363.0f

    mul-float v4, v9, v0

    const/high16 v5, 0x41400000    # 12.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v10

    move v6, v13

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->battleText(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 400
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    invoke-static {v12, v15, v8}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 401
    const v0, 0x43bc8000    # 377.0f

    mul-float v2, v9, v0

    const/high16 v0, 0x43bd0000    # 378.0f

    mul-float v4, v9, v0

    iget-object v5, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move v1, v10

    move v3, v11

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 402
    const/high16 v0, 0x43c60000    # 396.0f

    mul-float v4, v9, v0

    const/high16 v5, 0x41500000    # 13.0f

    const-string v2, "ENEMIES"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v10

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->battleText(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 403
    const/4 v0, 0x0

    move v8, v0

    :goto_3
    move/from16 v11, v20

    if-ge v8, v11, :cond_7

    .line 404
    move-object/from16 v12, v17

    iget-object v0, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Battle;->enemies:Ljava/util/List;

    invoke-interface {v0, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattleEnemy;

    .line 405
    iget v1, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->selectedEnemy:I

    if-ne v8, v1, :cond_5

    move/from16 v6, v18

    goto :goto_4

    :cond_5
    move v6, v13

    .line 406
    :goto_4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->selectedEnemy:I

    if-ne v8, v2, :cond_6

    const-string v2, "> "

    goto :goto_5

    :cond_6
    const-string v2, "  "

    :goto_5
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattleEnemy;->name:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/high16 v0, 0x43ce0000    # 412.0f

    mul-float/2addr v0, v9

    mul-int/lit8 v1, v8, 0xb

    int-to-float v1, v1

    mul-float/2addr v1, v9

    add-float v4, v0, v1

    const/high16 v5, 0x41300000    # 11.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v10

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->battleText(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 403
    add-int/lit8 v8, v8, 0x1

    move/from16 v20, v11

    move-object/from16 v17, v12

    goto :goto_3

    .line 409
    :cond_7
    return-void

    .line 358
    :cond_8
    :goto_6
    mul-float v4, v9, v0

    const/high16 v5, 0x41800000    # 16.0f

    const-string v2, "BATTLE ENDING"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v10

    move v6, v13

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->battleText(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    return-void
.end method

.method private drawBattlePartyLabels(Landroid/graphics/Canvas;FFF)V
    .locals 8

    .line 324
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->shownBattle:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Battle;

    if-nez v0, :cond_0

    return-void

    .line 325
    :cond_0
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->battleUnit()F

    move-result v0

    .line 326
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    const/4 v3, 0x1

    invoke-static {v2, v3}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 327
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 328
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x41200000    # 10.0f

    mul-float/2addr v2, v0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 329
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 330
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->shownBattle:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Battle;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Battle;->party:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattlePartyMember;

    .line 331
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattlePartyMember;->name:Ljava/lang/String;

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "  LVL "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattlePartyMember;->level:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 332
    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattlePartyMember;->x:F

    mul-float/2addr v4, p4

    add-float/2addr v4, p2

    .line 333
    const/high16 v5, 0x41500000    # 13.0f

    mul-float/2addr v5, v0

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattlePartyMember;->y:F

    const/high16 v6, 0x40400000    # 3.0f

    sub-float/2addr v2, v6

    mul-float/2addr v2, p4

    add-float/2addr v2, p3

    invoke-static {v5, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 334
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v6, -0x1000000

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 335
    add-float v5, v4, v0

    add-float v6, v2, v0

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v5, v6, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 336
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v6, -0x1

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 337
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v4, v2, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 338
    goto :goto_0

    .line 339
    :cond_1
    return-void
.end method

.method private fitEnteredArea()V
    .locals 7

    .line 214
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->pendingAreaFit:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->areaId:I

    if-ne v0, v1, :cond_4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->areaId:I

    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->hasArea(I)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 215
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->getWidth()I

    move-result v0

    if-lez v0, :cond_4

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->getHeight()I

    move-result v0

    if-gtz v0, :cond_0

    goto :goto_2

    .line 216
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->areaId:I

    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->isCompactArea(I)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->areaId:I

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->worldX:F

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->worldY:F

    .line 217
    const/high16 v5, 0x42000000    # 32.0f

    invoke-virtual {v0, v2, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->contains(IFFF)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    move v0, v1

    .line 218
    :goto_0
    if-eqz v0, :cond_2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->areaId:I

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->getWidth()I

    move-result v4

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->getHeight()I

    move-result v5

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->baseScale()F

    move-result v6

    invoke-virtual {v2, v3, v4, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->fitZoom(IIIF)F

    move-result v2

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->zoom:F

    goto :goto_1

    .line 219
    :cond_2
    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->compactZoom:Z

    if-eqz v2, :cond_3

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->fieldZoom:F

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->zoom:F

    .line 220
    :cond_3
    :goto_1
    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->compactZoom:Z

    .line 221
    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->roomZoomManual:Z

    .line 222
    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->pendingAreaFit:I

    .line 223
    return-void

    .line 215
    :cond_4
    :goto_2
    return-void
.end method

.method private pauseFollowing()V
    .locals 2

    .line 88
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->following:Z

    if-eqz v0, :cond_3

    .line 89
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;

    .line 90
    if-eqz v0, :cond_0

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->worldX:F

    goto :goto_0

    :cond_0
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->focusWorldX:F

    :goto_0
    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->manualAnchorX:F

    .line 91
    if-eqz v0, :cond_1

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->worldY:F

    goto :goto_1

    :cond_1
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->focusWorldY:F

    :goto_1
    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->manualAnchorY:F

    .line 92
    if-eqz v0, :cond_2

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->areaId:I

    goto :goto_2

    :cond_2
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->areaId:I

    :goto_2
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->manualAnchorArea:I

    .line 94
    :cond_3
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->following:Z

    .line 95
    return-void
.end method

.method private poll(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$Session;)V
    .locals 2

    .line 115
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->session:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$Session;

    if-ne v0, p1, :cond_3

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;

    if-nez v0, :cond_0

    goto :goto_0

    .line 116
    :cond_0
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->readNative()Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;

    move-result-object v0

    .line 117
    const/4 v1, 0x1

    if-nez v0, :cond_2

    .line 118
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->battle()Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Battle;

    move-result-object v0

    if-eqz v0, :cond_1

    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->detected:Z

    .line 119
    :cond_1
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->status:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-direct {p0, p1, v1, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->publish(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;Ljava/lang/String;)V

    return-void

    .line 121
    :cond_2
    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->detected:Z

    .line 122
    const-string v1, "Live"

    invoke-direct {p0, p1, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->publish(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;Ljava/lang/String;)V

    .line 123
    return-void

    .line 115
    :cond_3
    :goto_0
    return-void
.end method

.method private publish(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;Ljava/lang/String;)V
    .locals 1

    .line 125
    iput-object p2, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;

    iget-object p2, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;

    if-nez p2, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    :cond_0
    iget-object p2, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;->battle()Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Battle;

    move-result-object p2

    :goto_0
    iput-object p2, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$Session;->pendingBattle:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Battle;

    .line 126
    iput-object p3, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$Session;->status:Ljava/lang/String;

    .line 127
    iget-object p2, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$Session;->queued:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 p3, 0x0

    const/4 v0, 0x1

    invoke-virtual {p2, p3, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result p2

    if-eqz p2, :cond_1

    new-instance p2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$Session;)V

    invoke-virtual {p0, p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->postOnAnimation(Ljava/lang/Runnable;)V

    .line 200
    :cond_1
    return-void
.end method

.method private scale()F
    .locals 2

    .line 206
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->zoom:F

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->baseScale()F

    move-result v1

    mul-float/2addr v0, v1

    return v0
.end method


# virtual methods
.method public hasDetectedGame()Z
    .locals 1

    .line 457
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->detected:Z

    return v0
.end method

.method public hudTelemetry()Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;
    .locals 7

    .line 461
    new-instance v6, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->message:Ljava/lang/String;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->shownBattle:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Battle;

    if-eqz v0, :cond_0

    const-string v0, "BattleDex"

    :goto_0
    move-object v2, v0

    goto :goto_1

    :cond_0
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->detected:Z

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Area "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->areaId:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    const-string v0, ""

    goto :goto_0

    :goto_1
    const/4 v0, 0x0

    new-array v4, v0, [Z

    .line 462
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v5

    const-string v3, ""

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[ZLjava/util/List;)V

    .line 461
    return-object v6
.end method

.method synthetic lambda$onAttachedToWindow$0$com-chimeragaming-pixelnavigator-games-breathoffireiigba-Bof2GbaTrackingView(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$Session;)V
    .locals 0

    .line 110
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->poll(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$Session;)V

    return-void
.end method

.method synthetic lambda$onAttachedToWindow$1$com-chimeragaming-pixelnavigator-games-breathoffireiigba-Bof2GbaTrackingView(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$Session;)V
    .locals 9

    .line 106
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    .line 107
    invoke-virtual {v1, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$Session;->client:Ljava/lang/Object;

    .line 108
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$Session;->client:Ljava/lang/Object;

    .line 109
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->offscreenActors:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;

    if-nez v3, :cond_0

    move-object v3, v0

    goto :goto_0

    :cond_0
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->offscreenActors:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->poseTable()[B

    move-result-object v3

    :goto_0
    invoke-direct {v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;-><init>(Ljava/lang/Object;[B)V

    iput-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;

    .line 110
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->session:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$Session;

    if-ne v1, p1, :cond_1

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$Session;)V

    sget-object v8, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x8

    invoke-interface/range {v2 .. v8}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 111
    :cond_1
    goto :goto_1

    :catch_0
    move-exception v1

    const-string v1, "Connection interrupted"

    invoke-direct {p0, p1, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->publish(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;Ljava/lang/String;)V

    .line 112
    :goto_1
    return-void
.end method

.method synthetic lambda$publish$2$com-chimeragaming-pixelnavigator-games-breathoffireiigba-Bof2GbaTrackingView(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$Session;)V
    .locals 18

    .line 128
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$Session;->queued:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->session:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$Session;

    if-eq v2, v1, :cond_0

    return-void

    .line 129
    :cond_0
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;

    .line 130
    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$Session;->pendingBattle:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Battle;

    .line 131
    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$Session;->status:Ljava/lang/String;

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->message:Ljava/lang/String;

    .line 132
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->shownBattle:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Battle;

    const/16 v5, 0xa0

    const/16 v6, 0xf0

    const/4 v7, -0x1

    const/4 v8, 0x0

    const/4 v9, 0x1

    if-eq v4, v1, :cond_8

    .line 133
    nop

    .line 134
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->shownBattle:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Battle;

    if-eqz v1, :cond_1

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->selectedEnemy:I

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->shownBattle:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Battle;

    iget-object v10, v10, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Battle;->enemies:Ljava/util/List;

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v10

    if-ge v1, v10, :cond_1

    .line 135
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->shownBattle:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Battle;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Battle;->enemies:Ljava/util/List;

    iget v10, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->selectedEnemy:I

    invoke-interface {v1, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattleEnemy;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattleEnemy;->slot:I

    goto :goto_0

    .line 136
    :cond_1
    move v1, v7

    :goto_0
    iput v3, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->selectedEnemy:I

    .line 137
    if-ltz v1, :cond_5

    if-eqz v4, :cond_5

    iget-object v10, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Battle;->enemies:Ljava/util/List;

    invoke-interface {v10}, Ljava/util/List;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_5

    .line 138
    nop

    .line 139
    move v10, v3

    :goto_1
    iget-object v11, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Battle;->enemies:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v11

    if-ge v10, v11, :cond_3

    .line 140
    iget-object v11, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Battle;->enemies:Ljava/util/List;

    invoke-interface {v11, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattleEnemy;

    iget v11, v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattleEnemy;->slot:I

    if-ne v11, v1, :cond_2

    .line 141
    iput v10, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->selectedEnemy:I

    move v10, v9

    goto :goto_2

    .line 139
    :cond_2
    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    :cond_3
    move v10, v3

    .line 144
    :goto_2
    if-nez v10, :cond_5

    .line 145
    move v10, v3

    :goto_3
    iget-object v11, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Battle;->enemies:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v11

    if-ge v10, v11, :cond_5

    .line 146
    iget-object v11, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Battle;->enemies:Ljava/util/List;

    invoke-interface {v11, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattleEnemy;

    iget v11, v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$BattleEnemy;->slot:I

    if-le v11, v1, :cond_4

    .line 147
    iput v10, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->selectedEnemy:I

    goto :goto_4

    .line 145
    :cond_4
    add-int/lit8 v10, v10, 0x1

    goto :goto_3

    .line 152
    :cond_5
    :goto_4
    iput-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->shownBattle:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Battle;

    .line 153
    if-nez v4, :cond_6

    move-object v1, v8

    goto :goto_5

    :cond_6
    iget-object v1, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Battle;->arena:[I

    sget-object v10, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v6, v5, v10}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    :goto_5
    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->battleArena:Landroid/graphics/Bitmap;

    .line 156
    if-nez v4, :cond_7

    move-object v1, v8

    goto :goto_6

    :cond_7
    iget-object v1, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Battle;->actors:[I

    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v6, v5, v4}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    :goto_6
    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->battleActors:Landroid/graphics/Bitmap;

    .line 160
    :cond_8
    if-eqz v2, :cond_12

    .line 161
    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;

    .line 162
    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->areaId:I

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->areaId:I

    const/4 v7, 0x0

    if-eq v1, v4, :cond_a

    .line 163
    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->areaId:I

    if-ltz v1, :cond_9

    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->compactZoom:Z

    if-nez v1, :cond_9

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->zoom:F

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->fieldZoom:F

    .line 164
    :cond_9
    iget v1, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->areaId:I

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->pendingAreaFit:I

    .line 165
    iput-boolean v9, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->following:Z

    iput-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->resumeWhenGestureEnds:Z

    .line 166
    iput v7, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->panY:F

    iput v7, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->panX:F

    .line 168
    :cond_a
    iget v1, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->areaId:I

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->areaId:I

    .line 169
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->actors:Landroid/graphics/Bitmap;

    if-nez v1, :cond_b

    .line 170
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v6, v5, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->actors:Landroid/graphics/Bitmap;

    .line 173
    :cond_b
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->camera:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera;

    invoke-virtual {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera;->locate(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera$Position;

    move-result-object v1

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->nativeOrigin:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera$Position;

    .line 174
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->nativeOrigin:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera$Position;

    if-eqz v1, :cond_c

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->offscreenActors:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;

    if-eqz v1, :cond_c

    .line 175
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->offscreenActors:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;

    iget-object v11, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->frame:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;

    iget-object v12, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->landmarkPool:[B

    iget v13, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->globalPaletteByte:I

    iget-object v14, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->oam:[B

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->nativeOrigin:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera$Position;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera$Position;->x:I

    int-to-float v15, v1

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->nativeOrigin:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera$Position;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera$Position;->y:I

    int-to-float v1, v1

    move/from16 v16, v1

    invoke-virtual/range {v10 .. v16}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->suppressNativeDoors(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;[BI[BFF)V

    .line 177
    :cond_c
    iget v1, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->areaId:I

    const/16 v3, 0x261

    if-ne v1, v3, :cond_d

    iget-object v1, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->frame:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->composite:[I

    goto :goto_7

    :cond_d
    iget-object v1, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->frame:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->objects:[I

    :goto_7
    move-object v11, v1

    .line 178
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->actors:Landroid/graphics/Bitmap;

    const/16 v16, 0xf0

    const/16 v17, 0xa0

    const/4 v12, 0x0

    const/16 v13, 0xf0

    const/4 v14, 0x0

    const/4 v15, 0x0

    invoke-virtual/range {v10 .. v17}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 180
    iget-object v1, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->monochrome:Ljava/lang/Boolean;

    if-eqz v1, :cond_e

    iget-object v1, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->monochrome:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    iput-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->monochrome:Z

    .line 181
    :cond_e
    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->following:Z

    if-nez v1, :cond_11

    iget v1, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->areaId:I

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->manualAnchorArea:I

    if-ne v1, v3, :cond_f

    iget v1, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->worldX:F

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->manualAnchorX:F

    sub-float/2addr v1, v3

    .line 182
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v3, 0x3f800000    # 1.0f

    cmpl-float v1, v1, v3

    if-gtz v1, :cond_f

    iget v1, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->worldY:F

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->manualAnchorY:F

    sub-float/2addr v1, v4

    .line 183
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpl-float v1, v1, v3

    if-lez v1, :cond_11

    .line 184
    :cond_f
    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->gestureActive:Z

    if-eqz v1, :cond_10

    iput-boolean v9, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->resumeWhenGestureEnds:Z

    goto :goto_8

    .line 185
    :cond_10
    iput-boolean v9, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->following:Z

    .line 187
    :cond_11
    :goto_8
    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->following:Z

    if-eqz v1, :cond_13

    .line 190
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->nativeOrigin:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera$Position;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera$Position;->x:I

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->playerFootX:I

    add-int/2addr v1, v3

    int-to-float v1, v1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->focusWorldX:F

    .line 191
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->nativeOrigin:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera$Position;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera$Position;->y:I

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->playerFootY:I

    add-int/2addr v1, v2

    int-to-float v1, v1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->focusWorldY:F

    .line 192
    iput v7, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->panY:F

    iput v7, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->panX:F

    goto :goto_9

    .line 194
    :cond_12
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->message:Ljava/lang/String;

    const-string v2, "Waiting for Breath of Fire II"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_14

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->message:Ljava/lang/String;

    const-string v2, "Different Breath of Fire II patch"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    goto :goto_a

    :cond_13
    :goto_9
    goto :goto_b

    .line 195
    :cond_14
    :goto_a
    iput-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->actors:Landroid/graphics/Bitmap;

    iput-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->nativeOrigin:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera$Position;

    iput-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;

    iput-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->detected:Z

    .line 196
    iput v7, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->areaId:I

    iput v7, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->pendingAreaFit:I

    iput-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->compactZoom:Z

    .line 198
    :goto_b
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->invalidate()V

    .line 199
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 3

    .line 98
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 99
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;-><init>(Landroid/content/Context;Landroid/view/View;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;

    .line 100
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->offscreenActors:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;

    .line 101
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->offscreenActors:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->poseTable()[B

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks;-><init>(Landroid/content/Context;[B)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->worldLandmarks:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks;

    .line 102
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->items:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems;

    .line 103
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$Session;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$Session;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$1;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->session:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$Session;

    .line 104
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$$ExternalSyntheticLambda2;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$Session;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 113
    return-void
.end method

.method public onCompanionSettingsChanged()V
    .locals 0

    .line 459
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->invalidate()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 447
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->session:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$Session;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->session:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$Session;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView$Session;->close()V

    .line 448
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->close()V

    .line 449
    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->offscreenActors:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->offscreenActors:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;

    .line 450
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->close()V

    .line 451
    :cond_2
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->worldLandmarks:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks;

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->worldLandmarks:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks;

    .line 452
    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks;->close()V

    .line 453
    :cond_3
    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->items:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems;

    .line 454
    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->battleArena:Landroid/graphics/Bitmap;

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->battleActors:Landroid/graphics/Bitmap;

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->shownBattle:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Battle;

    .line 455
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 456
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 27

    .line 225
    move-object/from16 v0, p0

    move-object/from16 v15, p1

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 226
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->battleArena:Landroid/graphics/Bitmap;

    const/4 v14, -0x1

    const/4 v13, 0x0

    const/high16 v16, 0x43200000    # 160.0f

    const/high16 v17, 0x43700000    # 240.0f

    const/4 v12, 0x0

    const/high16 v11, 0x40000000    # 2.0f

    if-eqz v1, :cond_1

    .line 227
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->battlePanelLeft()F

    move-result v7

    .line 228
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float v1, v1, v17

    .line 229
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float v2, v2, v16

    .line 228
    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 230
    mul-float v2, v1, v17

    .line 231
    mul-float v1, v1, v16

    .line 232
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->getWidth()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v3, v2

    div-float/2addr v3, v11

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->getHeight()I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v4, v1

    div-float/2addr v4, v11

    .line 233
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v5, v14}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v5, v12}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 234
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->battleArena:Landroid/graphics/Bitmap;

    new-instance v6, Landroid/graphics/RectF;

    add-float/2addr v2, v3

    add-float/2addr v1, v4

    invoke-direct {v6, v3, v4, v2, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v15, v5, v13, v6, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 235
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v2, 0x26

    invoke-static {v2, v12, v12, v12}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 236
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->getWidth()I

    move-result v1

    int-to-float v4, v1

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->getHeight()I

    move-result v1

    int-to-float v5, v1

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 237
    div-float v1, v7, v17

    .line 238
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float v2, v2, v16

    .line 237
    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 239
    mul-float v17, v17, v1

    .line 240
    mul-float v16, v16, v1

    .line 241
    sub-float v2, v7, v17

    div-float/2addr v2, v11

    .line 242
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    sub-float v3, v3, v16

    div-float/2addr v3, v11

    .line 243
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v4, v14}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v5, 0xff

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v4, v12}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 244
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->battleActors:Landroid/graphics/Bitmap;

    if-eqz v4, :cond_0

    .line 245
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->battleActors:Landroid/graphics/Bitmap;

    new-instance v5, Landroid/graphics/RectF;

    add-float v6, v2, v17

    add-float v8, v3, v16

    invoke-direct {v5, v2, v3, v6, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v15, v4, v13, v5, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 247
    :cond_0
    invoke-direct {v0, v15, v2, v3, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->drawBattlePartyLabels(Landroid/graphics/Canvas;FFF)V

    .line 248
    invoke-direct {v0, v15, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->drawBattlePanel(Landroid/graphics/Canvas;F)V

    .line 249
    return-void

    .line 251
    :cond_1
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;

    if-eqz v1, :cond_2

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->areaId:I

    const/16 v2, 0x261

    if-ne v1, v2, :cond_2

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->actors:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_2

    .line 252
    nop

    .line 253
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float v1, v1, v17

    .line 254
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float v2, v2, v16

    .line 252
    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->floor(D)D

    move-result-wide v1

    double-to-float v1, v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 255
    mul-float v17, v17, v1

    .line 256
    mul-float v1, v1, v16

    .line 257
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    sub-float v2, v2, v17

    div-float/2addr v2, v11

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v3, v1

    div-float/2addr v3, v11

    .line 258
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v4, v14}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v4, v12}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 259
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->actors:Landroid/graphics/Bitmap;

    new-instance v5, Landroid/graphics/RectF;

    add-float v6, v2, v17

    add-float/2addr v1, v3

    invoke-direct {v5, v2, v3, v6, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v15, v4, v13, v5, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 260
    return-void

    .line 262
    :cond_2
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->fitEnteredArea()V

    .line 263
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->actors:Landroid/graphics/Bitmap;

    const v10, -0x333334

    if-eqz v1, :cond_10

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->nativeOrigin:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera$Position;

    if-eqz v1, :cond_10

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;

    if-nez v1, :cond_3

    move v13, v10

    move-object v4, v15

    goto/16 :goto_9

    .line 269
    :cond_3
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->scale()F

    move-result v9

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v11

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->panX:F

    add-float v18, v1, v2

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v11

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->panY:F

    add-float v19, v1, v2

    .line 270
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;

    const/4 v2, 0x1

    if-eqz v1, :cond_4

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->areaId:I

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->worldX:F

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->worldY:F

    .line 271
    const/high16 v6, 0x42000000    # 32.0f

    invoke-virtual {v1, v3, v4, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->contains(IFFF)Z

    move-result v1

    if-eqz v1, :cond_4

    move v1, v2

    goto :goto_0

    :cond_4
    move v1, v12

    .line 272
    :goto_0
    iget-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->following:Z

    if-eqz v3, :cond_5

    if-eqz v1, :cond_5

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->areaId:I

    .line 273
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->getWidth()I

    move-result v5

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->getHeight()I

    move-result v6

    invoke-virtual {v3, v4, v9, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->areaFits(IFII)Z

    move-result v3

    if-eqz v3, :cond_5

    goto :goto_1

    :cond_5
    move v2, v12

    .line 274
    :goto_1
    if-eqz v2, :cond_6

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->areaId:I

    invoke-virtual {v3, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->areaCenterX(I)F

    move-result v3

    goto :goto_2

    :cond_6
    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->focusWorldX:F

    :goto_2
    move/from16 v20, v3

    .line 275
    if-eqz v2, :cond_7

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->areaId:I

    invoke-virtual {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->areaCenterY(I)F

    move-result v2

    goto :goto_3

    :cond_7
    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->focusWorldY:F

    :goto_3
    move/from16 v21, v2

    .line 276
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v8

    .line 277
    iget-boolean v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->compactZoom:Z

    if-eqz v2, :cond_8

    if-eqz v1, :cond_8

    .line 278
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->areaId:I

    move-object/from16 v2, p1

    move/from16 v4, v20

    move/from16 v5, v21

    move v6, v9

    move/from16 v7, v18

    move v12, v8

    move/from16 v8, v19

    invoke-virtual/range {v1 .. v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->clipCompactArea(Landroid/graphics/Canvas;IFFFFF)V

    goto :goto_4

    .line 277
    :cond_8
    move v12, v8

    .line 279
    :goto_4
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->areaId:I

    iget-boolean v8, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->monochrome:Z

    .line 280
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;

    if-nez v2, :cond_9

    move-object/from16 v22, v13

    goto :goto_5

    :cond_9
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->palette:[B

    move-object/from16 v22, v2

    .line 279
    :goto_5
    move-object/from16 v2, p1

    move/from16 v4, v20

    move/from16 v5, v21

    move v6, v9

    move/from16 v7, v18

    move/from16 v23, v8

    move/from16 v8, v19

    move/from16 v24, v9

    move/from16 v9, v23

    move v13, v10

    move-object/from16 v10, v22

    invoke-virtual/range {v1 .. v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->draw(Landroid/graphics/Canvas;IFFFFFZ[B)Z

    move-result v10

    .line 281
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;

    .line 282
    if-eqz v10, :cond_a

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->items:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems;

    if-eqz v1, :cond_a

    if-eqz v9, :cond_a

    .line 283
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->items:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems;

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->areaId:I

    iget-object v4, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->itemFlags:[B

    move-object/from16 v2, p1

    move/from16 v5, v20

    move/from16 v6, v21

    move/from16 v7, v24

    move/from16 v8, v18

    move-object/from16 v25, v9

    move/from16 v9, v19

    invoke-virtual/range {v1 .. v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems;->draw(Landroid/graphics/Canvas;I[BFFFFF)V

    goto :goto_6

    .line 282
    :cond_a
    move-object/from16 v25, v9

    .line 285
    :goto_6
    invoke-virtual {v15, v12}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 286
    if-nez v10, :cond_c

    .line 287
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v13}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 288
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    const/high16 v3, 0x41600000    # 14.0f

    mul-float/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 289
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->areaId:I

    invoke-virtual {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->hasArea(I)Z

    move-result v1

    if-eqz v1, :cond_b

    const-string v1, "Loading area map"

    goto :goto_7

    :cond_b
    const-string v1, "Area map unavailable"

    .line 290
    :goto_7
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v11

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v11

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    .line 289
    invoke-virtual {v15, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 291
    return-void

    .line 293
    :cond_c
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->offscreenActors:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;

    if-eqz v1, :cond_e

    move-object/from16 v13, v25

    if-eqz v13, :cond_d

    .line 294
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->offscreenActors:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;

    iget-object v3, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->actorPool:[B

    iget-object v4, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->spriteResources:[B

    iget v5, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->globalPaletteByte:I

    iget-object v6, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->palette:[B

    iget-object v7, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->vram:[B

    iget-object v8, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->oam:[B

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->nativeOrigin:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera$Position;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera$Position;->x:I

    int-to-float v9, v2

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->nativeOrigin:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera$Position;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera$Position;->y:I

    int-to-float v10, v2

    move-object/from16 v2, p1

    move/from16 v11, v20

    move/from16 v12, v21

    move-object/from16 v26, v13

    move/from16 v13, v24

    move/from16 v14, v18

    move/from16 v15, v19

    invoke-virtual/range {v1 .. v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->draw(Landroid/graphics/Canvas;[B[BI[B[B[BFFFFFFF)V

    .line 298
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->offscreenActors:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;

    move-object/from16 v14, v26

    iget-object v3, v14, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->specialActors:[B

    iget v4, v14, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->globalPaletteByte:I

    iget-object v5, v14, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->palette:[B

    iget-object v6, v14, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->vram:[B

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->nativeOrigin:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera$Position;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera$Position;->x:I

    int-to-float v7, v2

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->nativeOrigin:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera$Position;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera$Position;->y:I

    int-to-float v8, v2

    move-object/from16 v2, p1

    move/from16 v9, v20

    move/from16 v10, v21

    move/from16 v11, v24

    move/from16 v12, v18

    move/from16 v13, v19

    invoke-virtual/range {v1 .. v13}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->drawSpecial(Landroid/graphics/Canvas;[BI[B[BFFFFFFF)V

    .line 302
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->offscreenActors:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;

    iget-object v3, v14, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->landmarkPool:[B

    iget v4, v14, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->globalPaletteByte:I

    iget-object v5, v14, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->palette:[B

    iget-object v6, v14, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->vram:[B

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->nativeOrigin:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera$Position;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera$Position;->x:I

    int-to-float v7, v2

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->nativeOrigin:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera$Position;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera$Position;->y:I

    int-to-float v8, v2

    move-object/from16 v2, p1

    invoke-virtual/range {v1 .. v13}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;->drawDoors(Landroid/graphics/Canvas;[BI[B[BFFFFFFF)V

    goto :goto_8

    .line 293
    :cond_d
    move-object v14, v13

    goto :goto_8

    :cond_e
    move-object/from16 v14, v25

    .line 307
    :goto_8
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->worldLandmarks:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks;

    if-eqz v1, :cond_f

    if-eqz v14, :cond_f

    .line 308
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->worldLandmarks:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks;

    iget-object v3, v14, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->landmarkPool:[B

    iget v4, v14, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->globalPaletteByte:I

    iget-object v5, v14, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->palette:[B

    iget-object v6, v14, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->vram:[B

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->nativeOrigin:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera$Position;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera$Position;->x:I

    int-to-float v7, v2

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->nativeOrigin:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera$Position;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera$Position;->y:I

    int-to-float v8, v2

    move-object/from16 v2, p1

    move/from16 v9, v20

    move/from16 v10, v21

    move/from16 v11, v24

    move/from16 v12, v18

    move/from16 v13, v19

    invoke-virtual/range {v1 .. v13}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks;->draw(Landroid/graphics/Canvas;[BI[B[BFFFFFFF)V

    .line 312
    :cond_f
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->nativeOrigin:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera$Position;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera$Position;->x:I

    int-to-float v1, v1

    sub-float v1, v1, v20

    mul-float v1, v1, v24

    add-float v1, v18, v1

    .line 313
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->nativeOrigin:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera$Position;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera$Position;->y:I

    int-to-float v2, v2

    sub-float v2, v2, v21

    mul-float v2, v2, v24

    add-float v2, v19, v2

    .line 314
    new-instance v3, Landroid/graphics/RectF;

    mul-float v9, v24, v17

    add-float/2addr v9, v1

    mul-float v4, v24, v16

    add-float/2addr v4, v2

    invoke-direct {v3, v1, v2, v9, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 316
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 317
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->actors:Landroid/graphics/Bitmap;

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v4, p1

    const/4 v5, 0x0

    invoke-virtual {v4, v1, v5, v3, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 318
    return-void

    .line 263
    :cond_10
    move v13, v10

    move-object v4, v15

    .line 264
    :goto_9
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v13}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 265
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    const/high16 v3, 0x41800000    # 16.0f

    mul-float/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 266
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->message:Ljava/lang/String;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v11

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v11

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v4, v1, v2, v3, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 267
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 1

    .line 209
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 210
    iget-boolean p3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->compactZoom:Z

    if-eqz p3, :cond_0

    iget-boolean p3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->roomZoomManual:Z

    if-nez p3, :cond_0

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;

    if-eqz p3, :cond_0

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;

    iget p4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->areaId:I

    invoke-virtual {p3, p4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->hasArea(I)Z

    move-result p3

    if-eqz p3, :cond_0

    .line 211
    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;

    iget p4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->areaId:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->baseScale()F

    move-result v0

    invoke-virtual {p3, p4, p1, p2, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->fitZoom(IIIF)F

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->zoom:F

    .line 212
    :cond_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 7

    .line 411
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 412
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->battleArena:Landroid/graphics/Bitmap;

    const/4 v2, 0x1

    if-eqz v1, :cond_3

    .line 413
    if-ne v0, v2, :cond_2

    .line 414
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->shownBattle:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Battle;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->shownBattle:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Battle;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Battle;->enemies:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-le v0, v2, :cond_1

    .line 415
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->battleUnit()F

    move-result v0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v3, 0x41b00000    # 22.0f

    mul-float/2addr v3, v0

    sub-float/2addr v1, v3

    .line 416
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    .line 417
    const/high16 v4, 0x41200000    # 10.0f

    mul-float/2addr v4, v0

    cmpl-float v5, p1, v4

    if-ltz v5, :cond_1

    const/high16 v5, 0x42680000    # 58.0f

    mul-float/2addr v5, v0

    cmpg-float p1, p1, v5

    if-gtz p1, :cond_1

    const/high16 p1, 0x42c00000    # 96.0f

    mul-float/2addr p1, v0

    sub-float p1, v1, p1

    cmpl-float p1, v3, p1

    if-ltz p1, :cond_1

    add-float/2addr v4, v1

    cmpg-float p1, v3, v4

    if-gtz p1, :cond_1

    .line 418
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->shownBattle:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Battle;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Battle;->enemies:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    .line 419
    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->selectedEnemy:I

    const/high16 v5, 0x42400000    # 48.0f

    mul-float/2addr v0, v5

    sub-float/2addr v1, v0

    cmpg-float v0, v3, v1

    if-gez v0, :cond_0

    add-int/lit8 v0, p1, -0x1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    add-int/2addr v4, v0

    rem-int/2addr v4, p1

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->selectedEnemy:I

    .line 420
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->invalidate()V

    .line 423
    :cond_1
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->performClick()Z

    .line 425
    :cond_2
    return v2

    .line 427
    :cond_3
    if-nez v0, :cond_4

    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->gestureActive:Z

    .line 428
    :cond_4
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v1, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->gestures:Landroid/view/GestureDetector;

    invoke-virtual {v1, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 429
    if-eq v0, v2, :cond_5

    const/4 p1, 0x3

    if-ne v0, p1, :cond_8

    .line 430
    :cond_5
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->gestureActive:Z

    .line 431
    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->resumeWhenGestureEnds:Z

    if-eqz v1, :cond_6

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;

    if-eqz v1, :cond_6

    .line 432
    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->following:Z

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->resumeWhenGestureEnds:Z

    .line 433
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->worldX:F

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->focusWorldX:F

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->worldY:F

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->focusWorldY:F

    .line 434
    const/4 v1, 0x0

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->panY:F

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->panX:F

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->invalidate()V

    goto :goto_1

    .line 435
    :cond_6
    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->fitOnGestureEnd:Z

    if-eqz v1, :cond_7

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;

    if-eqz v1, :cond_7

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->areaId:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->scale()F

    move-result v4

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->getWidth()I

    move-result v5

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->getHeight()I

    move-result v6

    invoke-virtual {v1, v3, v4, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->areaFits(IFII)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 436
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->focusWorldX:F

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->areaId:I

    invoke-virtual {v3, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->areaCenterX(I)F

    move-result v3

    sub-float/2addr v1, v3

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->scale()F

    move-result v3

    mul-float/2addr v1, v3

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->panX:F

    .line 437
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->focusWorldY:F

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->areaId:I

    invoke-virtual {v3, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;->areaCenterY(I)F

    move-result v3

    sub-float/2addr v1, v3

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->scale()F

    move-result v3

    mul-float/2addr v1, v3

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->panY:F

    .line 438
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->invalidate()V

    .line 440
    :cond_7
    :goto_1
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->fitOnGestureEnd:Z

    .line 442
    :cond_8
    if-ne v0, v2, :cond_9

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->performClick()Z

    .line 443
    :cond_9
    return v2
.end method

.method public performClick()Z
    .locals 1

    .line 445
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    const/4 v0, 0x1

    return v0
.end method

.method public setHudEmbedded(Z)V
    .locals 0

    .line 458
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->embedded:Z

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaTrackingView;->invalidate()V

    return-void
.end method
