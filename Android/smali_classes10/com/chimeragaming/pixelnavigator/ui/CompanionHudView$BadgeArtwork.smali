.class final Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;
.super Ljava/lang/Object;
.source "CompanionHudView.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "BadgeArtwork"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0018\n\u0002\u0008\r\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\t\u0010\u0010\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0011\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0012\u001a\u00020\u0007H\u00c6\u0003J\'\u0010\u0013\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0007H\u00c6\u0001J\u0013\u0010\u0014\u001a\u00020\u00152\u0008\u0010\u0016\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0017\u001a\u00020\u0005H\u00d6\u0001J\t\u0010\u0018\u001a\u00020\u0019H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000f\u00a8\u0006\u001a"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;",
        "",
        "bitmap",
        "Landroid/graphics/Bitmap;",
        "cellWidth",
        "",
        "occupied",
        "",
        "<init>",
        "(Landroid/graphics/Bitmap;I[Z)V",
        "getBitmap",
        "()Landroid/graphics/Bitmap;",
        "getCellWidth",
        "()I",
        "getOccupied",
        "()[Z",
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

.field private final cellWidth:I

.field private final occupied:[Z


# direct methods
.method public constructor <init>(Landroid/graphics/Bitmap;I[Z)V
    .locals 1
    .param p1, "bitmap"    # Landroid/graphics/Bitmap;
    .param p2, "cellWidth"    # I
    .param p3, "occupied"    # [Z

    const-string v0, "bitmap"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "occupied"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;->bitmap:Landroid/graphics/Bitmap;

    .line 55
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;->cellWidth:I

    .line 56
    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;->occupied:[Z

    .line 53
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;Landroid/graphics/Bitmap;I[ZILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;->bitmap:Landroid/graphics/Bitmap;

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;->cellWidth:I

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;->occupied:[Z

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;->copy(Landroid/graphics/Bitmap;I[Z)Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Landroid/graphics/Bitmap;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;->bitmap:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public final component2()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;->cellWidth:I

    return v0
.end method

.method public final component3()[Z
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;->occupied:[Z

    return-object v0
.end method

.method public final copy(Landroid/graphics/Bitmap;I[Z)Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;
    .locals 1

    const-string v0, "bitmap"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "occupied"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;

    invoke-direct {v0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;-><init>(Landroid/graphics/Bitmap;I[Z)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;->bitmap:Landroid/graphics/Bitmap;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;->bitmap:Landroid/graphics/Bitmap;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    return v2

    :cond_2
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;->cellWidth:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;->cellWidth:I

    if-eq v3, v4, :cond_3

    return v2

    :cond_3
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;->occupied:[Z

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;->occupied:[Z

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getBitmap()Landroid/graphics/Bitmap;
    .locals 1

    .line 54
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;->bitmap:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public final getCellWidth()I
    .locals 1

    .line 55
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;->cellWidth:I

    return v0
.end method

.method public final getOccupied()[Z
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;->occupied:[Z

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->hashCode()I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;->cellWidth:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;->occupied:[Z

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([Z)I

    move-result v2

    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;->bitmap:Landroid/graphics/Bitmap;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;->cellWidth:I

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CompanionHudView$BadgeArtwork;->occupied:[Z

    invoke-static {v2}, Ljava/util/Arrays;->toString([Z)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "BadgeArtwork(bitmap="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", cellWidth="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", occupied="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
