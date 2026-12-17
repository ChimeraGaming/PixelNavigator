.class public final synthetic Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;

.field public final synthetic f$1:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;


# direct methods
.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$$ExternalSyntheticLambda4;->f$0:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$$ExternalSyntheticLambda4;->f$1:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$$ExternalSyntheticLambda4;->f$0:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$$ExternalSyntheticLambda4;->f$1:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;

    check-cast p1, Ljava/util/Map$Entry;

    invoke-static {v0, v1, p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->$r8$lambda$Dv5gAmfBhDwe_l0D6iRwsJjE1So(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$OamEntry;Ljava/util/Map$Entry;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
