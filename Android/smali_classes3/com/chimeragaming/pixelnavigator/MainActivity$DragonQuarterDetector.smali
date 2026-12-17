.class final Lcom/chimeragaming/pixelnavigator/MainActivity$DragonQuarterDetector;
.super Ljava/lang/Object;
.implements Lkotlin/jvm/functions/Function0;

.field private final tracker:Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$DragonQuarterDetector;->tracker:Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;
    return-void
.end method

.method public invoke()Ljava/lang/Object;
    .locals 1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$DragonQuarterDetector;->tracker:Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;->hasDetectedGame()Z
    move-result v0
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v0
    return-object v0
.end method
