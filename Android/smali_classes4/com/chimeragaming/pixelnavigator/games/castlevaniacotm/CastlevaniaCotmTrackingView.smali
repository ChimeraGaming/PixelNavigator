.class public final Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;
.super Landroid/view/View;
.source "CastlevaniaCotmTrackingView.java"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;,
        Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;,
        Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Info;
    }
.end annotation


# static fields
.field private static final GAME:Ljava/lang/String; = "castlevania_circle_of_the_moon"


# instance fields
.field private volatile active:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;

.field private castle:Landroid/graphics/Bitmap;

.field private detected:Z

.field private embedded:Z

.field private enemyMode:I

.field private final enemyToggle:Landroid/graphics/RectF;

.field private following:Z

.field private final gestures:Landroid/view/GestureDetector;

.field private final itemToggle:Landroid/graphics/RectF;

.field private markers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;",
            ">;"
        }
    .end annotation
.end field

.field private message:Ljava/lang/String;

.field private final paint:Landroid/graphics/Paint;

.field private panX:F

.field private panY:F

.field private final pinch:Landroid/view/ScaleGestureDetector;

.field private position:[F

.field private showItems:Z

.field private target:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;

.field private zoom:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 52
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 37
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->paint:Landroid/graphics/Paint;

    .line 38
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->itemToggle:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->enemyToggle:Landroid/graphics/RectF;

    .line 44
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->markers:Ljava/util/List;

    .line 46
    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->showItems:Z

    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->following:Z

    .line 47
    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->enemyMode:I

    .line 48
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->zoom:F

    .line 49
    const-string v0, "Waiting for gameplay"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->message:Ljava/lang/String;

    .line 53
    const/16 v0, 0xf

    const/16 v1, 0x17

    const/4 v2, 0x2

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->setBackgroundColor(I)V

    .line 54
    new-instance v0, Landroid/view/ScaleGestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$1;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    .line 67
    new-instance v0, Landroid/view/GestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$2;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$2;-><init>(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->gestures:Landroid/view/GestureDetector;

    .line 96
    return-void
.end method

.method private acceptPosition([F)V
    .locals 4

    .line 245
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->position:[F

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->position:[F

    const/4 v2, 0x0

    aget v0, v0, v2

    aget v2, p1, v2

    cmpl-float v0, v0, v2

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->position:[F

    aget v0, v0, v1

    aget v2, p1, v1

    cmpl-float v0, v0, v2

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->position:[F

    const/4 v2, 0x2

    aget v0, v0, v2

    aget v2, p1, v2

    sub-float/2addr v0, v2

    .line 246
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v2, 0x3c23d70a    # 0.01f

    cmpl-float v0, v0, v2

    if-gtz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->position:[F

    const/4 v3, 0x3

    aget v0, v0, v3

    aget v3, p1, v3

    sub-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpl-float v0, v0, v2

    if-lez v0, :cond_1

    .line 247
    :cond_0
    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->following:Z

    .line 248
    :cond_1
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->position:[F

    .line 249
    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->following:Z

    if-eqz p1, :cond_2

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->centerPlayer()V

    .line 250
    :cond_2
    return-void
.end method

.method static synthetic access$000(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;)F
    .locals 0

    .line 35
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->scale()F

    move-result p0

    return p0
.end method

.method static synthetic access$100(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;)F
    .locals 0

    .line 35
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->zoom:F

    return p0
.end method

.method static synthetic access$1000(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;)I
    .locals 0

    .line 35
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->enemyMode:I

    return p0
.end method

.method static synthetic access$1002(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;I)I
    .locals 0

    .line 35
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->enemyMode:I

    return p1
.end method

.method static synthetic access$102(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;F)F
    .locals 0

    .line 35
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->zoom:F

    return p1
.end method

.method static synthetic access$1100(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;)F
    .locals 0

    .line 35
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->density()F

    move-result p0

    return p0
.end method

.method static synthetic access$1200(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;)Ljava/util/List;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->markers:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$1300(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;)Z
    .locals 0

    .line 35
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->visible(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$200(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;)Z
    .locals 0

    .line 35
    iget-boolean p0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->following:Z

    return p0
.end method

.method static synthetic access$202(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;Z)Z
    .locals 0

    .line 35
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->following:Z

    return p1
.end method

.method static synthetic access$300(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;)V
    .locals 0

    .line 35
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->centerPlayer()V

    return-void
.end method

.method static synthetic access$400(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;)F
    .locals 0

    .line 35
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->panX:F

    return p0
.end method

.method static synthetic access$402(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;F)F
    .locals 0

    .line 35
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->panX:F

    return p1
.end method

.method static synthetic access$424(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;F)F
    .locals 1

    .line 35
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->panX:F

    sub-float/2addr v0, p1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->panX:F

    return v0
.end method

.method static synthetic access$500(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;)F
    .locals 0

    .line 35
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->panY:F

    return p0
.end method

.method static synthetic access$502(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;F)F
    .locals 0

    .line 35
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->panY:F

    return p1
.end method

.method static synthetic access$524(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;F)F
    .locals 1

    .line 35
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->panY:F

    sub-float/2addr v0, p1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->panY:F

    return v0
.end method

.method static synthetic access$600(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;)Landroid/view/ScaleGestureDetector;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    return-object p0
.end method

.method static synthetic access$700(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;)Landroid/graphics/RectF;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->itemToggle:Landroid/graphics/RectF;

    return-object p0
.end method

.method static synthetic access$800(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;)Z
    .locals 0

    .line 35
    iget-boolean p0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->showItems:Z

    return p0
.end method

.method static synthetic access$802(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;Z)Z
    .locals 0

    .line 35
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->showItems:Z

    return p1
.end method

.method static synthetic access$900(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;)Landroid/graphics/RectF;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->enemyToggle:Landroid/graphics/RectF;

    return-object p0
.end method

.method private asset(Ljava/lang/String;)Ljava/io/InputStream;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 149
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "games/castlevania_circle_of_the_moon/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    return-object p1
.end method

.method private static available(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;[B)Z
    .locals 3

    .line 207
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->flag:I

    const/4 v1, 0x0

    if-lez v0, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->flag:I

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities;->event([BI)Z

    move-result v0

    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->requiresSet:Z

    if-eq v0, v2, :cond_0

    return v1

    .line 208
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->info:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Info;

    if-eqz v0, :cond_1

    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->info:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Info;

    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Info;->bossFlag:I

    invoke-static {p1, p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities;->event([BI)Z

    move-result p0

    if-nez p0, :cond_2

    :cond_1
    const/4 v1, 0x1

    :cond_2
    return v1
.end method

.method private centerPlayer()V
    .locals 5

    .line 252
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->castle:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->position:[F

    if-nez v0, :cond_0

    goto :goto_1

    .line 253
    :cond_0
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->scale()F

    move-result v0

    .line 254
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->zoom:F

    const v2, 0x3f8020c5    # 1.001f

    cmpl-float v1, v1, v2

    const/high16 v2, 0x40000000    # 2.0f

    if-lez v1, :cond_1

    .line 255
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->position:[F

    const/4 v4, 0x2

    aget v3, v3, v4

    mul-float/2addr v3, v0

    sub-float/2addr v1, v3

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->panX:F

    .line 256
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->mapTop()F

    move-result v1

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->mapHeight()F

    move-result v3

    div-float/2addr v3, v2

    add-float/2addr v1, v3

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->position:[F

    const/4 v3, 0x3

    aget v2, v2, v3

    mul-float/2addr v2, v0

    sub-float/2addr v1, v2

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->panY:F

    goto :goto_0

    .line 258
    :cond_1
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->castle:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v0

    sub-float/2addr v1, v3

    div-float/2addr v1, v2

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->panX:F

    .line 259
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->mapTop()F

    move-result v1

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->mapHeight()F

    move-result v3

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->castle:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v0

    sub-float/2addr v3, v4

    div-float/2addr v3, v2

    add-float/2addr v1, v3

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->panY:F

    .line 261
    :goto_0
    return-void

    .line 252
    :cond_2
    :goto_1
    return-void
.end method

.method private combine(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;Ljava/util/Map;[F)Ljava/util/List;
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;[F)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;",
            ">;"
        }
    .end annotation

    .line 169
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    const/4 v2, 0x0

    aget v3, p3, v2

    float-to-int v3, v3

    mul-int/lit16 v3, v3, 0x100

    const/4 v4, 0x1

    aget v5, p3, v4

    float-to-int v5, v5

    add-int/2addr v3, v5

    .line 170
    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;->room:I

    if-eq v5, v3, :cond_0

    iput v3, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;->room:I

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;->defeated:Ljava/util/Set;

    invoke-interface {v5}, Ljava/util/Set;->clear()V

    .line 171
    :cond_0
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;->defeated:Ljava/util/Set;

    invoke-static/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities;->consumed(Ljava/util/Map;)Ljava/util/Set;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 172
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;->origins:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [F

    .line 173
    const-wide/32 v6, 0x2025368

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v1, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    .line 174
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 175
    new-instance v8, Ljava/util/HashSet;

    invoke-direct {v8}, Ljava/util/HashSet;-><init>()V

    .line 176
    new-instance v9, Ljava/util/HashSet;

    invoke-direct {v9}, Ljava/util/HashSet;-><init>()V

    .line 177
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;->types:Ljava/util/Map;

    invoke-static {v1, v10}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities;->parse(Ljava/util/Map;Ljava/util/Map;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities$Entity;

    .line 178
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;->byPointer:Ljava/util/Map;

    iget-wide v12, v10, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities$Entity;->placement:J

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    invoke-interface {v11, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;

    .line 179
    if-eqz v11, :cond_2

    iget v12, v11, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->room:I

    if-eq v12, v3, :cond_2

    goto :goto_0

    .line 180
    :cond_2
    iget-boolean v12, v10, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities$Entity;->enemy:Z

    if-eqz v12, :cond_3

    iget v12, v10, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities$Entity;->hp:I

    if-gtz v12, :cond_3

    if-eqz v11, :cond_1

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;->defeated:Ljava/util/Set;

    iget-wide v11, v11, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->pointer:J

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-interface {v10, v11}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 181
    :cond_3
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;->enemies:Ljava/util/Map;

    iget v13, v10, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities$Entity;->id:I

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-interface {v12, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Info;

    .line 182
    if-eqz v12, :cond_4

    iget v13, v12, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Info;->bossFlag:I

    invoke-static {v6, v13}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities;->event([BI)Z

    move-result v13

    if-eqz v13, :cond_4

    goto :goto_0

    .line 183
    :cond_4
    if-eqz v12, :cond_5

    iget v13, v12, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Info;->bossFlag:I

    if-ltz v13, :cond_5

    iget v13, v12, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Info;->id:I

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-interface {v9, v13}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 184
    :cond_5
    iget-boolean v13, v10, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities$Entity;->enemy:Z

    if-eqz v13, :cond_7

    if-nez v12, :cond_6

    const/4 v13, 0x0

    goto :goto_1

    :cond_6
    iget-object v13, v12, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Info;->name:Ljava/lang/String;

    goto :goto_1

    .line 185
    :cond_7
    if-nez v11, :cond_8

    iget v13, v10, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities$Entity;->type:I

    iget v14, v10, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities$Entity;->variant:I

    invoke-static {v13, v14}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->pickupName(II)Ljava/lang/String;

    move-result-object v13

    goto :goto_1

    :cond_8
    iget-object v13, v11, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->name:Ljava/lang/String;

    .line 186
    :goto_1
    if-nez v13, :cond_9

    goto :goto_0

    .line 187
    :cond_9
    if-eqz v11, :cond_a

    invoke-static {v11, v6}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->available(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;[B)Z

    move-result v14

    if-nez v14, :cond_a

    goto/16 :goto_0

    .line 188
    :cond_a
    new-instance v14, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;

    invoke-direct {v14}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;-><init>()V

    .line 189
    iput-object v13, v14, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->name:Ljava/lang/String;

    iget-boolean v13, v10, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities$Entity;->enemy:Z

    iput-boolean v13, v14, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->enemy:Z

    iget-boolean v13, v10, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities$Entity;->candle:Z

    iput-boolean v13, v14, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->candle:Z

    .line 190
    iget v13, v10, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities$Entity;->id:I

    iput v13, v14, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->enemyId:I

    iput-object v12, v14, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->info:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Info;

    iget v13, v10, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities$Entity;->hp:I

    iput v13, v14, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->hp:I

    .line 191
    if-nez v12, :cond_b

    move v12, v2

    goto :goto_2

    :cond_b
    iget v12, v12, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Info;->hp:I

    iget v13, v10, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities$Entity;->hp:I

    invoke-static {v12, v13}, Ljava/lang/Math;->max(II)I

    move-result v12

    :goto_2
    iput v12, v14, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->maximum:I

    .line 192
    iget-wide v12, v10, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities$Entity;->placement:J

    iput-wide v12, v14, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->pointer:J

    iput-boolean v4, v14, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->live:Z

    iput v3, v14, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->room:I

    .line 194
    iget-boolean v12, v10, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities$Entity;->candle:Z

    const/high16 v13, 0x40800000    # 4.0f

    if-eqz v12, :cond_c

    if-eqz v11, :cond_c

    iget v12, v11, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->x:F

    goto :goto_3

    :cond_c
    aget v12, v5, v2

    iget v15, v10, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities$Entity;->x:F

    div-float/2addr v15, v13

    add-float/2addr v12, v15

    :goto_3
    iput v12, v14, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->x:F

    .line 195
    iget-boolean v12, v10, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities$Entity;->candle:Z

    if-eqz v12, :cond_d

    if-eqz v11, :cond_d

    iget v12, v11, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->y:F

    goto :goto_4

    :cond_d
    aget v12, v5, v4

    iget v15, v10, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities$Entity;->y:F

    div-float/2addr v15, v13

    add-float/2addr v12, v15

    :goto_4
    iput v12, v14, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->y:F

    .line 196
    iget-boolean v12, v10, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities$Entity;->flipX:Z

    iput-boolean v12, v14, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->flipX:Z

    iget-boolean v10, v10, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities$Entity;->flipY:Z

    iput-boolean v10, v14, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->flipY:Z

    .line 197
    invoke-interface {v7, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz v11, :cond_e

    iget-wide v10, v11, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->pointer:J

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-interface {v8, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 198
    :cond_e
    goto/16 :goto_0

    .line 199
    :cond_f
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;->references:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_10
    :goto_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_13

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;

    .line 200
    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->room:I

    if-ne v4, v3, :cond_11

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->enemyId:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v9, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_11

    goto :goto_5

    .line 201
    :cond_11
    iget-wide v4, v2, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->pointer:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v8, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_10

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;->defeated:Ljava/util/Set;

    iget-wide v10, v2, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->pointer:J

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_10

    invoke-static {v2, v6}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->available(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;[B)Z

    move-result v4

    if-nez v4, :cond_12

    goto :goto_5

    .line 202
    :cond_12
    invoke-interface {v7, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 203
    goto :goto_5

    .line 204
    :cond_13
    return-object v7
.end method

.method private density()F
    .locals 1

    .line 240
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    return v0
.end method

.method private drawEnemyStatus(Landroid/graphics/Canvas;F)V
    .locals 16

    .line 318
    move-object/from16 v0, p0

    move-object/from16 v7, p1

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->target:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;

    if-eqz v1, :cond_3

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->enemyMode:I

    if-nez v1, :cond_0

    goto/16 :goto_1

    .line 319
    :cond_0
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->enemyToggle:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    const/high16 v2, 0x41000000    # 8.0f

    mul-float v8, p2, v2

    add-float v9, v1, v8

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x41200000    # 10.0f

    mul-float v2, v2, p2

    sub-float v10, v1, v2

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->enemyToggle:Landroid/graphics/RectF;

    iget v11, v1, Landroid/graphics/RectF;->top:F

    .line 320
    sub-float v12, v10, v9

    const/high16 v1, 0x42700000    # 60.0f

    mul-float v1, v1, p2

    cmpg-float v1, v12, v1

    if-gez v1, :cond_1

    return-void

    .line 321
    :cond_1
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x7

    const/16 v3, 0x11

    const/4 v4, 0x2

    invoke-static {v4, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->enemyToggle:Landroid/graphics/RectF;

    iget v5, v1, Landroid/graphics/RectF;->bottom:F

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v9

    move v3, v11

    move v4, v10

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 322
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x41400000    # 12.0f

    mul-float v2, v2, p2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v13, 0xff

    const/16 v14, 0x5f

    invoke-static {v13, v14, v14}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 323
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "HP "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->target:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->hp:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " / "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->target:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->maximum:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->target:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->name:Ljava/lang/String;

    .line 324
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v3

    sub-float v3, v12, v3

    const/high16 v4, 0x41600000    # 14.0f

    mul-float v4, v4, p2

    sub-float/2addr v3, v4

    .line 325
    :goto_0
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v15, 0x1

    if-le v4, v15, :cond_2

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v4, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v4

    cmpl-float v4, v4, v3

    if-lez v4, :cond_2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v4, v15

    const/4 v5, 0x0

    invoke-virtual {v2, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    .line 326
    :cond_2
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const/high16 v3, 0x40800000    # 4.0f

    mul-float v3, v3, p2

    add-float/2addr v9, v3

    const/high16 v4, 0x41700000    # 15.0f

    mul-float v4, v4, p2

    add-float/2addr v4, v11

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v2, v9, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 327
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    sub-float v5, v10, v3

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v5, v4, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 328
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v2, 0x41

    const/16 v3, 0x1d

    invoke-static {v2, v3, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v1, 0x41b00000    # 22.0f

    mul-float v1, v1, p2

    add-float v10, v11, v1

    const/high16 v1, 0x41e80000    # 29.0f

    mul-float v1, v1, p2

    add-float/2addr v11, v1

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v9

    move v3, v10

    move v4, v5

    move v5, v11

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 329
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->paint:Landroid/graphics/Paint;

    invoke-static {v13, v14, v14}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    sub-float/2addr v12, v8

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->target:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->hp:I

    int-to-float v1, v1

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->target:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->maximum:I

    .line 330
    invoke-static {v15, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    mul-float/2addr v12, v1

    add-float v4, v9, v12

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->paint:Landroid/graphics/Paint;

    .line 329
    move-object/from16 v1, p1

    move v2, v9

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 331
    return-void

    .line 318
    :cond_3
    :goto_1
    return-void
.end method

.method static synthetic lambda$onDetachedFromWindow$4(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;)V
    .locals 1

    .line 338
    :try_start_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;->client:Ljava/lang/Object;

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;->client:Ljava/lang/Object;

    check-cast p0, Ljava/lang/AutoCloseable;

    invoke-interface {p0}, Ljava/lang/AutoCloseable;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    :cond_0
    :goto_0
    return-void
.end method

.method private loadCatalog(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 110
    const-string v0, "maps/catalog.json"

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->asset(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 111
    :try_start_0
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 112
    const/16 v2, 0x2000

    new-array v2, v2, [B

    .line 113
    :goto_0
    invoke-virtual {v0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v4, -0x1

    const/4 v5, 0x0

    if-eq v3, v4, :cond_0

    invoke-virtual {v1, v2, v5, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 114
    :cond_0
    new-instance v2, Lorg/json/JSONObject;

    const-string v3, "UTF-8"

    invoke-virtual {v1, v3}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 115
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 116
    :cond_1
    const-string v0, "maps/camillas_castle.png"

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->asset(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 117
    :try_start_1
    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;->castle:Landroid/graphics/Bitmap;

    .line 118
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;->castle:Landroid/graphics/Bitmap;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-eqz v1, :cond_a

    .line 119
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 120
    :cond_2
    const-string v0, "types"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 121
    invoke-virtual {v0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 122
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    iget-object v4, p1, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;->types:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v4, v6, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 123
    goto :goto_1

    .line 124
    :cond_3
    const-string v0, "enemies"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 125
    move v1, v5

    :goto_2
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v1, v3, :cond_7

    .line 126
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 127
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Info;

    const-string v6, "id"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    const-string v7, "name"

    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "hp"

    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v8

    const-string v9, "bossFlag"

    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v9

    invoke-direct {v4, v6, v7, v8, v9}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Info;-><init>(ILjava/lang/String;II)V

    .line 128
    const-string v6, "artX"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v6

    double-to-float v6, v6

    iput v6, v4, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Info;->artX:F

    const-string v6, "artY"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v6

    double-to-float v6, v6

    iput v6, v4, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Info;->artY:F

    .line 129
    const-string v6, "icon"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 130
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_6

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->asset(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3

    .line 131
    :try_start_2
    invoke-static {v3}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v6

    iput-object v6, v4, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Info;->icon:Landroid/graphics/Bitmap;

    .line 132
    iget-object v6, v4, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Info;->icon:Landroid/graphics/Bitmap;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v6, :cond_4

    .line 133
    if-eqz v3, :cond_6

    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    goto :goto_4

    .line 132
    :cond_4
    :try_start_3
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Enemy sprite unavailable"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 130
    :catchall_0
    move-exception p1

    if-eqz v3, :cond_5

    :try_start_4
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v0

    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5
    :goto_3
    throw p1

    .line 134
    :cond_6
    :goto_4
    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;->enemies:Ljava/util/Map;

    iget v6, v4, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Info;->id:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v3, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 125
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 136
    :cond_7
    const-string v0, "placements"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 137
    move v1, v5

    :goto_5
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v1, v3, :cond_8

    .line 138
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;-><init>(Lorg/json/JSONObject;)V

    .line 139
    iget-object v4, p1, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;->enemies:Ljava/util/Map;

    iget v6, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->enemyId:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Info;

    iput-object v4, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->info:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Info;

    .line 140
    iget-object v4, p1, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;->references:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v4, p1, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;->byPointer:Ljava/util/Map;

    iget-wide v6, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->pointer:J

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v4, v6, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 137
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 142
    :cond_8
    const-string v0, "rooms"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 143
    move v1, v5

    :goto_6
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_9

    .line 144
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 145
    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;->origins:Ljava/util/Map;

    const-string v4, "area"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    mul-int/lit16 v4, v4, 0x100

    const-string v6, "room"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    add-int/2addr v4, v6

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 146
    const-string v6, "x"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v6

    double-to-float v6, v6

    const-string v7, "y"

    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v7

    double-to-float v2, v7

    const/4 v7, 0x2

    new-array v7, v7, [F

    aput v6, v7, v5

    const/4 v6, 0x1

    aput v2, v7, v6

    .line 145
    invoke-interface {v3, v4, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 143
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 148
    :cond_9
    return-void

    .line 118
    :cond_a
    :try_start_5
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v1, "Castle map unavailable"

    invoke-direct {p1, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 116
    :catchall_2
    move-exception p1

    if-eqz v0, :cond_b

    :try_start_6
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    goto :goto_7

    :catchall_3
    move-exception v0

    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_b
    :goto_7
    throw p1

    .line 110
    :catchall_4
    move-exception p1

    if-eqz v0, :cond_c

    :try_start_7
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    goto :goto_8

    :catchall_5
    move-exception v0

    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_c
    :goto_8
    throw p1
.end method

.method private mapHeight()F
    .locals 2

    .line 242
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->mapTop()F

    move-result v1

    sub-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0
.end method

.method private mapTop()F
    .locals 2

    .line 241
    const/high16 v0, 0x42580000    # 54.0f

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->density()F

    move-result v1

    mul-float/2addr v1, v0

    return v1
.end method

.method private static nearest(Ljava/util/List;FF)Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;",
            ">;FF)",
            "Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;"
        }
    .end annotation

    .line 233
    nop

    .line 234
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    const-wide v1, 0x7fefffffffffffffL    # Double.MAX_VALUE

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;

    iget-boolean v4, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->enemy:Z

    if-eqz v4, :cond_0

    iget-boolean v4, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->live:Z

    if-eqz v4, :cond_0

    iget v4, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->hp:I

    if-lez v4, :cond_0

    .line 235
    iget v4, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->x:F

    sub-float/2addr v4, p1

    float-to-double v4, v4

    iget v6, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->y:F

    sub-float/2addr v6, p2

    float-to-double v6, v6

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v4

    .line 236
    cmpg-double v6, v4, v1

    if-gez v6, :cond_0

    move-object v0, v3

    move-wide v1, v4

    .line 234
    :cond_0
    goto :goto_0

    .line 238
    :cond_1
    return-object v0
.end method

.method private static pickupName(II)Ljava/lang/String;
    .locals 0

    .line 211
    packed-switch p0, :pswitch_data_0

    .line 229
    :pswitch_0
    const/4 p0, 0x0

    return-object p0

    .line 228
    :pswitch_1
    const-string p0, "Relic"

    return-object p0

    .line 227
    :pswitch_2
    const-string p0, "Shinning Armor"

    return-object p0

    .line 226
    :pswitch_3
    const-string p0, "DSS card"

    return-object p0

    .line 225
    :pswitch_4
    const-string p0, "Max up"

    return-object p0

    .line 224
    :pswitch_5
    const-string p0, "Recovery orb"

    return-object p0

    .line 214
    :pswitch_6
    packed-switch p1, :pswitch_data_1

    .line 222
    const-string p0, "Item drop"

    return-object p0

    .line 221
    :pswitch_7
    const-string p0, "Big heart"

    return-object p0

    .line 220
    :pswitch_8
    const-string p0, "Small heart"

    return-object p0

    .line 219
    :pswitch_9
    const-string p0, "Stopwatch"

    return-object p0

    .line 218
    :pswitch_a
    const-string p0, "Cross"

    return-object p0

    .line 217
    :pswitch_b
    const-string p0, "Dagger"

    return-object p0

    .line 216
    :pswitch_c
    const-string p0, "Axe"

    return-object p0

    .line 215
    :pswitch_d
    const-string p0, "Holy Water"

    return-object p0

    .line 212
    :pswitch_e
    const-string p0, "Candle"

    return-object p0

    :pswitch_data_0
    .packed-switch 0x1de
        :pswitch_e
        :pswitch_e
        :pswitch_0
        :pswitch_0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
    .end packed-switch
.end method

.method private poll(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;)V
    .locals 9

    .line 154
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;

    if-ne v0, p1, :cond_5

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;->client:Ljava/lang/Object;

    if-nez v0, :cond_0

    goto :goto_3

    .line 155
    :cond_0
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;->client:Ljava/lang/Object;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities;->snapshot(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v0

    .line 156
    const/4 v1, 0x0

    if-nez v0, :cond_1

    move-object v6, v1

    goto :goto_0

    :cond_1
    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;->client:Ljava/lang/Object;

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;->castle:Landroid/graphics/Bitmap;

    invoke-static {v2, v3, v0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates;->frame(Ljava/lang/Object;Landroid/graphics/Bitmap;Ljava/util/Map;)[F

    move-result-object v2

    move-object v6, v2

    .line 157
    :goto_0
    if-nez v0, :cond_2

    goto :goto_1

    :cond_2
    const-wide/32 v1, 0x20253fc

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    .line 158
    :goto_1
    if-eqz v6, :cond_4

    if-eqz v1, :cond_4

    const/4 v2, 0x0

    aget-byte v3, v1, v2

    and-int/lit16 v3, v3, 0xff

    aget v2, v6, v2

    float-to-int v2, v2

    if-ne v3, v2, :cond_4

    const/4 v2, 0x1

    aget-byte v1, v1, v2

    and-int/lit16 v1, v1, 0xff

    aget v2, v6, v2

    float-to-int v2, v2

    if-eq v1, v2, :cond_3

    goto :goto_2

    .line 160
    :cond_3
    invoke-direct {p0, p1, v0, v6}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->combine(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;Ljava/util/Map;[F)Ljava/util/List;

    move-result-object v7

    .line 161
    const/4 v0, 0x2

    aget v0, v6, v0

    const/4 v1, 0x3

    aget v1, v6, v1

    invoke-static {v7, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->nearest(Ljava/util/List;FF)Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;

    move-result-object v8

    .line 162
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$$ExternalSyntheticLambda1;

    move-object v3, v0

    move-object v4, p0

    move-object v5, p1

    invoke-direct/range {v3 .. v8}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;[FLjava/util/List;Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->post(Ljava/lang/Runnable;)Z

    .line 167
    return-void

    .line 159
    :cond_4
    :goto_2
    const-string v0, "Waiting for gameplay"

    invoke-direct {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->waiting(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;Ljava/lang/String;)V

    return-void

    .line 154
    :cond_5
    :goto_3
    return-void
.end method

.method private scale()F
    .locals 4

    .line 243
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->castle:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->zoom:F

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->castle:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->mapHeight()F

    move-result v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->castle:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    mul-float/2addr v0, v1

    :goto_0
    return v0
.end method

.method private toggle(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;ZI)V
    .locals 4

    .line 311
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x7

    const/16 v2, 0x11

    const/4 v3, 0x2

    invoke-static {v3, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x40a00000    # 5.0f

    invoke-virtual {p1, p2, v1, v1, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 312
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x40000000    # 2.0f

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->paint:Landroid/graphics/Paint;

    if-eqz p4, :cond_0

    goto :goto_0

    :cond_0
    const p5, -0x777778

    :goto_0
    invoke-virtual {v0, p5}, Landroid/graphics/Paint;->setColor(I)V

    .line 313
    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v1, v1, p4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->paint:Landroid/graphics/Paint;

    sget-object p5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p4, p5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 314
    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->paint:Landroid/graphics/Paint;

    sget-object p5, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p4, p5}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 p5, 0x41500000    # 13.0f

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->density()F

    move-result v0

    mul-float/2addr v0, p5

    invoke-virtual {p4, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 315
    invoke-virtual {p2}, Landroid/graphics/RectF;->centerX()F

    move-result p4

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerY()F

    move-result p2

    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p5}, Landroid/graphics/Paint;->ascent()F

    move-result p5

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->descent()F

    move-result v0

    add-float/2addr p5, v0

    div-float/2addr p5, v2

    sub-float/2addr p2, p5

    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p3, p4, p2, p5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 316
    return-void
.end method

.method private visible(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;)Z
    .locals 2

    .line 263
    iget-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->enemy:Z

    if-eqz v0, :cond_2

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->enemyMode:I

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->enemyMode:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    iget-boolean p1, p1, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->live:Z

    if-eqz p1, :cond_1

    :cond_0
    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    goto :goto_0

    :cond_2
    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->showItems:Z

    :goto_0
    return v1
.end method

.method private waiting(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;Ljava/lang/String;)V
    .locals 1

    .line 151
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->post(Ljava/lang/Runnable;)Z

    .line 152
    return-void
.end method


# virtual methods
.method public hasDetectedGame()Z
    .locals 1

    .line 343
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->detected:Z

    return v0
.end method

.method public hudTelemetry()Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;
    .locals 9

    .line 347
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->position:[F

    const-string v1, ""

    const/4 v2, 0x0

    if-nez v0, :cond_0

    move-object v5, v1

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Camilla\'s Castle "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->position:[F

    aget v3, v3, v2

    float-to-int v3, v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "/"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->position:[F

    const/4 v4, 0x1

    aget v3, v3, v4

    float-to-int v3, v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v5, v0

    .line 348
    :goto_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->position:[F

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "X "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->position:[F

    const/4 v3, 0x2

    aget v1, v1, v3

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "  Y "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->position:[F

    const/4 v3, 0x3

    aget v1, v1, v3

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_1
    move-object v6, v1

    .line 349
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->message:Ljava/lang/String;

    new-array v7, v2, [Z

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v8

    move-object v3, v0

    invoke-direct/range {v3 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[ZLjava/util/List;)V

    return-object v0
.end method

.method synthetic lambda$onAttachedToWindow$0$com-chimeragaming-pixelnavigator-games-castlevaniacotm-CastlevaniaCotmTrackingView(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;)V
    .locals 3

    .line 102
    :try_start_0
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->loadCatalog(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;)V

    .line 103
    const-string v0, "com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;->client:Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 104
    goto :goto_0

    :catch_0
    move-exception v0

    const-string v0, "Map package unavailable"

    invoke-direct {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->waiting(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;Ljava/lang/String;)V

    .line 105
    :goto_0
    return-void
.end method

.method synthetic lambda$onAttachedToWindow$1$com-chimeragaming-pixelnavigator-games-castlevaniacotm-CastlevaniaCotmTrackingView(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;)V
    .locals 0

    .line 106
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->poll(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;)V

    return-void
.end method

.method synthetic lambda$poll$3$com-chimeragaming-pixelnavigator-games-castlevaniacotm-CastlevaniaCotmTrackingView(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;[FLjava/util/List;Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;)V
    .locals 1

    .line 163
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;

    if-eq v0, p1, :cond_0

    return-void

    .line 164
    :cond_0
    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;->castle:Landroid/graphics/Bitmap;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->castle:Landroid/graphics/Bitmap;

    invoke-direct {p0, p2}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->acceptPosition([F)V

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->markers:Ljava/util/List;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->target:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;

    .line 165
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->detected:Z

    const-string p1, "Live"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->invalidate()V

    .line 166
    return-void
.end method

.method synthetic lambda$waiting$2$com-chimeragaming-pixelnavigator-games-castlevaniacotm-CastlevaniaCotmTrackingView(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;Ljava/lang/String;)V
    .locals 1

    .line 151
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;

    if-ne v0, p1, :cond_0

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->position:[F

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->detected:Z

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->markers:Ljava/util/List;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->target:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->invalidate()V

    :cond_0
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 10

    .line 98
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 99
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;-><init>(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$1;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;

    .line 100
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, v0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$$ExternalSyntheticLambda2;-><init>(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 106
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$$ExternalSyntheticLambda3;

    invoke-direct {v4, p0, v0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$$ExternalSyntheticLambda3;-><init>(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;)V

    const-wide/16 v7, 0x10

    sget-object v9, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v5, 0x0

    invoke-interface/range {v3 .. v9}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object v1

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;->polling:Ljava/util/concurrent/ScheduledFuture;

    .line 107
    return-void
.end method

.method public onCompanionSettingsChanged()V
    .locals 0

    .line 345
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->invalidate()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 4

    .line 335
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;

    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->detected:Z

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->position:[F

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->target:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v3

    iput-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->markers:Ljava/util/List;

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->castle:Landroid/graphics/Bitmap;

    .line 336
    if-eqz v0, :cond_1

    .line 337
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;->polling:Ljava/util/concurrent/ScheduledFuture;

    if-eqz v1, :cond_0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;->polling:Ljava/util/concurrent/ScheduledFuture;

    invoke-interface {v1, v2}, Ljava/util/concurrent/ScheduledFuture;->cancel(Z)Z

    .line 338
    :cond_0
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$$ExternalSyntheticLambda4;

    invoke-direct {v2, v0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$$ExternalSyntheticLambda4;-><init>(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 339
    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ScheduledExecutorService;->shutdown()V

    .line 341
    :cond_1
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 342
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 19

    .line 265
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 266
    iget-boolean v0, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->detected:Z

    if-eqz v0, :cond_15

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->castle:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_15

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->position:[F

    if-nez v0, :cond_0

    goto/16 :goto_c

    .line 273
    :cond_0
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->scale()F

    move-result v0

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->density()F

    move-result v8

    .line 274
    iget-boolean v2, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->following:Z

    if-eqz v2, :cond_1

    iget v2, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->zoom:F

    const v3, 0x3f8020c5    # 1.001f

    cmpl-float v2, v2, v3

    if-lez v2, :cond_1

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->centerPlayer()V

    .line 275
    :cond_1
    iget-object v2, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v9, 0x0

    invoke-virtual {v2, v9}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    iget-object v2, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v10, 0xff

    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 276
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->mapTop()F

    move-result v2

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->getWidth()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->getHeight()I

    move-result v4

    int-to-float v4, v4

    const/4 v5, 0x0

    invoke-virtual {v7, v5, v2, v3, v4}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 277
    iget-object v2, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->castle:Landroid/graphics/Bitmap;

    new-instance v3, Landroid/graphics/RectF;

    iget v4, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->panX:F

    iget v11, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->panY:F

    iget v12, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->panX:F

    iget-object v13, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->castle:Landroid/graphics/Bitmap;

    invoke-virtual {v13}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v13

    int-to-float v13, v13

    mul-float/2addr v13, v0

    add-float/2addr v12, v13

    iget v13, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->panY:F

    iget-object v14, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->castle:Landroid/graphics/Bitmap;

    invoke-virtual {v14}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v14

    int-to-float v14, v14

    mul-float/2addr v14, v0

    add-float/2addr v13, v14

    invoke-direct {v3, v4, v11, v12, v13}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v4, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v11, 0x0

    invoke-virtual {v7, v2, v11, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 278
    iget-object v2, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->markers:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/16 v12, 0xd0

    const/16 v13, 0x5f

    if-eqz v3, :cond_e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;

    invoke-direct {v6, v3}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->visible(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;)Z

    move-result v14

    if-eqz v14, :cond_d

    .line 279
    iget v14, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->panX:F

    iget v15, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->x:F

    mul-float/2addr v15, v0

    add-float/2addr v14, v15

    iget v15, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->panY:F

    iget v9, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->y:F

    mul-float/2addr v9, v0

    add-float/2addr v15, v9

    .line 280
    iget-object v9, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->info:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Info;

    if-nez v9, :cond_2

    move-object v9, v11

    goto :goto_1

    :cond_2
    iget-object v9, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->info:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Info;

    iget-object v9, v9, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Info;->icon:Landroid/graphics/Bitmap;

    .line 281
    :goto_1
    const/high16 v16, 0x40a00000    # 5.0f

    const/high16 v17, 0x40800000    # 4.0f

    if-nez v9, :cond_3

    mul-float v18, v8, v16

    move/from16 v1, v18

    goto :goto_2

    :cond_3
    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    invoke-static {v1, v4}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v0

    div-float v1, v1, v17

    .line 282
    :goto_2
    add-float v4, v14, v1

    cmpg-float v4, v4, v5

    if-ltz v4, :cond_c

    sub-float v4, v14, v1

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->getWidth()I

    move-result v5

    int-to-float v5, v5

    cmpl-float v4, v4, v5

    if-gtz v4, :cond_c

    add-float v4, v15, v1

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->mapTop()F

    move-result v5

    cmpg-float v4, v4, v5

    if-ltz v4, :cond_c

    sub-float v1, v15, v1

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->getHeight()I

    move-result v4

    int-to-float v4, v4

    cmpl-float v1, v1, v4

    if-lez v1, :cond_4

    goto/16 :goto_7

    .line 283
    :cond_4
    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->paint:Landroid/graphics/Paint;

    iget-boolean v4, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->live:Z

    if-nez v4, :cond_6

    iget-boolean v4, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->enemy:Z

    if-nez v4, :cond_5

    goto :goto_3

    :cond_5
    const/16 v4, 0x78

    goto :goto_4

    :cond_6
    :goto_3
    move v4, v10

    :goto_4
    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 284
    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz v9, :cond_9

    const v4, 0x3f99999a    # 1.2f

    cmpl-float v4, v0, v4

    if-ltz v4, :cond_9

    .line 285
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {v7, v14, v15}, Landroid/graphics/Canvas;->translate(FF)V

    iget-boolean v4, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->flipX:Z

    const/high16 v5, -0x40800000    # -1.0f

    if-eqz v4, :cond_7

    move v4, v5

    goto :goto_5

    :cond_7
    move v4, v1

    :goto_5
    iget-boolean v12, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->flipY:Z

    if-eqz v12, :cond_8

    move v1, v5

    :cond_8
    invoke-virtual {v7, v4, v1}, Landroid/graphics/Canvas;->scale(FF)V

    .line 286
    new-instance v1, Landroid/graphics/RectF;

    iget-object v4, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->info:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Info;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Info;->artX:F

    mul-float/2addr v4, v0

    div-float v4, v4, v17

    iget-object v5, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->info:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Info;

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Info;->artY:F

    mul-float/2addr v5, v0

    div-float v5, v5, v17

    iget-object v12, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->info:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Info;

    iget v12, v12, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Info;->artX:F

    .line 287
    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v13

    int-to-float v13, v13

    add-float/2addr v12, v13

    mul-float/2addr v12, v0

    div-float v12, v12, v17

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->info:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Info;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Info;->artY:F

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v13

    int-to-float v13, v13

    add-float/2addr v3, v13

    mul-float/2addr v3, v0

    div-float v3, v3, v17

    invoke-direct {v1, v4, v5, v12, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v3, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->paint:Landroid/graphics/Paint;

    .line 286
    invoke-virtual {v7, v9, v11, v1, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 287
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    goto :goto_8

    .line 289
    :cond_9
    iget-object v4, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->paint:Landroid/graphics/Paint;

    iget-boolean v5, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->enemy:Z

    if-eqz v5, :cond_a

    invoke-static {v10, v13, v13}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    goto :goto_6

    :cond_a
    const/16 v5, 0x40

    invoke-static {v10, v12, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    :goto_6
    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 290
    mul-float v4, v8, v16

    const/high16 v5, 0x40000000    # 2.0f

    mul-float v9, v0, v5

    invoke-static {v4, v9}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 291
    iget-boolean v5, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->enemy:Z

    if-eqz v5, :cond_b

    iget-object v5, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->info:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Info;

    if-eqz v5, :cond_b

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->info:Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Info;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Info;->bossFlag:I

    if-ltz v3, :cond_b

    .line 292
    iget-object v3, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v3, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->paint:Landroid/graphics/Paint;

    invoke-static {v1, v8}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-virtual {v3, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 293
    const/high16 v1, 0x40000000    # 2.0f

    mul-float v3, v8, v1

    add-float/2addr v3, v4

    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v14, v15, v3, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 295
    :cond_b
    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v14, v15, v4, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_8

    .line 282
    :cond_c
    :goto_7
    const/4 v5, 0x0

    const/4 v9, 0x0

    goto/16 :goto_0

    .line 278
    :cond_d
    :goto_8
    const/4 v5, 0x0

    const/4 v9, 0x0

    goto/16 :goto_0

    .line 298
    :cond_e
    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 299
    iget v1, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->panX:F

    iget-object v2, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->position:[F

    const/4 v9, 0x2

    aget v2, v2, v9

    mul-float/2addr v2, v0

    add-float/2addr v1, v2

    iget v2, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->panY:F

    iget-object v3, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->position:[F

    const/4 v4, 0x3

    aget v3, v3, v4

    mul-float/2addr v3, v0

    add-float/2addr v2, v3

    invoke-static {v7, v6, v1, v2, v0}, Lcom/chimeragaming/pixelnavigator/ui/CastlevaniaPlayerMarker;->drawNathan(Landroid/graphics/Canvas;Landroid/view/View;FFF)V

    .line 300
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 301
    nop

    .line 302
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->markers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v11, 0x0

    :cond_f
    :goto_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_12

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;

    iget-boolean v3, v2, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->enemy:Z

    if-eqz v3, :cond_11

    iget v3, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->enemyMode:I

    if-ne v3, v9, :cond_10

    iget-boolean v2, v2, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView$Marker;->live:Z

    if-eqz v2, :cond_f

    :cond_10
    add-int/lit8 v11, v11, 0x1

    goto :goto_9

    :cond_11
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 303
    :cond_12
    const/high16 v0, 0x42080000    # 34.0f

    mul-float/2addr v0, v8

    const/high16 v2, 0x43040000    # 132.0f

    mul-float/2addr v2, v8

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->getWidth()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x42100000    # 36.0f

    mul-float/2addr v4, v8

    sub-float/2addr v3, v4

    const v4, 0x3e8a3d71    # 0.27f

    mul-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 304
    iget-object v3, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->itemToggle:Landroid/graphics/RectF;

    const/high16 v4, 0x41200000    # 10.0f

    mul-float/2addr v4, v8

    add-float v5, v4, v2

    add-float/2addr v0, v4

    invoke-virtual {v3, v4, v4, v5, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 305
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->enemyToggle:Landroid/graphics/RectF;

    iget-object v3, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->itemToggle:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    const/high16 v4, 0x41000000    # 8.0f

    mul-float/2addr v4, v8

    add-float/2addr v3, v4

    iget-object v5, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->itemToggle:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->top:F

    iget-object v14, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->itemToggle:Landroid/graphics/RectF;

    iget v14, v14, Landroid/graphics/RectF;->right:F

    add-float/2addr v14, v4

    add-float/2addr v14, v2

    iget-object v2, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->itemToggle:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v0, v3, v5, v14, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 306
    iget-object v2, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->itemToggle:Landroid/graphics/RectF;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Items "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-boolean v4, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->showItems:Z

    const/16 v0, 0x40

    invoke-static {v10, v12, v0}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->toggle(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;ZI)V

    .line 307
    iget-object v2, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->enemyToggle:Landroid/graphics/RectF;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->enemyMode:I

    if-ne v1, v9, :cond_13

    const-string v1, "Live "

    goto :goto_a

    :cond_13
    const-string v1, "Enemies "

    :goto_a
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->enemyMode:I

    if-eqz v0, :cond_14

    const/4 v0, 0x1

    move v4, v0

    goto :goto_b

    :cond_14
    const/4 v4, 0x0

    :goto_b
    invoke-static {v10, v13, v13}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->toggle(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;ZI)V

    .line 308
    invoke-direct {v6, v7, v8}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->drawEnemyStatus(Landroid/graphics/Canvas;F)V

    .line 309
    return-void

    .line 267
    :cond_15
    :goto_c
    iget-boolean v0, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->embedded:Z

    if-nez v0, :cond_16

    .line 268
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->paint:Landroid/graphics/Paint;

    const v1, -0x333334

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x41900000    # 18.0f

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->density()F

    move-result v2

    mul-float/2addr v2, v1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 269
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v1

    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->paint:Landroid/graphics/Paint;

    const-string v3, "Waiting for a walkable area..."

    invoke-virtual {v7, v3, v0, v2, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 271
    :cond_16
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 262
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->following:Z

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->centerPlayer()V

    :cond_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 332
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->gestures:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    const/4 p1, 0x1

    return p1
.end method

.method public performClick()Z
    .locals 1

    .line 333
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    const/4 v0, 0x1

    return v0
.end method

.method public setHudEmbedded(Z)V
    .locals 0

    .line 344
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CastlevaniaCotmTrackingView;->embedded:Z

    return-void
.end method
