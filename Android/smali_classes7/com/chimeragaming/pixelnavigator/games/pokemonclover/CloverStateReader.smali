.class public final Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverStateReader;
.super Ljava/lang/Object;
.source "CloverStateReader.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverStateReader$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCloverStateReader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CloverStateReader.kt\ncom/chimeragaming/pixelnavigator/games/pokemonclover/CloverStateReader\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,57:1\n1#2:58\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0012\n\u0002\u0008\u0004\u0018\u0000 \u00162\u00020\u0001:\u0001\u0016BM\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0007\u0012\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u0007\u0012\u0008\u0008\u0002\u0010\t\u001a\u00020\u0007\u0012\u0008\u0008\u0002\u0010\n\u001a\u00020\u0007\u0012\n\u0008\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u0007\u00a2\u0006\u0004\u0008\u000c\u0010\rJ\u0008\u0010\u000f\u001a\u0004\u0018\u00010\u0010J\u0018\u0010\u0011\u001a\u00020\u00072\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u0007H\u0002J\u0010\u0010\u0015\u001a\u00020\u00072\u0006\u0010\u0012\u001a\u00020\u0013H\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0012\u0010\u000b\u001a\u0004\u0018\u00010\u0007X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u000e\u00a8\u0006\u0017"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverStateReader;",
        "",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "saveBlockPointer",
        "",
        "xOffset",
        "",
        "yOffset",
        "mapGroupOffset",
        "mapNumberOffset",
        "mapLayoutIdOffset",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JIIIILjava/lang/Integer;)V",
        "Ljava/lang/Integer;",
        "readLocation",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;",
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
.field private static final Companion:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverStateReader$Companion;

.field public static final EWRAM_END:J = 0x203ffffL
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final EWRAM_START:J = 0x2000000L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# instance fields
.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

.field private final mapGroupOffset:I

.field private final mapLayoutIdOffset:Ljava/lang/Integer;

.field private final mapNumberOffset:I

.field private final saveBlockPointer:J

.field private final xOffset:I

.field private final yOffset:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverStateReader$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverStateReader$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverStateReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverStateReader$Companion;

    return-void
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JIIIILjava/lang/Integer;)V
    .locals 1
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    .param p2, "saveBlockPointer"    # J
    .param p4, "xOffset"    # I
    .param p5, "yOffset"    # I
    .param p6, "mapGroupOffset"    # I
    .param p7, "mapNumberOffset"    # I
    .param p8, "mapLayoutIdOffset"    # Ljava/lang/Integer;

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverStateReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 7
    iput-wide p2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverStateReader;->saveBlockPointer:J

    .line 8
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverStateReader;->xOffset:I

    .line 9
    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverStateReader;->yOffset:I

    .line 10
    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverStateReader;->mapGroupOffset:I

    .line 11
    iput p7, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverStateReader;->mapNumberOffset:I

    .line 12
    iput-object p8, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverStateReader;->mapLayoutIdOffset:Ljava/lang/Integer;

    .line 5
    return-void
.end method

.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JIIIILjava/lang/Integer;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 7

    .line 5
    and-int/lit8 v0, p9, 0x2

    if-eqz v0, :cond_0

    .line 7
    const-wide/32 v0, 0x3005008

    goto :goto_0

    .line 5
    :cond_0
    move-wide v0, p2

    :goto_0
    and-int/lit8 v2, p9, 0x4

    if-eqz v2, :cond_1

    .line 8
    const/4 v2, 0x0

    goto :goto_1

    .line 5
    :cond_1
    move v2, p4

    :goto_1
    and-int/lit8 v3, p9, 0x8

    if-eqz v3, :cond_2

    .line 9
    const/4 v3, 0x2

    goto :goto_2

    .line 5
    :cond_2
    move v3, p5

    :goto_2
    and-int/lit8 v4, p9, 0x10

    if-eqz v4, :cond_3

    .line 10
    const/4 v4, 0x4

    goto :goto_3

    .line 5
    :cond_3
    move v4, p6

    :goto_3
    and-int/lit8 v5, p9, 0x20

    if-eqz v5, :cond_4

    .line 11
    const/4 v5, 0x5

    goto :goto_4

    .line 5
    :cond_4
    move v5, p7

    :goto_4
    and-int/lit8 v6, p9, 0x40

    if-eqz v6, :cond_5

    .line 12
    const/4 v6, 0x0

    goto :goto_5

    .line 5
    :cond_5
    move-object v6, p8

    :goto_5
    move-object p2, p0

    move-object p3, p1

    move-wide p4, v0

    move p6, v2

    move p7, v3

    move p8, v4

    move/from16 p9, v5

    move-object/from16 p10, v6

    invoke-direct/range {p2 .. p10}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverStateReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JIIIILjava/lang/Integer;)V

    .line 13
    return-void
.end method

