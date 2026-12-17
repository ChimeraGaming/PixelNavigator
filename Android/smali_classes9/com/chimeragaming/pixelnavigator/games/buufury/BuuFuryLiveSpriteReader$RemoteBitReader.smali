.class final Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;
.super Ljava/lang/Object;
.source "BuuFuryLiveSpriteReader.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "RemoteBitReader"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nBuuFuryLiveSpriteReader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 BuuFuryLiveSpriteReader.kt\ncom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,513:1\n1#2:514\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0003\n\u0002\u0010\u0012\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0006\n\u0002\u0010\u0002\n\u0000\u0008\u0082\u0004\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0006\u0010\u000c\u001a\u00020\tJ\u000e\u0010\r\u001a\u00020\t2\u0006\u0010\u000e\u001a\u00020\tJ\u0008\u0010\u000f\u001a\u00020\u0010H\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0003X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;",
        "",
        "address",
        "",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;J)V",
        "bytes",
        "",
        "byteOffset",
        "",
        "word",
        "remaining",
        "bit",
        "bits",
        "count",
        "refill",
        "",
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
.field private address:J

.field private byteOffset:I

.field private bytes:[B

.field private remaining:I

.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;

.field private word:J


# direct methods
.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;J)V
    .locals 1
    .param p1, "this$0"    # Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;
    .param p2, "address"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)V"
        }
    .end annotation

    .line 416
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;->this$0:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p2, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;->address:J

    .line 417
    const/4 v0, 0x0

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;->bytes:[B

    .line 416
    return-void
.end method

.method private final refill()V
    .locals 4

    .line 442
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;->this$0:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->access$getClient$p(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;)Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    move-result-object v0

    iget-wide v1, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;->address:J

    const/16 v3, 0x300

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;->bytes:[B

    .line 443
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;->address:J

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;->bytes:[B

    array-length v2, v2

    int-to-long v2, v2

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;->address:J

    .line 444
    const/4 v0, 0x0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;->byteOffset:I

    .line 445
    return-void

    .line 442
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "compressed frame ended early"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public final bit()I
    .locals 5

    .line 423
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;->remaining:I

    if-nez v0, :cond_1

    .line 424
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;->byteOffset:I

    add-int/lit8 v0, v0, 0x4

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;->bytes:[B

    array-length v1, v1

    if-le v0, v1, :cond_0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;->refill()V

    .line 425
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;->this$0:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;->bytes:[B

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;->byteOffset:I

    invoke-static {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->access$u32(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;[BI)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;->word:J

    .line 426
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;->byteOffset:I

    add-int/lit8 v0, v0, 0x4

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;->byteOffset:I

    .line 427
    const/16 v0, 0x20

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;->remaining:I

    .line 429
    :cond_1
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;->word:J

    const/16 v2, 0x1f

    ushr-long/2addr v0, v2

    long-to-int v0, v0

    .line 430
    .local v0, "value":I
    iget-wide v1, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;->word:J

    const/4 v3, 0x1

    shl-long/2addr v1, v3

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    iput-wide v1, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;->word:J

    .line 431
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;->remaining:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;->remaining:I

    .line 432
    return v0
.end method

.method public final bits(I)I
    .locals 6
    .param p1, "count"    # I

    .line 436
    const/4 v0, 0x0

    .line 437
    .local v0, "value":I
    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_0

    move v2, v1

    .line 514
    .local v2, "it":I
    const/4 v3, 0x0

    .line 437
    .local v3, "$i$a$-repeat-BuuFuryLiveSpriteReader$RemoteBitReader$bits$1":I
    shl-int/lit8 v4, v0, 0x1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;->bit()I

    move-result v5

    or-int v0, v4, v5

    .end local v2    # "it":I
    .end local v3    # "$i$a$-repeat-BuuFuryLiveSpriteReader$RemoteBitReader$bits$1":I
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 438
    :cond_0
    return v0
.end method
