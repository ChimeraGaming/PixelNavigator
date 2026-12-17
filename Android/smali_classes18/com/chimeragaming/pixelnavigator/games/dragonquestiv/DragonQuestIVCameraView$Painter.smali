.class final Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Painter;
.super Ljava/lang/Object;
.source "DragonQuestIVCameraView.java"

# interfaces
.implements Landroid/opengl/GLSurfaceView$Renderer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "Painter"
.end annotation


# instance fields
.field height:I

.field final scene:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;

.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;

.field width:I


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;)V
    .locals 0

    .line 130
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Painter;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 131
    new-instance p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;

    invoke-direct {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Painter;->scene:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;

    return-void
.end method


# virtual methods
.method public onDrawFrame(Ljavax/microedition/khronos/opengles/GL10;)V
    .locals 10

    .line 134
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Painter;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;

    iget-boolean p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->graphicsUnavailable:Z

    if-eqz p1, :cond_0

    return-void

    :cond_0
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Painter;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Update;

    if-nez p1, :cond_1

    const/high16 p1, 0x3f800000    # 1.0f

    const/4 v0, 0x0

    invoke-static {v0, v0, v0, p1}, Landroid/opengl/GLES20;->glClearColor(FFFF)V

    const/16 p1, 0x4000

    invoke-static {p1}, Landroid/opengl/GLES20;->glClear(I)V

    return-void

    .line 135
    :cond_1
    :try_start_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Painter;->scene:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Update;->actors:Ljava/util/List;

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Painter;->width:I

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Painter;->height:I

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Painter;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;

    iget v6, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->zoom:F

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Painter;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;

    iget v7, v7, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->dragX:F

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Painter;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;

    iget v8, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->dragY:F

    iget-object v9, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Painter;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;

    iget-boolean v9, v9, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->following:Z

    invoke-virtual/range {v0 .. v9}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->draw(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;Ljava/util/List;IIFFFZ)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Painter;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Update;->state:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;

    iget-wide v3, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->sampledAt:J

    sub-long/2addr v1, v3

    iput-wide v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->drawAgeNanos:J

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Painter;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->markers:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Markers;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Markers;->postInvalidateOnAnimation()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Painter;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->graphicsFailed()V

    .line 136
    :goto_0
    return-void
.end method

.method public onSurfaceChanged(Ljavax/microedition/khronos/opengles/GL10;II)V
    .locals 0

    .line 133
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Painter;->width:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Painter;->height:I

    return-void
.end method

.method public onSurfaceCreated(Ljavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V
    .locals 0

    .line 132
    :try_start_0
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Painter;->scene:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->initialize()V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Painter;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;

    const/4 p2, 0x0

    iput-boolean p2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->graphicsUnavailable:Z
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView$Painter;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVCameraView;->graphicsFailed()V

    :goto_0
    return-void
.end method
