.class final Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
.super Ljava/lang/Object;
.source "MinishCapMapDecoder.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ReadRange"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u000c\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\t\u0010\u000e\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u000f\u001a\u00020\u0005H\u00c6\u0003J\u001d\u0010\u0010\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005H\u00c6\u0001J\u0013\u0010\u0011\u001a\u00020\u00122\u0008\u0010\u0013\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0014\u001a\u00020\u0005H\u00d6\u0001J\t\u0010\u0015\u001a\u00020\u0016H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u000c\u001a\u00020\u00038F\u00a2\u0006\u0006\u001a\u0004\u0008\r\u0010\t\u00a8\u0006\u0017"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;",
        "",
        "address",
        "",
        "size",
        "",
        "<init>",
        "(JI)V",
        "getAddress",
        "()J",
        "getSize",
        "()I",
        "endExclusive",
        "getEndExclusive",
        "component1",
        "component2",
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

.field private final size:I


# direct methods
.method public constructor <init>(JI)V
    .locals 0
    .param p1, "address"    # J
    .param p3, "size"    # I

    .line 721
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;->address:J

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;->size:I

    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;JIILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget-wide p1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;->address:J

    :cond_0
    and-int/lit8 p4, p4, 0x2

    if-eqz p4, :cond_1

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;->size:I

    :cond_1
    invoke-virtual {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;->copy(JI)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()J
    .locals 2

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;->address:J

    return-wide v0
.end method

.method public final component2()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;->size:I

    return v0
.end method

.method public final copy(JI)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .locals 1

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    invoke-direct {v0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;-><init>(JI)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    iget-wide v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;->address:J

    iget-wide v5, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;->address:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_2

    return v2

    :cond_2
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;->size:I

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;->size:I

    if-eq v3, v1, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getAddress()J
    .locals 2

    .line 721
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;->address:J

    return-wide v0
.end method

.method public final getEndExclusive()J
    .locals 4

    .line 722
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;->address:J

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;->size:I

    int-to-long v2, v2

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public final getSize()I
    .locals 1

    .line 721
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;->size:I

    return v0
.end method

.method public hashCode()I
    .locals 3

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;->address:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;->size:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;->address:J

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;->size:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ReadRange(address="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", size="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
