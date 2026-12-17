.class public final Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader;
.super Ljava/lang/Object;
.source "UnboundStateReader.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$CoherentState;,
        Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$MapIdentity;,
        Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$PlayerEvent;,
        Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nUnboundStateReader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 UnboundStateReader.kt\ncom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,111:1\n1#2:112\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000L\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0004\n\u0002\u0010\u0012\n\u0002\u0008\u0007\u0018\u00002\u00020\u0001:\u0004\u001d\u001e\u001f B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007J\u0008\u0010\u0008\u001a\u0004\u0018\u00010\tJ\u0012\u0010\n\u001a\u0004\u0018\u00010\u000b2\u0006\u0010\u000c\u001a\u00020\rH\u0002J\n\u0010\u000e\u001a\u0004\u0018\u00010\u000fH\u0002J\n\u0010\u0010\u001a\u0004\u0018\u00010\u0011H\u0002J\n\u0010\u0012\u001a\u0004\u0018\u00010\u0013H\u0002J\u0017\u0010\u0014\u001a\u0004\u0018\u00010\u00152\u0006\u0010\u0016\u001a\u00020\u0015H\u0002\u00a2\u0006\u0002\u0010\u0017J\u0018\u0010\u0018\u001a\u00020\u00152\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\u0015H\u0002J\u0010\u0010\u001c\u001a\u00020\u00152\u0006\u0010\u0019\u001a\u00020\u001aH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006!"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader;",
        "",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V",
        "readLocation",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;",
        "readOverworldState",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundOverworldState;",
        "readCoherentState",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$CoherentState;",
        "requirePlayer",
        "",
        "readSaveLocation",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;",
        "readPlayerEvent",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$PlayerEvent;",
        "readMapIdentity",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$MapIdentity;",
        "romOffset",
        "",
        "pointerValue",
        "(I)Ljava/lang/Integer;",
        "littleEndianShort",
        "bytes",
        "",
        "offset",
        "littleEndianInt",
        "MapIdentity",
        "SaveLocation",
        "PlayerEvent",
        "CoherentState",
        "app_debug"
    }
    k = 0x1
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;


# direct methods
.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V
    .locals 1
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    return-void
.end method

