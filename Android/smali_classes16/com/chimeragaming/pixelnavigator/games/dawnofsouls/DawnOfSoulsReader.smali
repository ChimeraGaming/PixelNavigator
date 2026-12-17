.class final Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;
.super Ljava/lang/Object;
.source "DawnOfSoulsReader.java"


# instance fields
.field private chosen:I

.field private final first:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;

.field private part:I

.field private final second:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;

.field private seenField:Z

.field volatile status:Ljava/lang/String;

.field title:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState$Selection;

.field private titleMode:Z

.field private final titles:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState;


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    const/4 v0, 0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->part:I

    .line 12
    const-string v0, "Waiting for Final Fantasy"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->status:Ljava/lang/String;

    .line 13
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;

    invoke-direct {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->first:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;

    invoke-direct {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->second:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState;

    invoke-direct {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->titles:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState;

    return-void
.end method


# virtual methods
.method isTitleSelectionActive()Z
    .locals 1

    .line 14
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->titleMode:Z

    return v0
.end method

.method readNative()Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;
    .locals 7

    .line 17
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->title:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState$Selection;

    .line 18
    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->titleMode:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    .line 19
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->titles:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState;->readNative()Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState$Selection;

    move-result-object v1

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->title:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState$Selection;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->titles:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState;->status:Ljava/lang/String;

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->status:Ljava/lang/String;

    .line 20
    const-string v1, "Not title selection"

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->status:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->title:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState$Selection;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->title:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState$Selection;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState$Selection;->id:I

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->chosen:I

    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->seenField:Z

    :cond_0
    return-object v0

    .line 21
    :cond_1
    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->titleMode:Z

    .line 24
    :cond_2
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->part:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-ne v1, v4, :cond_3

    .line 25
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->first:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->readNative()Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;

    move-result-object v1

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->first:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->status:Ljava/lang/String;

    iput-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->status:Ljava/lang/String;

    .line 26
    if-nez v1, :cond_4

    const-string v5, "Final Fantasy II"

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->status:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    iput v3, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->part:I

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->second:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->readNative()Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;

    move-result-object v1

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->second:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->status:Ljava/lang/String;

    iput-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->status:Ljava/lang/String;

    goto :goto_0

    .line 28
    :cond_3
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->second:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->readNative()Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;

    move-result-object v1

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->second:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->status:Ljava/lang/String;

    iput-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->status:Ljava/lang/String;

    .line 29
    if-nez v1, :cond_4

    const-string v5, "Final Fantasy I"

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->status:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->part:I

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->first:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->readNative()Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;

    move-result-object v1

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->first:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->status:Ljava/lang/String;

    iput-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->status:Ljava/lang/String;

    .line 31
    :cond_4
    :goto_0
    const-string v5, "Title Select"

    if-nez v1, :cond_6

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->status:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6

    .line 32
    iput-boolean v4, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->titleMode:Z

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->titles:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState;->readNative()Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState$Selection;

    move-result-object v1

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->title:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState$Selection;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->titles:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState;->status:Ljava/lang/String;

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->status:Ljava/lang/String;

    .line 33
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->title:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState$Selection;

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->title:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState$Selection;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState$Selection;->id:I

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->chosen:I

    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->seenField:Z

    .line 34
    :cond_5
    return-object v0

    .line 36
    :cond_6
    if-eqz v1, :cond_7

    iput-boolean v4, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->seenField:Z

    goto :goto_2

    .line 37
    :cond_7
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->seenField:Z

    if-nez v0, :cond_9

    const-string v0, "Different game"

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->status:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    const-string v0, "Connection interrupted"

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->status:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    .line 38
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState$Selection;

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->part:I

    if-ne v2, v3, :cond_8

    goto :goto_1

    :cond_8
    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->chosen:I

    :goto_1
    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState$Selection;-><init>(I)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->title:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState$Selection;

    iput-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->status:Ljava/lang/String;

    .line 40
    :cond_9
    :goto_2
    return-object v1
.end method

.method setFinalFantasy2DoorProbes(Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "[I>;)V"
        }
    .end annotation

    .line 15
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsReader;->second:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->setDoorProbes(Ljava/util/Map;)V

    return-void
.end method
