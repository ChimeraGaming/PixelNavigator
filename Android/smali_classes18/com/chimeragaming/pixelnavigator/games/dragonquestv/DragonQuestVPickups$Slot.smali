.class final Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups$Slot;
.super Ljava/lang/Object;
.source "DragonQuestVPickups.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Slot"
.end annotation


# instance fields
.field final index:I

.field final slot:I

.field final source:I


# direct methods
.method constructor <init>(III)V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups$Slot;->slot:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups$Slot;->source:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups$Slot;->index:I

    return-void
.end method
