.class public final Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;
.super Ljava/lang/Object;
.source "BardsTaleEvents.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Event"
.end annotation


# instance fields
.field public final code:Ljava/lang/String;

.field public final destinationLevel:I

.field public final destinationX:I

.field public final destinationY:I

.field public final kind:Ljava/lang/String;

.field public final level:I

.field public final name:Ljava/lang/String;

.field public final type:I

.field public final x:I

.field public final y:I


# direct methods
.method constructor <init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;->level:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;->x:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;->y:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;->type:I

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;->kind:Ljava/lang/String;

    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;->name:Ljava/lang/String;

    iput-object p7, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;->code:Ljava/lang/String;

    iput p8, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;->destinationLevel:I

    iput p9, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;->destinationX:I

    iput p10, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;->destinationY:I

    return-void
.end method


# virtual methods
.method public available(Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;)Z
    .locals 3

    .line 8
    if-eqz p1, :cond_0

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->level:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;->level:I

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;->x:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;->y:I

    const/4 v2, 0x4

    invoke-virtual {p1, v2, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->cell(III)I

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public description()Ljava/lang/String;
    .locals 4

    .line 9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "At "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;->x:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;->y:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;->kind:Ljava/lang/String;

    const-string v3, "encounter"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v3, "\n\n"

    if-eqz v2, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;->name:Ljava/lang/String;

    const-string v2, "Encounter tile"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "Triggers an encounter. Enemies can vary."

    goto :goto_0

    :cond_0
    const-string v1, "Triggers a fixed encounter."

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;->type:I

    and-int/lit16 v1, v1, 0x80

    if-eqz v1, :cond_1

    const-string v1, "\n\nCan return when you re-enter this maze."

    goto :goto_1

    :cond_1
    const-string v1, ""

    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\n\nArrive at "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;->destinationX:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;->destinationY:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;->level:I

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;->destinationLevel:I

    if-ne v1, v2, :cond_3

    const-string v1, " in this maze."

    goto :goto_2

    :cond_3
    const-string v1, " in another area."

    :goto_2
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleEvents$Event;->kind:Ljava/lang/String;

    const-string v2, "stairs"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const-string v1, "Use these stairs in the game."

    goto :goto_1

    :cond_4
    const-string v1, "Enter this tile in the game."

    goto :goto_1
.end method
