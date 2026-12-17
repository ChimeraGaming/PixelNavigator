.class public final Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents$Event;
.super Ljava/lang/Object;
.source "MightMagicEvents.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Event"
.end annotation


# instance fields
.field public final encounter:Z

.field public final facings:I

.field public final level:I

.field public final prompts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final x:I

.field public final y:I


# direct methods
.method constructor <init>(IIIZILjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIIZI",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents$Event;->level:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents$Event;->x:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents$Event;->y:I

    iput-boolean p4, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents$Event;->encounter:Z

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents$Event;->facings:I

    invoke-static {p6}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents$Event;->prompts:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public available(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;)Z
    .locals 2

    .line 8
    if-eqz p1, :cond_0

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->level:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents$Event;->level:I

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents$Event;->x:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents$Event;->y:I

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

.method public detail()Ljava/lang/String;
    .locals 5

    .line 10
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents$Event;->prompts:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const-string v3, "\n\n"

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-lez v4, :cond_0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_1
    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents$Event;->encounter:Z

    if-eqz v1, :cond_3

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_2

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_2
    const-string v1, "An encounter can start here."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_4

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_4
    const-string v1, "Availability and dialogue can change with your party and progress."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public title()Ljava/lang/String;
    .locals 1

    .line 9
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicEvents$Event;->encounter:Z

    if-eqz v0, :cond_0

    const-string v0, "Encounter"

    goto :goto_0

    :cond_0
    const-string v0, "Information"

    :goto_0
    return-object v0
.end method
