.class final Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView$Drawing;
.super Ljava/lang/Object;
.source "DawnOfSoulsTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Drawing"
.end annotation


# instance fields
.field final behindForeground:Z

.field final depth:I

.field final image:Landroid/graphics/Bitmap;

.field final layer:I

.field final x:I

.field final y:I


# direct methods
.method constructor <init>(IILandroid/graphics/Bitmap;)V
    .locals 8

    .line 256
    invoke-virtual {p3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    add-int v6, p2, v0

    const/4 v7, 0x0

    const/4 v5, 0x0

    move-object v1, p0

    move v2, p1

    move v3, p2

    move-object v4, p3

    invoke-direct/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView$Drawing;-><init>(IILandroid/graphics/Bitmap;IIZ)V

    return-void
.end method

.method constructor <init>(IILandroid/graphics/Bitmap;II)V
    .locals 7

    .line 257
    const/4 v6, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView$Drawing;-><init>(IILandroid/graphics/Bitmap;IIZ)V

    return-void
.end method

.method constructor <init>(IILandroid/graphics/Bitmap;IIZ)V
    .locals 0

    .line 258
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView$Drawing;->x:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView$Drawing;->y:I

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView$Drawing;->image:Landroid/graphics/Bitmap;

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView$Drawing;->layer:I

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView$Drawing;->depth:I

    iput-boolean p6, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView$Drawing;->behindForeground:Z

    return-void
.end method
