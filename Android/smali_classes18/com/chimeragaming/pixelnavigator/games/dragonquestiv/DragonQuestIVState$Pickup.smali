.class public final Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Pickup;
.super Ljava/lang/Object;
.source "DragonQuestIVState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Pickup"
.end annotation


# instance fields
.field public final flag:I

.field public final item:I

.field public final kind:I

.field public final slot:I

.field public final type:I

.field public final x:I

.field public final y:I

.field public final z:I


# direct methods
.method constructor <init>(IIIIIIII)V
    .locals 0

    .line 183
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Pickup;->slot:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Pickup;->flag:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Pickup;->item:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Pickup;->kind:I

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Pickup;->type:I

    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Pickup;->x:I

    iput p7, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Pickup;->y:I

    iput p8, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Pickup;->z:I

    return-void
.end method


# virtual methods
.method public label()Ljava/lang/String;
    .locals 2

    .line 184
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Pickup;->kind:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Pickup;->item:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " gold"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Pickup;->kind:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1

    const-string v0, "Chest"

    goto :goto_0

    :cond_1
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Pickup;->item:I

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVItemNames;->label(I)Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method
