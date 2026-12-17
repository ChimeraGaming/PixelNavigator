.class public final synthetic Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Ljava/util/Set;


# direct methods
.method public synthetic constructor <init>(Ljava/util/Set;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$$ExternalSyntheticLambda12;->f$0:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$$ExternalSyntheticLambda12;->f$0:Ljava/util/Set;

    check-cast p1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->$r8$lambda$hy9C_VC3a_KrrYMsG1En9T0FEEM(Ljava/util/Set;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
