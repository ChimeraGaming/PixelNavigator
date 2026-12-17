.class final Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;
.super Ljava/lang/Object;
.source "Bof1GbaTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Scene"
.end annotation


# instance fields
.field final animated:[I

.field final back:Landroid/graphics/Bitmap;

.field final bounds:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;

.field final front:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Raster;[I)V
    .locals 3

    .line 387
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Raster;->bounds:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;->bounds:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;->animated:[I

    iget-object p2, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Raster;->back:[I

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Raster;->width:I

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Raster;->height:I

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p2, v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p2

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;->back:Landroid/graphics/Bitmap;

    iget-object p2, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Raster;->front:[I

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Raster;->width:I

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Raster;->height:I

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p2, v0, p1, v1}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$Scene;->front:Landroid/graphics/Bitmap;

    return-void
.end method
