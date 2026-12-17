.class public final Lcom/chimeragaming/pixelnavigator/games/pokemonheartandsoul/HeartAndSoulShinyStarterEnforcerKt;
.super Ljava/lang/Object;
.source "HeartAndSoulShinyStarterEnforcer.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001c\n\u0000\n\u0002\u0010\u0008\n\u0002\u0010\u0012\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0003\u001a\u0014\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u0001H\u0002\u001a\u0014\u0010\u0004\u001a\u00020\u0005*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u0001H\u0002\u001a\u001c\u0010\u0006\u001a\u00020\u0007*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u00012\u0006\u0010\u0008\u001a\u00020\u0001H\u0002\u001a\u001c\u0010\t\u001a\u00020\u0007*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u00012\u0006\u0010\u0008\u001a\u00020\u0005H\u0002\u00a8\u0006\n"
    }
    d2 = {
        "u16",
        "",
        "",
        "offset",
        "u32",
        "",
        "putU16",
        "",
        "value",
        "putU32",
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
.method public static final synthetic access$putU16([BII)V
    .locals 0
    .param p0, "$receiver"    # [B
    .param p1, "offset"    # I
    .param p2, "value"    # I

    .line 1
    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonheartandsoul/HeartAndSoulShinyStarterEnforcerKt;->putU16([BII)V

    return-void
.end method

.method public static final synthetic access$putU32([BIJ)V
    .locals 0
    .param p0, "$receiver"    # [B
    .param p1, "offset"    # I
    .param p2, "value"    # J

    .line 1
    invoke-static {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/pokemonheartandsoul/HeartAndSoulShinyStarterEnforcerKt;->putU32([BIJ)V

    return-void
.end method

.method public static final synthetic access$u16([BI)I
    .locals 1
    .param p0, "$receiver"    # [B
    .param p1, "offset"    # I

    .line 1
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonheartandsoul/HeartAndSoulShinyStarterEnforcerKt;->u16([BI)I

    move-result v0

    return v0
.end method

.method public static final synthetic access$u32([BI)J
    .locals 2
    .param p0, "$receiver"    # [B
    .param p1, "offset"    # I

    .line 1
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonheartandsoul/HeartAndSoulShinyStarterEnforcerKt;->u32([BI)J

    move-result-wide v0

    return-wide v0
.end method

.method private static final putU16([BII)V
    .locals 2
    .param p0, "$this$putU16"    # [B
    .param p1, "offset"    # I
    .param p2, "value"    # I

    .line 102
    int-to-byte v0, p2

    aput-byte v0, p0, p1

    .line 103
    add-int/lit8 v0, p1, 0x1

    ushr-int/lit8 v1, p2, 0x8

    int-to-byte v1, v1

    aput-byte v1, p0, v0

    .line 104
    return-void
.end method

.method private static final putU32([BIJ)V
    .locals 3
    .param p0, "$this$putU32"    # [B
    .param p1, "offset"    # I
    .param p2, "value"    # J

    .line 106
    long-to-int v0, p2

    invoke-static {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonheartandsoul/HeartAndSoulShinyStarterEnforcerKt;->putU16([BII)V

    .line 107
    add-int/lit8 v0, p1, 0x2

    const/16 v1, 0x10

    ushr-long v1, p2, v1

    long-to-int v1, v1

    invoke-static {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonheartandsoul/HeartAndSoulShinyStarterEnforcerKt;->putU16([BII)V

    .line 108
    return-void
.end method

.method private static final u16([BI)I
    .locals 2
    .param p0, "$this$u16"    # [B
    .param p1, "offset"    # I

    .line 98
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
    .locals 5
    .param p0, "$this$u32"    # [B
    .param p1, "offset"    # I

    .line 100
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonheartandsoul/HeartAndSoulShinyStarterEnforcerKt;->u16([BI)I

    move-result v0

    int-to-long v0, v0

    add-int/lit8 v2, p1, 0x2

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonheartandsoul/HeartAndSoulShinyStarterEnforcerKt;->u16([BI)I

    move-result v2

    int-to-long v2, v2

    const/16 v4, 0x10

    shl-long/2addr v2, v4

    or-long/2addr v0, v2

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    return-wide v0
.end method
