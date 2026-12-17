.class final Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Surface;
.super Landroid/opengl/GLSurfaceView;
.source "DragonQuestVTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "Surface"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;Landroid/content/Context;)V
    .locals 7

    .line 97
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Surface;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;

    invoke-direct {p0, p2}, Landroid/opengl/GLSurfaceView;-><init>(Landroid/content/Context;)V

    const/4 p2, 0x2

    invoke-virtual {p0, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Surface;->setEGLContextClientVersion(I)V

    const/16 v5, 0x10

    const/4 v6, 0x0

    const/16 v1, 0x8

    const/16 v2, 0x8

    const/16 v3, 0x8

    const/16 v4, 0x8

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Surface;->setEGLConfigChooser(IIIIII)V

    const/4 p2, 0x1

    invoke-virtual {p0, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Surface;->setPreserveEGLContextOnPause(Z)V

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;->renderer:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer;

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Surface;->setRenderer(Landroid/opengl/GLSurfaceView$Renderer;)V

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Surface;->setRenderMode(I)V

    return-void
.end method
