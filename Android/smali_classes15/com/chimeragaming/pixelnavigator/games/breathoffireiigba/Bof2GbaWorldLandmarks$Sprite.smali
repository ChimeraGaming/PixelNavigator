.class final Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Sprite;
.super Ljava/lang/Object;
.source "Bof2GbaWorldLandmarks.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Sprite"
.end annotation


# instance fields
.field final image:Landroid/graphics/Bitmap;

.field final minX:I

.field final minY:I


# direct methods
.method constructor <init>(Landroid/graphics/Bitmap;II)V
    .locals 0

    .line 153
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Sprite;->image:Landroid/graphics/Bitmap;

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Sprite;->minX:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Sprite;->minY:I

    return-void
.end method
