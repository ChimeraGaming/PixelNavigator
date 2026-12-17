.class public final synthetic Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;

.field public final synthetic f$1:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;


# direct methods
.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$$ExternalSyntheticLambda0;->f$0:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$$ExternalSyntheticLambda0;->f$1:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$$ExternalSyntheticLambda0;->f$0:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$$ExternalSyntheticLambda0;->f$1:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;

    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView;->lambda$onAttachedToWindow$0$com-chimeragaming-pixelnavigator-games-metroidzero-ZeroMissionTrackingView(Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroMissionTrackingView$Session;)V

    return-void
.end method
