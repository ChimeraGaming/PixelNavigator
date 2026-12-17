.class public final synthetic Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

.field public final synthetic f$1:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;

.field public final synthetic f$2:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;

.field public final synthetic f$3:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;

.field public final synthetic f$4:Z


# direct methods
.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda6;->f$0:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda6;->f$1:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda6;->f$2:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda6;->f$3:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;

    iput-boolean p5, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda6;->f$4:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda6;->f$0:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda6;->f$1:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda6;->f$2:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda6;->f$3:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;

    iget-boolean v4, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda6;->f$4:Z

    invoke-static {v0, v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->$r8$lambda$MA5VNo26HSTXGOL9hfrbHSY-xA4(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;Z)V

    return-void
.end method
