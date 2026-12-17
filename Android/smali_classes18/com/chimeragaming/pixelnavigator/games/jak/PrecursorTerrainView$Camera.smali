.class final Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;
.super Ljava/lang/Object;
.source "PrecursorTerrainView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Camera"
.end annotation


# instance fields
.field final anchor:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;

.field final manualCenter:Z

.field final pitch:F

.field final x:F

.field final yaw:F

.field final z:F

.field final zoom:F


# direct methods
.method constructor <init>(FFFFF)V
    .locals 8

    .line 204
    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;-><init>(FFFFFZLcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;)V

    .line 205
    return-void
.end method

.method constructor <init>(FFFFFZLcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;)V
    .locals 0

    .line 207
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 208
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;->yaw:F

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;->pitch:F

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;->zoom:F

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;->x:F

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;->z:F

    .line 209
    iput-boolean p6, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;->manualCenter:Z

    .line 210
    iput-object p7, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;->anchor:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;

    .line 211
    return-void
.end method


# virtual methods
.method center(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;
    .locals 2

    .line 214
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;->manualCenter:Z

    if-eqz v0, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;->anchor:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$PlayerFocus;

    return-object p1

    .line 215
    :cond_0
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Camera;->zoom:F

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method
