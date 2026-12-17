.class final Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;
.super Ljava/lang/Object;
.source "LegacyOfGokuTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "DrawActor"
.end annotation


# instance fields
.field final actor:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;

.field final art:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;

.field final image:Landroid/graphics/Bitmap;

.field final visibleTop:I


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;Landroid/graphics/Bitmap;)V
    .locals 3

    .line 265
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 266
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;->actor:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;->image:Landroid/graphics/Bitmap;

    .line 267
    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;->maxHp:I

    const/4 v0, 0x0

    if-lez p1, :cond_2

    iget p1, p2, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;->visibleTop:I

    if-gez p1, :cond_2

    .line 268
    iput v0, p2, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;->visibleTop:I

    .line 269
    move p1, v0

    :goto_0
    invoke-virtual {p3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    if-ge p1, v1, :cond_2

    move v1, v0

    :goto_1
    invoke-virtual {p3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 270
    invoke-virtual {p3, v1, p1}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v2

    ushr-int/lit8 v2, v2, 0x18

    if-eqz v2, :cond_0

    iput p1, p2, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;->visibleTop:I

    goto :goto_2

    .line 269
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 272
    :cond_2
    :goto_2
    iget p1, p2, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$Art;->visibleTop:I

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuTrackingView$DrawActor;->visibleTop:I

    .line 273
    return-void
.end method
