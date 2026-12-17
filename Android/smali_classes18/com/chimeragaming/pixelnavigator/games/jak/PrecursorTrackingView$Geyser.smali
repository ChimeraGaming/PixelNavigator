.class final Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Geyser;
.super Ljava/lang/Object;
.source "PrecursorTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Geyser"
.end annotation


# instance fields
.field final offset:I

.field final x:F

.field final y:F

.field final z:F


# direct methods
.method constructor <init>(FFFI)V
    .locals 0

    .line 1588
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1589
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Geyser;->x:F

    .line 1590
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Geyser;->y:F

    .line 1591
    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Geyser;->z:F

    .line 1592
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Geyser;->offset:I

    .line 1593
    return-void
.end method


# virtual methods
.method phase(I)I
    .locals 1

    .line 1596
    rem-int/lit16 p1, p1, 0x12c0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Geyser;->offset:I

    add-int/2addr p1, v0

    rem-int/lit16 p1, p1, 0x12c0

    return p1
.end method
