.class public final synthetic Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;


# direct methods
.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$$ExternalSyntheticLambda0;->f$0:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$$ExternalSyntheticLambda0;->f$0:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;

    check-cast p1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->$r8$lambda$rFEeE4s4bMd4cBGBPfOkuuO-AtU(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
