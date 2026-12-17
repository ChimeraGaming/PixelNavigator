.class final Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$WorldMarker;
.super Ljava/lang/Object;
.source "GoldenSunTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "WorldMarker"
.end annotation


# instance fields
.field final image:Landroid/graphics/Bitmap;

.field final x:F

.field final y:F


# direct methods
.method constructor <init>(FFLandroid/graphics/Bitmap;)V
    .locals 0

    .line 438
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$WorldMarker;->x:F

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$WorldMarker;->y:F

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunTrackingView$WorldMarker;->image:Landroid/graphics/Bitmap;

    return-void
.end method
