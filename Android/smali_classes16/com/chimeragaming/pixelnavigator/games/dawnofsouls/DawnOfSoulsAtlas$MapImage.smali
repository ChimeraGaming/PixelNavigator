.class final Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$MapImage;
.super Ljava/lang/Object;
.source "DawnOfSoulsAtlas.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "MapImage"
.end annotation


# instance fields
.field final foreground:Landroid/graphics/Bitmap;

.field final image:Landroid/graphics/Bitmap;

.field final name:Ljava/lang/String;

.field final viewHeight:I

.field final viewLeft:I

.field final viewTop:I

.field final viewWidth:I


# direct methods
.method constructor <init>(Landroid/graphics/Bitmap;Ljava/lang/String;)V
    .locals 8

    .line 166
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$MapImage;-><init>(Landroid/graphics/Bitmap;Ljava/lang/String;IIIILandroid/graphics/Bitmap;)V

    return-void
.end method

.method constructor <init>(Landroid/graphics/Bitmap;Ljava/lang/String;IIII)V
    .locals 8

    .line 167
    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$MapImage;-><init>(Landroid/graphics/Bitmap;Ljava/lang/String;IIIILandroid/graphics/Bitmap;)V

    return-void
.end method

.method constructor <init>(Landroid/graphics/Bitmap;Ljava/lang/String;IIIILandroid/graphics/Bitmap;)V
    .locals 0

    .line 168
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$MapImage;->image:Landroid/graphics/Bitmap;

    iput-object p7, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$MapImage;->foreground:Landroid/graphics/Bitmap;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$MapImage;->name:Ljava/lang/String;

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$MapImage;->viewLeft:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$MapImage;->viewTop:I

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$MapImage;->viewWidth:I

    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$MapImage;->viewHeight:I

    return-void
.end method
