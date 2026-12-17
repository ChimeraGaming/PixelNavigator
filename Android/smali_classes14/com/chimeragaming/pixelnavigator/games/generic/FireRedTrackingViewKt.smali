.class public final Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingViewKt;
.super Ljava/lang/Object;
.source "FireRedTrackingView.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0000\n\u0002\u0010\u0008\n\u0002\u0010\u0012\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0000\u001a\u0014\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u0001H\u0002\u001a\u0014\u0010\u0004\u001a\u00020\u0005*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u0001H\u0002\u00a8\u0006\u0006"
    }
    d2 = {
        "u16",
        "",
        "",
        "offset",
        "u32",
        "",
        "app_debug"
    }
    k = 0x2
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public static final synthetic access$u16([BI)I
    .locals 1
    .param p0, "$receiver"    # [B
    .param p1, "offset"    # I

    .line 1
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingViewKt;->u16([BI)I

    move-result v0

    return v0
.end method

.method public static final synthetic access$u32([BI)J
    .locals 2
    .param p0, "$receiver"    # [B
    .param p1, "offset"    # I

    .line 1
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedTrackingViewKt;->u32([BI)J

    move-result-wide v0

    return-wide v0
.end method

.method private static final u16([BI)I
    .locals 2
    .param p0, "$this$u16"    # [B
    .param p1, "offset"    # I

    .line 1841
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    return v0
.end method

.method private static final u32([BI)J
    .locals 7
    .param p0, "$this$u32"    # [B
    .param p1, "offset"    # I

    .line 1844
    aget-byte v0, p0, p1

    int-to-long v0, v0

    const-wide/16 v2, 0xff

    and-long/2addr v0, v2

    .line 1845
    add-int/lit8 v4, p1, 0x1

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x8

    shl-long/2addr v4, v6

    .line 1844
    or-long/2addr v0, v4

    .line 1846
    add-int/lit8 v4, p1, 0x2

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x10

    shl-long/2addr v4, v6

    .line 1844
    or-long/2addr v0, v4

    .line 1847
    add-int/lit8 v4, p1, 0x3

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v2, v4

    const/16 v4, 0x18

    shl-long/2addr v2, v4

    .line 1844
    or-long/2addr v0, v2

    .line 1847
    nop

    .line 1844
    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    .line 1847
    return-wide v0
.end method
