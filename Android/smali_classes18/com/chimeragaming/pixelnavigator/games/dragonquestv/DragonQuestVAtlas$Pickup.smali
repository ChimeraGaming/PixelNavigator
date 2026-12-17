.class final Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas$Pickup;
.super Ljava/lang/Object;
.source "DragonQuestVAtlas.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Pickup"
.end annotation


# instance fields
.field final color:I

.field final flag:I

.field final label:Ljava/lang/String;

.field final x:F

.field final y:F

.field final z:F


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups$Pickup;Ljava/lang/String;I)V
    .locals 1

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups$Pickup;->flag:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas$Pickup;->flag:I

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups$Pickup;->x:F

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas$Pickup;->x:F

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups$Pickup;->y:F

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas$Pickup;->y:F

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups$Pickup;->z:F

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas$Pickup;->z:F

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas$Pickup;->label:Ljava/lang/String;

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas$Pickup;->color:I

    return-void
.end method
