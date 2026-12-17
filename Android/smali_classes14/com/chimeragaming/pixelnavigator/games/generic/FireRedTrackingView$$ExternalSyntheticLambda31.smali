.class public final synthetic Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda31;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;

.field public final synthetic f$1:Ljava/util/Set;


# direct methods
.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;Ljava/util/Set;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda31;->f$0:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda31;->f$1:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda31;->f$0:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView$$ExternalSyntheticLambda31;->f$1:Ljava/util/Set;

    check-cast p1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    invoke-static {v0, v1, p1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;->$r8$lambda$VrQ7910XsZEKZD-0k7jyxx3D33A(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingView;Ljava/util/Set;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
