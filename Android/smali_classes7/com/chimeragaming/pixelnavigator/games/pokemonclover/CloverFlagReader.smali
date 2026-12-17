.class public final Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverFlagReader;
.super Ljava/lang/Object;
.source "CloverFlagReader.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverFlagReader$Companion;,
        Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverFlagReader$Snapshot;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCloverFlagReader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CloverFlagReader.kt\ncom/chimeragaming/pixelnavigator/games/pokemonclover/CloverFlagReader\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,38:1\n1#2:39\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0012\n\u0002\u0008\u0003\u0018\u0000 \r2\u00020\u0001:\u0002\u000c\rB\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007J\u0010\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000bH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000e"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverFlagReader;",
        "",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V",
        "read",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverFlagReader$Snapshot;",
        "littleEndianInt",
        "",
        "bytes",
        "",
        "Snapshot",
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
.field private static final Companion:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverFlagReader$Companion;

.field public static final FLAGS_OFFSET:J = 0xee0L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final FLAGS_SIZE:I = 0x1200
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# instance fields
.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverFlagReader$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverFlagReader$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverFlagReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverFlagReader$Companion;

    return-void
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V
    .locals 1
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverFlagReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    return-void
.end method

.method private final littleEndianInt([B)I
    .locals 2
    .param p1, "bytes"    # [B

    .line 28
    const/4 v0, 0x0

    aget-byte v0, p1, v0

    and-int/lit16 v0, v0, 0xff

    .line 29
    const/4 v1, 0x1

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    .line 28
    or-int/2addr v0, v1

    .line 30
    const/4 v1, 0x2

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    .line 28
    or-int/2addr v0, v1

    .line 31
    const/4 v1, 0x3

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x18

    .line 28
    or-int/2addr v0, v1

    .line 31
    return v0
.end method


# virtual methods
.method public final read()Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverFlagReader$Snapshot;
    .locals 8

    .line 8
    nop

    .line 12
    nop

    .line 11
    nop

    .line 10
    nop

    .line 8
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverFlagReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v1, 0x3005008

    const/4 v3, 0x4

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    .line 9
    const/4 v1, 0x0

    if-eqz v0, :cond_5

    .line 8
    nop

    .line 9
    move-object v2, v0

    .line 39
    .local v2, "it":[B
    const/4 v4, 0x0

    .line 9
    .local v4, "$i$a$-takeIf-CloverFlagReader$read$pointer$1":I
    array-length v5, v2

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-lt v5, v3, :cond_0

    move v2, v6

    goto :goto_0

    :cond_0
    move v2, v7

    .end local v2    # "it":[B
    .end local v4    # "$i$a$-takeIf-CloverFlagReader$read$pointer$1":I
    :goto_0
    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    move-object v0, v1

    .line 10
    :goto_1
    if-eqz v0, :cond_5

    .line 8
    nop

    .line 10
    nop

    .line 39
    .local v0, "p0":[B
    const/4 v2, 0x0

    .local v2, "$i$f$read$stub_for_inlining":I
    const/4 v3, 0x0

    .line 10
    .local v3, "$i$a$-let-CloverFlagReader$read$pointer$2":I
    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverFlagReader;->littleEndianInt([B)I

    move-result v0

    .line 11
    .end local v0    # "p0":[B
    .end local v2    # "$i$f$read$stub_for_inlining":I
    .end local v3    # "$i$a$-let-CloverFlagReader$read$pointer$2":I
    nop

    .line 8
    nop

    .line 11
    int-to-long v2, v0

    .line 12
    nop

    .line 8
    nop

    .line 12
    const-wide v4, 0xffffffffL

    and-long/2addr v2, v4

    .line 8
    nop

    .line 14
    .local v2, "pointer":J
    const-wide/32 v4, 0x2000000

    cmp-long v0, v4, v2

    if-gtz v0, :cond_2

    const-wide/32 v4, 0x2040000

    cmp-long v0, v2, v4

    if-gez v0, :cond_2

    goto :goto_2

    :cond_2
    move v6, v7

    :goto_2
    if-nez v6, :cond_3

    return-object v1

    .line 15
    :cond_3
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverFlagReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/16 v4, 0xee0

    add-long/2addr v4, v2

    const/16 v6, 0x1200

    invoke-virtual {v0, v4, v5, v6}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    if-eqz v0, :cond_4

    .line 39
    .restart local v0    # "p0":[B
    const/4 v1, 0x0

    .local v1, "$i$f$read$stub_for_inlining$1":I
    const/4 v4, 0x0

    .line 15
    .local v4, "$i$a$-let-CloverFlagReader$read$1":I
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverFlagReader$Snapshot;

    invoke-direct {v5, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverFlagReader$Snapshot;-><init>([B)V

    move-object v1, v5

    .end local v0    # "p0":[B
    .end local v1    # "$i$f$read$stub_for_inlining$1":I
    .end local v4    # "$i$a$-let-CloverFlagReader$read$1":I
    :cond_4
    return-object v1

    .line 13
    .end local v2    # "pointer":J
    :cond_5
    return-object v1
.end method
