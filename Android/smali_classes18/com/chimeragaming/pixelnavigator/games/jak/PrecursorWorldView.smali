.class final Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;
.super Landroid/view/View;
.source "PrecursorWorldView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Listener;,
        Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;,
        Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;
    }
.end annotation


# static fields
.field private static final BACKGROUND:I = -0xfdf8ef

.field private static final DECODER:Ljava/util/concurrent/ExecutorService;

.field private static final DETAIL_ZOOM:F = 5.0f

.field private static final MAX_ZOOM:F = 48.0f

.field private static final PLAYER:I = -0xbb1c60

.field private static final THUMBNAIL_SAMPLE:I = 0x8


# instance fields
.field private final art:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;",
            ">;"
        }
    .end annotation
.end field

.field private final density:F

.field private detail:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;

.field private final drawnLabels:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation
.end field

.field private fit:F

.field private follow:Z

.field private final gestures:Landroid/view/GestureDetector;

.field private labelsDirty:Z

.field private final listener:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Listener;

.field private loadGeneration:I

.field private loading:Ljava/util/concurrent/Future;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/Future<",
            "*>;"
        }
    .end annotation
.end field

.field private final main:Landroid/os/Handler;

.field private oceanColors:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final paint:Landroid/graphics/Paint;

.field private panX:F

.field private panY:F

.field private final pinch:Landroid/view/ScaleGestureDetector;

.field private pinchX:F

.field private pinchY:F

.field private player:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;

.field private playerMarkerVisible:Z

.field private playerX:F

.field private playerY:F

.field private final rect:Landroid/graphics/RectF;

.field private final tiles:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;",
            ">;"
        }
    .end annotation
.end field

.field private usedPinch:Z

.field private final viewport:Landroid/graphics/RectF;

.field private final visibleDetail:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final world:Landroid/graphics/RectF;

.field private zoom:F


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 33
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$$ExternalSyntheticLambda2;-><init>()V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->DECODER:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Listener;)V
    .locals 2

    .line 110
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 85
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->paint:Landroid/graphics/Paint;

    .line 86
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->world:Landroid/graphics/RectF;

    .line 87
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->viewport:Landroid/graphics/RectF;

    .line 88
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->rect:Landroid/graphics/RectF;

    .line 89
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->tiles:Ljava/util/Map;

    .line 90
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->art:Ljava/util/List;

    .line 92
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->visibleDetail:Ljava/util/Map;

    .line 93
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->drawnLabels:Ljava/util/List;

    .line 94
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->main:Landroid/os/Handler;

    .line 101
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->fit:F

    .line 102
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->zoom:F

    .line 106
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->playerMarkerVisible:Z

    .line 107
    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->labelsDirty:Z

    .line 111
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->listener:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Listener;

    .line 112
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->density:F

    .line 113
    const-string v1, "Precursor Legacy world map"

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 114
    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->setClickable(Z)V

    .line 115
    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->setFocusable(Z)V

    .line 116
    new-instance v0, Landroid/view/ScaleGestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$1;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->pinch:Landroid/view/ScaleGestureDetector;

    .line 139
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->pinch:Landroid/view/ScaleGestureDetector;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ScaleGestureDetector;->setQuickScaleEnabled(Z)V

    .line 140
    new-instance v0, Landroid/view/GestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$2;

    invoke-direct {v1, p0, p2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$2;-><init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Listener;)V

    invoke-direct {v0, p1, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->gestures:Landroid/view/GestureDetector;

    .line 178
    return-void
.end method

.method static synthetic access$000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;)Z
    .locals 0

    .line 27
    iget-boolean p0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->usedPinch:Z

    return p0
.end method

.method static synthetic access$002(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;Z)Z
    .locals 0

    .line 27
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->usedPinch:Z

    return p1
.end method

.method static synthetic access$1000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;)Ljava/util/Map;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->tiles:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$102(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;Z)Z
    .locals 0

    .line 27
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->follow:Z

    return p1
.end method

.method static synthetic access$200(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;)F
    .locals 0

    .line 27
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->pinchX:F

    return p0
.end method

.method static synthetic access$202(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;F)F
    .locals 0

    .line 27
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->pinchX:F

    return p1
.end method

.method static synthetic access$300(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;)F
    .locals 0

    .line 27
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->pinchY:F

    return p0
.end method

.method static synthetic access$302(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;F)F
    .locals 0

    .line 27
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->pinchY:F

    return p1
.end method

.method static synthetic access$400(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;)F
    .locals 0

    .line 27
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->zoom:F

    return p0
.end method

.method static synthetic access$402(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;F)F
    .locals 0

    .line 27
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->zoom:F

    return p1
.end method

.method static synthetic access$500(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;)F
    .locals 0

    .line 27
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->panX:F

    return p0
.end method

.method static synthetic access$502(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;F)F
    .locals 0

    .line 27
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->panX:F

    return p1
.end method

