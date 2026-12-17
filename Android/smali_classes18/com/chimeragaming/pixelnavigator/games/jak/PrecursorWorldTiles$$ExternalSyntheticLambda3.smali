.class public final synthetic Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;

.field public final synthetic f$1:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$Key;

.field public final synthetic f$2:Landroid/graphics/Bitmap;

.field public final synthetic f$3:Z


# direct methods
.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$Key;Landroid/graphics/Bitmap;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$$ExternalSyntheticLambda3;->f$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$$ExternalSyntheticLambda3;->f$1:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$Key;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$$ExternalSyntheticLambda3;->f$2:Landroid/graphics/Bitmap;

    iput-boolean p4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$$ExternalSyntheticLambda3;->f$3:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$$ExternalSyntheticLambda3;->f$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$$ExternalSyntheticLambda3;->f$1:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$Key;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$$ExternalSyntheticLambda3;->f$2:Landroid/graphics/Bitmap;

    iget-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$$ExternalSyntheticLambda3;->f$3:Z

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;->lambda$decode$3$com-chimeragaming-pixelnavigator-games-jak-PrecursorWorldTiles(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$Key;Landroid/graphics/Bitmap;Z)V

    return-void
.end method
