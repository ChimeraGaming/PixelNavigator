.class public final synthetic Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

.field public final synthetic f$1:Ljava/util/List;

.field public final synthetic f$2:Landroid/content/res/AssetManager;

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;Ljava/util/List;Landroid/content/res/AssetManager;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$$ExternalSyntheticLambda3;->f$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$$ExternalSyntheticLambda3;->f$1:Ljava/util/List;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$$ExternalSyntheticLambda3;->f$2:Landroid/content/res/AssetManager;

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$$ExternalSyntheticLambda3;->f$3:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$$ExternalSyntheticLambda3;->f$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$$ExternalSyntheticLambda3;->f$1:Ljava/util/List;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$$ExternalSyntheticLambda3;->f$2:Landroid/content/res/AssetManager;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$$ExternalSyntheticLambda3;->f$3:I

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->lambda$startLoading$4$com-chimeragaming-pixelnavigator-games-jak-PrecursorWorldView(Ljava/util/List;Landroid/content/res/AssetManager;I)V

    return-void
.end method
