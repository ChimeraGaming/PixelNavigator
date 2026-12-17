.class final Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$ActorArt;
.super Ljava/lang/Object;
.source "PrecursorTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ActorArt"
.end annotation


# instance fields
.field final boss:Z

.field final enemy:Z

.field final height:F

.field final hideWhenComplete:Z

.field final image:Landroid/graphics/Bitmap;

.field final practiceDummy:Z

.field final scenery:Z

.field final steelCrate:Z


# direct methods
.method constructor <init>(Landroid/graphics/Bitmap;ZFZZZZ)V
    .locals 0

    .line 2091
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2092
    iput-boolean p5, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$ActorArt;->boss:Z

    .line 2093
    iput-boolean p6, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$ActorArt;->hideWhenComplete:Z

    .line 2094
    iput-boolean p7, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$ActorArt;->steelCrate:Z

    .line 2095
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$ActorArt;->image:Landroid/graphics/Bitmap;

    .line 2096
    iput-boolean p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$ActorArt;->enemy:Z

    .line 2097
    const/4 p1, 0x0

    cmpl-float p1, p3, p1

    if-lez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$ActorArt;->scenery:Z

    .line 2098
    iput-boolean p4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$ActorArt;->practiceDummy:Z

    .line 2099
    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$ActorArt;->height:F

    .line 2100
    return-void
.end method
