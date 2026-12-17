.class final Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Dummy;
.super Ljava/lang/Object;
.source "PrecursorTerrainView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Dummy"
.end annotation


# instance fields
.field final height:F

.field final image:Landroid/graphics/Bitmap;

.field final x:F

.field final y:F

.field final z:F


# direct methods
.method constructor <init>(Landroid/graphics/Bitmap;FFFF)V
    .locals 0

    .line 230
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 231
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Dummy;->image:Landroid/graphics/Bitmap;

    .line 232
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Dummy;->x:F

    .line 233
    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Dummy;->y:F

    .line 234
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Dummy;->z:F

    .line 235
    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Dummy;->height:F

    .line 236
    return-void
.end method
