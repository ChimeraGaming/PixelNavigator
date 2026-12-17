.class public final synthetic Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Ljava/util/List;

.field public final synthetic f$1:Ljava/util/Set;


# direct methods
.method public synthetic constructor <init>(Ljava/util/List;Ljava/util/Set;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$$ExternalSyntheticLambda5;->f$0:Ljava/util/List;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$$ExternalSyntheticLambda5;->f$1:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$$ExternalSyntheticLambda5;->f$0:Ljava/util/List;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$$ExternalSyntheticLambda5;->f$1:Ljava/util/Set;

    check-cast p1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;

    invoke-static {v0, v1, p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->$r8$lambda$R0JhWQtpT3CPB1aMkFWZiZeennE(Ljava/util/List;Ljava/util/Set;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
