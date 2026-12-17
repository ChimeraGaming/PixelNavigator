.class final Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Image;
.super Ljava/lang/Object;
.source "ClassicMetroidTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Image"
.end annotation


# instance fields
.field final bitmap:Landroid/graphics/Bitmap;

.field final x:I

.field final y:F


# direct methods
.method constructor <init>(IFLandroid/graphics/Bitmap;)V
    .locals 0

    .line 110
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Image;->x:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Image;->y:F

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidTrackingView$Image;->bitmap:Landroid/graphics/Bitmap;

    return-void
.end method
