.class public final synthetic Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$Loader;


# instance fields
.field public final synthetic f$0:Landroid/content/res/AssetManager;

.field public final synthetic f$1:Ljava/util/Map;


# direct methods
.method public synthetic constructor <init>(Landroid/content/res/AssetManager;Ljava/util/Map;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$$ExternalSyntheticLambda1;->f$0:Landroid/content/res/AssetManager;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$$ExternalSyntheticLambda1;->f$1:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public final load(Ljava/lang/String;I)Landroid/graphics/Bitmap;
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$$ExternalSyntheticLambda1;->f$0:Landroid/content/res/AssetManager;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$$ExternalSyntheticLambda1;->f$1:Ljava/util/Map;

    invoke-static {v0, v1, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->lambda$drawTile$5(Landroid/content/res/AssetManager;Ljava/util/Map;Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method
