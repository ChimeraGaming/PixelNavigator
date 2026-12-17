.class public final synthetic Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;

.field public final synthetic f$1:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

.field public final synthetic f$2:Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;

.field public final synthetic f$3:Ljava/io/File;

.field public final synthetic f$4:Ljava/util/concurrent/ConcurrentHashMap;

.field public final synthetic f$5:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;

.field public final synthetic f$6:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;


# direct methods
.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;Ljava/io/File;Ljava/util/concurrent/ConcurrentHashMap;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda0;->f$0:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda0;->f$1:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda0;->f$2:Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda0;->f$3:Ljava/io/File;

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda0;->f$4:Ljava/util/concurrent/ConcurrentHashMap;

    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda0;->f$5:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;

    iput-object p7, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda0;->f$6:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 7

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda0;->f$0:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda0;->f$1:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda0;->f$2:Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda0;->f$3:Ljava/io/File;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda0;->f$4:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda0;->f$5:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$$ExternalSyntheticLambda0;->f$6:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;

    invoke-static/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;->$r8$lambda$VLsHSzOhjiX7eHWqsUUKQ7TZTiQ(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Lcom/chimeragaming/pixelnavigator/assets/GameAssetShard;Ljava/io/File;Ljava/util/concurrent/ConcurrentHashMap;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;)Ljava/io/File;

    move-result-object v0

    return-object v0
.end method
