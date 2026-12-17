.class public final synthetic Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;

.field public final synthetic f$1:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;

.field public final synthetic f$2:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;


# direct methods
.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$$ExternalSyntheticLambda4;->f$0:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$$ExternalSyntheticLambda4;->f$1:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$$ExternalSyntheticLambda4;->f$2:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$$ExternalSyntheticLambda4;->f$0:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$$ExternalSyntheticLambda4;->f$1:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$$ExternalSyntheticLambda4;->f$2:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;

    invoke-virtual {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView;->lambda$poll$4$com-chimeragaming-pixelnavigator-games-finalfantasyv-FinalFantasyVTrackingView(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;)V

    return-void
.end method
