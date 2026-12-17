.class final Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;
.super Ljava/lang/Object;
.source "BuuFuryTrackingView.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "LiveState"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0010\n\u0002\u0010\u000b\n\u0002\u0008\u0004\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\'\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\t\u0010\u0010\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0011\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0012\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0013\u001a\u00020\u0003H\u00c6\u0003J1\u0010\u0014\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0003H\u00c6\u0001J\u0013\u0010\u0015\u001a\u00020\u00162\u0008\u0010\u0017\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0018\u001a\u00020\u0003H\u00d6\u0001J\t\u0010\u0019\u001a\u00020\u0005H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000bR\u0011\u0010\u0007\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u000b\u00a8\u0006\u001a"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;",
        "",
        "areaCode",
        "",
        "areaName",
        "",
        "playerX",
        "playerY",
        "<init>",
        "(ILjava/lang/String;II)V",
        "getAreaCode",
        "()I",
        "getAreaName",
        "()Ljava/lang/String;",
        "getPlayerX",
        "getPlayerY",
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
.field private final areaCode:I

.field private final areaName:Ljava/lang/String;

.field private final playerX:I

.field private final playerY:I


# direct methods
.method public constructor <init>(ILjava/lang/String;II)V
    .locals 1
    .param p1, "areaCode"    # I
    .param p2, "areaName"    # Ljava/lang/String;
    .param p3, "playerX"    # I
    .param p4, "playerY"    # I

    const-string v0, "areaName"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;->areaCode:I

    .line 41
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;->areaName:Ljava/lang/String;

    .line 42
    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;->playerX:I

    .line 43
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;->playerY:I

    .line 39
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;ILjava/lang/String;IIILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;->areaCode:I

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;->areaName:Ljava/lang/String;

    :cond_1
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_2

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;->playerX:I

    :cond_2
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_3

    iget p4, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;->playerY:I

    :cond_3
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;->copy(ILjava/lang/String;II)Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;->areaCode:I

    return v0
.end method

.method public final component2()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;->areaName:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;->playerX:I

    return v0
.end method

.method public final component4()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;->playerY:I

    return v0
.end method

.method public final copy(ILjava/lang/String;II)Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;
    .locals 1

    const-string v0, "areaName"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;-><init>(ILjava/lang/String;II)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;->areaCode:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;->areaCode:I

    if-eq v3, v4, :cond_2

    return v2

    :cond_2
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;->areaName:Ljava/lang/String;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;->areaName:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    return v2

    :cond_3
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;->playerX:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;->playerX:I

    if-eq v3, v4, :cond_4

    return v2

    :cond_4
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;->playerY:I

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;->playerY:I

    if-eq v3, v1, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getAreaCode()I
    .locals 1

    .line 40
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;->areaCode:I

    return v0
.end method

.method public final getAreaName()Ljava/lang/String;
    .locals 1

    .line 41
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;->areaName:Ljava/lang/String;

    return-object v0
.end method

.method public final getPlayerX()I
    .locals 1

    .line 42
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;->playerX:I

    return v0
.end method

.method public final getPlayerY()I
    .locals 1

    .line 43
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;->playerY:I

    return v0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;->areaCode:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;->areaName:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;->playerX:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;->playerY:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;->areaCode:I

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;->areaName:Ljava/lang/String;

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;->playerX:I

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;->playerY:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "LiveState(areaCode="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ", areaName="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", playerX="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", playerY="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
