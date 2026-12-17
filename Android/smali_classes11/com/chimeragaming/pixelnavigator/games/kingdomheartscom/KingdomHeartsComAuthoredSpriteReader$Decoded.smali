.class final Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;
.super Ljava/lang/Object;
.source "KingdomHeartsComAuthoredSpriteReader.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Decoded"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\r\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J\t\u0010\u000e\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u000f\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0010\u001a\u00020\u0005H\u00c6\u0003J\'\u0010\u0011\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0005H\u00c6\u0001J\u0013\u0010\u0012\u001a\u00020\u00132\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0015\u001a\u00020\u0005H\u00d6\u0001J\t\u0010\u0016\u001a\u00020\u0017H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000c\u00a8\u0006\u0018"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;",
        "",
        "bitmap",
        "Landroid/graphics/Bitmap;",
        "left",
        "",
        "top",
        "<init>",
        "(Landroid/graphics/Bitmap;II)V",
        "getBitmap",
        "()Landroid/graphics/Bitmap;",
        "getLeft",
        "()I",
        "getTop",
        "component1",
        "component2",
        "component3",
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

.field private final left:I

.field private final top:I


# direct methods
.method public constructor <init>(Landroid/graphics/Bitmap;II)V
    .locals 1
    .param p1, "bitmap"    # Landroid/graphics/Bitmap;
    .param p2, "left"    # I
    .param p3, "top"    # I

    const-string v0, "bitmap"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 189
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;->bitmap:Landroid/graphics/Bitmap;

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;->left:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;->top:I

    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;Landroid/graphics/Bitmap;IIILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;->bitmap:Landroid/graphics/Bitmap;

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;->left:I

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;->top:I

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;->copy(Landroid/graphics/Bitmap;II)Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Landroid/graphics/Bitmap;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;->bitmap:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public final component2()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;->left:I

    return v0
.end method

.method public final component3()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;->top:I

    return v0
.end method

.method public final copy(Landroid/graphics/Bitmap;II)Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;
    .locals 1

    const-string v0, "bitmap"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;

    invoke-direct {v0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;-><init>(Landroid/graphics/Bitmap;II)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;->bitmap:Landroid/graphics/Bitmap;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;->bitmap:Landroid/graphics/Bitmap;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    return v2

    :cond_2
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;->left:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;->left:I

    if-eq v3, v4, :cond_3

    return v2

    :cond_3
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;->top:I

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;->top:I

    if-eq v3, v1, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getBitmap()Landroid/graphics/Bitmap;
    .locals 1

    .line 189
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;->bitmap:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public final getLeft()I
    .locals 1

    .line 189
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;->left:I

    return v0
.end method

.method public final getTop()I
    .locals 1

    .line 189
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;->top:I

    return v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->hashCode()I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;->left:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;->top:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;->bitmap:Landroid/graphics/Bitmap;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;->left:I

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader$Decoded;->top:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Decoded(bitmap="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", left="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", top="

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
