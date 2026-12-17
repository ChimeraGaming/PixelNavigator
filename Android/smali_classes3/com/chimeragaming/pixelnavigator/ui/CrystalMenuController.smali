.class public final Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;
.super Ljava/lang/Object;
.source "CrystalMenuController.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# instance fields
.field private final input:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;

.field private mode:Ljava/lang/String;

.field private opened:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    const-string v0, "Bag"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->mode:Ljava/lang/String;

    .line 11
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;

    invoke-direct {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->input:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;

    return-void
.end method

.method private button(I)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 13
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->input:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->tilemap()[B

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->input:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;

    invoke-virtual {v1, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->press(I)V

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    const-wide/32 v3, 0x1dcd6500

    add-long/2addr v1, v3

    :cond_0
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->input:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->tilemap()[B

    move-result-object p1

    invoke-static {v0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-nez v3, :cond_1

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->kind([B)I

    move-result p1

    const/4 v3, -0x1

    if-eq p1, v3, :cond_1

    return-void

    :cond_1
    const-wide/16 v3, 0xc

    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    cmp-long p1, v3, v1

    if-ltz p1, :cond_0

    return-void
.end method

.method private choose(II)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 16
    if-ltz p1, :cond_7

    const/16 v0, 0x12

    if-ge p1, v0, :cond_7

    .line 17
    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0xc

    if-ge v0, v1, :cond_6

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->input:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->tilemap()[B

    move-result-object v1

    invoke-static {v1, p2}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->cursorRow([BI)I

    move-result v1

    if-gez v1, :cond_2

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    const-wide/32 v3, 0x2faf0800

    add-long/2addr v1, v3

    :cond_0
    const-wide/16 v3, 0xc

    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->input:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->tilemap()[B

    move-result-object v3

    invoke-static {v3, p2}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->cursorRow([BI)I

    move-result v3

    if-gez v3, :cond_1

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    cmp-long v4, v4, v1

    if-ltz v4, :cond_0

    :cond_1
    move v1, v3

    :cond_2
    const/4 v2, 0x1

    if-ne v1, p1, :cond_3

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->button(I)V

    return-void

    :cond_3
    if-ltz v1, :cond_5

    sub-int v3, v1, p1

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    and-int/2addr v2, v3

    if-nez v2, :cond_5

    if-ge v1, p1, :cond_4

    const/16 v1, 0x80

    goto :goto_1

    :cond_4
    const/16 v1, 0x40

    :goto_1
    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->button(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_5
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Game menu cursor is changing"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 18
    :cond_6
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Game menu did not select the requested row"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 16
    :cond_7
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "That option is absent from the game menu"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static column([BLjava/lang/String;)I
    .locals 9

    .line 20
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->row([BLjava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    if-gez v0, :cond_0

    return v1

    :cond_0
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    add-int/2addr v4, v3

    const/16 v5, 0x14

    if-gt v4, v5, :cond_4

    const/4 v4, 0x1

    move v6, v2

    :goto_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v7

    if-ge v6, v7, :cond_2

    mul-int/lit8 v7, v0, 0x14

    add-int/2addr v7, v3

    add-int/2addr v7, v6

    aget-byte v7, p0, v7

    and-int/lit16 v7, v7, 0xff

    invoke-virtual {p1, v6}, Ljava/lang/String;->charAt(I)C

    move-result v8

    add-int/lit16 v8, v8, 0x80

    add-int/lit8 v8, v8, -0x41

    if-eq v7, v8, :cond_1

    move v4, v2

    :cond_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_2
    if-eqz v4, :cond_3

    return v3

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    return v1
.end method

.method private static cursorRow([BI)I
    .locals 8

    .line 14
    const/16 v0, 0xed

    const/16 v1, 0xec

    filled-new-array {v0, v1}, [I

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x2

    if-ge v2, v3, :cond_3

    aget v3, v0, v2

    move v4, v1

    :goto_1
    const/16 v5, 0x12

    if-ge v4, v5, :cond_2

    add-int/lit8 v5, p1, -0x1

    invoke-static {v1, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    :goto_2
    add-int/lit8 v6, p1, 0x1

    const/16 v7, 0x13

    invoke-static {v7, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    if-gt v5, v6, :cond_1

    mul-int/lit8 v6, v4, 0x14

    add-int/2addr v6, v5

    aget-byte v6, p0, v6

    and-int/lit16 v6, v6, 0xff

    if-ne v6, v3, :cond_0

    return v4

    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    const/4 p0, -0x1

    return p0
.end method

.method private option(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 21
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->input:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->tilemap()[B

    move-result-object v0

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->column([BLjava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_0

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->row([BLjava/lang/String;)I

    move-result p1

    add-int/lit8 v1, v1, -0x1

    invoke-direct {p0, p1, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->choose(II)V

    return-void

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "That option is absent from the game menu"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private waitFor(I)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 12
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    const-wide/32 v2, 0x77359400

    add-long/2addr v0, v2

    :goto_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->input:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->currentKind()I

    move-result v2

    if-ne v2, p1, :cond_0

    return v2

    :cond_0
    const-wide/16 v2, 0xc

    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    cmp-long v2, v2, v0

    if-gez v2, :cond_1

    goto :goto_0

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Waiting for the requested game menu"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public adopt(Ljava/lang/String;)V
    .locals 0

    .line 34
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->mode:Ljava/lang/String;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->opened:Z

    return-void
.end method

.method public close()V
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->input:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->close()V

    return-void
.end method

.method public frame()Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 33
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->input:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->frame()Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;

    move-result-object v0

    return-object v0
.end method

.method public open(Ljava/lang/String;I)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 23
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->mode:Ljava/lang/String;

    const-string v0, "Bag"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v0, 0x3

    const/4 v1, 0x2

    if-eqz p1, :cond_0

    move p1, v1

    goto :goto_0

    :cond_0
    move p1, v0

    :goto_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->input:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->currentKind()I

    move-result v2

    .line 24
    const/4 v3, 0x0

    move v4, v3

    :goto_1
    const/4 v5, 0x1

    if-eq v2, p1, :cond_3

    if-eq v2, v5, :cond_3

    if-eqz v2, :cond_3

    .line 25
    const/4 v5, 0x6

    if-ge v4, v5, :cond_2

    const/4 v5, -0x1

    if-ne v2, v5, :cond_1

    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->opened:Z

    if-eqz v2, :cond_2

    .line 26
    :cond_1
    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->button(I)V

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->input:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->currentKind()I

    move-result v2

    .line 24
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 25
    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Close the current game dialog to open this menu"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 28
    :cond_3
    if-nez v2, :cond_4

    const/16 v2, 0x8

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->button(I)V

    invoke-direct {p0, v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->waitFor(I)I

    move-result v2

    .line 29
    :cond_4
    if-ne v2, v5, :cond_6

    if-ne p1, v1, :cond_5

    const-string v2, "PACK"

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->option(Ljava/lang/String;)V

    goto :goto_2

    :cond_5
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->input:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->tilemap()[B

    move-result-object v2

    const-string v4, "MON"

    invoke-static {v2, v4}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->row([BLjava/lang/String;)I

    move-result v2

    const/16 v4, 0xb

    invoke-direct {p0, v2, v4}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->choose(II)V

    :goto_2
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->waitFor(I)I

    .line 30
    :cond_6
    iput-boolean v5, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->opened:Z

    .line 31
    if-ltz p2, :cond_7

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->input:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->partyCount()I

    move-result v2

    if-ge p2, v2, :cond_7

    if-ne p1, v0, :cond_7

    mul-int/2addr p2, v1

    add-int/2addr p2, v5

    invoke-direct {p0, p2, v3}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->choose(II)V

    const/4 p1, 0x5

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->waitFor(I)I

    const-string p1, "STATS"

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->option(Ljava/lang/String;)V

    const/4 p1, 0x4

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->waitFor(I)I

    .line 32
    :cond_7
    return-void
.end method

.method public selectMove(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 49
    if-ltz p1, :cond_0

    const/4 v0, 0x3

    if-gt p1, v0, :cond_0

    mul-int/lit8 p1, p1, 0x2

    add-int/2addr p1, v0

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->choose(II)V

    return-void

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public swipe(I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 35
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->opened:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->mode:Ljava/lang/String;

    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->open(Ljava/lang/String;I)V

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->input:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->currentKind()I

    move-result v0

    if-eqz v0, :cond_1

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->button(I)V

    return-void

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Open a game menu before changing pages"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public tap(II)V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 37
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->opened:Z

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->input:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->currentKind()I

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->mode:Ljava/lang/String;

    invoke-virtual {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->open(Ljava/lang/String;I)V

    .line 38
    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->input:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->tilemap()[B

    move-result-object v0

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->kind([B)I

    move-result v2

    .line 39
    const/4 v3, 0x4

    const/16 v4, 0x20

    const/16 v5, 0x50

    const/16 v6, 0x10

    const/16 v7, 0x8

    const/4 v8, 0x3

    const/4 v9, 0x2

    const/4 v10, 0x0

    const/4 v11, 0x1

    if-ne v2, v3, :cond_b

    const/16 v1, 0x38

    if-ge p1, v1, :cond_2

    if-ge p2, v1, :cond_2

    invoke-direct {p0, v9}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->button(I)V

    return-void

    :cond_2
    const/16 v2, 0x28

    if-lt p2, v2, :cond_8

    if-ge p2, v1, :cond_8

    const/16 p2, 0x68

    if-ge p1, p2, :cond_3

    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->button(I)V

    return-void

    :cond_3
    const/16 v1, 0x98

    if-lt p1, v1, :cond_4

    invoke-direct {p0, v6}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->button(I)V

    return-void

    :cond_4
    sub-int/2addr p1, p2

    div-int/2addr p1, v6

    invoke-static {v9, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v10, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    move p2, v10

    move v1, p2

    :goto_0
    if-ge p2, v8, :cond_6

    mul-int/lit8 v2, p2, 0x2

    add-int/lit8 v2, v2, 0x71

    aget-byte v2, v0, v2

    and-int/lit16 v2, v2, 0xff

    const/16 v3, 0x3a

    if-ne v2, v3, :cond_5

    move v1, p2

    :cond_5
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_6
    :goto_1
    sub-int p2, p1, v1

    add-int/2addr p2, v8

    rem-int/2addr p2, v8

    if-ge v10, p2, :cond_7

    invoke-direct {p0, v6}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->button(I)V

    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    :cond_7
    return-void

    .line 40
    :cond_8
    const/16 p1, 0x40

    const/4 v1, 0x5

    if-lt p2, p1, :cond_9

    const/16 p1, 0x48

    if-ge p2, p1, :cond_9

    const-string p1, "ITEM"

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->row([BLjava/lang/String;)I

    move-result v2

    if-ne v2, v7, :cond_9

    invoke-direct {p0, v9}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->button(I)V

    invoke-direct {p0, v8}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->waitFor(I)I

    invoke-direct {p0, v11}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->button(I)V

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->waitFor(I)I

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->option(Ljava/lang/String;)V

    return-void

    .line 41
    :cond_9
    if-lt p2, v5, :cond_a

    const-string p1, "MOVE"

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput;->row([BLjava/lang/String;)I

    move-result p2

    const/16 v0, 0xa

    if-ne p2, v0, :cond_a

    invoke-direct {p0, v9}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->button(I)V

    invoke-direct {p0, v8}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->waitFor(I)I

    invoke-direct {p0, v11}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->button(I)V

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->waitFor(I)I

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->option(Ljava/lang/String;)V

    return-void

    :cond_a
    invoke-direct {p0, v11}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->button(I)V

    return-void

    .line 42
    :cond_b
    if-ne v2, v9, :cond_d

    if-ge p2, v7, :cond_d

    if-ge p1, v5, :cond_c

    goto :goto_2

    :cond_c
    move v4, v6

    :goto_2
    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->button(I)V

    return-void

    .line 43
    :cond_d
    if-ne v2, v8, :cond_e

    move v1, v10

    goto :goto_3

    :cond_e
    if-ne v2, v9, :cond_f

    const/4 v1, 0x7

    .line 44
    :cond_f
    :goto_3
    if-gez v1, :cond_12

    const/16 v2, 0x3e8

    move v3, v10

    :goto_4
    const/16 v4, 0x12

    if-ge v3, v4, :cond_12

    move v4, v10

    :goto_5
    const/16 v5, 0x14

    if-ge v4, v5, :cond_11

    mul-int/lit8 v5, v3, 0x14

    add-int/2addr v5, v4

    aget-byte v5, v0, v5

    and-int/lit16 v5, v5, 0xff

    const/16 v6, 0xed

    if-ne v5, v6, :cond_10

    mul-int/lit8 v5, v4, 0x8

    sub-int/2addr v5, p1

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    if-ge v5, v2, :cond_10

    move v1, v4

    move v2, v5

    :cond_10
    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    :cond_11
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    .line 45
    :cond_12
    if-gez v1, :cond_13

    invoke-direct {p0, v11}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->button(I)V

    return-void

    .line 46
    :cond_13
    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->cursorRow([BI)I

    move-result p1

    const/16 v0, 0x11

    div-int/2addr p2, v7

    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    invoke-static {v10, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    sub-int/2addr p1, p2

    and-int/2addr p1, v11

    if-eqz p1, :cond_14

    add-int/lit8 p2, p2, -0x1

    .line 47
    :cond_14
    invoke-direct {p0, p2, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->choose(II)V

    .line 48
    return-void
.end method
