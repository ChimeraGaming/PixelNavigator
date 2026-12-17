.class public final Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector;
.super Ljava/lang/Object;
.source "TreJohtoNativeMenuDetector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;
    }
.end annotation


# static fields
.field public static final BAG_CALLBACK:J = 0x81f7311L

.field private static final MAIN:J = 0x30032e0L


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static callback2(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)J
    .locals 8

    .line 16
    const-wide/16 v0, 0x0

    if-nez p0, :cond_0

    return-wide v0

    .line 17
    :cond_0
    const-wide/32 v2, 0x30032e0

    const/16 v4, 0x38

    invoke-virtual {p0, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object p0

    .line 18
    if-eqz p0, :cond_2

    array-length v2, p0

    const/16 v3, 0x8

    if-ge v2, v3, :cond_1

    goto :goto_0

    .line 19
    :cond_1
    const/4 v0, 0x4

    aget-byte v0, p0, v0

    int-to-long v0, v0

    const-wide/16 v4, 0xff

    and-long/2addr v0, v4

    const/4 v2, 0x5

    aget-byte v2, p0, v2

    int-to-long v6, v2

    and-long/2addr v6, v4

    shl-long v2, v6, v3

    or-long/2addr v0, v2

    const/4 v2, 0x6

    aget-byte v2, p0, v2

    int-to-long v2, v2

    and-long/2addr v2, v4

    const/16 v6, 0x10

    shl-long/2addr v2, v6

    or-long/2addr v0, v2

    const/4 v2, 0x7

    aget-byte p0, p0, v2

    int-to-long v2, p0

    and-long/2addr v2, v4

    const/16 p0, 0x18

    shl-long/2addr v2, p0

    or-long/2addr v0, v2

    return-wide v0

    .line 18
    :cond_2
    :goto_0
    return-wide v0
.end method

.method public static detect(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;
    .locals 2

    .line 30
    const-wide/16 v0, 0x0

    invoke-static {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector;->detect(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;J)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    move-result-object p0

    return-object p0
.end method

.method public static detect(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;J)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;
    .locals 2

    .line 24
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;->isMode0()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 25
    :cond_0
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector;->detect(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;J[I)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    move-result-object v0

    .line 26
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->OTHER:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    if-eq v0, v1, :cond_1

    return-object v0

    .line 27
    :cond_1
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame;->renderArgb(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;)[I

    move-result-object v0

    invoke-static {p0, p1, p2, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector;->detect(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;J[I)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    move-result-object p0

    return-object p0

    .line 24
    :cond_2
    :goto_0
    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->OTHER:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    return-object p0
.end method

.method public static detect(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;J[I)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;
    .locals 6

    .line 34
    if-eqz p0, :cond_5

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;->isMode0()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 35
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;->io:[B

    const/16 v1, 0x8

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector;->half([BI)I

    move-result v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;->io:[B

    const/16 v2, 0xa

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector;->half([BI)I

    move-result v1

    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;->io:[B

    const/16 v2, 0xc

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector;->half([BI)I

    move-result p0

    .line 37
    const/16 v2, 0x1e00

    const/16 v3, 0x1f01

    if-ne v0, v3, :cond_1

    if-ne v1, v2, :cond_1

    const/16 v4, 0x1d0e

    if-ne p0, v4, :cond_1

    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->BAG:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    return-object p0

    .line 38
    :cond_1
    const-wide/32 v4, 0x81f7311

    cmp-long p1, p1, v4

    if-nez p1, :cond_2

    if-ne v0, v3, :cond_2

    if-ne v1, v2, :cond_2

    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->BAG:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    return-object p0

    .line 40
    :cond_2
    if-ne v0, v3, :cond_3

    const/16 p1, 0x1e02

    if-ne v1, p1, :cond_3

    const/16 p1, 0x5c00

    if-ne p0, p1, :cond_3

    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->PARTY:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    return-object p0

    .line 43
    :cond_3
    if-eqz p3, :cond_4

    invoke-static {p3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector;->looksLikeSummary([I)Z

    move-result p0

    if-eqz p0, :cond_4

    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->SUMMARY:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    return-object p0

    .line 44
    :cond_4
    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->OTHER:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    return-object p0

    .line 34
    :cond_5
    :goto_0
    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->OTHER:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    return-object p0
.end method

.method private static half([BI)I
    .locals 1

    .line 60
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method private static looksLikeSummary([I)Z
    .locals 7

    .line 48
    array-length v0, p0

    const v1, 0x9600

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    return v2

    .line 49
    :cond_0
    const/16 v0, 0x1e5

    aget v0, p0, v0

    .line 50
    const/16 v1, 0x3845

    aget p0, p0, v1

    .line 51
    shr-int/lit8 v1, v0, 0x10

    and-int/lit16 v1, v1, 0xff

    shr-int/lit8 v3, v0, 0x8

    and-int/lit16 v3, v3, 0xff

    and-int/lit16 v0, v0, 0xff

    .line 52
    shr-int/lit8 v4, p0, 0x10

    and-int/lit16 v4, v4, 0xff

    shr-int/lit8 v5, p0, 0x8

    and-int/lit16 v5, v5, 0xff

    .line 53
    and-int/lit16 p0, p0, 0xff

    .line 54
    const/16 v6, 0x82

    if-lt v1, v6, :cond_1

    const/16 v6, 0x96

    if-lt v0, v6, :cond_1

    add-int/lit8 v6, v3, 0x14

    if-le v1, v6, :cond_1

    add-int/lit8 v3, v3, 0x1e

    if-le v0, v3, :cond_1

    const/16 v0, 0x8c

    if-lt v5, v0, :cond_1

    add-int/lit8 v4, v4, 0x14

    if-le v5, v4, :cond_1

    add-int/lit8 p0, p0, 0x14

    if-le v5, p0, :cond_1

    const/4 v2, 0x1

    :cond_1
    return v2
.end method
