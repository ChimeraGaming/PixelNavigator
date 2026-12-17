.class public final synthetic Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;


# direct methods
.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$$ExternalSyntheticLambda0;->f$0:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$$ExternalSyntheticLambda0;->f$0:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;

    check-cast p1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->$r8$lambda$OroPLLzeJr7rHIG_XwDwWFYW4Ow(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
