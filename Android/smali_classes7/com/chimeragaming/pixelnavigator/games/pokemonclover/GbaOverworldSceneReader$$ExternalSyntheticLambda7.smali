.class public final synthetic Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Ljava/util/Set;

.field public final synthetic f$1:Ljava/lang/Integer;

.field public final synthetic f$2:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;


# direct methods
.method public synthetic constructor <init>(Ljava/util/Set;Ljava/lang/Integer;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$$ExternalSyntheticLambda7;->f$0:Ljava/util/Set;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$$ExternalSyntheticLambda7;->f$1:Ljava/lang/Integer;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$$ExternalSyntheticLambda7;->f$2:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$$ExternalSyntheticLambda7;->f$0:Ljava/util/Set;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$$ExternalSyntheticLambda7;->f$1:Ljava/lang/Integer;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$$ExternalSyntheticLambda7;->f$2:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    check-cast p1, Ljava/util/Map$Entry;

    invoke-static {v0, v1, v2, p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->$r8$lambda$A7KjDA9qABQ4svz48Z3xNZOgOiw(Ljava/util/Set;Ljava/lang/Integer;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;Ljava/util/Map$Entry;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
