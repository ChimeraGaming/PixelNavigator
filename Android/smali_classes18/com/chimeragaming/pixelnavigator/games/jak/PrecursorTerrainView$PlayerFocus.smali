.class final Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;
.super Ljava/lang/Object;
.source "PrecursorTerrainView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PlayerFocus"
.end annotation


# instance fields
.field final x:F

.field final y:F

.field final z:F


# direct methods
.method constructor <init>(FFF)V
    .locals 0

    .line 221
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 222
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;->x:F

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;->y:F

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;->z:F

    .line 223
    return-void
.end method
