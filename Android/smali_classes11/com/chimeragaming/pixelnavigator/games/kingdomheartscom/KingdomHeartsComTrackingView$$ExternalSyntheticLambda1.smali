.class public final synthetic Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;

.field public final synthetic f$1:Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;


# direct methods
.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView$$ExternalSyntheticLambda1;->f$0:Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView$$ExternalSyntheticLambda1;->f$1:Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView$$ExternalSyntheticLambda1;->f$0:Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView$$ExternalSyntheticLambda1;->f$1:Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;

    check-cast p1, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;

    invoke-static {v0, v1, p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->$r8$lambda$QE1fNQK1_WyY5BFXYTDAQn9Asg0(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
