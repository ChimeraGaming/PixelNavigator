.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;
.super Ljava/lang/Object;
.source "BreathOfFireIIIChestCatalog.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0014\n\u0002\u0010\u000b\n\u0002\u0008\u0004\u0008\u0086\u0008\u0018\u00002\u00020\u0001B7\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\u0008\u001a\u00020\u0003\u0012\u0006\u0010\t\u001a\u00020\u0007\u00a2\u0006\u0004\u0008\n\u0010\u000bJ\t\u0010\u0014\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0015\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0016\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0017\u001a\u00020\u0007H\u00c6\u0003J\t\u0010\u0018\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0019\u001a\u00020\u0007H\u00c6\u0003JE\u0010\u001a\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00072\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u00032\u0008\u0008\u0002\u0010\t\u001a\u00020\u0007H\u00c6\u0001J\u0013\u0010\u001b\u001a\u00020\u001c2\u0008\u0010\u001d\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001e\u001a\u00020\u0003H\u00d6\u0001J\t\u0010\u001f\u001a\u00020\u0007H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\rR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\rR\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011R\u0011\u0010\u0008\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\rR\u0011\u0010\t\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0011\u00a8\u0006 "
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;",
        "",
        "areaId",
        "",
        "x",
        "y",
        "name",
        "",
        "stateIndex",
        "container",
        "<init>",
        "(IIILjava/lang/String;ILjava/lang/String;)V",
        "getAreaId",
        "()I",
        "getX",
        "getY",
        "getName",
        "()Ljava/lang/String;",
        "getStateIndex",
        "getContainer",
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
.field private final areaId:I

.field private final container:Ljava/lang/String;

.field private final name:Ljava/lang/String;

.field private final stateIndex:I

.field private final x:I

.field private final y:I


# direct methods
.method public constructor <init>(IIILjava/lang/String;ILjava/lang/String;)V
    .locals 1
    .param p1, "areaId"    # I
    .param p2, "x"    # I
    .param p3, "y"    # I
    .param p4, "name"    # Ljava/lang/String;
    .param p5, "stateIndex"    # I
    .param p6, "container"    # Ljava/lang/String;

    const-string v0, "name"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "container"

    invoke-static {p6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;->areaId:I

    .line 8
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;->x:I

    .line 9
    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;->y:I

    .line 10
    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;->name:Ljava/lang/String;

    .line 11
    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;->stateIndex:I

    .line 12
    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;->container:Ljava/lang/String;

    .line 6
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;IIILjava/lang/String;ILjava/lang/String;ILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;
    .locals 4

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_0

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;->areaId:I

    :cond_0
    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_1

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;->x:I

    :cond_1
    move p8, p2

    and-int/lit8 p2, p7, 0x4

    if-eqz p2, :cond_2

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;->y:I

    :cond_2
    move v0, p3

    and-int/lit8 p2, p7, 0x8

    if-eqz p2, :cond_3

    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;->name:Ljava/lang/String;

    :cond_3
    move-object v1, p4

    and-int/lit8 p2, p7, 0x10

    if-eqz p2, :cond_4

    iget p5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;->stateIndex:I

    :cond_4
    move v2, p5

    and-int/lit8 p2, p7, 0x20

    if-eqz p2, :cond_5

    iget-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;->container:Ljava/lang/String;

    :cond_5
    move-object v3, p6

    move-object p2, p0

    move p3, p1

    move p4, p8

    move p5, v0

    move-object p6, v1

    move p7, v2

    move-object p8, v3

    invoke-virtual/range {p2 .. p8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;->copy(IIILjava/lang/String;ILjava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;->areaId:I

    return v0
.end method

.method public final component2()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;->x:I

    return v0
.end method

.method public final component3()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;->y:I

    return v0
.end method

.method public final component4()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final component5()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;->stateIndex:I

    return v0
.end method

.method public final component6()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;->container:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(IIILjava/lang/String;ILjava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;
    .locals 8

    const-string v0, "name"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "container"

    invoke-static {p6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;

    move-object v1, v0

    move v2, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    move v6, p5

    move-object v7, p6

    invoke-direct/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;-><init>(IIILjava/lang/String;ILjava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;->areaId:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;->areaId:I

    if-eq v3, v4, :cond_2

    return v2

    :cond_2
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;->x:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;->x:I

    if-eq v3, v4, :cond_3

    return v2

    :cond_3
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;->y:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;->y:I

    if-eq v3, v4, :cond_4

    return v2

    :cond_4
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;->name:Ljava/lang/String;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;->name:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    return v2

    :cond_5
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;->stateIndex:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;->stateIndex:I

    if-eq v3, v4, :cond_6

    return v2

    :cond_6
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;->container:Ljava/lang/String;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;->container:Ljava/lang/String;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    return v2

    :cond_7
    return v0
.end method

.method public final getAreaId()I
    .locals 1

    .line 7
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;->areaId:I

    return v0
.end method

.method public final getContainer()Ljava/lang/String;
    .locals 1

    .line 12
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;->container:Ljava/lang/String;

    return-object v0
.end method

.method public final getName()Ljava/lang/String;
    .locals 1

    .line 10
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final getStateIndex()I
    .locals 1

    .line 11
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;->stateIndex:I

    return v0
.end method

.method public final getX()I
    .locals 1

    .line 8
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;->x:I

    return v0
.end method

.method public final getY()I
    .locals 1

    .line 9
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;->y:I

    return v0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;->areaId:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;->x:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;->y:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;->name:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;->stateIndex:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;->container:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 8

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;->areaId:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;->x:I

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;->y:I

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;->name:Ljava/lang/String;

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;->stateIndex:I

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;->container:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "BreathOfFireIIIChestDefinition(areaId="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ", x="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", y="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", name="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", stateIndex="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", container="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
