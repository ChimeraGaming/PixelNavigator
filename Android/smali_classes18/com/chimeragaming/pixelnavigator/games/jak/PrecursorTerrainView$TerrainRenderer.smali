.class final Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;
.super Ljava/lang/Object;
.source "PrecursorTerrainView.java"

# interfaces
.implements Landroid/opengl/GLSurfaceView$Renderer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "TerrainRenderer"
.end annotation


# instance fields
.field private alpha:I

.field private ambient:I

.field private bounds:[F

.field private clip:I

.field private cutFloor:I

.field private cutaway:I

.field private dummyPosition:I

.field private dummyRight:I

.field private final dummyTextures:Ljava/util/IdentityHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/IdentityHashMap<",
            "Landroid/graphics/Bitmap;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private framing:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Framing;

.field private final handle:[I

.field private height:I

.field private lampCount:I

.field private final lampDistances:[F

.field private lampPositions:I

.field private lampStrength:I

.field private material:I

.field private mvp:I

.field private final nearbyLamps:[F

.field private final parts:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Part;",
            ">;"
        }
    .end annotation
.end field

.field private program:I

.field private stopped:Z

.field private textures:[I

.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

.field private uploaded:Ljava/lang/String;

.field private uploadedRoutes:I

.field private width:I

.field private wrapping:I


# direct methods
.method private constructor <init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;)V
    .locals 0

    .line 276
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 277
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->parts:Ljava/util/ArrayList;

    .line 278
    const/4 p1, 0x1

    new-array p1, p1, [I

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->handle:[I

    .line 279
    new-instance p1, Ljava/util/IdentityHashMap;

    invoke-direct {p1}, Ljava/util/IdentityHashMap;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->dummyTextures:Ljava/util/IdentityHashMap;

    .line 283
    const/4 p1, 0x0

    new-array p1, p1, [I

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->textures:[I

    .line 285
    const/16 p1, 0xc

    new-array p1, p1, [F

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->nearbyLamps:[F

    const/4 p1, 0x4

    new-array p1, p1, [F

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->lampDistances:[F

    return-void
.end method

.method synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$1;)V
    .locals 0

    .line 276
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;-><init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;)V

    return-void
.end method

.method private drawPracticeDummies(Ljava/lang/String;F)V
    .locals 10

    .line 392
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->access$1300(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$DummyLayer;

    move-result-object v0

    .line 393
    if-eqz v0, :cond_3

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$DummyLayer;->path:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto/16 :goto_1

    .line 394
    :cond_0
    float-to-double p1, p2

    invoke-static {p1, p2}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v1

    double-to-float v1, v1

    .line 395
    invoke-static {p1, p2}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Math;->sin(D)D

    move-result-wide p1

    neg-double p1, p1

    double-to-float p1, p1

    .line 396
    const/4 p2, 0x0

    invoke-static {p2}, Landroid/opengl/GLES30;->glBindVertexArray(I)V

    .line 397
    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->cutaway:I

    const/4 v3, 0x0

    invoke-static {v2, v3, v3, v3, v3}, Landroid/opengl/GLES30;->glUniform4f(IFFFF)V

    .line 398
    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->material:I

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v2, v4, v4, v4, v4}, Landroid/opengl/GLES30;->glUniform4f(IFFFF)V

    .line 399
    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->wrapping:I

    const v4, 0x812f

    invoke-static {v2, v4, v4}, Landroid/opengl/GLES30;->glUniform2i(III)V

    .line 400
    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->alpha:I

    const/high16 v4, 0x3f000000    # 0.5f

    invoke-static {v2, v4, v3}, Landroid/opengl/GLES30;->glUniform2f(IFF)V

    .line 401
    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$DummyLayer;->dummies:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Dummy;

    .line 402
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->dummyTextures:Ljava/util/IdentityHashMap;

    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Dummy;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v5, v6}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    .line 403
    if-nez v5, :cond_1

    .line 404
    const/4 v5, 0x1

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->handle:[I

    invoke-static {v5, v6, p2}, Landroid/opengl/GLES30;->glGenTextures(I[II)V

    .line 405
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->handle:[I

    aget v5, v5, p2

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 406
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->dummyTextures:Ljava/util/IdentityHashMap;

    iget-object v7, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Dummy;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v6, v7, v5}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 407
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v6

    iget-object v7, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Dummy;->image:Landroid/graphics/Bitmap;

    invoke-static {v6, v7}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->access$1400(ILandroid/graphics/Bitmap;)V

    .line 409
    :cond_1
    const/16 v6, 0xde1

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-static {v6, v5}, Landroid/opengl/GLES30;->glBindTexture(II)V

    .line 410
    iget v5, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Dummy;->height:F

    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Dummy;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v5, v6

    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Dummy;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v5, v6

    mul-float/2addr v5, v4

    .line 411
    iget v6, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->dummyPosition:I

    iget v7, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Dummy;->x:F

    iget v8, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Dummy;->y:F

    iget v9, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Dummy;->z:F

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Dummy;->height:F

    invoke-static {v6, v7, v8, v9, v2}, Landroid/opengl/GLES30;->glUniform4f(IFFFF)V

    .line 412
    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->dummyRight:I

    mul-float v6, v5, v1

    mul-float/2addr v5, p1

    invoke-static {v2, v6, v5}, Landroid/opengl/GLES30;->glUniform2f(IFF)V

    .line 413
    const/4 v2, 0x5

    const/4 v5, 0x4

    invoke-static {v2, p2, v5}, Landroid/opengl/GLES30;->glDrawArrays(III)V

    .line 414
    goto :goto_0

    .line 415
    :cond_2
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->dummyPosition:I

    invoke-static {p1, v3, v3, v3, v3}, Landroid/opengl/GLES30;->glUniform4f(IFFFF)V

    .line 416
    return-void

    .line 393
    :cond_3
    :goto_1
    return-void
.end method

.method static synthetic lambda$load$1(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Part;)Ljava/lang/Boolean;
    .locals 0

    .line 515
    iget-boolean p0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Part;->blend:Z

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$loadVisibleTransitions$0(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Part;)Ljava/lang/Boolean;
    .locals 0

    .line 493
    iget-boolean p0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Part;->blend:Z

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private load(Ljava/lang/String;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 497
    const/4 v0, 0x0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->uploadedRoutes:I

    .line 498
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->textures:[I

    array-length v1, v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->textures:[I

    invoke-static {v1, v2, v0}, Landroid/opengl/GLES30;->glDeleteTextures(I[II)V

    .line 499
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->parts:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Part;

    .line 500
    const/4 v4, 0x2

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Part;->buffers:[I

    invoke-static {v4, v5, v0}, Landroid/opengl/GLES30;->glDeleteBuffers(I[II)V

    .line 501
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->handle:[I

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Part;->vao:I

    aput v2, v4, v0

    .line 502
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->handle:[I

    invoke-static {v3, v2, v0}, Landroid/opengl/GLES30;->glDeleteVertexArrays(I[II)V

    .line 503
    goto :goto_0

    .line 504
    :cond_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->parts:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 505
    new-array v1, v0, [I

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->textures:[I

    .line 506
    new-instance v1, Ljava/io/DataInputStream;

    new-instance v2, Ljava/io/BufferedInputStream;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    .line 507
    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "games/jak_precursor_legacy_ps2/maps/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetOpener;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v4

    invoke-direct {v2, v4}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v1, v2}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 508
    :try_start_0
    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->readBounds(Ljava/io/DataInputStream;)[F

    move-result-object v2

    iput-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->bounds:[F

    .line 509
    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->loadParts(Ljava/io/DataInputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 510
    invoke-virtual {v1}, Ljava/io/DataInputStream;->close()V

    .line 511
    const/16 v1, 0x2f

    invoke-virtual {p1, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    add-int/2addr v1, v3

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 512
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "jak_precursor_liquids/"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->loadLayer(Ljava/lang/String;Z)V

    .line 513
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "jak_precursor_structures/"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->loadLayer(Ljava/lang/String;Z)V

    .line 514
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "jak_precursor_transitions/"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->loadLayer(Ljava/lang/String;Z)V

    .line 515
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->parts:Ljava/util/ArrayList;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {v2}, Ljava/util/Comparator;->comparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->sort(Ljava/util/Comparator;)V

    .line 516
    invoke-static {v0}, Landroid/opengl/GLES30;->glBindVertexArray(I)V

    .line 517
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->uploaded:Ljava/lang/String;

    .line 518
    return-void

    .line 506
    :catchall_0
    move-exception p1

    :try_start_1
    invoke-virtual {v1}, Ljava/io/DataInputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p1
.end method

.method private loadLayer(Ljava/lang/String;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 521
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->loadLayer(Ljava/lang/String;ZZ)V

    .line 522
    return-void
.end method

.method private loadLayer(Ljava/lang/String;ZZ)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 527
    :try_start_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 531
    nop

    .line 532
    new-instance v1, Ljava/io/DataInputStream;

    new-instance v2, Ljava/io/BufferedInputStream;

    invoke-direct {v2, v0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v1, v2}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 533
    if-eqz p3, :cond_0

    const v0, 0x504e4a34

    goto :goto_0

    :cond_0
    const v0, 0x504e4a33

    :goto_0
    :try_start_1
    invoke-direct {p0, v1, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->readBounds(Ljava/io/DataInputStream;I)[F

    move-result-object v0

    .line 534
    if-nez p2, :cond_2

    .line 535
    const/4 v2, 0x5

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x3

    filled-new-array {v3, v4, v5, v2}, [I

    move-result-object v2

    :goto_1
    const/4 v4, 0x4

    if-ge v3, v4, :cond_2

    aget v4, v2, v3

    .line 536
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->bounds:[F

    aget v5, v5, v4

    aget v4, v0, v4

    sub-float/2addr v5, v4

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const v5, 0x3a83126f    # 0.001f

    cmpl-float v4, v4, v5

    if-gtz v4, :cond_1

    .line 535
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 537
    :cond_1
    new-instance p2, Ljava/io/IOException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Terrain layer bounds do not match "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 540
    :cond_2
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->parts:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    .line 541
    invoke-direct {p0, v1, p3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->loadParts(Ljava/io/DataInputStream;Z)V

    .line 542
    if-eqz p2, :cond_3

    :goto_2
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->parts:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-ge p1, p2, :cond_3

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->parts:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Part;

    iput-object v0, p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Part;->transitionBounds:[F
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    add-int/lit8 p1, p1, 0x1

    goto :goto_2

    .line 543
    :cond_3
    invoke-virtual {v1}, Ljava/io/DataInputStream;->close()V

    .line 544
    return-void

    .line 532
    :catchall_0
    move-exception p1

    :try_start_2
    invoke-virtual {v1}, Ljava/io/DataInputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception p2

    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw p1

    .line 528
    :catch_0
    move-exception p1

    .line 529
    if-nez p3, :cond_4

    .line 530
    return-void

    .line 529
    :cond_4
    throw p1
.end method

.method private loadParts(Ljava/io/DataInputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 560
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->loadParts(Ljava/io/DataInputStream;Z)V

    .line 561
    return-void
.end method

.method private loadParts(Ljava/io/DataInputStream;Z)V
    .locals 28
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 564
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const/16 v2, 0x400

    const/4 v3, 0x0

    invoke-static {v0, v3, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->access$2000(Ljava/io/DataInputStream;II)I

    move-result v2

    .line 565
    const/4 v4, 0x1

    const/16 v5, 0x1000

    invoke-static {v0, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->access$2000(Ljava/io/DataInputStream;II)I

    move-result v6

    .line 566
    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->textures:[I

    array-length v7, v7

    .line 567
    iget-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->textures:[I

    add-int v9, v7, v2

    add-int/2addr v9, v4

    invoke-static {v8, v9}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v8

    iput-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->textures:[I

    .line 568
    add-int/lit8 v8, v2, 0x1

    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->textures:[I

    invoke-static {v8, v9, v7}, Landroid/opengl/GLES30;->glGenTextures(I[II)V

    .line 569
    move v8, v3

    :goto_0
    const/4 v9, -0x1

    if-gt v8, v2, :cond_6

    .line 571
    if-nez v8, :cond_0

    .line 572
    sget-object v10, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v4, v4, v10}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v10

    .line 573
    invoke-virtual {v10, v9}, Landroid/graphics/Bitmap;->eraseColor(I)V

    goto/16 :goto_4

    .line 575
    :cond_0
    new-instance v9, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v9}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 576
    iput-boolean v3, v9, Landroid/graphics/BitmapFactory$Options;->inPremultiplied:Z

    .line 577
    if-eqz p2, :cond_4

    .line 578
    const/16 v10, 0x20

    new-array v11, v10, [B

    .line 579
    invoke-virtual {v0, v11}, Ljava/io/DataInputStream;->readFully([B)V

    .line 580
    new-instance v12, Ljava/lang/StringBuilder;

    const/16 v13, 0x40

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 581
    move v13, v3

    :goto_1
    if-ge v13, v10, :cond_1

    aget-byte v14, v11, v13

    .line 582
    ushr-int/lit8 v15, v14, 0x4

    and-int/lit8 v15, v15, 0xf

    const/16 v10, 0x10

    invoke-static {v15, v10}, Ljava/lang/Character;->forDigit(II)C

    move-result v15

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 583
    and-int/lit8 v14, v14, 0xf

    invoke-static {v14, v10}, Ljava/lang/Character;->forDigit(II)C

    move-result v10

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 581
    add-int/lit8 v13, v13, 0x1

    const/16 v10, 0x20

    goto :goto_1

    .line 585
    :cond_1
    iget-object v10, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-virtual {v10}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "jak_precursor_transitions/textures/"

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, ".png"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v10

    .line 587
    const/4 v11, 0x0

    :try_start_0
    invoke-static {v10, v11, v9}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 588
    if-eqz v10, :cond_2

    invoke-virtual {v10}, Ljava/io/InputStream;->close()V

    .line 589
    :cond_2
    move-object v10, v9

    goto :goto_3

    .line 585
    :catchall_0
    move-exception v0

    move-object v2, v0

    if-eqz v10, :cond_3

    :try_start_1
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    move-object v3, v0

    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_2
    throw v2

    .line 590
    :cond_4
    const/high16 v10, 0x800000

    invoke-static {v0, v4, v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->access$2000(Ljava/io/DataInputStream;II)I

    move-result v10

    new-array v11, v10, [B

    .line 591
    invoke-virtual {v0, v11}, Ljava/io/DataInputStream;->readFully([B)V

    .line 592
    invoke-static {v11, v3, v10, v9}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v9

    move-object v10, v9

    .line 594
    :goto_3
    if-eqz v10, :cond_5

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    if-gt v9, v5, :cond_5

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    if-gt v9, v5, :cond_5

    .line 597
    :goto_4
    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->textures:[I

    add-int v11, v7, v8

    aget v9, v9, v11

    invoke-static {v9, v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->access$1400(ILandroid/graphics/Bitmap;)V

    .line 598
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->recycle()V

    .line 569
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_0

    .line 595
    :cond_5
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Terrain texture"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 600
    :cond_6
    move v5, v3

    :goto_5
    if-ge v5, v6, :cond_10

    .line 601
    const v8, 0x927c0

    const/4 v10, 0x3

    invoke-static {v0, v10, v8}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->access$2000(Ljava/io/DataInputStream;II)I

    move-result v8

    .line 602
    const v11, 0x3d0900

    invoke-static {v0, v10, v11}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->access$2000(Ljava/io/DataInputStream;II)I

    move-result v15

    .line 603
    add-int/lit8 v11, v2, -0x1

    invoke-static {v0, v9, v11}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->access$2000(Ljava/io/DataInputStream;II)I

    move-result v11

    add-int/2addr v11, v7

    add-int/lit8 v16, v11, 0x1

    .line 604
    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->access$2100(Ljava/io/DataInputStream;)I

    move-result v17

    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->access$2100(Ljava/io/DataInputStream;)I

    move-result v18

    .line 605
    invoke-static {v0, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->access$2000(Ljava/io/DataInputStream;II)I

    move-result v11

    if-ne v11, v4, :cond_7

    move/from16 v21, v4

    goto :goto_6

    :cond_7
    move/from16 v21, v3

    .line 606
    :goto_6
    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->access$1900(Ljava/io/DataInputStream;)F

    move-result v19

    .line 607
    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->access$1900(Ljava/io/DataInputStream;)F

    move-result v11

    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->access$1900(Ljava/io/DataInputStream;)F

    move-result v12

    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->access$1900(Ljava/io/DataInputStream;)F

    move-result v13

    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->access$1900(Ljava/io/DataInputStream;)F

    move-result v14

    const/4 v9, 0x4

    new-array v10, v9, [F

    aput v11, v10, v3

    aput v12, v10, v4

    const/4 v11, 0x2

    aput v13, v10, v11

    const/4 v12, 0x3

    aput v14, v10, v12

    .line 608
    mul-int/lit8 v12, v8, 0x24

    invoke-static {v0, v12}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->access$2200(Ljava/io/DataInputStream;I)Ljava/nio/ByteBuffer;

    move-result-object v12

    .line 609
    mul-int/lit8 v13, v15, 0x4

    invoke-static {v0, v13}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->access$2200(Ljava/io/DataInputStream;I)Ljava/nio/ByteBuffer;

    move-result-object v13

    .line 610
    rem-int/lit8 v14, v15, 0x3

    if-nez v14, :cond_f

    .line 611
    move v14, v3

    :goto_7
    if-ge v14, v15, :cond_9

    .line 612
    mul-int/lit8 v9, v14, 0x4

    invoke-virtual {v13, v9}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v9

    .line 613
    if-ltz v9, :cond_8

    if-ge v9, v8, :cond_8

    .line 611
    add-int/lit8 v14, v14, 0x1

    const/4 v9, 0x4

    goto :goto_7

    .line 613
    :cond_8
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Terrain vertex index"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 615
    :cond_9
    new-array v14, v11, [I

    .line 616
    invoke-static {v11, v14, v3}, Landroid/opengl/GLES30;->glGenBuffers(I[II)V

    .line 617
    iget-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->handle:[I

    invoke-static {v4, v8, v3}, Landroid/opengl/GLES30;->glGenVertexArrays(I[II)V

    .line 618
    iget-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->handle:[I

    aget v8, v8, v3

    invoke-static {v8}, Landroid/opengl/GLES30;->glBindVertexArray(I)V

    .line 619
    aget v8, v14, v3

    const v9, 0x8892

    invoke-static {v9, v8}, Landroid/opengl/GLES30;->glBindBuffer(II)V

    .line 620
    invoke-virtual {v12}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v8

    const v11, 0x88e4

    invoke-static {v9, v8, v12, v11}, Landroid/opengl/GLES30;->glBufferData(IILjava/nio/Buffer;I)V

    .line 621
    aget v8, v14, v4

    const v9, 0x8893

    invoke-static {v9, v8}, Landroid/opengl/GLES30;->glBindBuffer(II)V

    .line 622
    invoke-virtual {v13}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v8

    invoke-static {v9, v8, v13, v11}, Landroid/opengl/GLES30;->glBufferData(IILjava/nio/Buffer;I)V

    .line 623
    move v8, v3

    :goto_8
    const/4 v12, 0x3

    if-ge v8, v12, :cond_e

    .line 624
    if-nez v8, :cond_a

    move/from16 v23, v12

    goto :goto_9

    :cond_a
    if-ne v8, v4, :cond_b

    const/16 v23, 0x2

    goto :goto_9

    :cond_b
    const/16 v23, 0x4

    .line 625
    :goto_9
    if-nez v8, :cond_c

    move/from16 v27, v3

    goto :goto_b

    :cond_c
    if-ne v8, v4, :cond_d

    const/16 v9, 0xc

    goto :goto_a

    :cond_d
    const/16 v9, 0x14

    :goto_a
    move/from16 v27, v9

    .line 626
    :goto_b
    invoke-static {v8}, Landroid/opengl/GLES30;->glEnableVertexAttribArray(I)V

    .line 627
    const/16 v25, 0x0

    const/16 v26, 0x24

    const/16 v24, 0x1406

    move/from16 v22, v8

    invoke-static/range {v22 .. v27}, Landroid/opengl/GLES30;->glVertexAttribPointer(IIIZII)V

    .line 623
    add-int/lit8 v8, v8, 0x1

    goto :goto_8

    .line 629
    :cond_e
    iget-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->parts:Ljava/util/ArrayList;

    new-instance v9, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Part;

    iget-object v11, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->handle:[I

    aget v13, v11, v3

    move-object v12, v9

    move-object/from16 v20, v10

    invoke-direct/range {v12 .. v21}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Part;-><init>(I[IIIIIF[FZ)V

    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 600
    add-int/lit8 v5, v5, 0x1

    const/4 v9, -0x1

    goto/16 :goto_5

    .line 610
    :cond_f
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Terrain triangles"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 631
    :cond_10
    invoke-virtual/range {p1 .. p1}, Ljava/io/DataInputStream;->read()I

    move-result v0

    const/4 v2, -0x1

    if-ne v0, v2, :cond_11

    invoke-static {}, Landroid/opengl/GLES30;->glGetError()I

    move-result v0

    if-nez v0, :cond_11

    .line 633
    return-void

    .line 632
    :cond_11
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Terrain upload incomplete"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private loadVisibleTransitions([Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;I)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 483
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->uploadedRoutes:I

    not-int v0, v0

    and-int/2addr p2, v0

    .line 484
    if-nez p2, :cond_0

    return-void

    .line 485
    :cond_0
    const/4 v0, 0x0

    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_3

    .line 486
    const/4 v1, 0x1

    shl-int v2, v1, v0

    .line 487
    and-int v3, p2, v2

    if-nez v3, :cond_1

    goto :goto_2

    .line 488
    :cond_1
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->parts:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    .line 489
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "jak_precursor_transitions/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    aget-object v5, p1, v0

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;->name:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ".pnj4"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4, v1, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->loadLayer(Ljava/lang/String;ZZ)V

    .line 490
    nop

    :goto_1
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->parts:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v3, v1, :cond_2

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->parts:Ljava/util/ArrayList;

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Part;

    iput v2, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Part;->routeMask:I

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 491
    :cond_2
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->uploadedRoutes:I

    or-int/2addr v1, v2

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->uploadedRoutes:I

    .line 485
    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 493
    :cond_3
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->parts:Ljava/util/ArrayList;

    new-instance p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer$$ExternalSyntheticLambda0;

    invoke-direct {p2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p2}, Ljava/util/Comparator;->comparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->sort(Ljava/util/Comparator;)V

    .line 494
    return-void
.end method

.method private oceanChannel(I)F
    .locals 4

    .line 470
    and-int/lit16 p1, p1, 0xff

    int-to-float p1, p1

    const/high16 v0, 0x437f0000    # 255.0f

    div-float/2addr p1, v0

    float-to-double v0, p1

    const-wide v2, 0x3fea3d70a3d70a3dL    # 0.82

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    double-to-float p1, v0

    return p1
.end method

.method private readBounds(Ljava/io/DataInputStream;)[F
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 547
    const v0, 0x504e4a33

    invoke-direct {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->readBounds(Ljava/io/DataInputStream;I)[F

    move-result-object p1

    return-object p1
.end method

.method private readBounds(Ljava/io/DataInputStream;I)[F
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 551
    invoke-virtual {p1}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    if-ne v0, p2, :cond_2

    .line 552
    const/4 p2, 0x6

    new-array v0, p2, [F

    .line 553
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, p2, :cond_0

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->access$1900(Ljava/io/DataInputStream;)F

    move-result v3

    aput v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 554
    :cond_0
    const/4 p1, 0x3

    aget p1, v0, p1

    aget p2, v0, v1

    cmpg-float p1, p1, p2

    if-lez p1, :cond_1

    const/4 p1, 0x5

    aget p1, v0, p1

    const/4 p2, 0x2

    aget p2, v0, p2

    cmpg-float p1, p1, p2

    if-lez p1, :cond_1

    const/4 p1, 0x4

    aget p1, v0, p1

    const/4 p2, 0x1

    aget p2, v0, p2

    cmpg-float p1, p1, p2

    if-ltz p1, :cond_1

    .line 556
    return-object v0

    .line 555
    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Terrain bounds"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 551
    :cond_2
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Terrain header"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private setCutaway([FLcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;)V
    .locals 8

    .line 450
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->access$1700(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    if-eqz p3, :cond_2

    iget v0, p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;->zoom:F

    const/high16 v2, 0x3fc00000    # 1.5f

    cmpg-float v0, v0, v2

    if-gtz v0, :cond_0

    goto/16 :goto_0

    .line 454
    :cond_0
    iget v0, p3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;->x:F

    iget v3, p3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;->y:F

    const/high16 v4, 0x3f400000    # 0.75f

    add-float/2addr v3, v4

    iget v4, p3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;->z:F

    .line 455
    const/4 v5, 0x3

    aget v5, p1, v5

    mul-float/2addr v5, v0

    const/4 v6, 0x7

    aget v6, p1, v6

    mul-float/2addr v6, v3

    add-float/2addr v5, v6

    const/16 v6, 0xb

    aget v6, p1, v6

    mul-float/2addr v6, v4

    add-float/2addr v5, v6

    const/16 v6, 0xf

    aget v6, p1, v6

    add-float/2addr v5, v6

    .line 456
    cmpg-float v6, v5, v1

    if-gtz v6, :cond_1

    .line 457
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->cutaway:I

    invoke-static {p1, v1, v1, v1, v1}, Landroid/opengl/GLES30;->glUniform4f(IFFFF)V

    .line 458
    return-void

    .line 460
    :cond_1
    const/4 v1, 0x0

    aget v1, p1, v1

    mul-float/2addr v1, v0

    const/4 v6, 0x4

    aget v6, p1, v6

    mul-float/2addr v6, v3

    add-float/2addr v1, v6

    const/16 v6, 0x8

    aget v6, p1, v6

    mul-float/2addr v6, v4

    add-float/2addr v1, v6

    const/16 v6, 0xc

    aget v6, p1, v6

    add-float/2addr v1, v6

    div-float/2addr v1, v5

    .line 461
    const/4 v6, 0x1

    aget v6, p1, v6

    mul-float/2addr v6, v0

    const/4 v7, 0x5

    aget v7, p1, v7

    mul-float/2addr v7, v3

    add-float/2addr v6, v7

    const/16 v7, 0x9

    aget v7, p1, v7

    mul-float/2addr v7, v4

    add-float/2addr v6, v7

    const/16 v7, 0xd

    aget v7, p1, v7

    add-float/2addr v6, v7

    div-float/2addr v6, v5

    .line 462
    const/4 v7, 0x2

    aget v7, p1, v7

    mul-float/2addr v7, v0

    const/4 v0, 0x6

    aget v0, p1, v0

    mul-float/2addr v0, v3

    add-float/2addr v7, v0

    const/16 v0, 0xa

    aget v0, p1, v0

    mul-float/2addr v0, v4

    add-float/2addr v7, v0

    const/16 v0, 0xe

    aget p1, p1, v0

    add-float/2addr v7, p1

    div-float/2addr v7, v5

    .line 463
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->width:I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->height:I

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    int-to-float p1, p1

    const v0, 0x3e851eb8    # 0.26f

    mul-float/2addr p1, v0

    iget p2, p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;->zoom:F

    sub-float/2addr p2, v2

    const v0, 0x3f99999a    # 1.2f

    div-float/2addr p2, v0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    mul-float/2addr p1, p2

    .line 464
    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->cutaway:I

    add-float/2addr v1, v0

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->width:I

    int-to-float v2, v2

    mul-float/2addr v1, v2

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v1, v2

    add-float/2addr v6, v0

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->height:I

    int-to-float v3, v3

    mul-float/2addr v6, v3

    mul-float/2addr v6, v2

    add-float/2addr v7, v0

    mul-float/2addr v7, v2

    invoke-static {p2, v1, v6, v7, p1}, Landroid/opengl/GLES30;->glUniform4f(IFFFF)V

    .line 466
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->cutFloor:I

    iget p2, p3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;->y:F

    sub-float/2addr p2, v2

    invoke-static {p1, p2}, Landroid/opengl/GLES30;->glUniform1f(IF)V

    .line 467
    return-void

    .line 451
    :cond_2
    :goto_0
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->cutaway:I

    invoke-static {p1, v1, v1, v1, v1}, Landroid/opengl/GLES30;->glUniform4f(IFFFF)V

    .line 452
    return-void
.end method

.method private setNearbyLamps(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;F)V
    .locals 11

    .line 419
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->access$1500(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;)[F

    move-result-object v0

    .line 420
    const v1, 0x3f47ae14    # 0.78f

    sub-float/2addr v1, p3

    const p3, 0x40333333    # 2.8f

    mul-float/2addr v1, p3

    const/high16 p3, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    invoke-static {v1, v2, p3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->access$1600(FFF)F

    move-result p3

    .line 421
    invoke-virtual {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;->center(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;

    move-result-object p2

    .line 422
    const/4 v1, 0x0

    if-eqz v0, :cond_5

    if-eqz p2, :cond_5

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;->zoom:F

    const/high16 v3, 0x3fc00000    # 1.5f

    cmpg-float p1, p1, v3

    if-lez p1, :cond_5

    cmpl-float p1, p3, v2

    if-nez p1, :cond_0

    goto/16 :goto_2

    .line 426
    :cond_0
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->lampDistances:[F

    const/high16 v2, 0x44800000    # 1024.0f

    invoke-static {p1, v2}, Ljava/util/Arrays;->fill([FF)V

    .line 427
    nop

    .line 428
    move p1, v1

    move v2, p1

    :goto_0
    array-length v3, v0

    if-ge p1, v3, :cond_3

    .line 429
    aget v3, v0, p1

    iget v4, p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;->x:F

    sub-float/2addr v3, v4

    add-int/lit8 v4, p1, 0x1

    aget v4, v0, v4

    iget v5, p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;->y:F

    sub-float/2addr v4, v5

    add-int/lit8 v5, p1, 0x2

    aget v5, v0, v5

    iget v6, p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;->z:F

    sub-float/2addr v5, v6

    .line 430
    mul-float/2addr v3, v3

    mul-float/2addr v4, v4

    add-float/2addr v3, v4

    mul-float/2addr v5, v5

    add-float/2addr v3, v5

    .line 431
    move v4, v1

    :goto_1
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->lampDistances:[F

    array-length v5, v5

    if-ge v4, v5, :cond_2

    .line 432
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->lampDistances:[F

    aget v5, v5, v4

    cmpl-float v5, v3, v5

    if-ltz v5, :cond_1

    .line 431
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 433
    :cond_1
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->lampDistances:[F

    array-length v5, v5

    sub-int/2addr v5, v4

    add-int/lit8 v5, v5, -0x1

    .line 434
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->lampDistances:[F

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->lampDistances:[F

    add-int/lit8 v8, v4, 0x1

    invoke-static {v6, v4, v7, v8, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 435
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->nearbyLamps:[F

    mul-int/lit8 v7, v4, 0x3

    iget-object v9, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->nearbyLamps:[F

    const/4 v10, 0x3

    mul-int/2addr v8, v10

    mul-int/2addr v5, v10

    invoke-static {v6, v7, v9, v8, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 436
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->lampDistances:[F

    aput v3, v5, v4

    .line 437
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->nearbyLamps:[F

    invoke-static {v0, p1, v3, v7, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 438
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->lampDistances:[F

    array-length v3, v3

    add-int/lit8 v2, v2, 0x1

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 439
    nop

    .line 428
    :cond_2
    add-int/lit8 p1, p1, 0x3

    goto :goto_0

    .line 442
    :cond_3
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->lampCount:I

    invoke-static {p1, v2}, Landroid/opengl/GLES30;->glUniform1i(II)V

    .line 443
    if-lez v2, :cond_4

    .line 444
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->lampPositions:I

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->nearbyLamps:[F

    invoke-static {p1, v2, p2, v1}, Landroid/opengl/GLES30;->glUniform3fv(II[FI)V

    .line 445
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->lampStrength:I

    invoke-static {p1, p3}, Landroid/opengl/GLES30;->glUniform1f(IF)V

    .line 447
    :cond_4
    return-void

    .line 423
    :cond_5
    :goto_2
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->lampCount:I

    invoke-static {p1, v1}, Landroid/opengl/GLES30;->glUniform1i(II)V

    .line 424
    return-void
.end method

.method private stop(Ljava/lang/Exception;)V
    .locals 2

    .line 474
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->stopped:Z

    .line 475
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->access$1102(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;

    .line 476
    const-string v0, "PrecursorTerrain"

    const-string v1, "Terrain view unavailable"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 477
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->access$1800(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->post(Ljava/lang/Runnable;)Z

    .line 478
    return-void
.end method


# virtual methods
.method public onDrawFrame(Ljavax/microedition/khronos/opengles/GL10;)V
    .locals 17

    .line 326
    move-object/from16 v1, p0

    iget-boolean v0, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->stopped:Z

    if-nez v0, :cond_e

    iget v0, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->width:I

    if-lez v0, :cond_e

    iget v0, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->height:I

    if-lez v0, :cond_e

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->access$200(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_a

    .line 328
    :cond_0
    :try_start_0
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->access$200(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;)Ljava/lang/String;

    move-result-object v0

    .line 329
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->uploaded:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_1

    .line 330
    invoke-direct {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->load(Ljava/lang/String;)V

    .line 331
    iput-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->framing:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Framing;

    .line 333
    :cond_1
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->access$300(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;)I

    move-result v2

    .line 334
    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->access$400(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;)[Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;

    move-result-object v4

    invoke-direct {v1, v4, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->loadVisibleTransitions([Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;I)V

    .line 335
    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->framing:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Framing;

    if-nez v4, :cond_2

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Framing;

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->bounds:[F

    iget v6, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->width:I

    int-to-float v6, v6

    iget v7, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->height:I

    int-to-float v7, v7

    div-float/2addr v6, v7

    invoke-direct {v4, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Framing;-><init>([FF)V

    iput-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->framing:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Framing;

    .line 336
    :cond_2
    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->access$500(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;

    move-result-object v4

    .line 337
    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->access$600(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;

    move-result-object v5

    .line 338
    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    invoke-static {v6, v5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->access$700(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;)F

    move-result v12

    .line 339
    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->framing:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Framing;

    invoke-static {v5, v4, v6, v12}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->access$800(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Framing;F)[F

    move-result-object v8

    .line 340
    iget v6, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->width:I

    iget v7, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->height:I

    const/4 v9, 0x0

    invoke-static {v9, v9, v6, v7}, Landroid/opengl/GLES30;->glViewport(IIII)V

    .line 341
    const/4 v6, 0x1

    invoke-static {v6}, Landroid/opengl/GLES30;->glDepthMask(Z)V

    .line 342
    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    invoke-static {v7}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->access$900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;)I

    move-result v7

    .line 343
    iget-object v10, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    invoke-static {v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->access$1000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;)I

    move-result v10

    .line 344
    shr-int/lit8 v11, v10, 0x10

    and-int/lit16 v11, v11, 0xff

    int-to-float v11, v11

    const/high16 v13, 0x437f0000    # 255.0f

    div-float/2addr v11, v13

    .line 345
    shr-int/lit8 v14, v10, 0x8

    and-int/lit16 v14, v14, 0xff

    int-to-float v14, v14

    div-float/2addr v14, v13

    .line 346
    and-int/lit16 v10, v10, 0xff

    int-to-float v10, v10

    div-float/2addr v10, v13

    .line 347
    const/high16 v13, 0x3f800000    # 1.0f

    if-nez v7, :cond_3

    const v7, 0x3ce0e0e1

    const v15, 0x3d888889

    const v3, 0x3c008081

    invoke-static {v3, v7, v15, v13}, Landroid/opengl/GLES30;->glClearColor(FFFF)V

    goto :goto_0

    .line 348
    :cond_3
    shr-int/lit8 v3, v7, 0x10

    invoke-direct {v1, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->oceanChannel(I)F

    move-result v3

    mul-float/2addr v3, v11

    shr-int/lit8 v15, v7, 0x8

    invoke-direct {v1, v15}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->oceanChannel(I)F

    move-result v15

    mul-float/2addr v15, v14

    .line 349
    invoke-direct {v1, v7}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->oceanChannel(I)F

    move-result v7

    mul-float/2addr v7, v10

    .line 348
    invoke-static {v3, v15, v7, v13}, Landroid/opengl/GLES30;->glClearColor(FFFF)V

    .line 350
    :goto_0
    const/16 v3, 0x4100

    invoke-static {v3}, Landroid/opengl/GLES30;->glClear(I)V

    .line 351
    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->program:I

    invoke-static {v3}, Landroid/opengl/GLES30;->glUseProgram(I)V

    .line 352
    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->ambient:I

    invoke-static {v3, v11, v14, v10}, Landroid/opengl/GLES30;->glUniform3f(IFFF)V

    .line 353
    invoke-direct {v1, v5, v4, v11}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->setNearbyLamps(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;F)V

    .line 354
    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->mvp:I

    invoke-static {v3, v6, v9, v8, v9}, Landroid/opengl/GLES30;->glUniformMatrix4fv(IIZ[FI)V

    .line 355
    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->clip:I

    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->bounds:[F

    aget v7, v7, v9

    iget-object v10, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->bounds:[F

    const/4 v11, 0x2

    aget v10, v10, v11

    iget-object v14, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->bounds:[F

    const/4 v15, 0x3

    aget v14, v14, v15

    iget-object v13, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->bounds:[F

    const/16 v16, 0x5

    aget v13, v13, v16

    invoke-static {v3, v7, v10, v14, v13}, Landroid/opengl/GLES30;->glUniform4f(IFFFF)V

    .line 356
    nop

    .line 357
    const/16 v3, 0xbe2

    invoke-static {v3}, Landroid/opengl/GLES30;->glDisable(I)V

    .line 358
    invoke-direct {v1, v0, v12}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->drawPracticeDummies(Ljava/lang/String;F)V

    .line 359
    invoke-direct {v1, v8, v5, v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->setCutaway([FLcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;)V

    .line 360
    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->bounds:[F

    .line 361
    iget-object v10, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->parts:Ljava/util/ArrayList;

    invoke-virtual {v10}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v10

    move v13, v9

    :goto_1
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_b

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Part;

    .line 362
    iget v6, v14, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Part;->routeMask:I

    if-eqz v6, :cond_4

    iget v6, v14, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Part;->routeMask:I

    and-int/2addr v6, v2

    if-nez v6, :cond_4

    const/4 v6, 0x1

    goto :goto_1

    .line 363
    :cond_4
    iget-object v6, v14, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Part;->transitionBounds:[F

    if-nez v6, :cond_5

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->bounds:[F

    goto :goto_2

    :cond_5
    iget-object v6, v14, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Part;->transitionBounds:[F

    .line 364
    :goto_2
    if-eq v6, v7, :cond_6

    .line 365
    nop

    .line 366
    iget v7, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->clip:I

    aget v3, v6, v9

    aget v9, v6, v11

    aget v11, v6, v15

    aget v15, v6, v16

    invoke-static {v7, v3, v9, v11, v15}, Landroid/opengl/GLES30;->glUniform4f(IFFFF)V

    move-object v7, v6

    .line 368
    :cond_6
    iget-boolean v3, v14, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Part;->blend:Z

    if-eq v3, v13, :cond_9

    .line 369
    iget-boolean v13, v14, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Part;->blend:Z

    .line 370
    if-eqz v13, :cond_7

    const/16 v3, 0xbe2

    invoke-static {v3}, Landroid/opengl/GLES30;->glEnable(I)V

    goto :goto_3

    .line 371
    :cond_7
    const/16 v3, 0xbe2

    invoke-static {v3}, Landroid/opengl/GLES30;->glDisable(I)V

    .line 372
    :goto_3
    if-nez v13, :cond_8

    const/4 v6, 0x1

    goto :goto_4

    :cond_8
    const/4 v6, 0x0

    :goto_4
    invoke-static {v6}, Landroid/opengl/GLES30;->glDepthMask(Z)V

    goto :goto_5

    .line 368
    :cond_9
    const/16 v3, 0xbe2

    .line 374
    :goto_5
    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->textures:[I

    iget v9, v14, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Part;->texture:I

    aget v6, v6, v9

    const/16 v9, 0xde1

    invoke-static {v9, v6}, Landroid/opengl/GLES30;->glBindTexture(II)V

    .line 375
    iget v6, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->material:I

    iget-object v9, v14, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Part;->factor:[F

    const/4 v11, 0x1

    const/4 v15, 0x0

    invoke-static {v6, v11, v9, v15}, Landroid/opengl/GLES30;->glUniform4fv(II[FI)V

    .line 376
    iget v6, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->wrapping:I

    iget v9, v14, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Part;->wrapU:I

    iget v15, v14, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Part;->wrapV:I

    invoke-static {v6, v9, v15}, Landroid/opengl/GLES30;->glUniform2i(III)V

    .line 377
    iget v6, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->alpha:I

    iget v9, v14, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Part;->cutoff:F

    if-eqz v13, :cond_a

    const/high16 v15, 0x3f800000    # 1.0f

    goto :goto_6

    :cond_a
    const/4 v15, 0x0

    :goto_6
    invoke-static {v6, v9, v15}, Landroid/opengl/GLES30;->glUniform2f(IFF)V

    .line 378
    iget v6, v14, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Part;->vao:I

    invoke-static {v6}, Landroid/opengl/GLES30;->glBindVertexArray(I)V

    .line 379
    iget v6, v14, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Part;->indices:I

    const/16 v9, 0x1405

    const/4 v14, 0x4

    const/4 v15, 0x0

    invoke-static {v14, v6, v9, v15}, Landroid/opengl/GLES30;->glDrawElements(IIII)V

    .line 380
    move v6, v11

    const/4 v9, 0x0

    const/4 v11, 0x2

    const/4 v15, 0x3

    goto/16 :goto_1

    .line 381
    :cond_b
    const/4 v2, 0x0

    invoke-static {v2}, Landroid/opengl/GLES30;->glBindVertexArray(I)V

    .line 382
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->access$200(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 383
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;

    iget v9, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->width:I

    iget v10, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->height:I

    iget v3, v5, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;->zoom:F

    const/high16 v5, 0x3f800000    # 1.0f

    cmpl-float v3, v3, v5

    if-lez v3, :cond_c

    move-object v11, v4

    goto :goto_7

    :cond_c
    const/4 v11, 0x0

    :goto_7
    move-object v7, v2

    invoke-direct/range {v7 .. v12}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;-><init>([FIILcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;F)V

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->access$1102(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Projection;

    .line 384
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->access$1200(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;)Ljava/lang/Runnable;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 388
    :cond_d
    goto :goto_9

    .line 386
    :catch_0
    move-exception v0

    goto :goto_8

    :catch_1
    move-exception v0

    .line 387
    :goto_8
    invoke-direct {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->stop(Ljava/lang/Exception;)V

    .line 389
    :goto_9
    return-void

    .line 326
    :cond_e
    :goto_a
    return-void
.end method

.method public onSurfaceChanged(Ljavax/microedition/khronos/opengles/GL10;II)V
    .locals 0

    .line 320
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->width:I

    .line 321
    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->height:I

    .line 322
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->framing:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Framing;

    .line 323
    return-void
.end method

.method public onSurfaceCreated(Ljavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V
    .locals 1

    .line 291
    :try_start_0
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->parts:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    .line 292
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->dummyTextures:Ljava/util/IdentityHashMap;

    invoke-virtual {p1}, Ljava/util/IdentityHashMap;->clear()V

    .line 293
    const/4 p1, 0x0

    new-array p2, p1, [I

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->textures:[I

    .line 294
    const/4 p2, 0x0

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->uploaded:Ljava/lang/String;

    .line 295
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->stopped:Z

    .line 296
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->access$100()I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->program:I

    .line 297
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->program:I

    const-string p2, "mvp"

    invoke-static {p1, p2}, Landroid/opengl/GLES30;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->mvp:I

    .line 298
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->program:I

    const-string p2, "dummy_position"

    invoke-static {p1, p2}, Landroid/opengl/GLES30;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->dummyPosition:I

    .line 299
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->program:I

    const-string p2, "dummy_right"

    invoke-static {p1, p2}, Landroid/opengl/GLES30;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->dummyRight:I

    .line 300
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->program:I

    const-string p2, "bounds"

    invoke-static {p1, p2}, Landroid/opengl/GLES30;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->clip:I

    .line 301
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->program:I

    const-string p2, "factor"

    invoke-static {p1, p2}, Landroid/opengl/GLES30;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->material:I

    .line 302
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->program:I

    const-string p2, "wrap_mode"

    invoke-static {p1, p2}, Landroid/opengl/GLES30;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->wrapping:I

    .line 303
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->program:I

    const-string p2, "alpha_rule"

    invoke-static {p1, p2}, Landroid/opengl/GLES30;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->alpha:I

    .line 304
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->program:I

    const-string p2, "ambient"

    invoke-static {p1, p2}, Landroid/opengl/GLES30;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->ambient:I

    .line 305
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->program:I

    const-string p2, "cutaway"

    invoke-static {p1, p2}, Landroid/opengl/GLES30;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->cutaway:I

    .line 306
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->program:I

    const-string p2, "cut_floor"

    invoke-static {p1, p2}, Landroid/opengl/GLES30;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->cutFloor:I

    .line 307
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->program:I

    const-string p2, "lamps[0]"

    invoke-static {p1, p2}, Landroid/opengl/GLES30;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->lampPositions:I

    .line 308
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->program:I

    const-string p2, "lamp_count"

    invoke-static {p1, p2}, Landroid/opengl/GLES30;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->lampCount:I

    .line 309
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->program:I

    const-string p2, "lamp_strength"

    invoke-static {p1, p2}, Landroid/opengl/GLES30;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->lampStrength:I

    .line 310
    const/16 p1, 0xb71

    invoke-static {p1}, Landroid/opengl/GLES30;->glEnable(I)V

    .line 311
    const/16 p1, 0x203

    invoke-static {p1}, Landroid/opengl/GLES30;->glDepthFunc(I)V

    .line 312
    const/16 p1, 0x302

    const/4 p2, 0x1

    const/16 v0, 0x303

    invoke-static {p1, v0, p2, v0}, Landroid/opengl/GLES30;->glBlendFuncSeparate(IIII)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 316
    goto :goto_0

    .line 314
    :catch_0
    move-exception p1

    .line 315
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$TerrainRenderer;->stop(Ljava/lang/Exception;)V

    .line 317
    :goto_0
    return-void
.end method
