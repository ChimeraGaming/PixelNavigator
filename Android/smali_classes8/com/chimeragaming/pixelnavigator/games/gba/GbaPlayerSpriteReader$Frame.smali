.class public final Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Frame;
.super Ljava/lang/Object;
.source "GbaPlayerSpriteReader.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Frame"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0010\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001B\'\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\u0006\u0010\u0007\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\t\u0010\u0010\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0011\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0012\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0013\u001a\u00020\u0005H\u00c6\u0003J1\u0010\u0014\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0005H\u00c6\u0001J\u0013\u0010\u0015\u001a\u00020\u00162\u0008\u0010\u0017\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0018\u001a\u00020\u0005H\u00d6\u0001J\t\u0010\u0019\u001a\u00020\u001aH\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\rR\u0011\u0010\u0007\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\r\u00a8\u0006\u001b"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Frame;",
        "",
        "bitmap",
        "Landroid/graphics/Bitmap;",
        "paletteIndex",
        "",
        "width",
        "height",
        "<init>",
        "(Landroid/graphics/Bitmap;III)V",
        "getBitmap",
        "()Landroid/graphics/Bitmap;",
        "getPaletteIndex",
        "()I",
        "getWidth",
        "getHeight",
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
.field private final bitmap:Landroid/graphics/Bitmap;

.field private final height:I

.field private final paletteIndex:I

.field private final width:I


# direct methods
.method public constructor <init>(Landroid/graphics/Bitmap;III)V
    .locals 1
    .param p1, "bitmap"    # Landroid/graphics/Bitmap;
    .param p2, "paletteIndex"    # I
    .param p3, "width"    # I
    .param p4, "height"    # I

    const-string v0, "bitmap"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Frame;->bitmap:Landroid/graphics/Bitmap;

    .line 14
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Frame;->paletteIndex:I

    .line 15
    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Frame;->width:I

    .line 16
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Frame;->height:I

    .line 12
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Frame;Landroid/graphics/Bitmap;IIIILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Frame;
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Frame;->bitmap:Landroid/graphics/Bitmap;

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Frame;->paletteIndex:I

    :cond_1
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_2

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Frame;->width:I

    :cond_2
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_3

    iget p4, p0, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Frame;->height:I

    :cond_3
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Frame;->copy(Landroid/graphics/Bitmap;III)Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Frame;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Landroid/graphics/Bitmap;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Frame;->bitmap:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public final component2()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Frame;->paletteIndex:I

    return v0
.end method

.method public final component3()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Frame;->width:I

    return v0
.end method

.method public final component4()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Frame;->height:I

    return v0
.end method

.method public final copy(Landroid/graphics/Bitmap;III)Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Frame;
    .locals 1

    const-string v0, "bitmap"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Frame;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Frame;-><init>(Landroid/graphics/Bitmap;III)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Frame;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Frame;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Frame;->bitmap:Landroid/graphics/Bitmap;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Frame;->bitmap:Landroid/graphics/Bitmap;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    return v2

    :cond_2
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Frame;->paletteIndex:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Frame;->paletteIndex:I

    if-eq v3, v4, :cond_3

    return v2

    :cond_3
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Frame;->width:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Frame;->width:I

    if-eq v3, v4, :cond_4

    return v2

    :cond_4
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Frame;->height:I

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Frame;->height:I

    if-eq v3, v1, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getBitmap()Landroid/graphics/Bitmap;
    .locals 1

    .line 13
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Frame;->bitmap:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public final getHeight()I
    .locals 1

    .line 16
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Frame;->height:I

    return v0
.end method

.method public final getPaletteIndex()I
    .locals 1

    .line 14
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Frame;->paletteIndex:I

    return v0
.end method

.method public final getWidth()I
    .locals 1

    .line 15
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Frame;->width:I

    return v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Frame;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->hashCode()I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Frame;->paletteIndex:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Frame;->width:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Frame;->height:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Frame;->bitmap:Landroid/graphics/Bitmap;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Frame;->paletteIndex:I

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Frame;->width:I

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader$Frame;->height:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Frame(bitmap="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ", paletteIndex="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", width="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", height="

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
