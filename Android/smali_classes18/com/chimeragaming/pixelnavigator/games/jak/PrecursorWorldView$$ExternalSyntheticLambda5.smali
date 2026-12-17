.class public final synthetic Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

.field public final synthetic f$1:I

.field public final synthetic f$2:Landroid/graphics/Bitmap;

.field public final synthetic f$3:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;


# direct methods
.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;ILandroid/graphics/Bitmap;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$$ExternalSyntheticLambda5;->f$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$$ExternalSyntheticLambda5;->f$1:I

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$$ExternalSyntheticLambda5;->f$2:Landroid/graphics/Bitmap;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$$ExternalSyntheticLambda5;->f$3:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$$ExternalSyntheticLambda5;->f$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$$ExternalSyntheticLambda5;->f$1:I

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$$ExternalSyntheticLambda5;->f$2:Landroid/graphics/Bitmap;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$$ExternalSyntheticLambda5;->f$3:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->lambda$startLoading$2$com-chimeragaming-pixelnavigator-games-jak-PrecursorWorldView(ILandroid/graphics/Bitmap;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;)V

    return-void
.end method
