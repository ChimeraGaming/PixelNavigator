.class public final synthetic Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;

.field public final synthetic f$1:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;

.field public final synthetic f$2:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;


# direct methods
.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$$ExternalSyntheticLambda3;->f$0:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$$ExternalSyntheticLambda3;->f$1:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$$ExternalSyntheticLambda3;->f$2:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$$ExternalSyntheticLambda3;->f$0:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$$ExternalSyntheticLambda3;->f$1:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$$ExternalSyntheticLambda3;->f$2:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;

    invoke-virtual {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView;->lambda$poll$5$com-chimeragaming-pixelnavigator-games-finalfantasyvi-FinalFantasyVITrackingView(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVITrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;)V

    return-void
.end method