.method private final littleEndianInt([B)I
    .locals 2
    .param p1, "bytes"    # [B

    .line 47
    const/4 v0, 0x0

    aget-byte v0, p1, v0

    and-int/lit16 v0, v0, 0xff

    .line 48
    const/4 v1, 0x1

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    .line 47
    or-int/2addr v0, v1

    .line 49
    const/4 v1, 0x2

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    .line 47
    or-int/2addr v0, v1

    .line 50
    const/4 v1, 0x3

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x18

    .line 47
    or-int/2addr v0, v1

    .line 50
    return v0
.end method

.method private final littleEndianShort([BI)I
    .locals 2
    .param p1, "bytes"    # [B
    .param p2, "offset"    # I

    .line 44
    aget-byte v0, p1, p2

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p2, 0x1

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    return v0
.end method


# virtual methods
.method public final readLocation()Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .locals 14

    .line 15
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverStateReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    iget-wide v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverStateReader;->saveBlockPointer:J

    const/4 v3, 0x4

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 16
    .local v0, "pointerBytes":[B
    :cond_0
    array-length v2, v0

    if-ge v2, v3, :cond_1

    return-object v1

    .line 17
    :cond_1
    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverStateReader;->littleEndianInt([B)I

    move-result v2

    int-to-long v2, v2

    const-wide v4, 0xffffffffL

    and-long/2addr v2, v4

    .line 21
    .local v2, "pointer":J
    const-wide/32 v4, 0x2000000

    cmp-long v4, v4, v2

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-gtz v4, :cond_2

    const-wide/32 v7, 0x2040000

    cmp-long v4, v2, v7

    if-gez v4, :cond_2

    move v4, v5

    goto :goto_0

    :cond_2
    move v4, v6

    :goto_0
    if-nez v4, :cond_3

    return-object v1

    .line 23
    :cond_3
    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverStateReader;->xOffset:I

    add-int/lit8 v4, v4, 0x2

    .line 24
    iget v7, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverStateReader;->yOffset:I

    add-int/lit8 v7, v7, 0x2

    .line 25
    iget v8, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverStateReader;->mapGroupOffset:I

    add-int/2addr v8, v5

    .line 24
    nop

    .line 26
    iget v9, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverStateReader;->mapNumberOffset:I

    add-int/2addr v9, v5

    .line 24
    nop

    .line 27
    iget-object v10, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverStateReader;->mapLayoutIdOffset:Ljava/lang/Integer;

    if-eqz v10, :cond_4

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    add-int/lit8 v10, v10, 0x2

    goto :goto_1

    :cond_4
    move v10, v6

    :goto_1
    filled-new-array {v7, v8, v9, v10}, [I

    move-result-object v7

    .line 24
    nop

    .line 22
    invoke-static {v4, v7}, Lkotlin/comparisons/ComparisonsKt;->maxOf(I[I)I

    move-result v4

    .line 29
    .local v4, "byteCount":I
    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverStateReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-virtual {v7, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v7

    if-nez v7, :cond_5

    return-object v1

    .line 30
    .local v7, "values":[B
    :cond_5
    array-length v8, v7

    if-ge v8, v4, :cond_6

    return-object v1

    .line 31
    :cond_6
    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverStateReader;->mapLayoutIdOffset:Ljava/lang/Integer;

    if-eqz v8, :cond_a

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->intValue()I

    move-result v8

    .local v8, "offset":I
    const/4 v9, 0x0

    .line 32
    .local v9, "$i$a$-let-CloverStateReader$readLocation$mapLayoutId$1":I
    invoke-direct {p0, v7, v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverStateReader;->littleEndianShort([BI)I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    move-object v11, v10

    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v11}, Ljava/lang/Number;->intValue()I

    move-result v11

    .line 58
    .local v11, "it":I
    const/4 v12, 0x0

    .line 32
    .local v12, "$i$a$-takeIf-CloverStateReader$readLocation$mapLayoutId$1$1":I
    if-gt v5, v11, :cond_7

    const v13, 0xffff

    if-ge v11, v13, :cond_7

    goto :goto_2

    :cond_7
    move v5, v6

    .end local v11    # "it":I
    .end local v12    # "$i$a$-takeIf-CloverStateReader$readLocation$mapLayoutId$1$1":I
    :goto_2
    if-eqz v5, :cond_8

    goto :goto_3

    :cond_8
    move-object v10, v1

    :goto_3
    if-eqz v10, :cond_9

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .end local v8    # "offset":I
    .end local v9    # "$i$a$-let-CloverStateReader$readLocation$mapLayoutId$1":I
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 31
    goto :goto_4

    .line 32
    .restart local v8    # "offset":I
    .restart local v9    # "$i$a$-let-CloverStateReader$readLocation$mapLayoutId$1":I
    :cond_9
    return-object v1

    .line 31
    .end local v8    # "offset":I
    .end local v9    # "$i$a$-let-CloverStateReader$readLocation$mapLayoutId$1":I
    :cond_a
    :goto_4
    move-object v13, v1

    .line 34
    .local v13, "mapLayoutId":Ljava/lang/Integer;
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    .line 35
    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverStateReader;->xOffset:I

    invoke-direct {p0, v7, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverStateReader;->littleEndianShort([BI)I

    move-result v9

    .line 36
    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverStateReader;->yOffset:I

    invoke-direct {p0, v7, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverStateReader;->littleEndianShort([BI)I

    move-result v10

    .line 37
    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverStateReader;->mapGroupOffset:I

    aget-byte v5, v7, v5

    and-int/lit16 v11, v5, 0xff

    .line 38
    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverStateReader;->mapNumberOffset:I

    aget-byte v5, v7, v5

    and-int/lit16 v12, v5, 0xff

    .line 39
    nop

    .line 34
    move-object v8, v1

    invoke-direct/range {v8 .. v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;-><init>(IIIILjava/lang/Integer;)V

    return-object v1
.end method
