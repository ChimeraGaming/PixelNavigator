.class public final synthetic Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;

.field public final synthetic f$1:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;


# direct methods
.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda3;->f$0:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda3;->f$1:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda3;->f$0:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda3;->f$1:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->$r8$lambda$9OoDZNnsdMMmCYqLKPSomaRS4Rs(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;)V

    return-void
.end method
