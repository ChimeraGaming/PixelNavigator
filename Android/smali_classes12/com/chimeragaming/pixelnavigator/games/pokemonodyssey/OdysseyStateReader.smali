.class public final Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyStateReader;
.super Ljava/lang/Object;
.source "OdysseyStateReader.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyStateReader$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nOdysseyStateReader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 OdysseyStateReader.kt\ncom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyStateReader\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,68:1\n1#2:69\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0012\n\u0002\u0008\u0004\u0018\u0000 \u00162\u00020\u0001:\u0001\u0016B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0008\u0010\n\u001a\u0004\u0018\u00010\u000bJ\u0016\u0010\u000c\u001a\u0010\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007\u0018\u00010\rH\u0002J\u0017\u0010\u000e\u001a\u0004\u0018\u00010\u00072\u0006\u0010\u000f\u001a\u00020\u0007H\u0002\u00a2\u0006\u0002\u0010\u0010J\u0018\u0010\u0011\u001a\u00020\u00072\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u0007H\u0002J\u0010\u0010\u0015\u001a\u00020\u00072\u0006\u0010\u0012\u001a\u00020\u0013H\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0017"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyStateReader;",
        "",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V",
        "cachedMapKey",
        "",
        "cachedLayoutOffset",
        "cachedEventsOffset",
        "readLocation",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;",
        "readMapIdentity",
        "Lkotlin/Pair;",
        "romOffset",
        "pointerValue",
        "(I)Ljava/lang/Integer;",
        "littleEndianShort",
        "bytes",
        "",
        "offset",
        "littleEndianInt",
        "Companion",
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


# static fields
.field public static final Companion:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyStateReader$Companion;

.field private static final MAP_HEADER:J = 0x2036dfcL

.field private static final SAVE_BLOCK_POINTER:J = 0x3005008L


# instance fields
.field private cachedEventsOffset:I

.field private cachedLayoutOffset:I

.field private cachedMapKey:I

.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyStateReader$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyStateReader$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyStateReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyStateReader$Companion;

    return-void
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V
    .locals 1
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyStateReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 6
    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyStateReader;->cachedMapKey:I

    .line 7
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyStateReader;->cachedLayoutOffset:I

    .line 8
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyStateReader;->cachedEventsOffset:I

    .line 5
    return-void
.end method

