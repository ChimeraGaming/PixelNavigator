.class public final Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;
.super Ljava/lang/Object;
.source "UnboundLiveObjectReader.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0011\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001B1\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\t\u0010\nJ\t\u0010\u0012\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0013\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0014\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0015\u001a\u00020\u0007H\u00c6\u0003J\t\u0010\u0016\u001a\u00020\u0003H\u00c6\u0003J;\u0010\u0017\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00072\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u0003H\u00c6\u0001J\u0013\u0010\u0018\u001a\u00020\u00192\u0008\u0010\u001a\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001b\u001a\u00020\u0003H\u00d6\u0001J\t\u0010\u001c\u001a\u00020\u001dH\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000cR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000cR\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0011\u0010\u0008\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u000c\u00a8\u0006\u001e"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;",
        "",
        "localId",
        "",
        "mapX",
        "mapY",
        "bitmap",
        "Landroid/graphics/Bitmap;",
        "graphicsId",
        "<init>",
        "(IIILandroid/graphics/Bitmap;I)V",
        "getLocalId",
        "()I",
        "getMapX",
        "getMapY",
        "getBitmap",
        "()Landroid/graphics/Bitmap;",
        "getGraphicsId",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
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
.field private final bitmap:Landroid/graphics/Bitmap;

.field private final graphicsId:I

.field private final localId:I

.field private final mapX:I

.field private final mapY:I


# direct methods
.method public constructor <init>(IIILandroid/graphics/Bitmap;I)V
    .locals 1
    .param p1, "localId"    # I
    .param p2, "mapX"    # I
    .param p3, "mapY"    # I
    .param p4, "bitmap"    # Landroid/graphics/Bitmap;
    .param p5, "graphicsId"    # I

    const-string v0, "bitmap"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;->localId:I

    .line 14
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;->mapX:I

    .line 15
    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;->mapY:I

    .line 16
    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;->bitmap:Landroid/graphics/Bitmap;

    .line 17
    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;->graphicsId:I

    .line 12
    return-void
.end method

.method public synthetic constructor <init>(IIILandroid/graphics/Bitmap;IILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 6

    .line 12
    and-int/lit8 p6, p6, 0x10

    if-eqz p6, :cond_0

    .line 17
    const/4 p5, -0x1

    move v5, p5

    goto :goto_0

    .line 12
    :cond_0
    move v5, p5

    :goto_0
    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move-object v4, p4

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;-><init>(IIILandroid/graphics/Bitmap;I)V

    .line 18
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;IIILandroid/graphics/Bitmap;IILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;
    .locals 3

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;->localId:I

    :cond_0
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_1

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;->mapX:I

    :cond_1
    move p7, p2

    and-int/lit8 p2, p6, 0x4

    if-eqz p2, :cond_2

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;->mapY:I

    :cond_2
    move v0, p3

    and-int/lit8 p2, p6, 0x8

    if-eqz p2, :cond_3

    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;->bitmap:Landroid/graphics/Bitmap;

    :cond_3
    move-object v1, p4

    and-int/lit8 p2, p6, 0x10

    if-eqz p2, :cond_4

    iget p5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;->graphicsId:I

    :cond_4
    move v2, p5

    move-object p2, p0

    move p3, p1

    move p4, p7

    move p5, v0

    move-object p6, v1

    move p7, v2

    invoke-virtual/range {p2 .. p7}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;->copy(IIILandroid/graphics/Bitmap;I)Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;->localId:I

    return v0
.end method

.method public final component2()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;->mapX:I

    return v0
.end method

.method public final component3()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;->mapY:I

    return v0
.end method

.method public final component4()Landroid/graphics/Bitmap;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;->bitmap:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public final component5()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;->graphicsId:I

    return v0
.end method

.method public final copy(IIILandroid/graphics/Bitmap;I)Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;
    .locals 7

    const-string v0, "bitmap"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;

    move-object v1, v0

    move v2, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    move v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;-><init>(IIILandroid/graphics/Bitmap;I)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;->localId:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;->localId:I

    if-eq v3, v4, :cond_2

    return v2

    :cond_2
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;->mapX:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;->mapX:I

    if-eq v3, v4, :cond_3

    return v2

    :cond_3
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;->mapY:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;->mapY:I

    if-eq v3, v4, :cond_4

    return v2

    :cond_4
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;->bitmap:Landroid/graphics/Bitmap;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;->bitmap:Landroid/graphics/Bitmap;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    return v2

    :cond_5
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;->graphicsId:I

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;->graphicsId:I

    if-eq v3, v1, :cond_6

    return v2

    :cond_6
    return v0
.end method

.method public final getBitmap()Landroid/graphics/Bitmap;
    .locals 1

    .line 16
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;->bitmap:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public final getGraphicsId()I
    .locals 1

    .line 17
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;->graphicsId:I

    return v0
.end method

.method public final getLocalId()I
    .locals 1

    .line 13
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;->localId:I

    return v0
.end method

.method public final getMapX()I
    .locals 1

    .line 14
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;->mapX:I

    return v0
.end method

.method public final getMapY()I
    .locals 1

    .line 15
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;->mapY:I

    return v0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;->localId:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;->mapX:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;->mapY:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;->graphicsId:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 7

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;->localId:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;->mapX:I

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;->mapY:I

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;->bitmap:Landroid/graphics/Bitmap;

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;->graphicsId:I

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "UnboundLiveMapSprite(localId="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ", mapX="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mapY="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", bitmap="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", graphicsId="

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
