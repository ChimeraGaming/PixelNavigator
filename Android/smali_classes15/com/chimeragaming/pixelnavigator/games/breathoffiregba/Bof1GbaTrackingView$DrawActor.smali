.class final Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$DrawActor;
.super Ljava/lang/Object;
.source "Bof1GbaTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "DrawActor"
.end annotation


# instance fields
.field final art:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;

.field final image:Landroid/graphics/Bitmap;

.field final state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;)V
    .locals 2

    .line 391
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$DrawActor;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$DrawActor;->art:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;

    iget-object p1, p2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;->pixels:[I

    iget v0, p2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;->width:I

    iget p2, p2, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;->height:I

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, v0, p2, v1}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaTrackingView$DrawActor;->image:Landroid/graphics/Bitmap;

    return-void
.end method
