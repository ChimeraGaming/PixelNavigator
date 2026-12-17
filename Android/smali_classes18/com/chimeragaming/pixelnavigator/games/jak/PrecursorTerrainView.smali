.class final Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;
.super Landroid/opengl/GLSurfaceView;
.source "PrecursorTerrainView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$DummyLayer;,
        Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;,
        Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;,
        Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;,
        Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Framing;,
        Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;,
        Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Part;,
        Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Dummy;
    }
.end annotation


# static fields
.field private static final FIELD_OF_VIEW:F = 35.0f

.field private static final MAP_GAMMA:D = 0.82

.field static final MAX_ZOOM:F = 12.0f

.field static final MIN_ZOOM:F = 0.47169814f

.field private static final OVERVIEW_CROP:F = 2.12f

.field private static final OVERVIEW_PITCH:F = 50.0f

.field private static final OVERVIEW_YAW:F = 205.0f

.field private static final ROOT:Ljava/lang/String; = "games/jak_precursor_legacy_ps2/maps/"


# instance fields
.field private angle:F

.field private volatile camera:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;

.field private volatile clearForeground:Z

.field private final failed:Ljava/lang/Runnable;

.field private volatile gameYaw:F

.field private volatile lamps:[F

.field private volatile light:I

.field private midY:F

.field private volatile playerFocus:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;

.field private volatile practiceDummies:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$DummyLayer;

.field private final redraw:Ljava/lang/Runnable;

.field private final renderer:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;

.field private volatile scene:Ljava/lang/String;

.field private volatile sceneOceanColor:I

.field private span:F

.field private touchX:F

.field private touchY:F

.field private volatile transitionMask:I

.field private volatile transitions:[Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;

.field private volatile visible:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    .locals 7

    .line 49
    invoke-direct {p0, p1}, Landroid/opengl/GLSurfaceView;-><init>(Landroid/content/Context;)V

    .line 39
    sget-object p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;->NONE:[Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->transitions:[Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;

    .line 41
    new-instance p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/high16 v1, 0x434d0000    # 205.0f

    const/high16 v2, 0x42480000    # 50.0f

    const/high16 v3, 0x3f800000    # 1.0f

    move-object v0, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;-><init>(FFFFF)V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->camera:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;

    .line 45
    const/high16 p1, 0x7fc00000    # Float.NaN

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->gameYaw:F

    .line 96
    const p1, 0xffffff

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->light:I

    .line 97
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->clearForeground:Z

    .line 50
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->redraw:Ljava/lang/Runnable;

    .line 51
    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->failed:Ljava/lang/Runnable;

    .line 52
    const/4 p1, 0x3

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->setEGLContextClientVersion(I)V

    .line 53
    const/16 v5, 0x18

    const/4 v6, 0x0

    const/16 v1, 0x8

    const/16 v2, 0x8

    const/16 v3, 0x8

    const/16 v4, 0x8

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->setEGLConfigChooser(IIIIII)V

    .line 54
    new-instance p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;-><init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$1;)V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->renderer:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;

    .line 55
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->renderer:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->setRenderer(Landroid/opengl/GLSurfaceView$Renderer;)V

    .line 56
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->setRenderMode(I)V

    .line 57
    return-void
.end method

.method static synthetic access$100()I
    .locals 1

    .line 27
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->program()I

    move-result v0

    return v0
.end method

.method static synthetic access$1000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;)I
    .locals 0

    .line 27
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->light:I

    return p0
.end method

.method static synthetic access$1102(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;
    .locals 0

    .line 27
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->visible:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;

    return-object p1
.end method

.method static synthetic access$1200(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;)Ljava/lang/Runnable;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->redraw:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$1300(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$DummyLayer;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->practiceDummies:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$DummyLayer;

    return-object p0
.end method

.method static synthetic access$1400(ILandroid/graphics/Bitmap;)V
    .locals 0

    .line 27
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->uploadTexture(ILandroid/graphics/Bitmap;)V

    return-void
.end method

.method static synthetic access$1500(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;)[F
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->lamps:[F

    return-object p0
.end method

.method static synthetic access$1600(FFF)F
    .locals 0

    .line 27
    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->clamp(FFF)F

    move-result p0

    return p0
.end method

.method static synthetic access$1700(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;)Z
    .locals 0

    .line 27
    iget-boolean p0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->clearForeground:Z

    return p0
.end method

.method static synthetic access$1800(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;)Ljava/lang/Runnable;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->failed:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$1900(Ljava/io/DataInputStream;)F
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 27
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->real(Ljava/io/DataInputStream;)F

    move-result p0

    return p0
.end method

.method static synthetic access$200(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;)Ljava/lang/String;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->scene:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$2000(Ljava/io/DataInputStream;II)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 27
    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->bounded(Ljava/io/DataInputStream;II)I

    move-result p0

    return p0
.end method

.method static synthetic access$2100(Ljava/io/DataInputStream;)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 27
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->integer(Ljava/io/DataInputStream;)I

    move-result p0

    return p0
.end method

.method static synthetic access$2200(Ljava/io/DataInputStream;I)Ljava/nio/ByteBuffer;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 27
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->buffer(Ljava/io/DataInputStream;I)Ljava/nio/ByteBuffer;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2300([FFFFFF)F
    .locals 0

    .line 27
    invoke-static/range {p0 .. p5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->fittedDistance([FFFFFF)F

    move-result p0

    return p0
.end method

.method static synthetic access$300(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;)I
    .locals 0

    .line 27
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->transitionMask:I

    return p0
.end method

.method static synthetic access$400(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;)[Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->transitions:[Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;

    return-object p0
.end method

.method static synthetic access$500(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->playerFocus:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;

    return-object p0
.end method

.method static synthetic access$600(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->camera:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;

    return-object p0
.end method

.method static synthetic access$700(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;)F
    .locals 0

    .line 27
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->activeYaw(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;)F

    move-result p0

    return p0
.end method

.method static synthetic access$800(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Framing;F)[F
    .locals 0

    .line 27
    invoke-static {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->cameraMatrix(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Framing;F)[F

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;)I
    .locals 0

    .line 27
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->sceneOceanColor:I

    return p0
.end method

.method private activeYaw(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;)F
    .locals 2

    .line 190
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->gameYaw:F

    .line 191
    invoke-static {v0}, Ljava/lang/Float;->isFinite(F)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;->yaw:F

    :goto_0
    return v0
.end method

.method private static bounded(Ljava/io/DataInputStream;II)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 723
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->integer(Ljava/io/DataInputStream;)I

    move-result p0

    .line 724
    if-lt p0, p1, :cond_0

    if-gt p0, p2, :cond_0

    .line 725
    return p0

    .line 724
    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Terrain section size"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static buffer(Ljava/io/DataInputStream;I)Ljava/nio/ByteBuffer;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 728
    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 729
    const/high16 v1, 0x10000

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    new-array v1, p1, [B

    .line 730
    :goto_0
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 731
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v2

    invoke-static {p1, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 732
    const/4 v3, 0x0

    invoke-virtual {p0, v1, v3, v2}, Ljava/io/DataInputStream;->readFully([BII)V

    .line 733
    invoke-virtual {v0, v1, v3, v2}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 734
    goto :goto_0

    .line 735
    :cond_0
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 736
    return-object v0
.end method

.method private static cameraMatrix(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Framing;F)[F
    .locals 23

    .line 672
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    invoke-virtual/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;->center(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;

    move-result-object v2

    .line 673
    if-nez v2, :cond_0

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Framing;->x:F

    goto :goto_0

    :cond_0
    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;->x:F

    :goto_0
    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;->x:F

    iget v5, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Framing;->span:F

    mul-float/2addr v4, v5

    add-float v10, v3, v4

    .line 674
    if-nez v2, :cond_1

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Framing;->y:F

    goto :goto_1

    :cond_1
    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;->y:F

    :goto_1
    move v11, v3

    .line 675
    if-nez v2, :cond_2

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Framing;->z:F

    goto :goto_2

    :cond_2
    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;->z:F

    :goto_2
    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;->z:F

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Framing;->span:F

    mul-float/2addr v3, v4

    add-float v12, v2, v3

    .line 676
    move/from16 v2, p3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v2

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;->pitch:F

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v4

    .line 677
    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v6, v6

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    double-to-float v2, v2

    .line 678
    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v7

    double-to-float v3, v7

    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    double-to-float v4, v4

    .line 679
    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;->zoom:F

    invoke-virtual {v1, v5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Framing;->distance(F)F

    move-result v16

    .line 680
    mul-float v4, v4, v16

    mul-float/2addr v6, v4

    add-float v7, v10, v6

    .line 681
    mul-float v3, v3, v16

    add-float v8, v11, v3

    .line 682
    mul-float/2addr v4, v2

    add-float v9, v12, v4

    .line 683
    const/16 v2, 0x10

    new-array v3, v2, [F

    new-array v4, v2, [F

    new-array v2, v2, [F

    .line 684
    const/high16 v14, 0x3f800000    # 1.0f

    const/4 v15, 0x0

    const/4 v6, 0x0

    const/4 v13, 0x0

    move-object v5, v3

    invoke-static/range {v5 .. v15}, Landroid/opengl/Matrix;->setLookAtM([FIFFFFFFFFF)V

    .line 685
    iget v5, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Framing;->aspect:F

    const/high16 v6, 0x43480000    # 200.0f

    div-float v21, v16, v6

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Framing;->farPlane:F

    const/16 v18, 0x0

    const/high16 v19, 0x420c0000    # 35.0f

    move-object/from16 v17, v4

    move/from16 v20, v5

    move/from16 v22, v1

    invoke-static/range {v17 .. v22}, Landroid/opengl/Matrix;->perspectiveM([FIFFFF)V

    .line 687
    const/high16 v1, 0x3f800000    # 1.0f

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;->zoom:F

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const v1, 0x4007ae14    # 2.12f

    mul-float/2addr v0, v1

    .line 688
    const/4 v1, 0x0

    aget v5, v4, v1

    mul-float/2addr v5, v0

    aput v5, v4, v1

    .line 689
    const/4 v1, 0x5

    aget v5, v4, v1

    mul-float/2addr v5, v0

    aput v5, v4, v1

    .line 690
    const/16 v20, 0x0

    const/16 v22, 0x0

    move-object/from16 v17, v2

    move-object/from16 v19, v4

    move-object/from16 v21, v3

    invoke-static/range {v17 .. v22}, Landroid/opengl/Matrix;->multiplyMM([FI[FI[FI)V

    .line 691
    return-object v2
.end method

.method private static clamp(FFF)F
    .locals 0

    .line 195
    invoke-static {p2, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method

.method private static fittedDistance([FFFFFF)F
    .locals 13

    .line 697
    const-wide v0, 0x4069a00000000000L    # 205.0

    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    const-wide/high16 v2, 0x4049000000000000L    # 50.0

    invoke-static {v2, v3}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v2

    .line 698
    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v0

    double-to-float v0, v0

    .line 699
    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    double-to-float v1, v5

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    double-to-float v2, v2

    .line 700
    mul-float v3, p4, p5

    .line 701
    nop

    .line 702
    const/4 v5, 0x0

    const/4 v6, 0x0

    move v7, v6

    :goto_0
    const/16 v8, 0x8

    if-ge v7, v8, :cond_3

    .line 703
    and-int/lit8 v8, v7, 0x1

    if-nez v8, :cond_0

    move v8, v6

    goto :goto_1

    :cond_0
    const/4 v8, 0x3

    :goto_1
    aget v8, p0, v8

    sub-float/2addr v8, p1

    .line 704
    and-int/lit8 v9, v7, 0x2

    if-nez v9, :cond_1

    const/4 v9, 0x1

    goto :goto_2

    :cond_1
    const/4 v9, 0x4

    :goto_2
    aget v9, p0, v9

    sub-float/2addr v9, p2

    .line 705
    and-int/lit8 v10, v7, 0x4

    if-nez v10, :cond_2

    const/4 v10, 0x2

    goto :goto_3

    :cond_2
    const/4 v10, 0x5

    :goto_3
    aget v10, p0, v10

    sub-float v10, v10, p3

    .line 706
    mul-float v11, v4, v8

    mul-float v12, v0, v10

    add-float/2addr v11, v12

    .line 707
    mul-float/2addr v8, v0

    mul-float/2addr v10, v4

    sub-float/2addr v8, v10

    .line 708
    mul-float v10, v2, v9

    mul-float v12, v1, v11

    sub-float/2addr v10, v12

    .line 709
    mul-float/2addr v9, v1

    mul-float/2addr v11, v2

    add-float/2addr v9, v11

    .line 710
    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v8

    div-float/2addr v8, v3

    .line 711
    invoke-static {v10}, Ljava/lang/Math;->abs(F)F

    move-result v10

    div-float v10, v10, p4

    .line 710
    invoke-static {v8, v10}, Ljava/lang/Math;->max(FF)F

    move-result v8

    add-float/2addr v9, v8

    invoke-static {v5, v9}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 702
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 713
    :cond_3
    return v5
.end method

.method private static integer(Ljava/io/DataInputStream;)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 716
    invoke-virtual {p0}, Ljava/io/DataInputStream;->readInt()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->reverseBytes(I)I

    move-result p0

    return p0
.end method

.method private static program()I
    .locals 4

    .line 740
    nop

    .line 750
    nop

    .line 769
    const v0, 0x8b31

    const-string v1, "#version 300 es\nlayout(location=0) in vec3 p; layout(location=1) in vec2 t; layout(location=2) in vec4 c;uniform mat4 mvp; uniform vec4 dummy_position; uniform vec2 dummy_right;out vec3 world; out vec2 uv; out vec4 color;void main(){ world=p; uv=t; color=c;if(dummy_position.w>0.0){float x=float(gl_VertexID&1); float y=float(gl_VertexID>>1);world=dummy_position.xyz+vec3((2.0*x-1.0)*dummy_right.x,y*dummy_position.w,(2.0*x-1.0)*dummy_right.y); uv=vec2(x,1.0-y); color=vec4(1.0);}gl_Position=mvp*vec4(world,1.0); }"

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->shader(ILjava/lang/String;)I

    move-result v0

    const v1, 0x8b30

    const-string v2, "#version 300 es\nprecision highp float;uniform sampler2D tex; uniform vec4 bounds,factor; uniform ivec2 wrap_mode;uniform vec2 alpha_rule; uniform vec3 ambient; uniform vec4 cutaway; uniform float cut_floor; uniform vec3 lamps[4]; uniform int lamp_count; uniform float lamp_strength; in vec3 world; in vec2 uv; in vec4 color; out vec4 result;float address(float x,int mode){if(mode==33071)return clamp(x,0.0,0.999999);if(mode==33648)return 1.0-abs(mod(x,2.0)-1.0);return fract(x);}void main(){vec3 surface=cross(dFdx(world),dFdy(world));bool steepSurface=surface.y*surface.y<0.36*dot(surface,surface);if(world.x<bounds.x||world.z<bounds.y||world.x>bounds.z||world.z>bounds.w)discard;if(cutaway.w>0.0 && steepSurface && gl_FragCoord.z<cutaway.z && world.y>cut_floor){float dist=distance(gl_FragCoord.xy,cutaway.xy)/cutaway.w;if(dist<0.78 || (dist<1.0 && fract(dot(mod(floor(gl_FragCoord.xy),4.0),vec2(0.25,0.625)))>smoothstep(0.78,1.0,dist)))discard;}vec4 c=texture(tex,vec2(address(uv.x,wrap_mode.x),address(uv.y,wrap_mode.y)))*factor*color;if(c.a<alpha_rule.x)discard;float warmth=0.0;for(int i=0;i<lamp_count;i++){vec3 d=world-lamps[i];float falloff=max(0.0,1.0-dot(d,d)/64.0);warmth=max(warmth,falloff*falloff);}vec3 lighting=ambient+warmth*lamp_strength*vec3(0.8,0.53,0.23);result=vec4(pow(max(vec3(0.0),c.rgb),vec3(0.82))*lighting,alpha_rule.y>0.0?clamp(c.a,0.0,1.0):1.0);}"

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->shader(ILjava/lang/String;)I

    move-result v1

    .line 770
    invoke-static {}, Landroid/opengl/GLES30;->glCreateProgram()I

    move-result v2

    .line 771
    invoke-static {v2, v0}, Landroid/opengl/GLES30;->glAttachShader(II)V

    .line 772
    invoke-static {v2, v1}, Landroid/opengl/GLES30;->glAttachShader(II)V

    .line 773
    invoke-static {v2}, Landroid/opengl/GLES30;->glLinkProgram(I)V

    .line 774
    invoke-static {v0}, Landroid/opengl/GLES30;->glDeleteShader(I)V

    .line 775
    invoke-static {v1}, Landroid/opengl/GLES30;->glDeleteShader(I)V

    .line 776
    const/4 v0, 0x1

    new-array v0, v0, [I

    .line 777
    const v1, 0x8b82

    const/4 v3, 0x0

    invoke-static {v2, v1, v0, v3}, Landroid/opengl/GLES30;->glGetProgramiv(II[II)V

    .line 778
    aget v0, v0, v3

    if-eqz v0, :cond_0

    .line 779
    return v2

    .line 778
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-static {v2}, Landroid/opengl/GLES30;->glGetProgramInfoLog(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static real(Ljava/io/DataInputStream;)F
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 718
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->integer(Ljava/io/DataInputStream;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p0

    .line 719
    invoke-static {p0}, Ljava/lang/Float;->isFinite(F)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 720
    return p0

    .line 719
    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Nonfinite terrain value"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static shader(ILjava/lang/String;)I
    .locals 2

    .line 783
    invoke-static {p0}, Landroid/opengl/GLES30;->glCreateShader(I)I

    move-result p0

    .line 784
    invoke-static {p0, p1}, Landroid/opengl/GLES30;->glShaderSource(ILjava/lang/String;)V

    .line 785
    invoke-static {p0}, Landroid/opengl/GLES30;->glCompileShader(I)V

    .line 786
    const/4 p1, 0x1

    new-array p1, p1, [I

    .line 787
    const v0, 0x8b81

    const/4 v1, 0x0

    invoke-static {p0, v0, p1, v1}, Landroid/opengl/GLES30;->glGetShaderiv(II[II)V

    .line 788
    aget p1, p1, v1

    if-eqz p1, :cond_0

    .line 789
    return p0

    .line 788
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-static {p0}, Landroid/opengl/GLES30;->glGetShaderInfoLog(I)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static uploadTexture(ILandroid/graphics/Bitmap;)V
    .locals 2

    .line 637
    const/16 v0, 0xde1

    invoke-static {v0, p0}, Landroid/opengl/GLES30;->glBindTexture(II)V

    .line 638
    const/16 p0, 0x2801

    const/16 v1, 0x2601

    invoke-static {v0, p0, v1}, Landroid/opengl/GLES30;->glTexParameteri(III)V

    .line 639
    const/16 p0, 0x2800

    invoke-static {v0, p0, v1}, Landroid/opengl/GLES30;->glTexParameteri(III)V

    .line 640
    const/16 p0, 0x2802

    const v1, 0x812f

    invoke-static {v0, p0, v1}, Landroid/opengl/GLES30;->glTexParameteri(III)V

    .line 641
    const/16 p0, 0x2803

    invoke-static {v0, p0, v1}, Landroid/opengl/GLES30;->glTexParameteri(III)V

    .line 642
    const/4 p0, 0x0

    invoke-static {v0, p0, p1, p0}, Landroid/opengl/GLUtils;->texImage2D(IILandroid/graphics/Bitmap;I)V

    .line 643
    return-void
.end method


# virtual methods
.method followPlayer(FFF)V
    .locals 1

    .line 76
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->followPlayer(FFFZ)V

    .line 77
    return-void
.end method

.method followPlayer(FFFZ)V
    .locals 11

    .line 80
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->camera:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;

    .line 81
    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz p4, :cond_1

    iget p4, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;->zoom:F

    cmpl-float p4, p4, v1

    if-lez p4, :cond_1

    iget-boolean p4, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;->manualCenter:Z

    if-nez p4, :cond_0

    iget p4, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;->x:F

    const/4 v4, 0x0

    cmpl-float p4, p4, v4

    if-nez p4, :cond_0

    iget p4, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;->z:F

    cmpl-float p4, p4, v4

    if-eqz p4, :cond_1

    :cond_0
    move p4, v2

    goto :goto_0

    :cond_1
    move p4, v3

    .line 82
    :goto_0
    if-eqz p4, :cond_2

    new-instance v10, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;->yaw:F

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;->pitch:F

    iget v7, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;->zoom:F

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v4, v10

    invoke-direct/range {v4 .. v9}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;-><init>(FFFFF)V

    iput-object v10, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->camera:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;

    .line 83
    :cond_2
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->playerFocus:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;

    .line 84
    if-eqz v4, :cond_4

    iget v5, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;->x:F

    cmpl-float v5, v5, p1

    if-nez v5, :cond_4

    iget v5, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;->y:F

    cmpl-float v5, v5, p2

    if-nez v5, :cond_4

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;->z:F

    cmpl-float v4, v4, p3

    if-eqz v4, :cond_3

    goto :goto_1

    :cond_3
    move v4, v3

    goto :goto_2

    :cond_4
    :goto_1
    move v4, v2

    .line 85
    :goto_2
    if-eqz v4, :cond_5

    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;

    invoke-direct {v5, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;-><init>(FFF)V

    iput-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->playerFocus:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;

    .line 86
    :cond_5
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->transitions:[Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;

    .line 87
    nop

    .line 88
    move v6, v3

    move v7, v6

    :goto_3
    array-length v8, v5

    if-ge v6, v8, :cond_7

    .line 89
    aget-object v8, v5, v6

    invoke-virtual {v8, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;->near(FFF)Z

    move-result v8

    if-eqz v8, :cond_6

    shl-int v8, v2, v6

    or-int/2addr v7, v8

    .line 88
    :cond_6
    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    .line 90
    :cond_7
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->transitionMask:I

    if-eq v7, p1, :cond_8

    goto :goto_4

    :cond_8
    move v2, v3

    .line 91
    :goto_4
    iput v7, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->transitionMask:I

    .line 92
    if-nez v2, :cond_9

    if-nez p4, :cond_9

    if-eqz v4, :cond_a

    iget p1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;->zoom:F

    cmpl-float p1, p1, v1

    if-lez p1, :cond_a

    :cond_9
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->requestRender()V

    .line 93
    :cond_a
    return-void
.end method

.method gesture(Landroid/view/MotionEvent;)V
    .locals 18

    .line 144
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    .line 145
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v3

    .line 146
    const/4 v4, 0x6

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-ne v2, v4, :cond_0

    if-ne v3, v5, :cond_0

    .line 147
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v2

    sub-int/2addr v6, v2

    .line 148
    invoke-virtual {v1, v6}, Landroid/view/MotionEvent;->getX(I)F

    move-result v2

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->touchX:F

    .line 149
    invoke-virtual {v1, v6}, Landroid/view/MotionEvent;->getY(I)F

    move-result v1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->touchY:F

    .line 150
    return-void

    .line 152
    :cond_0
    if-gt v3, v5, :cond_8

    if-eq v2, v6, :cond_8

    const/4 v4, 0x3

    if-ne v2, v4, :cond_1

    goto/16 :goto_4

    .line 153
    :cond_1
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->camera:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;

    .line 154
    if-ne v3, v5, :cond_6

    .line 155
    invoke-virtual {v1, v6}, Landroid/view/MotionEvent;->getX(I)F

    move-result v3

    const/4 v7, 0x0

    invoke-virtual {v1, v7}, Landroid/view/MotionEvent;->getX(I)F

    move-result v8

    sub-float/2addr v3, v8

    invoke-virtual {v1, v6}, Landroid/view/MotionEvent;->getY(I)F

    move-result v8

    invoke-virtual {v1, v7}, Landroid/view/MotionEvent;->getY(I)F

    move-result v9

    sub-float/2addr v8, v9

    .line 156
    float-to-double v9, v3

    float-to-double v11, v8

    invoke-static {v9, v10, v11, v12}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v13

    double-to-float v3, v13

    .line 157
    invoke-static {v11, v12, v9, v10}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v8

    double-to-float v8, v8

    .line 158
    invoke-virtual {v1, v7}, Landroid/view/MotionEvent;->getY(I)F

    move-result v9

    invoke-virtual {v1, v6}, Landroid/view/MotionEvent;->getY(I)F

    move-result v1

    add-float/2addr v9, v1

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v9, v1

    .line 159
    if-ne v2, v5, :cond_5

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->span:F

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-lez v1, :cond_5

    cmpl-float v1, v3, v2

    if-lez v1, :cond_5

    .line 160
    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->angle:F

    sub-float v1, v8, v1

    const/high16 v2, 0x44070000    # 540.0f

    add-float/2addr v1, v2

    const/high16 v2, 0x43b40000    # 360.0f

    rem-float/2addr v1, v2

    const/high16 v5, 0x43340000    # 180.0f

    sub-float/2addr v1, v5

    .line 161
    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->gameYaw:F

    invoke-static {v5}, Ljava/lang/Float;->isFinite(F)Z

    move-result v5

    if-eqz v5, :cond_2

    iget v1, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;->yaw:F

    goto :goto_0

    :cond_2
    iget v5, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;->yaw:F

    add-float/2addr v5, v1

    add-float/2addr v5, v2

    rem-float v1, v5, v2

    :goto_0
    move v11, v1

    .line 162
    iget v1, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;->pitch:F

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->midY:F

    sub-float v2, v9, v2

    const v5, 0x3e3851ec    # 0.18f

    mul-float/2addr v2, v5

    add-float/2addr v1, v2

    const/high16 v2, 0x41b00000    # 22.0f

    const/high16 v5, 0x42a80000    # 84.0f

    invoke-static {v1, v2, v5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->clamp(FFF)F

    move-result v12

    .line 163
    iget v1, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;->zoom:F

    mul-float/2addr v1, v3

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->span:F

    div-float/2addr v1, v2

    const v2, 0x3ef1826b

    const/high16 v5, 0x41400000    # 12.0f

    invoke-static {v1, v2, v5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->clamp(FFF)F

    move-result v13

    .line 164
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;

    iget v14, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;->x:F

    iget v15, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;->z:F

    iget-boolean v2, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;->manualCenter:Z

    if-nez v2, :cond_4

    iget v2, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;->zoom:F

    cmpl-float v2, v13, v2

    if-eqz v2, :cond_3

    goto :goto_1

    :cond_3
    move/from16 v16, v7

    goto :goto_2

    :cond_4
    :goto_1
    move/from16 v16, v6

    :goto_2
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->playerFocus:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;

    .line 165
    invoke-virtual {v4, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;->center(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;

    move-result-object v17

    move-object v10, v1

    invoke-direct/range {v10 .. v17}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;-><init>(FFFFFZLcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;)V

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->camera:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;

    .line 166
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->requestRender()V

    .line 168
    :cond_5
    iput v3, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->span:F

    .line 169
    iput v8, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->angle:F

    .line 170
    iput v9, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->midY:F

    .line 171
    goto/16 :goto_3

    .line 172
    :cond_6
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    .line 173
    if-ne v2, v5, :cond_7

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->getHeight()I

    move-result v2

    if-lez v2, :cond_7

    .line 174
    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->activeYaw(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;)F

    move-result v2

    float-to-double v5, v2

    invoke-static {v5, v6}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v5

    .line 175
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    iget v7, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;->zoom:F

    mul-float/2addr v2, v7

    const v7, 0x4007ae14    # 2.12f

    mul-float/2addr v2, v7

    const v7, 0x3f666666    # 0.9f

    div-float/2addr v7, v2

    .line 176
    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->touchX:F

    sub-float v2, v3, v2

    mul-float/2addr v2, v7

    iget v8, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->touchY:F

    sub-float v8, v1, v8

    mul-float/2addr v8, v7

    .line 177
    iget v7, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;->x:F

    invoke-static {v5, v6}, Ljava/lang/Math;->cos(D)D

    move-result-wide v9

    double-to-float v9, v9

    mul-float/2addr v9, v2

    sub-float/2addr v7, v9

    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v9

    double-to-float v9, v9

    mul-float/2addr v9, v8

    sub-float/2addr v7, v9

    .line 178
    iget v9, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;->z:F

    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v10

    double-to-float v10, v10

    mul-float/2addr v2, v10

    add-float/2addr v9, v2

    invoke-static {v5, v6}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    double-to-float v2, v5

    mul-float/2addr v8, v2

    sub-float/2addr v9, v8

    .line 179
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;

    iget v11, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;->yaw:F

    iget v12, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;->pitch:F

    iget v13, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;->zoom:F

    .line 180
    const v5, -0x40d9999a    # -0.65f

    const v6, 0x3f266666    # 0.65f

    invoke-static {v7, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->clamp(FFF)F

    move-result v14

    invoke-static {v9, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->clamp(FFF)F

    move-result v15

    iget-boolean v5, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;->manualCenter:Z

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;->anchor:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;

    move-object v10, v2

    move/from16 v16, v5

    move-object/from16 v17, v4

    invoke-direct/range {v10 .. v17}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;-><init>(FFFFFZLcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;)V

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->camera:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;

    .line 182
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->requestRender()V

    .line 184
    :cond_7
    iput v3, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->touchX:F

    .line 185
    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->touchY:F

    .line 187
    :goto_3
    return-void

    .line 152
    :cond_8
    :goto_4
    return-void
.end method

.method projection()Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;
    .locals 1

    .line 140
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->visible:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;

    return-object v0
.end method

.method resetCamera()V
    .locals 1

    .line 132
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->resetCamera(F)V

    .line 133
    return-void
.end method

.method resetCamera(F)V
    .locals 7

    .line 136
    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/high16 v1, 0x434d0000    # 205.0f

    const/high16 v2, 0x42480000    # 50.0f

    move-object v0, v6

    move v3, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;-><init>(FFFFF)V

    iput-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->camera:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;

    .line 137
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->requestRender()V

    .line 138
    return-void
.end method

.method setClearForeground(Z)V
    .locals 1

    .line 100
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->clearForeground:Z

    if-ne v0, p1, :cond_0

    return-void

    .line 101
    :cond_0
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->clearForeground:Z

    .line 102
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->requestRender()V

    .line 103
    return-void
.end method

.method setGameYaw(F)V
    .locals 1

    .line 119
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->gameYaw:F

    invoke-static {p1, v0}, Ljava/lang/Float;->compare(FF)I

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 120
    :cond_0
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->gameYaw:F

    .line 121
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->requestRender()V

    .line 122
    return-void
.end method

.method setLamps([F)V
    .locals 1

    .line 107
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->lamps:[F

    if-ne v0, p1, :cond_0

    return-void

    .line 108
    :cond_0
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->lamps:[F

    .line 109
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->requestRender()V

    .line 110
    return-void
.end method

.method setLight(I)V
    .locals 1

    .line 113
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->light:I

    if-ne v0, p1, :cond_0

    return-void

    .line 114
    :cond_0
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->light:I

    .line 115
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->requestRender()V

    .line 116
    return-void
.end method

.method setPracticeDummies(Ljava/lang/String;Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Dummy;",
            ">;)V"
        }
    .end annotation

    .line 125
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->practiceDummies:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$DummyLayer;

    .line 126
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    if-nez v0, :cond_0

    return-void

    .line 127
    :cond_0
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p1, 0x0

    goto :goto_0

    :cond_1
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$DummyLayer;

    invoke-direct {v0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$DummyLayer;-><init>(Ljava/lang/String;Ljava/util/List;)V

    move-object p1, v0

    :goto_0
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->practiceDummies:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$DummyLayer;

    .line 128
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->requestRender()V

    .line 129
    return-void
.end method

.method showScene(Ljava/lang/String;I)V
    .locals 1

    .line 60
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;->NONE:[Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;

    invoke-virtual {p0, p1, p2, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->showScene(Ljava/lang/String;I[Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;)V

    .line 61
    return-void
.end method

.method showScene(Ljava/lang/String;I[Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;)V
    .locals 6

    .line 64
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->scene:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 65
    :cond_0
    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->transitions:[Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;

    .line 66
    const/4 p3, 0x0

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->transitionMask:I

    .line 67
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->sceneOceanColor:I

    .line 68
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->scene:Ljava/lang/String;

    .line 69
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->visible:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;

    .line 70
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->camera:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;

    .line 71
    new-instance p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;->yaw:F

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;->pitch:F

    iget v3, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;->zoom:F

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p2

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;-><init>(FFFFF)V

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->camera:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;

    .line 72
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->requestRender()V

    .line 73
    return-void
.end method

.method zoom()F
    .locals 1

    .line 141
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->camera:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;->zoom:F

    return v0
.end method
