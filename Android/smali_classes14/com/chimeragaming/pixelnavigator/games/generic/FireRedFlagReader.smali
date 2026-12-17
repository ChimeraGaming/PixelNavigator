.class public final Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader;
.super Ljava/lang/Object;
.source "FireRedAssetCatalog.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Companion;,
        Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nFireRedAssetCatalog.kt\nKotlin\n*S Kotlin\n*F\n+ 1 FireRedAssetCatalog.kt\ncom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,327:1\n1#2:328\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0012\n\u0002\u0008\u0003\u0018\u0000 \u000f2\u00020\u0001:\u0002\u000e\u000fB\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J\u0008\u0010\t\u001a\u0004\u0018\u00010\nJ\u0010\u0010\u000b\u001a\u00020\u00052\u0006\u0010\u000c\u001a\u00020\rH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0010"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader;",
        "",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "saveBlockPointer",
        "",
        "flagsOffset",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JJ)V",
        "read",
        "Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;",
        "u32",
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
.field private static final Companion:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Companion;

.field public static final FLAGS_SIZE:I = 0x400
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# instance fields
.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

.field private final flagsOffset:J

.field private final saveBlockPointer:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Companion;

    return-void
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JJ)V
    .locals 1
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    .param p2, "saveBlockPointer"    # J
    .param p4, "flagsOffset"    # J

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 293
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 294
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 295
    iput-wide p2, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader;->saveBlockPointer:J

    .line 296
    iput-wide p4, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader;->flagsOffset:J

    .line 293
    return-void
.end method

.method private final u32([B)J
    .locals 7
    .param p1, "bytes"    # [B

    .line 314
    const/4 v0, 0x0

    aget-byte v0, p1, v0

    int-to-long v0, v0

    const-wide/16 v2, 0xff

    and-long/2addr v0, v2

    .line 315
    const/4 v4, 0x1

    aget-byte v4, p1, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x8

    shl-long/2addr v4, v6

    .line 314
    or-long/2addr v0, v4

    .line 316
    const/4 v4, 0x2

    aget-byte v4, p1, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x10

    shl-long/2addr v4, v6

    .line 314
    or-long/2addr v0, v4

    .line 317
    const/4 v4, 0x3

    aget-byte v4, p1, v4

    int-to-long v4, v4

    and-long/2addr v2, v4

    const/16 v4, 0x18

    shl-long/2addr v2, v4

    .line 314
    or-long/2addr v0, v2

    .line 317
    return-wide v0
.end method


# virtual methods
.method public final read()Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;
    .locals 8

    .line 299
    nop

    .line 300
    nop

    .line 299
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    iget-wide v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader;->saveBlockPointer:J

    const/4 v3, 0x4

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    move-object v2, v0

    .line 328
    .local v2, "it":[B
    const/4 v4, 0x0

    .line 299
    .local v4, "$i$a$-takeIf-FireRedFlagReader$read$pointer$1":I
    array-length v5, v2

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-ne v5, v3, :cond_0

    move v2, v6

    goto :goto_0

    :cond_0
    move v2, v7

    .end local v2    # "it":[B
    .end local v4    # "$i$a$-takeIf-FireRedFlagReader$read$pointer$1":I
    :goto_0
    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    move-object v0, v1

    .line 300
    :goto_1
    if-eqz v0, :cond_5

    .line 299
    nop

    .line 300
    nop

    .line 328
    .local v0, "p0":[B
    const/4 v2, 0x0

    .local v2, "$i$f$read$stub_for_inlining":I
    const/4 v3, 0x0

    .line 300
    .local v3, "$i$a$-let-FireRedFlagReader$read$pointer$2":I
    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader;->u32([B)J

    move-result-wide v2

    .line 299
    .end local v0    # "p0":[B
    .end local v2    # "$i$f$read$stub_for_inlining":I
    .end local v3    # "$i$a$-let-FireRedFlagReader$read$pointer$2":I
    nop

    .line 301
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

    .line 302
    :cond_3
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    iget-wide v4, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader;->flagsOffset:J

    add-long/2addr v4, v2

    const/16 v6, 0x400

    invoke-virtual {v0, v4, v5, v6}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    if-eqz v0, :cond_4

    .line 328
    .restart local v0    # "p0":[B
    const/4 v1, 0x0

    .local v1, "$i$f$read$stub_for_inlining$1":I
    const/4 v4, 0x0

    .line 302
    .local v4, "$i$a$-let-FireRedFlagReader$read$1":I
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;

    invoke-direct {v5, v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedFlagReader$Snapshot;-><init>([B)V

    move-object v1, v5

    .end local v0    # "p0":[B
    .end local v1    # "$i$f$read$stub_for_inlining$1":I
    .end local v4    # "$i$a$-let-FireRedFlagReader$read$1":I
    :cond_4
    return-object v1

    .line 300
    .end local v2    # "pointer":J
    :cond_5
    return-object v1
.end method
