.class public interface abstract Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Models;
.super Ljava/lang/Object;
.source "DragonQuestVActors.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Models"
.end annotation


# virtual methods
.method public abstract model(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public select(Ljava/lang/String;ILcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Memory;)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Selection;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 10
    new-instance p2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Selection;

    invoke-interface {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Models;->model(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;

    move-result-object p1

    const/4 p3, 0x0

    new-array v0, p3, [I

    new-array p3, p3, [[B

    invoke-direct {p2, p1, v0, p3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Selection;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;[I[[B)V

    return-object p2
.end method
