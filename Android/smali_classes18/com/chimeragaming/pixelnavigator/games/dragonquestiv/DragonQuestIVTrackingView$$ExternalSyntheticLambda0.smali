.class public final synthetic Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;

.field public final synthetic f$1:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Session;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Session;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$$ExternalSyntheticLambda0;->f$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$$ExternalSyntheticLambda0;->f$1:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Session;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$$ExternalSyntheticLambda0;->f$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$$ExternalSyntheticLambda0;->f$1:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Session;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView;->lambda$poll$3$com-chimeragaming-pixelnavigator-games-dragonquestiv-DragonQuestIVTrackingView(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTrackingView$Session;Ljava/lang/String;)V

    return-void
.end method
