.class public final Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards$Reward;
.super Ljava/lang/Object;
.source "MightMagicRewards.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Reward"
.end annotation


# instance fields
.field final cellClaim:Z

.field public final item:I

.field public final level:I

.field public final name:Ljava/lang/String;

.field public final x:I

.field public final y:I


# direct methods
.method constructor <init>(IIIILjava/lang/String;Z)V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards$Reward;->level:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards$Reward;->x:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards$Reward;->y:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards$Reward;->item:I

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards$Reward;->name:Ljava/lang/String;

    iput-boolean p6, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards$Reward;->cellClaim:Z

    return-void
.end method


# virtual methods
.method public available(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;)Z
    .locals 2

    .line 8
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->level:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards$Reward;->level:I

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards$Reward;->x:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards$Reward;->y:I

    invoke-virtual {p1, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->eventAvailable(II)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->hasBackpackSpace()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method remaining(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;)Z
    .locals 2

    .line 9
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->level:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards$Reward;->level:I

    if-ne v0, v1, :cond_1

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards$Reward;->cellClaim:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards$Reward;->x:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards$Reward;->y:I

    invoke-virtual {p1, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->eventAvailable(II)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicRewards$Reward;->item:I

    invoke-virtual {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->owns(I)Z

    move-result p1

    if-nez p1, :cond_1

    :goto_0
    const/4 p1, 0x1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_1
    return p1
.end method
