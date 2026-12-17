.class Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$1;
.super Ljava/lang/Object;
.source "PrecursorTrackingView.java"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)V
    .locals 0

    .line 153
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public cameraChanged()V
    .locals 1

    .line 154
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)V

    return-void
.end method

.method public drawLiveDetail(Landroid/graphics/Canvas;)V
    .locals 1

    .line 155
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$100(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->drawWorldOverlays(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public inspect(FF)V
    .locals 1

    .line 157
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$100(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    move-result-object v0

    invoke-static {v0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->access$200(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;FF)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;

    move-result-object p1

    .line 158
    if-eqz p1, :cond_0

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;

    invoke-static {p2, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->access$300(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;)V

    .line 159
    :cond_0
    return-void
.end method
