.class public final Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;
.super Ljava/lang/Object;
.source "MightMagicState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Snapshot"
.end annotation


# instance fields
.field public final battle:Z

.field public encounter:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle;

.field public final facing:I

.field public final frameDrawn:Z

.field public final layers:[B

.field public final level:I

.field final materials:[B

.field public final nativeFacing:I

.field public final party:I

.field final records:[B

.field final roster:[B

.field public final x:I

.field public final y:I


# direct methods
.method constructor <init>(IIIII[B[B[B[BZ)V
    .locals 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->frameDrawn:Z

    .line 11
    iput-boolean p10, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->battle:Z

    iput-object p7, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->roster:[B

    iput-object p8, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->records:[B

    iput-object p9, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->materials:[B

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->level:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->x:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->y:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->nativeFacing:I

    const/4 p1, 0x0

    const/4 p2, 0x2

    const/4 p3, 0x3

    filled-new-array {p3, p1, p2, v0}, [I

    move-result-object p1

    aget p1, p1, p4

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->facing:I

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->party:I

    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->layers:[B

    return-void
.end method


# virtual methods
.method public boundaryKind(III)I
    .locals 1

    .line 17
    rsub-int/lit8 p2, p2, 0xf

    mul-int/lit8 p2, p2, 0x10

    add-int/2addr p2, p1

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->layers:[B

    aget-byte p1, p1, p2

    and-int/lit16 p1, p1, 0xff

    mul-int/lit8 p3, p3, 0x2

    rsub-int/lit8 v0, p3, 0x6

    shr-int/2addr p1, v0

    and-int/lit8 p1, p1, 0x3

    const/4 v0, 0x1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->layers:[B

    add-int/lit16 p2, p2, 0x100

    aget-byte p1, p1, p2

    const/16 p2, 0x40

    shr-int/2addr p2, p3

    and-int/2addr p1, p2

    if-nez p1, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->materials:[B

    sub-int/2addr p1, v0

    aget-byte p1, p2, p1

    and-int/lit16 p1, p1, 0xff

    add-int/2addr v0, p1

    :cond_1
    :goto_0
    return v0
.end method

.method public cell(III)I
    .locals 5

    .line 19
    const/4 v0, 0x0

    if-nez p1, :cond_4

    if-ltz p2, :cond_4

    const/16 p1, 0xf

    if-gt p2, p1, :cond_4

    if-ltz p3, :cond_4

    if-le p3, p1, :cond_0

    goto :goto_1

    :cond_0
    sub-int/2addr p1, p3

    mul-int/lit8 p1, p1, 0x10

    add-int/2addr p1, p2

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->layers:[B

    aget-byte p2, p2, p1

    and-int/lit16 p2, p2, 0xff

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->layers:[B

    add-int/lit16 p1, p1, 0x100

    aget-byte p1, p3, p1

    and-int/lit16 p1, p1, 0xff

    const/16 p3, 0x8

    const/4 v1, 0x1

    const/4 v2, 0x4

    const/4 v3, 0x2

    filled-new-array {p3, v1, v2, v3}, [I

    move-result-object p3

    move v1, v0

    :goto_0
    if-ge v0, v2, :cond_3

    mul-int/lit8 v3, v0, 0x2

    rsub-int/lit8 v4, v3, 0x6

    shr-int v4, p2, v4

    and-int/lit8 v4, v4, 0x3

    if-nez v4, :cond_1

    const/16 v4, 0x40

    shr-int v3, v4, v3

    and-int/2addr v3, p1

    if-eqz v3, :cond_2

    :cond_1
    aget v3, p3, v0

    or-int/2addr v1, v3

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    return v1

    :cond_4
    :goto_1
    return v0
.end method

.method public doorLocked(III)Z
    .locals 2

    .line 18
    invoke-virtual {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->boundaryKind(III)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->layers:[B

    rsub-int/lit8 p2, p2, 0xf

    mul-int/lit8 p2, p2, 0x10

    add-int/lit16 p2, p2, 0x100

    add-int/2addr p2, p1

    aget-byte p1, v0, p2

    const/16 p2, 0x40

    mul-int/2addr p3, v1

    shr-int/2addr p2, p3

    and-int/2addr p1, p2

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public eventAvailable(II)Z
    .locals 1

    .line 16
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->layers:[B

    mul-int/lit8 p2, p2, 0x10

    add-int/lit16 p2, p2, 0x100

    add-int/2addr p2, p1

    aget-byte p1, v0, p2

    and-int/lit16 p1, p1, 0x80

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public hasBackpackSpace()Z
    .locals 5

    .line 15
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->party:I

    if-ge v1, v2, :cond_2

    const/4 v2, 0x6

    :goto_1
    const/16 v3, 0xc

    if-ge v2, v3, :cond_1

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->records:[B

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->roster:[B

    aget-byte v4, v4, v1

    and-int/lit16 v4, v4, 0xff

    mul-int/lit16 v4, v4, 0x80

    add-int/lit8 v4, v4, 0x31

    add-int/2addr v4, v2

    aget-byte v3, v3, v4

    if-nez v3, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return v0
.end method

.method public name()Ljava/lang/String;
    .locals 2

    .line 12
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState;->NAMES:[Ljava/lang/String;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->level:I

    add-int/lit8 v1, v1, -0x1

    aget-object v0, v0, v1

    return-object v0
.end method

.method public owns(I)Z
    .locals 5

    .line 14
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->party:I

    if-ge v1, v2, :cond_2

    move v2, v0

    :goto_1
    const/16 v3, 0xc

    if-ge v2, v3, :cond_1

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->records:[B

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->roster:[B

    aget-byte v4, v4, v1

    and-int/lit16 v4, v4, 0xff

    mul-int/lit16 v4, v4, 0x80

    add-int/lit8 v4, v4, 0x31

    add-int/2addr v4, v2

    aget-byte v3, v3, v4

    and-int/lit16 v3, v3, 0xff

    if-ne v3, p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return v0
.end method

.method public resource(II)J
    .locals 6

    .line 13
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->roster:[B

    const/4 v1, 0x0

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    mul-int/lit16 v0, v0, 0x80

    add-int/2addr v0, p1

    const-wide/16 v2, 0x0

    :goto_0
    if-ge v1, p2, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->records:[B

    add-int v4, v0, v1

    aget-byte p1, p1, v4

    and-int/lit16 p1, p1, 0xff

    int-to-long v4, p1

    mul-int/lit8 p1, v1, 0x8

    shl-long/2addr v4, p1

    or-long/2addr v2, v4

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-wide v2
.end method
