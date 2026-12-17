.class public final synthetic Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Memory;


# instance fields
.field public final synthetic f$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;


# direct methods
.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda1;->f$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;

    return-void
.end method


# virtual methods
.method public final readMany([I[I)[[B
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda1;->f$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;

    invoke-virtual {v0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->readMany([I[I)[[B

    move-result-object p1

    return-object p1
.end method
