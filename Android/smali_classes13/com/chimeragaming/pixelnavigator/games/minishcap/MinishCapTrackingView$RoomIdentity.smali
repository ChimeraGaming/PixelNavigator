.class final Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;
.super Ljava/lang/Object;
.source "MinishCapTrackingView.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "RoomIdentity"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0016\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B7\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u0012\u0006\u0010\u0008\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\t\u0010\nJ\t\u0010\u0012\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0013\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0014\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0015\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0016\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0017\u001a\u00020\u0003H\u00c6\u0003JE\u0010\u0018\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u0003H\u00c6\u0001J\u0013\u0010\u0019\u001a\u00020\u001a2\u0008\u0010\u001b\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001c\u001a\u00020\u0003H\u00d6\u0001J\t\u0010\u001d\u001a\u00020\u001eH\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000cR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000cR\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u000cR\u0011\u0010\u0007\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u000cR\u0011\u0010\u0008\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u000c\u00a8\u0006\u001f"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;",
        "",
        "area",
        "",
        "room",
        "originX",
        "originY",
        "width",
        "height",
        "<init>",
        "(IIIIII)V",
        "getArea",
        "()I",
        "getRoom",
        "getOriginX",
        "getOriginY",
        "getWidth",
        "getHeight",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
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
.field private final area:I

.field private final height:I

.field private final originX:I

.field private final originY:I

.field private final room:I

.field private final width:I


# direct methods
.method public constructor <init>(IIIIII)V
    .locals 0
    .param p1, "area"    # I
    .param p2, "room"    # I
    .param p3, "originX"    # I
    .param p4, "originY"    # I
    .param p5, "width"    # I
    .param p6, "height"    # I

    .line 625
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 626
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;->area:I

    .line 627
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;->room:I

    .line 628
    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;->originX:I

    .line 629
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;->originY:I

    .line 630
    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;->width:I

    .line 631
    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;->height:I

    .line 625
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;IIIIIIILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;
    .locals 4

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_0

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;->area:I

    :cond_0
    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_1

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;->room:I

    :cond_1
    move p8, p2

    and-int/lit8 p2, p7, 0x4

    if-eqz p2, :cond_2

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;->originX:I

    :cond_2
    move v0, p3

    and-int/lit8 p2, p7, 0x8

    if-eqz p2, :cond_3

    iget p4, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;->originY:I

    :cond_3
    move v1, p4

    and-int/lit8 p2, p7, 0x10

    if-eqz p2, :cond_4

    iget p5, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;->width:I

    :cond_4
    move v2, p5

    and-int/lit8 p2, p7, 0x20

    if-eqz p2, :cond_5

    iget p6, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;->height:I

    :cond_5
    move v3, p6

    move-object p2, p0

    move p3, p1

    move p4, p8

    move p5, v0

    move p6, v1

    move p7, v2

    move p8, v3

    invoke-virtual/range {p2 .. p8}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;->copy(IIIIII)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;->area:I

    return v0
.end method

.method public final component2()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;->room:I

    return v0
.end method

.method public final component3()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;->originX:I

    return v0
.end method

.method public final component4()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;->originY:I

    return v0
.end method

.method public final component5()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;->width:I

    return v0
.end method

.method public final component6()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;->height:I

    return v0
.end method

.method public final copy(IIIIII)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;
    .locals 8

    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;

    move-object v0, v7

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;-><init>(IIIIII)V

    return-object v7
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;->area:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;->area:I

    if-eq v3, v4, :cond_2

    return v2

    :cond_2
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;->room:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;->room:I

    if-eq v3, v4, :cond_3

    return v2

    :cond_3
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;->originX:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;->originX:I

    if-eq v3, v4, :cond_4

    return v2

    :cond_4
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;->originY:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;->originY:I

    if-eq v3, v4, :cond_5

    return v2

    :cond_5
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;->width:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;->width:I

    if-eq v3, v4, :cond_6

    return v2

    :cond_6
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;->height:I

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;->height:I

    if-eq v3, v1, :cond_7

    return v2

    :cond_7
    return v0
.end method

.method public final getArea()I
    .locals 1

    .line 626
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;->area:I

    return v0
.end method

.method public final getHeight()I
    .locals 1

    .line 631
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;->height:I

    return v0
.end method

.method public final getOriginX()I
    .locals 1

    .line 628
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;->originX:I

    return v0
.end method

.method public final getOriginY()I
    .locals 1

    .line 629
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;->originY:I

    return v0
.end method

.method public final getRoom()I
    .locals 1

    .line 627
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;->room:I

    return v0
.end method

.method public final getWidth()I
    .locals 1

    .line 630
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;->width:I

    return v0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;->area:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;->room:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;->originX:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;->originY:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;->width:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;->height:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 8

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;->area:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;->room:I

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;->originX:I

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;->originY:I

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;->width:I

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;->height:I

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "RoomIdentity(area="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ", room="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", originX="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", originY="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", width="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", height="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
