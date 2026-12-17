.class final Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;
.super Ljava/lang/Object;
.source "MinishCapMapDecoder.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ReadChunk"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0010\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\'\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\u0008\u001a\u00020\u0007\u00a2\u0006\u0004\u0008\t\u0010\nJ\t\u0010\u0012\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0013\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0014\u001a\u00020\u0007H\u00c6\u0003J\t\u0010\u0015\u001a\u00020\u0007H\u00c6\u0003J1\u0010\u0016\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00072\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u0007H\u00c6\u0001J\u0013\u0010\u0017\u001a\u00020\u00182\u0008\u0010\u0019\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001a\u001a\u00020\u0007H\u00d6\u0001J\t\u0010\u001b\u001a\u00020\u001cH\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0011\u0010\u0008\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0010\u00a8\u0006\u001d"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;",
        "",
        "owner",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;",
        "address",
        "",
        "ownerOffset",
        "",
        "size",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;JII)V",
        "getOwner",
        "()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;",
        "getAddress",
        "()J",
        "getOwnerOffset",
        "()I",
        "getSize",
        "component1",
        "component2",
        "component3",
        "component4",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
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

.field private final owner:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

.field private final ownerOffset:I

.field private final size:I


# direct methods
.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;JII)V
    .locals 1
    .param p1, "owner"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .param p2, "address"    # J
    .param p4, "ownerOffset"    # I
    .param p5, "size"    # I

    const-string v0, "owner"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 725
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 726
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;->owner:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    .line 727
    iput-wide p2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;->address:J

    .line 728
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;->ownerOffset:I

    .line 729
    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;->size:I

    .line 725
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;JIIILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;
    .locals 3

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;->owner:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    :cond_0
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_1

    iget-wide p2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;->address:J

    :cond_1
    move-wide v0, p2

    and-int/lit8 p2, p6, 0x4

    if-eqz p2, :cond_2

    iget p4, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;->ownerOffset:I

    :cond_2
    move p7, p4

    and-int/lit8 p2, p6, 0x8

    if-eqz p2, :cond_3

    iget p5, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;->size:I

    :cond_3
    move v2, p5

    move-object p2, p0

    move-object p3, p1

    move-wide p4, v0

    move p6, p7

    move p7, v2

    invoke-virtual/range {p2 .. p7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;->copy(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;JII)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;->owner:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    return-object v0
.end method

.method public final component2()J
    .locals 2

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;->address:J

    return-wide v0
.end method

.method public final component3()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;->ownerOffset:I

    return v0
.end method

.method public final component4()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;->size:I

    return v0
.end method

.method public final copy(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;JII)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;
    .locals 7

    const-string v0, "owner"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;

    move-object v1, v0

    move-object v2, p1

    move-wide v3, p2

    move v5, p4

    move v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;-><init>(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;JII)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;->owner:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;->owner:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    return v2

    :cond_2
    iget-wide v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;->address:J

    iget-wide v5, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;->address:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_3

    return v2

    :cond_3
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;->ownerOffset:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;->ownerOffset:I

    if-eq v3, v4, :cond_4

    return v2

    :cond_4
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;->size:I

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;->size:I

    if-eq v3, v1, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getAddress()J
    .locals 2

    .line 727
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;->address:J

    return-wide v0
.end method

.method public final getOwner()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .locals 1

    .line 726
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;->owner:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    return-object v0
.end method

.method public final getOwnerOffset()I
    .locals 1

    .line 728
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;->ownerOffset:I

    return v0
.end method

.method public final getSize()I
    .locals 1

    .line 729
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;->size:I

    return v0
.end method

.method public hashCode()I
    .locals 4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;->owner:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;->hashCode()I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-wide v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;->address:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;->ownerOffset:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;->size:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 7

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;->owner:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    iget-wide v1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;->address:J

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;->ownerOffset:I

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;->size:I

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "ReadChunk(owner="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ", address="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", ownerOffset="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", size="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
