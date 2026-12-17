.class public final synthetic Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    check-cast p1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->$r8$lambda$D8iwU9HujpgTRJqfgoqf0RlclzY(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method
