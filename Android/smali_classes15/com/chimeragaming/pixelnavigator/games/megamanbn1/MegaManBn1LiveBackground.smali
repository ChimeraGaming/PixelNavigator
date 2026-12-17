.class public final Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;
.super Ljava/lang/Object;
.source "MegaManBn1LiveBackgroundReader.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0013\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001B/\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\u0006\u0010\u0007\u001a\u00020\u0005\u0012\u0006\u0010\u0008\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\t\u0010\nJ\t\u0010\u0012\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0013\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0014\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0015\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0016\u001a\u00020\u0005H\u00c6\u0003J;\u0010\u0017\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u0005H\u00c6\u0001J\u0013\u0010\u0018\u001a\u00020\u00192\u0008\u0010\u001a\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001b\u001a\u00020\u0005H\u00d6\u0001J\t\u0010\u001c\u001a\u00020\u001dH\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0011\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u000eR\u0011\u0010\u0007\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u000eR\u0011\u0010\u0008\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u000e\u00a8\u0006\u001e"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;",
        "",
        "bitmap",
        "Landroid/graphics/Bitmap;",
        "playerScreenX",
        "",
        "playerScreenY",
        "scrollX",
        "scrollY",
        "<init>",
        "(Landroid/graphics/Bitmap;IIII)V",
        "getBitmap",
        "()Landroid/graphics/Bitmap;",
        "getPlayerScreenX",
        "()I",
        "getPlayerScreenY",
        "getScrollX",
        "getScrollY",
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

.field private final playerScreenX:I

.field private final playerScreenY:I

.field private final scrollX:I

.field private final scrollY:I


# direct methods
.method public constructor <init>(Landroid/graphics/Bitmap;IIII)V
    .locals 1
    .param p1, "bitmap"    # Landroid/graphics/Bitmap;
    .param p2, "playerScreenX"    # I
    .param p3, "playerScreenY"    # I
    .param p4, "scrollX"    # I
    .param p5, "scrollY"    # I

    const-string v0, "bitmap"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;->bitmap:Landroid/graphics/Bitmap;

    .line 9
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;->playerScreenX:I

    .line 10
    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;->playerScreenY:I

    .line 11
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;->scrollX:I

    .line 12
    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;->scrollY:I

    .line 7
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;Landroid/graphics/Bitmap;IIIIILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;
    .locals 3

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;->bitmap:Landroid/graphics/Bitmap;

    :cond_0
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_1

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;->playerScreenX:I

    :cond_1
    move p7, p2

    and-int/lit8 p2, p6, 0x4

    if-eqz p2, :cond_2

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;->playerScreenY:I

    :cond_2
    move v0, p3

    and-int/lit8 p2, p6, 0x8

    if-eqz p2, :cond_3

    iget p4, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;->scrollX:I

    :cond_3
    move v1, p4

    and-int/lit8 p2, p6, 0x10

    if-eqz p2, :cond_4

    iget p5, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;->scrollY:I

    :cond_4
    move v2, p5

    move-object p2, p0

    move-object p3, p1

    move p4, p7

    move p5, v0

    move p6, v1

    move p7, v2

    invoke-virtual/range {p2 .. p7}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;->copy(Landroid/graphics/Bitmap;IIII)Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Landroid/graphics/Bitmap;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;->bitmap:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public final component2()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;->playerScreenX:I

    return v0
.end method

.method public final component3()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;->playerScreenY:I

    return v0
.end method

.method public final component4()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;->scrollX:I

    return v0
.end method

.method public final component5()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;->scrollY:I

    return v0
.end method

.method public final copy(Landroid/graphics/Bitmap;IIII)Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;
    .locals 7

    const-string v0, "bitmap"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;

    move-object v1, v0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;-><init>(Landroid/graphics/Bitmap;IIII)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;->bitmap:Landroid/graphics/Bitmap;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;->bitmap:Landroid/graphics/Bitmap;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    return v2

    :cond_2
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;->playerScreenX:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;->playerScreenX:I

    if-eq v3, v4, :cond_3

    return v2

    :cond_3
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;->playerScreenY:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;->playerScreenY:I

    if-eq v3, v4, :cond_4

    return v2

    :cond_4
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;->scrollX:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;->scrollX:I

    if-eq v3, v4, :cond_5

    return v2

    :cond_5
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;->scrollY:I

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;->scrollY:I

    if-eq v3, v1, :cond_6

    return v2

    :cond_6
    return v0
.end method

.method public final getBitmap()Landroid/graphics/Bitmap;
    .locals 1

    .line 8
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;->bitmap:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public final getPlayerScreenX()I
    .locals 1

    .line 9
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;->playerScreenX:I

    return v0
.end method

.method public final getPlayerScreenY()I
    .locals 1

    .line 10
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;->playerScreenY:I

    return v0
.end method

.method public final getScrollX()I
    .locals 1

    .line 11
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;->scrollX:I

    return v0
.end method

.method public final getScrollY()I
    .locals 1

    .line 12
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;->scrollY:I

    return v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->hashCode()I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;->playerScreenX:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;->playerScreenY:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;->scrollX:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;->scrollY:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 7

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;->bitmap:Landroid/graphics/Bitmap;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;->playerScreenX:I

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;->playerScreenY:I

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;->scrollX:I

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveBackground;->scrollY:I

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "MegaManBn1LiveBackground(bitmap="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ", playerScreenX="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", playerScreenY="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", scrollX="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", scrollY="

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
