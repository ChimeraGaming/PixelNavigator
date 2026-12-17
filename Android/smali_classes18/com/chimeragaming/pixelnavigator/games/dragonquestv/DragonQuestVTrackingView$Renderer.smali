.class final Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;
.super Ljava/lang/Object;
.source "DragonQuestVTrackingView.java"

# interfaces
.implements Landroid/opengl/GLSurfaceView$Renderer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "Renderer"
.end annotation


# instance fields
.field actors:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter;

.field height:I

.field volatile lastProjection:[F

.field painter:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;

.field volatile presented:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;

.field final projection:[F

.field final secondary:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;",
            ">;"
        }
    .end annotation
.end field

.field shown:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;

.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;

.field width:I


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;)V
    .locals 0

    .line 99
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 100
    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->secondary:Ljava/util/Map;

    const/16 p1, 0x10

    new-array p1, p1, [F

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->projection:[F

    return-void
.end method


# virtual methods
.method public onDrawFrame(Ljavax/microedition/khronos/opengles/GL10;)V
    .locals 11

    .line 104
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;

    iget-boolean p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->graphicsUnavailable:Z

    if-nez p1, :cond_d

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->painter:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;

    if-eqz p1, :cond_d

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->width:I

    const/4 v0, 0x1

    if-lt p1, v0, :cond_d

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->height:I

    if-ge p1, v0, :cond_0

    goto/16 :goto_7

    :cond_0
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;

    .line 105
    const/high16 v1, 0x3f800000    # 1.0f

    if-nez p1, :cond_1

    const/4 p1, 0x0

    invoke-static {p1, p1, p1, v1}, Landroid/opengl/GLES20;->glClearColor(FFFF)V

    const/16 p1, 0x4000

    invoke-static {p1}, Landroid/opengl/GLES20;->glClear(I)V

    return-void

    .line 106
    :cond_1
    :try_start_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->shown:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;

    if-eqz v2, :cond_3

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->shown:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;

    if-eq v2, v3, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :cond_3
    :goto_0
    if-eqz v0, :cond_4

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    goto :goto_1

    :cond_4
    const-wide/16 v2, 0x0

    :goto_1
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->painter:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;

    iget-object v5, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;

    iget-object v6, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;->atlas:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;

    invoke-virtual {v4, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->upload(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Textures;)V

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    sub-long/2addr v4, v2

    iput-wide v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->lastSceneUploadNanos:J

    :cond_5
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->shown:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p1

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->shown:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;

    if-nez p1, :cond_6

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->graphicsFailed()V

    return-void

    .line 107
    :cond_6
    :goto_2
    :try_start_1
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->shown:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;->camera:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCamera;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->shown:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;->field:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->camera()[F

    move-result-object v3

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->width:I

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->height:I

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;

    iget v6, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->zoom:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->shown:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;->field:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;

    iget v7, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->playerX:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->shown:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;->field:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;

    iget v8, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->playerY:F

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->shown:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;->field:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;

    iget v9, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->playerZ:F

    iget-object v10, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->projection:[F

    invoke-virtual/range {v2 .. v10}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCamera;->fitFollowing([FIIFFFF[F)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->shown:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;->camera:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCamera;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCamera;->isSmallRoom()Z

    move-result p1

    if-nez p1, :cond_7

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->zoom:F

    cmpl-float p1, p1, v1

    if-lez p1, :cond_7

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->projection:[F

    const/16 v0, 0xc

    aget v1, p1, v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->dragX:F

    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v2, v3

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->width:I

    int-to-float v4, v4

    div-float/2addr v2, v4

    add-float/2addr v1, v2

    aput v1, p1, v0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->projection:[F

    const/16 v0, 0xd

    aget v1, p1, v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->dragY:F

    mul-float/2addr v2, v3

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->height:I

    int-to-float v3, v3

    div-float/2addr v2, v3

    sub-float/2addr v1, v2

    aput v1, p1, v0

    .line 108
    :cond_7
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->painter:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->shown:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;->nativeMatrices:Ljava/util/Map;

    invoke-virtual {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->setNativeMatrices(Ljava/util/Map;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->painter:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->shown:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;->nativeWeights:Ljava/util/Map;

    invoke-virtual {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->setNativeWeights(Ljava/util/Map;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->painter:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->shown:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;->nativeTextures:Ljava/util/Map;

    invoke-virtual {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->setNativeTextures(Ljava/util/Map;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->painter:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->shown:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;->nativeMaterials:Ljava/util/Map;

    invoke-virtual {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->setNativeMaterials(Ljava/util/Map;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->painter:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->shown:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;->nativeLights:Ljava/util/Map;

    invoke-virtual {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->setNativeLights(Ljava/util/Map;)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->painter:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->projection:[F

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->width:I

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->height:I

    const-wide/16 v3, 0x0

    invoke-virtual/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->drawBase([FJII)V

    .line 109
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->shown:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;->layers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Layer;

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Layer;->scene:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;

    invoke-interface {p1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->secondary:Ljava/util/Map;

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Layer;->scene:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;

    if-nez v2, :cond_8

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;

    invoke-direct {v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;-><init>()V

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->initialize()V

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->secondary:Ljava/util/Map;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Layer;->scene:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;

    invoke-interface {v3, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_8
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Layer;->scene:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->shown:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;->atlas:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;

    invoke-virtual {v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->upload(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Textures;)V

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Layer;->matrices:Ljava/util/Map;

    invoke-virtual {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->setNativeMatrices(Ljava/util/Map;)V

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Layer;->weights:Ljava/util/Map;

    invoke-virtual {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->setNativeWeights(Ljava/util/Map;)V

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Layer;->textures:Ljava/util/Map;

    invoke-virtual {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->setNativeTextures(Ljava/util/Map;)V

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Layer;->materials:Ljava/util/Map;

    invoke-virtual {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->setNativeMaterials(Ljava/util/Map;)V

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Layer;->lights:Ljava/util/Map;

    invoke-virtual {v2, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->setNativeLights(Ljava/util/Map;)V

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->projection:[F

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->width:I

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->height:I

    const-wide/16 v7, 0x0

    move-object v1, v2

    move-object v2, v3

    move-wide v3, v7

    invoke-virtual/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->drawAdditionalBase([FJII)V

    goto :goto_3

    .line 110
    :cond_9
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->secondary:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_a

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->close()V

    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_4

    .line 111
    :cond_b
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->actors:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->shown:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;->actors:Ljava/util/List;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->projection:[F

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->shown:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;->atlas:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;

    invoke-virtual {p1, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter;->draw(Ljava/util/List;[FLcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Textures;)V

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->painter:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->projection:[F

    iget v7, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->width:I

    iget v8, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->height:I

    const-wide/16 v5, 0x0

    invoke-virtual/range {v3 .. v8}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->drawEffects([FJII)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->shown:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;->layers:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Layer;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->secondary:Ljava/util/Map;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Layer;->scene:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->projection:[F

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->width:I

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->height:I

    const-wide/16 v3, 0x0

    invoke-virtual/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->drawEffects([FJII)V

    goto :goto_5

    :cond_c
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->shown:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;

    invoke-virtual {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->rendered(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 112
    goto :goto_6

    :catch_1
    move-exception p1

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->graphicsFailed()V

    .line 113
    :goto_6
    return-void

    .line 104
    :cond_d
    :goto_7
    return-void
.end method

.method public onSurfaceChanged(Ljavax/microedition/khronos/opengles/GL10;II)V
    .locals 0

    .line 102
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->width:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->height:I

    return-void
.end method

.method public onSurfaceCreated(Ljavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V
    .locals 0

    .line 101
    :try_start_0
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->secondary:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    new-instance p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;

    invoke-direct {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->painter:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->painter:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->initialize()V

    new-instance p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter;

    invoke-direct {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->actors:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->actors:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter;->initialize()V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->shown:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;

    const/4 p2, 0x0

    iput-boolean p2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->graphicsUnavailable:Z
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->graphicsFailed()V

    :goto_0
    return-void
.end method
