.class final Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Part;
.super Ljava/lang/Object;
.source "PrecursorTerrainView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Part"
.end annotation


# instance fields
.field final blend:Z

.field final buffers:[I

.field final cutoff:F

.field final factor:[F

.field final indices:I

.field routeMask:I

.field final texture:I

.field transitionBounds:[F

.field final vao:I

.field final wrapU:I

.field final wrapV:I


# direct methods
.method constructor <init>(I[IIIIIF[FZ)V
    .locals 0

    .line 802
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 803
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Part;->vao:I

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Part;->buffers:[I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Part;->indices:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Part;->texture:I

    .line 804
    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Part;->wrapU:I

    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Part;->wrapV:I

    iput p7, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Part;->cutoff:F

    iput-object p8, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Part;->factor:[F

    iput-boolean p9, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Part;->blend:Z

    .line 805
    return-void
.end method
