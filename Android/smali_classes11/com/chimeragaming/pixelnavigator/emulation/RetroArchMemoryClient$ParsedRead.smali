.class final Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$ParsedRead;
.super Ljava/lang/Object;
.source "RetroArchMemoryClient.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ParsedRead"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u0012\n\u0002\u0008\n\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u0019\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\t\u0010\u000c\u001a\u00020\u0003H\u00c6\u0003J\u000b\u0010\r\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J\u001f\u0010\u000e\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\u00c6\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0012\u001a\u00020\u0013H\u00d6\u0001J\t\u0010\u0014\u001a\u00020\u0015H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000b\u00a8\u0006\u0016"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$ParsedRead;",
        "",
        "address",
        "",
        "bytes",
        "",
        "<init>",
        "(J[B)V",
        "getAddress",
        "()J",
        "getBytes",
        "()[B",
        "component1",
        "component2",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "",
        "toString",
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
.field private final address:J

.field private final bytes:[B


# direct methods
.method public constructor <init>(J[B)V
    .locals 0
    .param p1, "address"    # J
    .param p3, "bytes"    # [B

    .line 217
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$ParsedRead;->address:J

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$ParsedRead;->bytes:[B

    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$ParsedRead;J[BILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$ParsedRead;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget-wide p1, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$ParsedRead;->address:J

    :cond_0
    and-int/lit8 p4, p4, 0x2

    if-eqz p4, :cond_1

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$ParsedRead;->bytes:[B

    :cond_1
    invoke-virtual {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$ParsedRead;->copy(J[B)Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$ParsedRead;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()J
    .locals 2

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$ParsedRead;->address:J

    return-wide v0
.end method

.method public final component2()[B
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$ParsedRead;->bytes:[B

    return-object v0
.end method

.method public final copy(J[B)Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$ParsedRead;
    .locals 1

    new-instance v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$ParsedRead;

    invoke-direct {v0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$ParsedRead;-><init>(J[B)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$ParsedRead;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$ParsedRead;

    iget-wide v3, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$ParsedRead;->address:J

    iget-wide v5, v1, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$ParsedRead;->address:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_2

    return v2

    :cond_2
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$ParsedRead;->bytes:[B

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$ParsedRead;->bytes:[B

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getAddress()J
    .locals 2

    .line 217
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$ParsedRead;->address:J

    return-wide v0
.end method

.method public final getBytes()[B
    .locals 1

    .line 217
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$ParsedRead;->bytes:[B

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$ParsedRead;->address:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$ParsedRead;->bytes:[B

    if-nez v2, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$ParsedRead;->bytes:[B

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([B)I

    move-result v2

    :goto_0
    add-int/2addr v1, v2

    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$ParsedRead;->address:J

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient$ParsedRead;->bytes:[B

    invoke-static {v2}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ParsedRead(address="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", bytes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
