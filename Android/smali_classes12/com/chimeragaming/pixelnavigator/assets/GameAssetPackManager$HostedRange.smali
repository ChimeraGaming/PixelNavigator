.class final Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;
.super Ljava/lang/Object;
.source "GameAssetPackManager.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "HostedRange"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0002\u0008\r\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\t\u0010\u000c\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\r\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u000e\u001a\u00020\u0003H\u00c6\u0003J\'\u0010\u000f\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u0003H\u00c6\u0001J\u0013\u0010\u0010\u001a\u00020\u00112\u0008\u0010\u0012\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0013\u001a\u00020\u0014H\u00d6\u0001J\t\u0010\u0015\u001a\u00020\u0016H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\tR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\t\u00a8\u0006\u0017"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;",
        "",
        "start",
        "",
        "end",
        "total",
        "<init>",
        "(JJJ)V",
        "getStart",
        "()J",
        "getEnd",
        "getTotal",
        "component1",
        "component2",
        "component3",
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
.field private final end:J

.field private final start:J

.field private final total:J


# direct methods
.method public constructor <init>(JJJ)V
    .locals 0
    .param p1, "start"    # J
    .param p3, "end"    # J
    .param p5, "total"    # J

    .line 537
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 538
    iput-wide p1, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;->start:J

    .line 539
    iput-wide p3, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;->end:J

    .line 540
    iput-wide p5, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;->total:J

    .line 537
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;JJJILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;
    .locals 7

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_0

    iget-wide p1, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;->start:J

    :cond_0
    move-wide v1, p1

    and-int/lit8 p1, p7, 0x2

    if-eqz p1, :cond_1

    iget-wide p3, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;->end:J

    :cond_1
    move-wide v3, p3

    and-int/lit8 p1, p7, 0x4

    if-eqz p1, :cond_2

    iget-wide p5, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;->total:J

    :cond_2
    move-wide v5, p5

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;->copy(JJJ)Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()J
    .locals 2

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;->start:J

    return-wide v0
.end method

.method public final component2()J
    .locals 2

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;->end:J

    return-wide v0
.end method

.method public final component3()J
    .locals 2

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;->total:J

    return-wide v0
.end method

.method public final copy(JJJ)Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;
    .locals 8

    new-instance v7, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;

    move-object v0, v7

    move-wide v1, p1

    move-wide v3, p3

    move-wide v5, p5

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;-><init>(JJJ)V

    return-object v7
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;

    iget-wide v3, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;->start:J

    iget-wide v5, v1, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;->start:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_2

    return v2

    :cond_2
    iget-wide v3, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;->end:J

    iget-wide v5, v1, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;->end:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_3

    return v2

    :cond_3
    iget-wide v3, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;->total:J

    iget-wide v5, v1, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;->total:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getEnd()J
    .locals 2

    .line 539
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;->end:J

    return-wide v0
.end method

.method public final getStart()J
    .locals 2

    .line 538
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;->start:J

    return-wide v0
.end method

.method public final getTotal()J
    .locals 2

    .line 540
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;->total:J

    return-wide v0
.end method

.method public hashCode()I
    .locals 4

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;->start:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-wide v2, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;->end:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-wide v2, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;->total:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 8

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;->start:J

    iget-wide v2, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;->end:J

    iget-wide v4, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$HostedRange;->total:J

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "HostedRange(start="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", end="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", total="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
