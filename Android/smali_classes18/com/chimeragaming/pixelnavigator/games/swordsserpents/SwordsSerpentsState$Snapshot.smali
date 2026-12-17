.class public final Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;
.super Ljava/lang/Object;
.source "SwordsSerpentsState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Snapshot"
.end annotation


# instance fields
.field public final battle:Z

.field public final enemyCount:I

.field public final enemyHp:[I

.field public final enemyType:I

.field public final experience:I

.field public final facing:I

.field public final frame:I

.field public final level:I

.field public final model:I

.field public final nativeRam:[B

.field public final palette:I

.field public final partyHp:[I

.field public final partyMaxHp:[I

.field public final players:I

.field public final poleProgress:I

.field public final rewardVisits:I

.field public final spinProgress:I

.field public final treasury:I

.field public final x:I

.field public final y:I


# direct methods
.method constructor <init>([BIIIIIZI)V
    .locals 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->nativeRam:[B

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->level:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->x:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->y:I

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->facing:I

    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->players:I

    iput-boolean p7, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->battle:Z

    iput p8, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->enemyCount:I

    const/16 p2, 0x84

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->u([BI)I

    move-result p2

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->enemyType:I

    const/16 p2, 0x52

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->u([BI)I

    move-result p2

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->model:I

    const/16 p2, 0x5d

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->u([BI)I

    move-result p2

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->palette:I

    const/16 p2, 0x51

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->u([BI)I

    move-result p2

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->frame:I

    const/16 p2, 0x9c

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->word([BI)I

    move-result p2

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->treasury:I

    const/16 p2, 0x9e

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->word([BI)I

    move-result p2

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->experience:I

    const/16 p2, 0x94

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->u([BI)I

    move-result p2

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->spinProgress:I

    const/16 p2, 0x95

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->u([BI)I

    move-result p2

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->rewardVisits:I

    const/16 p2, 0x96

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->u([BI)I

    move-result p2

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->poleProgress:I

    .line 15
    const/4 p2, 0x4

    new-array p3, p2, [I

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->partyHp:[I

    new-array p3, p2, [I

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->partyMaxHp:[I

    const/4 p3, 0x0

    move p4, p3

    :goto_0
    if-ge p4, p2, :cond_0

    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->partyHp:[I

    mul-int/lit8 p6, p4, 0x20

    add-int/lit16 v0, p6, 0x609

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->u([BI)I

    move-result v0

    aput v0, p5, p4

    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->partyMaxHp:[I

    add-int/lit16 p6, p6, 0x615

    invoke-static {p1, p6}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->u([BI)I

    move-result p6

    aput p6, p5, p4

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_0
    if-eqz p7, :cond_1

    goto :goto_1

    :cond_1
    move p8, p3

    :goto_1
    new-array p2, p8, [I

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->enemyHp:[I

    :goto_2
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->enemyHp:[I

    array-length p2, p2

    if-ge p3, p2, :cond_2

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->enemyHp:[I

    mul-int/lit8 p4, p3, 0x10

    add-int/lit16 p4, p4, 0x684

    invoke-static {p1, p4}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->u([BI)I

    move-result p4

    aput p4, p2, p3

    add-int/lit8 p3, p3, 0x1

    goto :goto_2

    .line 16
    :cond_2
    return-void
.end method


# virtual methods
.method public claimed(II)Z
    .locals 1

    .line 17
    const/16 v0, 0x2a9

    if-lt p1, v0, :cond_0

    const/16 v0, 0x2c8

    if-gt p1, v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->nativeRam:[B

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->u([BI)I

    move-result p1

    and-int/2addr p1, p2

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public flag(I)I
    .locals 1

    .line 18
    if-ltz p1, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->nativeRam:[B

    array-length v0, v0

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->nativeRam:[B

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->u([BI)I

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public owns(I)Z
    .locals 5

    .line 19
    const/4 v0, 0x0

    if-ltz p1, :cond_3

    const/16 v1, 0x3c

    if-le p1, v1, :cond_0

    goto :goto_2

    :cond_0
    move v1, v0

    :goto_0
    const/4 v2, 0x4

    if-ge v1, v2, :cond_3

    move v2, v0

    :goto_1
    const/4 v3, 0x6

    if-ge v2, v3, :cond_2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->nativeRam:[B

    mul-int/lit8 v4, v1, 0x20

    add-int/lit16 v4, v4, 0x60c

    add-int/2addr v4, v2

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState;->u([BI)I

    move-result v3

    and-int/lit8 v3, v3, 0x7f

    if-ne v3, p1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    :goto_2
    return v0
.end method
