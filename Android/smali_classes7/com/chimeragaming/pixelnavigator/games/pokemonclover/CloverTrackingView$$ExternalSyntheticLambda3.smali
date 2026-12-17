.class public final synthetic Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;

.field public final synthetic f$1:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;


# direct methods
.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView$$ExternalSyntheticLambda3;->f$0:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView$$ExternalSyntheticLambda3;->f$1:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView$$ExternalSyntheticLambda3;->f$0:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView$$ExternalSyntheticLambda3;->f$1:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    check-cast p1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    invoke-static {v0, v1, p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->$r8$lambda$DQfNOkoX84wQ1Lft-az-0nI_cfI(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectDefinition;

    move-result-object p1

    return-object p1
.end method