.method private final littleEndianInt([B)I
    .locals 2
    .param p1, "bytes"    # [B

    .line 58
    const/4 v0, 0x0

    aget-byte v0, p1, v0

    and-int/lit16 v0, v0, 0xff

    .line 59
    const/4 v1, 0x1

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    .line 58
    or-int/2addr v0, v1

    .line 60
    const/4 v1, 0x2

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    .line 58
    or-int/2addr v0, v1

    .line 61
    const/4 v1, 0x3

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x18

    .line 58
    or-int/2addr v0, v1

    .line 61
    return v0
.end method

.method private final littleEndianShort([BI)I
    .locals 2
    .param p1, "bytes"    # [B
    .param p2, "offset"    # I

    .line 55
    aget-byte v0, p1, p2

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p2, 0x1

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    return v0
.end method

.method private final readMapIdentity()Lkotlin/Pair;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 42
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyStateReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v1, 0x2036dfc

    const/16 v3, 0x8

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    move-object v2, v0

    .line 69
    .local v2, "it":[B
    const/4 v4, 0x0

    .line 42
    .local v4, "$i$a$-takeIf-OdysseyStateReader$readMapIdentity$bytes$1":I
    array-length v5, v2

    const/4 v6, 0x0

    if-lt v5, v3, :cond_0

    const/4 v5, 0x1

    goto :goto_0

    :cond_0
    move v5, v6

    .end local v2    # "it":[B
    .end local v4    # "$i$a$-takeIf-OdysseyStateReader$readMapIdentity$bytes$1":I
    :goto_0
    if-eqz v5, :cond_1

    goto :goto_1

    :cond_1
    move-object v0, v1

    :goto_1
    if-nez v0, :cond_2

    goto :goto_2

    .line 43
    .local v0, "bytes":[B
    :cond_2
    const/4 v2, 0x4

    invoke-static {v0, v6, v2}, Lkotlin/collections/ArraysKt;->copyOfRange([BII)[B

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyStateReader;->littleEndianInt([B)I

    move-result v4

    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyStateReader;->romOffset(I)Ljava/lang/Integer;

    move-result-object v4

    if-eqz v4, :cond_4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 44
    .local v4, "layout":I
    invoke-static {v0, v2, v3}, Lkotlin/collections/ArraysKt;->copyOfRange([BII)[B

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyStateReader;->littleEndianInt([B)I

    move-result v2

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyStateReader;->romOffset(I)Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 45
    .local v1, "events":I
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    return-object v2

    .line 44
    .end local v1    # "events":I
    :cond_3
    return-object v1

    .line 43
    .end local v4    # "layout":I
    :cond_4
    return-object v1

    .line 42
    .end local v0    # "bytes":[B
    :cond_5
    :goto_2
    return-object v1
.end method

.method private final romOffset(I)Ljava/lang/Integer;
    .locals 6
    .param p1, "pointerValue"    # I

    .line 49
    int-to-long v0, p1

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    .line 50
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

    .line 51
    :cond_1
    const-wide/32 v2, 0x1ffffff

    and-long/2addr v2, v0

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    return-object v2
.end method


# virtual methods
.method public final readLocation()Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;
    .locals 17

    .line 11
    move-object/from16 v0, p0

    .line 12
    nop

    .line 11
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyStateReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v2, 0x3005008

    const/4 v4, 0x4

    invoke-virtual {v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_a

    move-object v3, v1

    .line 69
    .local v3, "it":[B
    const/4 v5, 0x0

    .line 11
    .local v5, "$i$a$-takeIf-OdysseyStateReader$readLocation$pointer$1":I
    array-length v6, v3

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-lt v6, v4, :cond_0

    move v3, v7

    goto :goto_0

    :cond_0
    move v3, v8

    .end local v3    # "it":[B
    .end local v5    # "$i$a$-takeIf-OdysseyStateReader$readLocation$pointer$1":I
    :goto_0
    if-eqz v3, :cond_1

    goto :goto_1

    :cond_1
    move-object v1, v2

    .line 12
    :goto_1
    if-eqz v1, :cond_a

    .line 11
    nop

    .line 12
    nop

    .line 69
    .local v1, "p0":[B
    const/4 v3, 0x0

    .local v3, "$i$f$readLocation$stub_for_inlining":I
    const/4 v5, 0x0

    .line 12
    .local v5, "$i$a$-let-OdysseyStateReader$readLocation$pointer$2":I
    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyStateReader;->littleEndianInt([B)I

    move-result v1

    .line 11
    .end local v1    # "p0":[B
    .end local v3    # "$i$f$readLocation$stub_for_inlining":I
    .end local v5    # "$i$a$-let-OdysseyStateReader$readLocation$pointer$2":I
    nop

    .line 12
    int-to-long v5, v1

    .line 11
    nop

    .line 12
    const-wide v9, 0xffffffffL

    and-long/2addr v5, v9

    .line 11
    nop

    .line 13
    .local v5, "pointer":J
    const-wide/32 v9, 0x2000000

    cmp-long v1, v9, v5

    if-gtz v1, :cond_2

    const-wide/32 v9, 0x2040000

    cmp-long v1, v5, v9

    if-gez v1, :cond_2

    move v1, v7

    goto :goto_2

    :cond_2
    move v1, v8

    :goto_2
    if-nez v1, :cond_3

    return-object v2

    .line 14
    :cond_3
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyStateReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const/16 v3, 0x8

    invoke-virtual {v1, v5, v6, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v1

    if-eqz v1, :cond_9

    move-object v9, v1

    .line 69
    .local v9, "it":[B
    const/4 v10, 0x0

    .line 14
    .local v10, "$i$a$-takeIf-OdysseyStateReader$readLocation$values$1":I
    array-length v11, v9

    if-lt v11, v3, :cond_4

    goto :goto_3

    :cond_4
    move v7, v8

    .end local v9    # "it":[B
    .end local v10    # "$i$a$-takeIf-OdysseyStateReader$readLocation$values$1":I
    :goto_3
    if-eqz v7, :cond_5

    goto :goto_4

    :cond_5
    move-object v1, v2

    :goto_4
    if-nez v1, :cond_6

    goto :goto_6

    .line 15
    .local v1, "values":[B
    :cond_6
    aget-byte v2, v1, v4

    and-int/lit16 v2, v2, 0xff

    .line 16
    .local v2, "mapGroup":I
    const/4 v3, 0x5

    aget-byte v3, v1, v3

    and-int/lit16 v3, v3, 0xff

    .line 17
    .local v3, "mapNumber":I
    shl-int/lit8 v4, v2, 0x8

    or-int/2addr v4, v3

    .line 21
    .local v4, "mapKey":I
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyStateReader;->readMapIdentity()Lkotlin/Pair;

    move-result-object v7

    .line 22
    .local v7, "identity":Lkotlin/Pair;
    if-eqz v7, :cond_7

    .line 23
    iput v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyStateReader;->cachedMapKey:I

    .line 24
    invoke-virtual {v7}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v9

    iput v9, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyStateReader;->cachedLayoutOffset:I

    .line 25
    invoke-virtual {v7}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v9

    iput v9, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyStateReader;->cachedEventsOffset:I

    goto :goto_5

    .line 26
    :cond_7
    iget v9, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyStateReader;->cachedMapKey:I

    if-eq v4, v9, :cond_8

    .line 27
    iput v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyStateReader;->cachedMapKey:I

    .line 28
    const/4 v9, -0x1

    iput v9, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyStateReader;->cachedLayoutOffset:I

    .line 29
    iput v9, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyStateReader;->cachedEventsOffset:I

    .line 31
    :cond_8
    :goto_5
    new-instance v16, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;

    .line 32
    invoke-direct {v0, v1, v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyStateReader;->littleEndianShort([BI)I

    move-result v10

    .line 33
    const/4 v8, 0x2

    invoke-direct {v0, v1, v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyStateReader;->littleEndianShort([BI)I

    move-result v11

    .line 34
    nop

    .line 35
    nop

    .line 36
    iget v14, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyStateReader;->cachedLayoutOffset:I

    .line 37
    iget v15, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyStateReader;->cachedEventsOffset:I

    .line 31
    move-object/from16 v9, v16

    move v12, v2

    move v13, v3

    invoke-direct/range {v9 .. v15}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;-><init>(IIIIII)V

    return-object v16

    .line 14
    .end local v1    # "values":[B
    .end local v2    # "mapGroup":I
    .end local v3    # "mapNumber":I
    .end local v4    # "mapKey":I
    .end local v7    # "identity":Lkotlin/Pair;
    :cond_9
    :goto_6
    return-object v2

    .line 12
    .end local v5    # "pointer":J
    :cond_a
    return-object v2
.end method