.method private final littleEndianInt([B)I
    .locals 2
    .param p1, "bytes"    # [B

    .line 95
    const/4 v0, 0x0

    aget-byte v0, p1, v0

    and-int/lit16 v0, v0, 0xff

    .line 96
    const/4 v1, 0x1

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    .line 95
    or-int/2addr v0, v1

    .line 97
    const/4 v1, 0x2

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    .line 95
    or-int/2addr v0, v1

    .line 98
    const/4 v1, 0x3

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x18

    .line 95
    or-int/2addr v0, v1

    .line 98
    return v0
.end method

.method private final littleEndianShort([BI)I
    .locals 2
    .param p1, "bytes"    # [B
    .param p2, "offset"    # I

    .line 92
    aget-byte v0, p1, p2

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p2, 0x1

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    return v0
.end method

.method private final readCoherentState(Z)Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$CoherentState;
    .locals 15
    .param p1, "requirePlayer"    # Z

    .line 21
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader;->readMapIdentity()Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$MapIdentity;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 22
    .local v0, "identityBefore":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$MapIdentity;
    :cond_0
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader;->readSaveLocation()Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;

    move-result-object v2

    if-nez v2, :cond_1

    return-object v1

    .line 23
    .local v2, "saveBefore":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;
    :cond_1
    if-eqz p1, :cond_2

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader;->readPlayerEvent()Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$PlayerEvent;

    move-result-object v3

    if-nez v3, :cond_3

    return-object v1

    :cond_2
    move-object v3, v1

    .line 24
    .local v3, "playerEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$PlayerEvent;
    :cond_3
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader;->readSaveLocation()Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;

    move-result-object v4

    if-nez v4, :cond_4

    return-object v1

    .line 25
    .local v4, "saveAfter":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;
    :cond_4
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader;->readMapIdentity()Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$MapIdentity;

    move-result-object v5

    if-nez v5, :cond_5

    return-object v1

    .line 26
    .local v5, "identityAfter":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$MapIdentity;
    :cond_5
    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_a

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_6

    goto :goto_0

    .line 27
    :cond_6
    if-eqz v3, :cond_8

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$PlayerEvent;->getX()I

    move-result v6

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;->getX()I

    move-result v7

    if-ne v6, v7, :cond_7

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$PlayerEvent;->getY()I

    move-result v6

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;->getY()I

    move-result v7

    if-eq v6, v7, :cond_8

    :cond_7
    return-object v1

    .line 29
    :cond_8
    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$CoherentState;

    .line 30
    new-instance v14, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;

    .line 31
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;->getX()I

    move-result v8

    .line 32
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;->getY()I

    move-result v9

    .line 33
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;->getMapGroup()I

    move-result v10

    .line 34
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;->getMapNumber()I

    move-result v11

    .line 35
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$MapIdentity;->getLayoutOffset()I

    move-result v12

    .line 36
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$MapIdentity;->getEventsOffset()I

    move-result v13

    .line 30
    move-object v7, v14

    invoke-direct/range {v7 .. v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;-><init>(IIIIII)V

    .line 38
    if-eqz v3, :cond_9

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$PlayerEvent;->getSpriteId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 29
    :cond_9
    invoke-direct {v6, v14, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$CoherentState;-><init>(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;Ljava/lang/Integer;)V

    return-object v6

    .line 26
    :cond_a
    :goto_0
    return-object v1
.end method

.method private final readMapIdentity()Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$MapIdentity;
    .locals 7

    .line 79
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v1, 0x2036dfc

    const/16 v3, 0x8

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    move-object v2, v0

    .line 112
    .local v2, "it":[B
    const/4 v4, 0x0

    .line 79
    .local v4, "$i$a$-takeIf-UnboundStateReader$readMapIdentity$bytes$1":I
    array-length v5, v2

    const/4 v6, 0x0

    if-lt v5, v3, :cond_0

    const/4 v5, 0x1

    goto :goto_0

    :cond_0
    move v5, v6

    .end local v2    # "it":[B
    .end local v4    # "$i$a$-takeIf-UnboundStateReader$readMapIdentity$bytes$1":I
    :goto_0
    if-eqz v5, :cond_1

    goto :goto_1

    :cond_1
    move-object v0, v1

    :goto_1
    if-nez v0, :cond_2

    goto :goto_2

    .line 80
    .local v0, "bytes":[B
    :cond_2
    const/4 v2, 0x4

    invoke-static {v0, v6, v2}, Lkotlin/collections/ArraysKt;->copyOfRange([BII)[B

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader;->littleEndianInt([B)I

    move-result v4

    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader;->romOffset(I)Ljava/lang/Integer;

    move-result-object v4

    if-eqz v4, :cond_4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 81
    .local v4, "layout":I
    invoke-static {v0, v2, v3}, Lkotlin/collections/ArraysKt;->copyOfRange([BII)[B

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader;->littleEndianInt([B)I

    move-result v2

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader;->romOffset(I)Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 82
    .local v1, "events":I
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$MapIdentity;

    invoke-direct {v2, v4, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$MapIdentity;-><init>(II)V

    return-object v2

    .line 81
    .end local v1    # "events":I
    :cond_3
    return-object v1

    .line 80
    .end local v4    # "layout":I
    :cond_4
    return-object v1

    .line 79
    .end local v0    # "bytes":[B
    :cond_5
    :goto_2
    return-object v1
.end method

.method private final readPlayerEvent()Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$PlayerEvent;
    .locals 13

    .line 57
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 58
    nop

    .line 59
    nop

    .line 57
    const-wide/32 v1, 0x2036e38

    const/16 v3, 0x240

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 60
    return-object v1

    .line 61
    .local v0, "bytes":[B
    :cond_0
    const/4 v2, 0x0

    const/16 v3, 0x10

    invoke-static {v2, v3}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    move-object v4, v3

    check-cast v4, Lkotlin/collections/IntIterator;

    invoke-virtual {v4}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v4

    .local v4, "index":I
    const/4 v5, 0x0

    .line 62
    .local v5, "$i$a$-firstNotNullOfOrNull-UnboundStateReader$readPlayerEvent$1":I
    mul-int/lit8 v6, v4, 0x24

    .line 63
    .local v6, "offset":I
    aget-byte v7, v0, v6

    const/4 v8, 0x1

    and-int/2addr v7, v8

    if-eqz v7, :cond_2

    move v7, v8

    goto :goto_0

    :cond_2
    move v7, v2

    .line 64
    .local v7, "isActive":Z
    :goto_0
    add-int/lit8 v9, v6, 0x2

    aget-byte v9, v0, v9

    and-int/2addr v9, v8

    if-eqz v9, :cond_3

    goto :goto_1

    :cond_3
    move v8, v2

    .line 65
    .local v8, "isPlayer":Z
    :goto_1
    add-int/lit8 v9, v6, 0x4

    aget-byte v9, v0, v9

    and-int/lit16 v9, v9, 0xff

    .line 66
    .local v9, "spriteId":I
    if-eqz v7, :cond_4

    if-eqz v8, :cond_4

    const/16 v10, 0x40

    if-ge v9, v10, :cond_4

    .line 67
    new-instance v10, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$PlayerEvent;

    .line 68
    nop

    .line 69
    add-int/lit8 v11, v6, 0x10

    invoke-direct {p0, v0, v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader;->littleEndianShort([BI)I

    move-result v11

    add-int/lit8 v11, v11, -0x7

    .line 70
    add-int/lit8 v12, v6, 0x12

    invoke-direct {p0, v0, v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader;->littleEndianShort([BI)I

    move-result v12

    add-int/lit8 v12, v12, -0x7

    .line 67
    invoke-direct {v10, v9, v11, v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$PlayerEvent;-><init>(III)V

    goto :goto_2

    .line 73
    :cond_4
    move-object v10, v1

    .line 74
    :goto_2
    nop

    .line 61
    .end local v4    # "index":I
    .end local v5    # "$i$a$-firstNotNullOfOrNull-UnboundStateReader$readPlayerEvent$1":I
    .end local v6    # "offset":I
    .end local v7    # "isActive":Z
    .end local v8    # "isPlayer":Z
    .end local v9    # "spriteId":I
    if-eqz v10, :cond_1

    move-object v1, v10

    :cond_5
    return-object v1
.end method

.method private final readSaveLocation()Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;
    .locals 15

    .line 43
    nop

    .line 44
    nop

    .line 43
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v1, 0x3005008

    const/4 v3, 0x4

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    move-object v2, v0

    .line 112
    .local v2, "it":[B
    const/4 v4, 0x0

    .line 43
    .local v4, "$i$a$-takeIf-UnboundStateReader$readSaveLocation$pointer$1":I
    array-length v5, v2

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-lt v5, v3, :cond_0

    move v2, v6

    goto :goto_0

    :cond_0
    move v2, v7

    .end local v2    # "it":[B
    .end local v4    # "$i$a$-takeIf-UnboundStateReader$readSaveLocation$pointer$1":I
    :goto_0
    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    move-object v0, v1

    .line 44
    :goto_1
    if-eqz v0, :cond_8

    .line 43
    nop

    .line 44
    nop

    .line 112
    .local v0, "p0":[B
    const/4 v2, 0x0

    .local v2, "$i$f$readSaveLocation$stub_for_inlining":I
    const/4 v4, 0x0

    .line 44
    .local v4, "$i$a$-let-UnboundStateReader$readSaveLocation$pointer$2":I
    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader;->littleEndianInt([B)I

    move-result v0

    .line 43
    .end local v0    # "p0":[B
    .end local v2    # "$i$f$readSaveLocation$stub_for_inlining":I
    .end local v4    # "$i$a$-let-UnboundStateReader$readSaveLocation$pointer$2":I
    nop

    .line 44
    int-to-long v4, v0

    .line 43
    nop

    .line 44
    const-wide v8, 0xffffffffL

    and-long/2addr v4, v8

    .line 43
    nop

    .line 45
    .local v4, "pointer":J
    const-wide/32 v8, 0x2000000

    cmp-long v0, v8, v4

    if-gtz v0, :cond_2

    const-wide/32 v8, 0x2040000

    cmp-long v0, v4, v8

    if-gez v0, :cond_2

    move v0, v6

    goto :goto_2

    :cond_2
    move v0, v7

    :goto_2
    if-nez v0, :cond_3

    return-object v1

    .line 46
    :cond_3
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const/16 v2, 0x8

    invoke-virtual {v0, v4, v5, v2}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    if-eqz v0, :cond_7

    move-object v8, v0

    .line 112
    .local v8, "it":[B
    const/4 v9, 0x0

    .line 46
    .local v9, "$i$a$-takeIf-UnboundStateReader$readSaveLocation$values$1":I
    array-length v10, v8

    if-lt v10, v2, :cond_4

    goto :goto_3

    :cond_4
    move v6, v7

    .end local v8    # "it":[B
    .end local v9    # "$i$a$-takeIf-UnboundStateReader$readSaveLocation$values$1":I
    :goto_3
    if-eqz v6, :cond_5

    goto :goto_4

    :cond_5
    move-object v0, v1

    :goto_4
    if-nez v0, :cond_6

    goto :goto_5

    .line 47
    .local v0, "values":[B
    :cond_6
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;

    .line 48
    nop

    .line 49
    invoke-direct {p0, v0, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader;->littleEndianShort([BI)I

    move-result v11

    .line 50
    const/4 v2, 0x2

    invoke-direct {p0, v0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader;->littleEndianShort([BI)I

    move-result v12

    .line 51
    aget-byte v2, v0, v3

    and-int/lit16 v13, v2, 0xff

    .line 52
    const/4 v2, 0x5

    aget-byte v2, v0, v2

    and-int/lit16 v14, v2, 0xff

    .line 47
    move-object v8, v1

    move-wide v9, v4

    invoke-direct/range {v8 .. v14}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$SaveLocation;-><init>(JIIII)V

    return-object v1

    .line 46
    .end local v0    # "values":[B
    :cond_7
    :goto_5
    return-object v1

    .line 44
    .end local v4    # "pointer":J
    :cond_8
    return-object v1
.end method

.method private final romOffset(I)Ljava/lang/Integer;
    .locals 6
    .param p1, "pointerValue"    # I

    .line 86
    int-to-long v0, p1

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    .line 87
    .local v0, "pointer":J
    const-wide/32 v2, 0x8000000

    cmp-long v2, v2, v0

    const/4 v3, 0x0

    if-gtz v2, :cond_0

    const-wide/32 v4, 0xa000000

    cmp-long v2, v0, v4

    if-gez v2, :cond_0

    const/4 v3, 0x1

    :cond_0
    if-nez v3, :cond_1

    const/4 v2, 0x0

    return-object v2

    .line 88
    :cond_1
    const-wide/32 v2, 0x1ffffff

    and-long/2addr v2, v0

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    return-object v2
.end method


# virtual methods
.method public final readLocation()Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;
    .locals 1

    .line 12
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader;->readCoherentState(Z)Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$CoherentState;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$CoherentState;->getLocation()Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public final readOverworldState()Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundOverworldState;
    .locals 5

    .line 16
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader;->readCoherentState(Z)Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$CoherentState;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 17
    .local v0, "state":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$CoherentState;
    :cond_0
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundOverworldState;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$CoherentState;->getLocation()Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;

    move-result-object v3

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader$CoherentState;->getPlayerSpriteId()Ljava/lang/Integer;

    move-result-object v4

    if-eqz v4, :cond_1

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-direct {v2, v3, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundOverworldState;-><init>(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;I)V

    return-object v2

    :cond_1
    return-object v1
.end method
