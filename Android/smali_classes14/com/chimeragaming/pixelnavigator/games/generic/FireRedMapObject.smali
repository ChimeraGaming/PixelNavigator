.class public final Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;
.super Ljava/lang/Object;
.source "FireRedAssetCatalog.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0011\n\u0002\u0010\u000b\n\u0002\u0008\r\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001B?\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u0012\u0006\u0010\u0008\u001a\u00020\u0003\u0012\u0006\u0010\t\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\n\u0010\u000bJ\t\u0010\u0017\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0018\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0019\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001a\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001b\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001c\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001d\u001a\u00020\u0003H\u00c6\u0003JO\u0010\u001e\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u00032\u0008\u0008\u0002\u0010\t\u001a\u00020\u0003H\u00c6\u0001J\u0013\u0010\u001f\u001a\u00020\u00152\u0008\u0010 \u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010!\u001a\u00020\u0003H\u00d6\u0001J\t\u0010\"\u001a\u00020#H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\rR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\rR\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\rR\u0011\u0010\u0007\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\rR\u0011\u0010\u0008\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\rR\u0011\u0010\t\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\rR\u0011\u0010\u0014\u001a\u00020\u00158F\u00a2\u0006\u0006\u001a\u0004\u0008\u0014\u0010\u0016\u00a8\u0006$"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;",
        "",
        "localId",
        "",
        "graphicsId",
        "x",
        "y",
        "flag",
        "movementType",
        "trainerType",
        "<init>",
        "(IIIIIII)V",
        "getLocalId",
        "()I",
        "getGraphicsId",
        "getX",
        "getY",
        "getFlag",
        "getMovementType",
        "getTrainerType",
        "isScriptPlaceholder",
        "",
        "()Z",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "component7",
        "copy",
        "equals",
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
.field private final flag:I

.field private final graphicsId:I

.field private final localId:I

.field private final movementType:I

.field private final trainerType:I

.field private final x:I

.field private final y:I


# direct methods
.method public constructor <init>(IIIIIII)V
    .locals 0
    .param p1, "localId"    # I
    .param p2, "graphicsId"    # I
    .param p3, "x"    # I
    .param p4, "y"    # I
    .param p5, "flag"    # I
    .param p6, "movementType"    # I
    .param p7, "trainerType"    # I

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->localId:I

    .line 28
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->graphicsId:I

    .line 29
    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->x:I

    .line 30
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->y:I

    .line 31
    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->flag:I

    .line 32
    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->movementType:I

    .line 33
    iput p7, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->trainerType:I

    .line 26
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;IIIIIIIILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;
    .locals 5

    and-int/lit8 p9, p8, 0x1

    if-eqz p9, :cond_0

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->localId:I

    :cond_0
    and-int/lit8 p9, p8, 0x2

    if-eqz p9, :cond_1

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->graphicsId:I

    :cond_1
    move p9, p2

    and-int/lit8 p2, p8, 0x4

    if-eqz p2, :cond_2

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->x:I

    :cond_2
    move v0, p3

    and-int/lit8 p2, p8, 0x8

    if-eqz p2, :cond_3

    iget p4, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->y:I

    :cond_3
    move v1, p4

    and-int/lit8 p2, p8, 0x10

    if-eqz p2, :cond_4

    iget p5, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->flag:I

    :cond_4
    move v2, p5

    and-int/lit8 p2, p8, 0x20

    if-eqz p2, :cond_5

    iget p6, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->movementType:I

    :cond_5
    move v3, p6

    and-int/lit8 p2, p8, 0x40

    if-eqz p2, :cond_6

    iget p7, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->trainerType:I

    :cond_6
    move v4, p7

    move-object p2, p0

    move p3, p1

    move p4, p9

    move p5, v0

    move p6, v1

    move p7, v2

    move p8, v3

    move p9, v4

    invoke-virtual/range {p2 .. p9}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->copy(IIIIIII)Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->localId:I

    return v0
.end method

.method public final component2()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->graphicsId:I

    return v0
.end method

.method public final component3()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->x:I

    return v0
.end method

.method public final component4()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->y:I

    return v0
.end method

.method public final component5()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->flag:I

    return v0
.end method

.method public final component6()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->movementType:I

    return v0
.end method

.method public final component7()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->trainerType:I

    return v0
.end method

.method public final copy(IIIIIII)Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;
    .locals 9

    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;

    move-object v0, v8

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    move/from16 v7, p7

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;-><init>(IIIIIII)V

    return-object v8
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->localId:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->localId:I

    if-eq v3, v4, :cond_2

    return v2

    :cond_2
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->graphicsId:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->graphicsId:I

    if-eq v3, v4, :cond_3

    return v2

    :cond_3
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->x:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->x:I

    if-eq v3, v4, :cond_4

    return v2

    :cond_4
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->y:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->y:I

    if-eq v3, v4, :cond_5

    return v2

    :cond_5
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->flag:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->flag:I

    if-eq v3, v4, :cond_6

    return v2

    :cond_6
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->movementType:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->movementType:I

    if-eq v3, v4, :cond_7

    return v2

    :cond_7
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->trainerType:I

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->trainerType:I

    if-eq v3, v1, :cond_8

    return v2

    :cond_8
    return v0
.end method

.method public final getFlag()I
    .locals 1

    .line 31
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->flag:I

    return v0
.end method

.method public final getGraphicsId()I
    .locals 1

    .line 28
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->graphicsId:I

    return v0
.end method

.method public final getLocalId()I
    .locals 1

    .line 27
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->localId:I

    return v0
.end method

.method public final getMovementType()I
    .locals 1

    .line 32
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->movementType:I

    return v0
.end method

.method public final getTrainerType()I
    .locals 1

    .line 33
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->trainerType:I

    return v0
.end method

.method public final getX()I
    .locals 1

    .line 29
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->x:I

    return v0
.end method

.method public final getY()I
    .locals 1

    .line 30
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->y:I

    return v0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->localId:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->graphicsId:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->x:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->y:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->flag:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->movementType:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->trainerType:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    return v0
.end method

.method public final isScriptPlaceholder()Z
    .locals 2

    .line 35
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->localId:I

    const/16 v1, 0x64

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 9

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->localId:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->graphicsId:I

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->x:I

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->y:I

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->flag:I

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->movementType:I

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;->trainerType:I

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "FireRedMapObject(localId="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, ", graphicsId="

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", x="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", y="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", flag="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", movementType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", trainerType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