.method static synthetic access$524(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;F)F
    .locals 1

    .line 27
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->panX:F

    sub-float/2addr v0, p1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->panX:F

    return v0
.end method

.method static synthetic access$600(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;)Landroid/graphics/RectF;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->viewport:Landroid/graphics/RectF;

    return-object p0
.end method

.method static synthetic access$700(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;)F
    .locals 0

    .line 27
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->panY:F

    return p0
.end method

.method static synthetic access$702(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;F)F
    .locals 0

    .line 27
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->panY:F

    return p1
.end method

.method static synthetic access$724(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;F)F
    .locals 1

    .line 27
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->panY:F

    sub-float/2addr v0, p1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->panY:F

    return v0
.end method

.method static synthetic access$800(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;)V
    .locals 0

    .line 27
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->constrainPan()V

    return-void
.end method

.method static synthetic access$900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;)V
    .locals 0

    .line 27
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->cameraChanged()V

    return-void
.end method

.method private arrangeLabels()V
    .locals 4

    .line 510
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->drawnLabels:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 511
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->tiles:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;->label:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->setEmpty()V

    goto :goto_0

    .line 512
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->dp(F)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 513
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->player:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->player:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->positionLabel(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;)V

    .line 514
    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->tiles:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;

    .line 515
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->player:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;

    if-eq v1, v2, :cond_3

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->zoom:F

    const v3, 0x3fcccccd    # 1.6f

    cmpl-float v2, v2, v3

    if-gez v2, :cond_2

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;->entry:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->id:Ljava/lang/String;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->hub(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    :cond_2
    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->positionLabel(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;)V

    .line 516
    :cond_3
    goto :goto_1

    .line 517
    :cond_4
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->labelsDirty:Z

    .line 518
    return-void
.end method

.method private static bitmap(Landroid/content/res/AssetManager;Ljava/lang/String;II)Landroid/graphics/Bitmap;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 366
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    .line 367
    :cond_0
    if-eqz p3, :cond_1

    invoke-static {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldSurface;->layer(Landroid/content/res/AssetManager;Ljava/lang/String;II)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    .line 368
    :cond_1
    new-instance p3, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p3}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 369
    const/4 v0, 0x0

    iput-boolean v0, p3, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    .line 370
    iput p2, p3, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 371
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetOpener;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 372
    :try_start_0
    invoke-static {p0, v1, p3}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 373
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 372
    :cond_2
    return-object p1

    .line 371
    :catchall_0
    move-exception p1

    if-eqz p0, :cond_3

    :try_start_1
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_0
    throw p1
.end method

.method private cameraChanged()V
    .locals 1

    .line 297
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->labelsDirty:Z

    .line 298
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->invalidate()V

    .line 299
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->listener:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Listener;

    invoke-interface {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Listener;->cameraChanged()V

    .line 300
    return-void
.end method

.method private center(FF)V
    .locals 1

    .line 290
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->world:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    sub-float/2addr v0, p1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->pixelsPerUnit()F

    move-result p1

    mul-float/2addr v0, p1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->panX:F

    .line 291
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->world:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->centerY()F

    move-result p1

    sub-float/2addr p1, p2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->pixelsPerUnit()F

    move-result p2

    mul-float/2addr p1, p2

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->panY:F

    .line 292
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->constrainPan()V

    .line 293
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->labelsDirty:Z

    .line 294
    return-void
.end method

.method private closeDetail()V
    .locals 1

    .line 377
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->detail:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;

    if-nez v0, :cond_0

    return-void

    .line 378
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->detail:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;->close()V

    .line 379
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->detail:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;

    .line 380
    return-void
.end method

.method private constrainPan()V
    .locals 5

    .line 399
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->world:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->fit:F

    mul-float/2addr v0, v1

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->zoom:F

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v1, v2

    mul-float/2addr v0, v1

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v0, v1

    .line 400
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->world:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->fit:F

    mul-float/2addr v3, v4

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->zoom:F

    sub-float/2addr v4, v2

    mul-float/2addr v3, v4

    mul-float/2addr v3, v1

    .line 401
    neg-float v1, v0

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->panX:F

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->panX:F

    .line 402
    neg-float v0, v3

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->panY:F

    invoke-static {v3, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->panY:F

    .line 403
    return-void
.end method

.method private dp(F)F
    .locals 1

    .line 406
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->density:F

    mul-float/2addr p1, v0

    return p1
.end method

.method private drawLabels(Landroid/graphics/Canvas;)V
    .locals 9

    .line 477
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->labelsDirty:Z

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->arrangeLabels()V

    .line 478
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->tiles:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;

    .line 479
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;->label:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    .line 480
    :cond_1
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;->entry:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->screenBounds(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;)V

    .line 481
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->rect:Landroid/graphics/RectF;

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;->label:Landroid/graphics/RectF;

    invoke-static {v2, v3}, Landroid/graphics/RectF;->intersects(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_0

    .line 482
    :cond_2
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->paint:Landroid/graphics/Paint;

    const v3, -0x5a23130a

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 483
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->paint:Landroid/graphics/Paint;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->dp(F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 484
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->rect:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->rect:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;->label:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v6

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;->label:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v7

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->paint:Landroid/graphics/Paint;

    move-object v3, p1

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 485
    goto :goto_0

    .line 486
    :cond_3
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->dp(F)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 487
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->tiles:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;

    .line 488
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;->label:Landroid/graphics/RectF;

    .line 489
    invoke-virtual {v2}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_4

    goto :goto_1

    .line 490
    :cond_4
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->paint:Landroid/graphics/Paint;

    const v4, -0x19fdf8ef

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 491
    const/high16 v3, 0x40800000    # 4.0f

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->dp(F)F

    move-result v4

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->dp(F)F

    move-result v3

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v4, v3, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 492
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->paint:Landroid/graphics/Paint;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->player:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;

    if-ne v1, v4, :cond_5

    const v4, -0xbb1c60

    goto :goto_2

    :cond_5
    const v4, -0x23130a

    :goto_2
    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 493
    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;->entry:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->name:Ljava/lang/String;

    iget v3, v2, Landroid/graphics/RectF;->left:F

    const/high16 v4, 0x40a00000    # 5.0f

    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->dp(F)F

    move-result v4

    add-float/2addr v3, v4

    .line 494
    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v4}, Landroid/graphics/Paint;->ascent()F

    move-result v4

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v5}, Landroid/graphics/Paint;->descent()F

    move-result v5

    add-float/2addr v4, v5

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v4, v5

    sub-float/2addr v2, v4

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->paint:Landroid/graphics/Paint;

    .line 493
    invoke-virtual {p1, v1, v3, v2, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 495
    goto :goto_1

    .line 496
    :cond_6
    return-void
.end method

.method private drawPlayer(Landroid/graphics/Canvas;)V
    .locals 4

    .line 499
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->player:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->playerMarkerVisible:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 500
    :cond_0
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->playerX:F

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->xOnScreen(F)F

    move-result v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->playerY:F

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->yOnScreen(F)F

    move-result v1

    .line 501
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->paint:Landroid/graphics/Paint;

    const v3, -0xfdf8ef

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 502
    const/high16 v2, 0x40e00000    # 7.0f

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->dp(F)F

    move-result v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 503
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->paint:Landroid/graphics/Paint;

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 504
    const/high16 v2, 0x40b00000    # 5.5f

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->dp(F)F

    move-result v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 505
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->paint:Landroid/graphics/Paint;

    const v3, -0xbb1c60

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 506
    const v2, 0x40733333    # 3.8f

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->dp(F)F

    move-result v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 507
    return-void

    .line 499
    :cond_1
    :goto_0
    return-void
.end method

.method private drawTile(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;)V
    .locals 8

    .line 456
    iget-object v0, p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;->entry:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->screenBounds(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;)V

    .line 457
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->rect:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->viewport:Landroid/graphics/RectF;

    invoke-static {v0, v1}, Landroid/graphics/RectF;->intersects(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 458
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->rect:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->rect:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 459
    iget-object v1, p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;->entry:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->id:Ljava/lang/String;

    const-string v2, "seam:"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    const/16 v3, 0x8

    if-eqz v1, :cond_2

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->zoom:F

    const/high16 v1, 0x40a00000    # 5.0f

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_1

    goto :goto_0

    :cond_1
    move v2, v3

    goto :goto_0

    .line 460
    :cond_2
    const/high16 v1, 0x442a0000    # 680.0f

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->dp(F)F

    move-result v1

    cmpl-float v1, v0, v1

    if-lez v1, :cond_3

    goto :goto_0

    :cond_3
    const/high16 v1, 0x43aa0000    # 340.0f

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->dp(F)F

    move-result v1

    cmpl-float v1, v0, v1

    if-lez v1, :cond_4

    const/4 v2, 0x2

    goto :goto_0

    :cond_4
    const/high16 v1, 0x432a0000    # 170.0f

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->dp(F)F

    move-result v1

    cmpl-float v0, v0, v1

    if-lez v0, :cond_5

    const/4 v2, 0x4

    goto :goto_0

    :cond_5
    move v2, v3

    .line 461
    :goto_0
    iget-object v0, p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;->thumbnail:Landroid/graphics/Bitmap;

    .line 462
    if-ge v2, v3, :cond_7

    .line 463
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->detail:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;

    if-nez v1, :cond_6

    .line 464
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    .line 465
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->oceanColors:Ljava/util/Map;

    .line 466
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->getContext()Landroid/content/Context;

    move-result-object v5

    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$$ExternalSyntheticLambda0;

    invoke-direct {v6, p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;)V

    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$$ExternalSyntheticLambda1;

    invoke-direct {v7, v1, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$$ExternalSyntheticLambda1;-><init>(Landroid/content/res/AssetManager;Ljava/util/Map;)V

    invoke-direct {v4, v5, v6, v7}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;-><init>(Landroid/content/Context;Ljava/lang/Runnable;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$Loader;)V

    iput-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->detail:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;

    .line 469
    :cond_6
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->visibleDetail:Ljava/util/Map;

    iget-object v3, p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;->entry:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->image:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 470
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->detail:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;

    iget-object p2, p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;->entry:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;

    iget-object p2, p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->image:Ljava/lang/String;

    invoke-virtual {v1, p2, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;->get(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object p2

    .line 471
    if-eqz p2, :cond_7

    move-object v0, p2

    .line 473
    :cond_7
    if-eqz v0, :cond_8

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->rect:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, p2, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 474
    :cond_8
    return-void
.end method

.method private fitWorld()V
    .locals 3

    .line 393
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->world:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->viewport:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 394
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->viewport:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->world:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    div-float/2addr v0, v1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->viewport:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->world:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const v1, 0x3f666666    # 0.9f

    mul-float/2addr v0, v1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->fit:F

    .line 396
    :cond_0
    return-void
.end method

.method private static hub(Ljava/lang/String;)Z
    .locals 1

    .line 521
    const-string v0, "village1"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "village2"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "village3"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method static synthetic lambda$drawTile$5(Landroid/content/res/AssetManager;Ljava/util/Map;Ljava/lang/String;I)Landroid/graphics/Bitmap;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 467
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, p2, v0}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {p0, p2, p3, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->bitmap(Landroid/content/res/AssetManager;Ljava/lang/String;II)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$static$0(Ljava/lang/Runnable;)V
    .locals 1

    .line 35
    const/16 v0, 0xa

    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    .line 36
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 37
    return-void
.end method

.method static synthetic lambda$static$1(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 2

    .line 34
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$$ExternalSyntheticLambda4;-><init>(Ljava/lang/Runnable;)V

    const-string p0, "Precursor world thumbnails"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 38
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 39
    return-object v0
.end method

.method private positionLabel(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;)V
    .locals 12

    .line 525
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;->entry:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->screenBounds(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;)V

    .line 526
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->rect:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->viewport:Landroid/graphics/RectF;

    invoke-static {v0, v1}, Landroid/graphics/RectF;->intersects(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 527
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->paint:Landroid/graphics/Paint;

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;->entry:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    const/high16 v1, 0x41200000    # 10.0f

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->dp(F)F

    move-result v1

    add-float/2addr v0, v1

    .line 528
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->viewport:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    cmpl-float v1, v0, v1

    if-lez v1, :cond_1

    return-void

    .line 529
    :cond_1
    const/high16 v1, 0x41a80000    # 21.0f

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->dp(F)F

    move-result v1

    .line 530
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->viewport:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->viewport:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    sub-float/2addr v3, v0

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->rect:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float v6, v0, v5

    sub-float/2addr v4, v6

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 531
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->viewport:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->viewport:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v4, v1

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->rect:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerY()F

    move-result v6

    mul-float/2addr v5, v1

    sub-float/2addr v6, v5

    invoke-static {v4, v6}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 532
    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;->label:Landroid/graphics/RectF;

    .line 533
    const/4 v4, 0x0

    move v5, v4

    :goto_0
    const/16 v6, 0xf

    if-ge v5, v6, :cond_a

    .line 534
    div-int/lit8 v6, v5, 0x5

    rem-int/lit8 v7, v5, 0x5

    .line 535
    const/4 v8, -0x1

    const/4 v9, 0x1

    if-nez v6, :cond_2

    const/4 v6, 0x0

    goto :goto_2

    :cond_2
    if-ne v6, v9, :cond_3

    move v6, v9

    goto :goto_1

    :cond_3
    move v6, v8

    :goto_1
    int-to-float v6, v6

    const/high16 v10, 0x40800000    # 4.0f

    invoke-direct {p0, v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->dp(F)F

    move-result v10

    add-float/2addr v10, v0

    mul-float/2addr v6, v10

    const v10, 0x3f19999a    # 0.6f

    mul-float/2addr v6, v10

    :goto_2
    add-float/2addr v6, v2

    .line 536
    add-int/lit8 v10, v7, 0x1

    div-int/lit8 v10, v10, 0x2

    int-to-float v10, v10

    const/high16 v11, 0x41b80000    # 23.0f

    invoke-direct {p0, v11}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->dp(F)F

    move-result v11

    mul-float/2addr v10, v11

    rem-int/lit8 v7, v7, 0x2

    if-nez v7, :cond_4

    goto :goto_3

    :cond_4
    move v8, v9

    :goto_3
    int-to-float v7, v8

    mul-float/2addr v10, v7

    add-float/2addr v10, v3

    .line 537
    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->viewport:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->left:F

    cmpg-float v7, v6, v7

    if-ltz v7, :cond_9

    add-float v7, v6, v0

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->viewport:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->right:F

    cmpl-float v8, v7, v8

    if-gtz v8, :cond_9

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->viewport:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->top:F

    cmpg-float v8, v10, v8

    if-ltz v8, :cond_9

    add-float v8, v10, v1

    iget-object v11, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->viewport:Landroid/graphics/RectF;

    iget v11, v11, Landroid/graphics/RectF;->bottom:F

    cmpl-float v11, v8, v11

    if-lez v11, :cond_5

    .line 538
    goto :goto_6

    .line 539
    :cond_5
    invoke-virtual {p1, v6, v10, v7, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 540
    nop

    .line 541
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->drawnLabels:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_4
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_7

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/graphics/RectF;

    .line 542
    invoke-static {v7, p1}, Landroid/graphics/RectF;->intersects(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    move-result v7

    if-eqz v7, :cond_6

    .line 543
    nop

    .line 544
    goto :goto_5

    .line 546
    :cond_6
    goto :goto_4

    .line 541
    :cond_7
    move v9, v4

    .line 547
    :goto_5
    if-eqz v9, :cond_8

    goto :goto_6

    .line 548
    :cond_8
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->drawnLabels:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 549
    return-void

    .line 533
    :cond_9
    :goto_6
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    .line 551
    :cond_a
    invoke-virtual {p1}, Landroid/graphics/RectF;->setEmpty()V

    .line 552
    return-void
.end method

.method private screenBounds(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;)V
    .locals 4

    .line 418
    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->bounds:Landroid/graphics/RectF;

    .line 419
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->rect:Landroid/graphics/RectF;

    iget v1, p1, Landroid/graphics/RectF;->left:F

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->xOnScreen(F)F

    move-result v1

    iget v2, p1, Landroid/graphics/RectF;->top:F

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->yOnScreen(F)F

    move-result v2

    iget v3, p1, Landroid/graphics/RectF;->right:F

    .line 420
    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->xOnScreen(F)F

    move-result v3

    iget p1, p1, Landroid/graphics/RectF;->bottom:F

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->yOnScreen(F)F

    move-result p1

    .line 419
    invoke-virtual {v0, v1, v2, v3, p1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 421
    return-void
.end method

.method private startLoading()V
    .locals 5

    .line 324
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->isShown()Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->loading:Ljava/util/concurrent/Future;

    if-eqz v0, :cond_0

    goto :goto_1

    .line 325
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 326
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->art:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;

    iget-boolean v3, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;->decoded:Z

    if-nez v3, :cond_1

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 327
    :cond_2
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3

    return-void

    .line 328
    :cond_3
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->loadGeneration:I

    .line 329
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    .line 330
    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->DECODER:Ljava/util/concurrent/ExecutorService;

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$$ExternalSyntheticLambda3;

    invoke-direct {v4, p0, v0, v2, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$$ExternalSyntheticLambda3;-><init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;Ljava/util/List;Landroid/content/res/AssetManager;I)V

    invoke-interface {v3, v4}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->loading:Ljava/util/concurrent/Future;

    .line 348
    return-void

    .line 324
    :cond_4
    :goto_1
    return-void
.end method

.method private stopLoading()V
    .locals 2

    .line 351
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->loadGeneration:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->loadGeneration:I

    .line 352
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->loading:Ljava/util/concurrent/Future;

    if-nez v0, :cond_0

    return-void

    .line 353
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->loading:Ljava/util/concurrent/Future;

    invoke-interface {v0, v1}, Ljava/util/concurrent/Future;->cancel(Z)Z

    .line 354
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->loading:Ljava/util/concurrent/Future;

    .line 355
    return-void
.end method

.method private static thumbnail(Landroid/content/res/AssetManager;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;)Landroid/graphics/Bitmap;
    .locals 2

    .line 359
    :try_start_0
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->image:Ljava/lang/String;

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->oceanColor:I

    const/16 v1, 0x8

    invoke-static {p0, v0, v1, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->bitmap(Landroid/content/res/AssetManager;Ljava/lang/String;II)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 360
    :catch_0
    move-exception p0

    .line 361
    const/4 p0, 0x0

    return-object p0
.end method

.method private xOnScreen(F)F
    .locals 2

    .line 410
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->viewport:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->panX:F

    add-float/2addr v0, v1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->world:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    sub-float/2addr p1, v1

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->fit:F

    mul-float/2addr p1, v1

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->zoom:F

    mul-float/2addr p1, v1

    add-float/2addr v0, p1

    return v0
.end method

.method private yOnScreen(F)F
    .locals 2

    .line 414
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->viewport:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->panY:F

    add-float/2addr v0, v1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->world:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    sub-float/2addr p1, v1

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->fit:F

    mul-float/2addr p1, v1

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->zoom:F

    mul-float/2addr p1, v1

    add-float/2addr v0, p1

    return v0
.end method


# virtual methods
.method findPlayer()V
    .locals 2

    .line 258
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->player:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;

    if-nez v0, :cond_0

    return-void

    .line 259
    :cond_0
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->zoom:F

    const/high16 v1, 0x40f00000    # 7.5f

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->zoom:F

    .line 260
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->follow:Z

    .line 261
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->playerX:F

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->playerY:F

    invoke-direct {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->center(FF)V

    .line 262
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->cameraChanged()V

    .line 263
    return-void
.end method

.method focusScene(Ljava/lang/String;)V
    .locals 3

    .line 247
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->tiles:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;

    .line 248
    if-nez p1, :cond_0

    return-void

    .line 249
    :cond_0
    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;->entry:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->bounds:Landroid/graphics/RectF;

    .line 250
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->viewport:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result v1

    div-float/2addr v0, v1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->viewport:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result v2

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 251
    const v1, 0x3f5c28f6    # 0.86f

    mul-float/2addr v0, v1

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->fit:F

    div-float/2addr v0, v1

    const/high16 v1, 0x40a00000    # 5.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const/high16 v1, 0x42400000    # 48.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->zoom:F

    .line 252
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->follow:Z

    .line 253
    invoke-virtual {p1}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/RectF;->centerY()F

    move-result p1

    invoke-direct {p0, v0, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->center(FF)V

    .line 254
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->cameraChanged()V

    .line 255
    return-void
.end method

.method synthetic lambda$startLoading$2$com-chimeragaming-pixelnavigator-games-jak-PrecursorWorldView(ILandroid/graphics/Bitmap;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;)V
    .locals 1

    .line 335
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->loadGeneration:I

    if-eq p1, v0, :cond_1

    .line 336
    if-eqz p2, :cond_0

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->recycle()V

    .line 337
    :cond_0
    return-void

    .line 339
    :cond_1
    iput-object p2, p3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;->thumbnail:Landroid/graphics/Bitmap;

    .line 340
    const/4 p1, 0x1

    iput-boolean p1, p3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;->decoded:Z

    .line 341
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->invalidate()V

    .line 342
    return-void
.end method

.method synthetic lambda$startLoading$3$com-chimeragaming-pixelnavigator-games-jak-PrecursorWorldView(I)V
    .locals 1

    .line 345
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->loadGeneration:I

    if-ne p1, v0, :cond_0

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->loading:Ljava/util/concurrent/Future;

    .line 346
    :cond_0
    return-void
.end method

.method synthetic lambda$startLoading$4$com-chimeragaming-pixelnavigator-games-jak-PrecursorWorldView(Ljava/util/List;Landroid/content/res/AssetManager;I)V
    .locals 4

    .line 331
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;

    .line 332
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 333
    :cond_0
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;->entry:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;

    invoke-static {p2, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->thumbnail(Landroid/content/res/AssetManager;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 334
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->main:Landroid/os/Handler;

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$$ExternalSyntheticLambda5;

    invoke-direct {v3, p0, p3, v1, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$$ExternalSyntheticLambda5;-><init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;ILandroid/graphics/Bitmap;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 343
    goto :goto_0

    .line 344
    :cond_1
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->main:Landroid/os/Handler;

    new-instance p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$$ExternalSyntheticLambda6;

    invoke-direct {p2, p0, p3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$$ExternalSyntheticLambda6;-><init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;I)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 347
    return-void
.end method

.method markerZoom()F
    .locals 2

    .line 286
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->zoom:F

    const/high16 v1, 0x40a00000    # 5.0f

    div-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0
.end method

.method protected onAttachedToWindow()V
    .locals 0

    .line 303
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 304
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->startLoading()V

    .line 305
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 0

    .line 308
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->stopLoading()V

    .line 309
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->closeDetail()V

    .line 310
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 311
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 3

    .line 437
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 438
    const v0, -0xfdf8ef

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 439
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->world:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->viewport:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    .line 440
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    .line 441
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->viewport:Landroid/graphics/RectF;

    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    .line 442
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->visibleDetail:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 443
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->paint:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 444
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->art:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;

    invoke-direct {p0, p1, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->drawTile(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;)V

    goto :goto_0

    .line 445
    :cond_1
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->detail:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->detail:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->visibleDetail:Ljava/util/Map;

    invoke-virtual {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;->request(Ljava/util/Map;)V

    .line 446
    :cond_2
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->zoom:F

    const/high16 v2, 0x40a00000    # 5.0f

    cmpg-float v1, v1, v2

    if-gez v1, :cond_3

    .line 447
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->drawLabels(Landroid/graphics/Canvas;)V

    .line 448
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->drawPlayer(Landroid/graphics/Canvas;)V

    goto :goto_1

    .line 450
    :cond_3
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->listener:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Listener;

    invoke-interface {v1, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Listener;->drawLiveDetail(Landroid/graphics/Canvas;)V

    .line 452
    :goto_1
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 453
    return-void

    .line 439
    :cond_4
    :goto_2
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 1

    .line 383
    const/high16 p3, 0x41c00000    # 24.0f

    invoke-direct {p0, p3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->dp(F)F

    move-result p3

    int-to-float p1, p1

    const p4, 0x3da3d70a    # 0.08f

    mul-float/2addr p4, p1

    invoke-static {p3, p4}, Ljava/lang/Math;->min(FF)F

    move-result p3

    .line 384
    const/high16 p4, 0x42680000    # 58.0f

    invoke-direct {p0, p4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->dp(F)F

    move-result p4

    int-to-float p2, p2

    const v0, 0x3e3851ec    # 0.18f

    mul-float/2addr v0, p2

    invoke-static {p4, v0}, Ljava/lang/Math;->min(FF)F

    move-result p4

    .line 385
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->viewport:Landroid/graphics/RectF;

    sub-float/2addr p1, p3

    sub-float/2addr p2, p3

    invoke-virtual {v0, p3, p4, p1, p2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 386
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->fitWorld()V

    .line 387
    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->follow:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->player:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;

    if-eqz p1, :cond_0

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->playerX:F

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->playerY:F

    invoke-direct {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->center(FF)V

    goto :goto_0

    .line 388
    :cond_0
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->constrainPan()V

    .line 389
    :goto_0
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->cameraChanged()V

    .line 390
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 428
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 429
    const/4 v1, 0x1

    if-nez v0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->usedPinch:Z

    goto :goto_0

    .line 430
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    if-le v0, v1, :cond_1

    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->usedPinch:Z

    .line 431
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->pinch:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 432
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->gestures:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 433
    return v1
.end method

.method protected onVisibilityChanged(Landroid/view/View;I)V
    .locals 0

    .line 314
    invoke-super {p0, p1, p2}, Landroid/view/View;->onVisibilityChanged(Landroid/view/View;I)V

    .line 315
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->tiles:Ljava/util/Map;

    if-nez p1, :cond_0

    return-void

    .line 316
    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->isShown()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->startLoading()V

    goto :goto_0

    .line 318
    :cond_1
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->loading:Ljava/util/concurrent/Future;

    if-eqz p1, :cond_2

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->stopLoading()V

    .line 319
    :cond_2
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->closeDetail()V

    .line 321
    :goto_0
    return-void
.end method

.method public performClick()Z
    .locals 1

    .line 424
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    move-result v0

    return v0
.end method

.method pixelsPerUnit()F
    .locals 2

    .line 282
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->fit:F

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->zoom:F

    mul-float/2addr v0, v1

    return v0
.end method

.method project(Ljava/lang/String;FF[F)Z
    .locals 3

    .line 273
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->tiles:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;

    .line 274
    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 275
    :cond_0
    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;->entry:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;

    .line 276
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->bounds:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->originX:F

    sub-float/2addr p2, v2

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->unitsToAtlasX:F

    mul-float/2addr p2, v2

    add-float/2addr v1, p2

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->xOnScreen(F)F

    move-result p2

    aput p2, p4, v0

    .line 277
    iget-object p2, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->bounds:Landroid/graphics/RectF;

    iget p2, p2, Landroid/graphics/RectF;->top:F

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->originZ:F

    sub-float/2addr p3, v0

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->unitsToAtlasZ:F

    mul-float/2addr p3, p1

    add-float/2addr p2, p3

    invoke-direct {p0, p2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->yOnScreen(F)F

    move-result p1

    const/4 p2, 0x1

    aput p1, p4, p2

    .line 278
    return p2
.end method

.method resetCamera()V
    .locals 1

    .line 240
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->zoom:F

    .line 241
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->follow:Z

    .line 242
    const/4 v0, 0x0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->panY:F

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->panX:F

    .line 243
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->cameraChanged()V

    .line 244
    return-void
.end method

.method setPlayer(Ljava/lang/String;FF)V
    .locals 5

    .line 204
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->tiles:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;

    .line 205
    const/4 v0, 0x1

    if-eqz p1, :cond_7

    invoke-static {p2}, Ljava/lang/Float;->isFinite(F)Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-static {p3}, Ljava/lang/Float;->isFinite(F)Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_2

    .line 213
    :cond_0
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;->entry:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;

    .line 214
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->bounds:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->originX:F

    sub-float/2addr p2, v3

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->unitsToAtlasX:F

    mul-float/2addr p2, v3

    add-float/2addr v2, p2

    .line 215
    iget-object p2, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->bounds:Landroid/graphics/RectF;

    iget p2, p2, Landroid/graphics/RectF;->top:F

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->originZ:F

    sub-float/2addr p3, v3

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->unitsToAtlasZ:F

    mul-float/2addr p3, v3

    add-float/2addr p2, p3

    .line 217
    iget-object p3, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->bounds:Landroid/graphics/RectF;

    iget p3, p3, Landroid/graphics/RectF;->left:F

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->originX:F

    cmpl-float p3, p3, v3

    if-nez p3, :cond_1

    iget-object p3, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->bounds:Landroid/graphics/RectF;

    iget p3, p3, Landroid/graphics/RectF;->top:F

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->originZ:F

    cmpl-float p3, p3, v3

    if-nez p3, :cond_1

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->world:Landroid/graphics/RectF;

    goto :goto_0

    :cond_1
    iget-object p3, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->bounds:Landroid/graphics/RectF;

    .line 218
    :goto_0
    iget v1, p3, Landroid/graphics/RectF;->left:F

    iget v3, p3, Landroid/graphics/RectF;->right:F

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 219
    iget v2, p3, Landroid/graphics/RectF;->top:F

    iget p3, p3, Landroid/graphics/RectF;->bottom:F

    invoke-static {p3, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    invoke-static {v2, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    .line 220
    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->fit:F

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->zoom:F

    mul-float/2addr p3, v2

    .line 221
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->player:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;

    const/high16 v3, 0x40a00000    # 5.0f

    if-ne v2, p1, :cond_2

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->playerX:F

    sub-float v2, v1, v2

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    mul-float/2addr v2, p3

    const/high16 v4, 0x3f000000    # 0.5f

    cmpl-float v2, v2, v4

    if-gez v2, :cond_2

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->playerY:F

    sub-float v2, p2, v2

    .line 222
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    mul-float/2addr v2, p3

    cmpl-float p3, v2, v4

    if-ltz p3, :cond_5

    .line 223
    :cond_2
    iget-boolean p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->labelsDirty:Z

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->player:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;

    if-eq v2, p1, :cond_3

    goto :goto_1

    :cond_3
    const/4 v0, 0x0

    :goto_1
    or-int/2addr p3, v0

    iput-boolean p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->labelsDirty:Z

    .line 224
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->player:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;

    .line 225
    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->playerX:F

    .line 226
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->playerY:F

    .line 227
    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->follow:Z

    if-eqz p1, :cond_4

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->playerX:F

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->playerY:F

    invoke-direct {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->center(FF)V

    .line 228
    :cond_4
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->zoom:F

    cmpg-float p1, p1, v3

    if-gez p1, :cond_5

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->invalidate()V

    .line 230
    :cond_5
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->zoom:F

    cmpl-float p1, p1, v3

    if-ltz p1, :cond_6

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->invalidate()V

    .line 231
    :cond_6
    return-void

    .line 206
    :cond_7
    :goto_2
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->player:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;

    if-eqz p1, :cond_8

    .line 207
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->player:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;

    .line 208
    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->labelsDirty:Z

    .line 209
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->invalidate()V

    .line 211
    :cond_8
    return-void
.end method

.method setPlayerMarkerVisible(Z)V
    .locals 1

    .line 234
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->playerMarkerVisible:Z

    if-ne p1, v0, :cond_0

    return-void

    .line 235
    :cond_0
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->playerMarkerVisible:Z

    .line 236
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->invalidate()V

    .line 237
    return-void
.end method

.method setWorld(Ljava/util/List;Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;",
            ">;)V"
        }
    .end annotation

    .line 181
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->stopLoading()V

    .line 182
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->closeDetail()V

    .line 183
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->tiles:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 184
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->art:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 185
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 186
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->world:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->setEmpty()V

    .line 187
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->player:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;

    .line 188
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;

    .line 189
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 190
    :cond_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->tiles:Ljava/util/Map;

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->id:Ljava/lang/String;

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;

    invoke-direct {v4, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;-><init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;)V

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 191
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->world:Landroid/graphics/RectF;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v2, v1}, Landroid/graphics/RectF;->union(Landroid/graphics/RectF;)V

    .line 192
    goto :goto_0

    .line 193
    :cond_1
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;

    .line 194
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->art:Ljava/util/List;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;

    invoke-direct {v2, p2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;-><init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 195
    iget v1, p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->oceanColor:I

    if-eqz v1, :cond_2

    iget-object v1, p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->image:Ljava/lang/String;

    iget p2, p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->oceanColor:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 196
    :cond_2
    goto :goto_1

    .line 197
    :cond_3
    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->oceanColors:Ljava/util/Map;

    .line 198
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->fitWorld()V

    .line 199
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->resetCamera()V

    .line 200
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->startLoading()V

    .line 201
    return-void
.end method

.method showsLiveDetail(Ljava/lang/String;)Z
    .locals 2

    .line 266
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->tiles:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;

    .line 267
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->zoom:F

    const/high16 v1, 0x40a00000    # 5.0f

    cmpg-float v0, v0, v1

    if-ltz v0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    .line 268
    :cond_0
    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;->entry:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->screenBounds(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;)V

    .line 269
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->rect:Landroid/graphics/RectF;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->viewport:Landroid/graphics/RectF;

    invoke-static {p1, v0}, Landroid/graphics/RectF;->intersects(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    move-result p1

    return p1

    .line 267
    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method
