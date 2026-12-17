.class public final Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicStairs$Stair;
.super Ljava/lang/Object;
.source "MightMagicStairs.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicStairs;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Stair"
.end annotation


# instance fields
.field public final destLevel:I

.field public final destX:I

.field public final destY:I

.field public final ladder:Z

.field public final level:I

.field public final requiredItem:I

.field public final up:Z

.field public final x:I

.field public final y:I


# direct methods
.method constructor <init>(IIIIIIZZI)V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicStairs$Stair;->level:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicStairs$Stair;->x:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicStairs$Stair;->y:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicStairs$Stair;->destLevel:I

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicStairs$Stair;->destX:I

    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicStairs$Stair;->destY:I

    iput-boolean p7, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicStairs$Stair;->up:Z

    iput-boolean p8, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicStairs$Stair;->ladder:Z

    iput p9, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicStairs$Stair;->requiredItem:I

    return-void
.end method


# virtual methods
.method public detail()Ljava/lang/String;
    .locals 3

    .line 11
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "To "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->NAMES:[Ljava/lang/String;

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicStairs$Stair;->destLevel:I

    add-int/lit8 v2, v2, -0x1

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicStairs$Stair;->destX:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicStairs$Stair;->destY:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicStairs$Stair;->requiredItem:I

    const/16 v2, 0xe8

    if-ne v1, v2, :cond_0

    const-string v1, "\n\nRequires the RUBY WHISTLE and the stair option in the game\'s dialogue."

    goto :goto_0

    :cond_0
    const-string v1, ""

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n\nUse this entrance in the game."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public title()Ljava/lang/String;
    .locals 2

    .line 10
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicStairs$Stair;->ladder:Z

    if-eqz v1, :cond_0

    const-string v1, "Ladder"

    goto :goto_0

    :cond_0
    const-string v1, "Stairs"

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicStairs$Stair;->up:Z

    if-eqz v1, :cond_1

    const-string v1, " up"

    goto :goto_1

    :cond_1
    const-string v1, " down"

    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public usable(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;)Z
    .locals 1

    .line 9
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicStairs$Stair;->visible(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicStairs$Stair;->requiredItem:I

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicStairs$Stair;->requiredItem:I

    invoke-virtual {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->owns(I)Z

    move-result p1

    if-eqz p1, :cond_1

    :cond_0
    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public visible(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;)Z
    .locals 2

    .line 8
    if-eqz p1, :cond_0

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->level:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicStairs$Stair;->level:I

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicStairs$Stair;->x:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicStairs$Stair;->y:I

    invoke-virtual {p1, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->eventAvailable(II)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
