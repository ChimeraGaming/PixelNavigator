.class public final Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComFieldMemory;
.super Ljava/lang/Object;
.source "KingdomHeartsComFieldMemory.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static read(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JII)[B
    .locals 6

    .line 21
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-lt p4, v0, :cond_2

    if-gt p4, p3, :cond_2

    const-wide/32 v2, 0x2000020

    cmp-long v0, p1, v2

    if-ltz v0, :cond_2

    int-to-long v2, p4

    add-long/2addr v2, p1

    const-wide/32 v4, 0x2040000

    cmp-long v0, v2, v4

    if-lez v0, :cond_0

    goto :goto_0

    .line 22
    :cond_0
    const-wide/16 v2, 0x20

    sub-long v2, p1, v2

    const/16 v0, 0x20

    add-int/2addr p4, v0

    invoke-virtual {p0, v2, v3, p4}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object p0

    .line 23
    if-eqz p0, :cond_1

    array-length v2, p0

    if-lt v2, p4, :cond_1

    invoke-static {p1, p2, p0, p3}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComFieldMemory;->valid(J[BI)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-static {p0, v0, p4}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v1

    :cond_1
    return-object v1

    .line 21
    :cond_2
    :goto_0
    return-object v1
.end method

.method public static valid(J[BI)Z
    .locals 11

    .line 13
    const/4 v0, 0x0

    if-eqz p2, :cond_3

    array-length v1, p2

    const/16 v2, 0x20

    if-lt v1, v2, :cond_3

    if-lez p3, :cond_3

    const/16 v1, 0x100

    if-gt p3, v1, :cond_3

    const-wide/32 v1, 0x2000020

    cmp-long v1, p0, v1

    if-ltz v1, :cond_3

    const-wide/32 v1, 0x2040000

    cmp-long v3, p0, v1

    if-gez v3, :cond_3

    const-wide/16 v3, 0x1f

    and-long/2addr v3, p0

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-eqz v3, :cond_0

    goto :goto_1

    .line 14
    :cond_0
    invoke-static {p2, v0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComFieldMemory;->word([BI)J

    move-result-wide v3

    long-to-int v3, v3

    int-to-long v3, v3

    neg-long v3, v3

    add-int/lit8 p3, p3, 0x3f

    and-int/lit8 p3, p3, -0x20

    int-to-long v7, p3

    .line 15
    cmp-long p3, v3, v7

    const-wide/16 v9, 0x20

    if-eqz p3, :cond_1

    add-long/2addr v7, v9

    cmp-long p3, v3, v7

    if-eqz p3, :cond_1

    return v0

    .line 16
    :cond_1
    sub-long/2addr p0, v9

    add-long/2addr v3, p0

    .line 17
    cmp-long p3, v3, v1

    if-gtz p3, :cond_2

    const/4 p3, 0x4

    invoke-static {p2, p3}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComFieldMemory;->word([BI)J

    move-result-wide v1

    cmp-long p3, v1, v5

    if-nez p3, :cond_2

    const/16 p3, 0x8

    invoke-static {p2, p3}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComFieldMemory;->word([BI)J

    move-result-wide v1

    cmp-long p3, v1, v5

    if-nez p3, :cond_2

    .line 18
    const/16 p3, 0x10

    invoke-static {p2, p3}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComFieldMemory;->word([BI)J

    move-result-wide v1

    cmp-long p3, v1, v3

    if-nez p3, :cond_2

    const/16 p3, 0x18

    invoke-static {p2, p3}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComFieldMemory;->word([BI)J

    move-result-wide v1

    const-wide/32 v3, 0x81213dc

    cmp-long p3, v1, v3

    if-nez p3, :cond_2

    const/16 p3, 0x1c

    invoke-static {p2, p3}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComFieldMemory;->word([BI)J

    move-result-wide p2

    cmp-long p0, p2, p0

    if-nez p0, :cond_2

    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    nop

    .line 17
    :goto_0
    return v0

    .line 13
    :cond_3
    :goto_1
    return v0
.end method

.method private static word([BI)J
    .locals 7

    .line 10
    aget-byte v0, p0, p1

    int-to-long v0, v0

    const-wide/16 v2, 0xff

    and-long/2addr v0, v2

    add-int/lit8 v4, p1, 0x1

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x8

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    add-int/lit8 v4, p1, 0x2

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x10

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    int-to-long p0, p0

    and-long/2addr p0, v2

    const/16 v2, 0x18

    shl-long/2addr p0, v2

    or-long/2addr p0, v0

    return-wide p0
.end method
