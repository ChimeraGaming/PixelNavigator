.class public final synthetic Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;

.field public final synthetic f$1:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;


# direct methods
.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$$ExternalSyntheticLambda5;->f$0:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$$ExternalSyntheticLambda5;->f$1:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$$ExternalSyntheticLambda5;->f$0:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$$ExternalSyntheticLambda5;->f$1:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;

    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->lambda$onAttachedToWindow$3$com-chimeragaming-pixelnavigator-games-dragonwars-DragonWarsTrackingView(Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;)V

    return-void
.end method
