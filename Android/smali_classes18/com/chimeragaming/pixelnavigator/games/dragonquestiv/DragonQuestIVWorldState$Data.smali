.class public final Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVWorldState$Data;
.super Ljava/lang/Object;
.source "DragonQuestIVWorldState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVWorldState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Data"
.end annotation


# instance fields
.field public final camera:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Camera;

.field public final heading:I

.field public final key:Ljava/lang/String;

.field public final player:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;

.field public final scriptId:I

.field public final x:I

.field public final y:I

.field public final z:I


# direct methods
.method constructor <init>(ILcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Camera;)V
    .locals 2

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVWorldState$Data;->scriptId:I

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "world:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVWorldState$Data;->key:Ljava/lang/String;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVWorldState$Data;->player:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVWorldState$Data;->camera:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Camera;

    iget p1, p2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->x:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVWorldState$Data;->x:I

    iget p1, p2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->y:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVWorldState$Data;->y:I

    iget p1, p2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->z:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVWorldState$Data;->z:I

    iget p1, p3, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Camera;->heading:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVWorldState$Data;->heading:I

    .line 40
    return-void
.end method
