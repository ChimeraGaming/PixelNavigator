.class public final synthetic Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;

.field public final synthetic f$3:Landroid/os/Handler;

.field public final synthetic f$4:Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$DownloadTask;

.field public final synthetic f$5:Lkotlin/jvm/functions/Function2;

.field public final synthetic f$6:Lkotlin/jvm/functions/Function1;

.field public final synthetic f$7:Lkotlin/jvm/functions/Function1;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;Landroid/os/Handler;Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$DownloadTask;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$$ExternalSyntheticLambda4;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$$ExternalSyntheticLambda4;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$$ExternalSyntheticLambda4;->f$2:Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$$ExternalSyntheticLambda4;->f$3:Landroid/os/Handler;

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$$ExternalSyntheticLambda4;->f$4:Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$DownloadTask;

    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$$ExternalSyntheticLambda4;->f$5:Lkotlin/jvm/functions/Function2;

    iput-object p7, p0, Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$$ExternalSyntheticLambda4;->f$6:Lkotlin/jvm/functions/Function1;

    iput-object p8, p0, Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$$ExternalSyntheticLambda4;->f$7:Lkotlin/jvm/functions/Function1;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 8

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$$ExternalSyntheticLambda4;->f$0:Landroid/content/Context;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$$ExternalSyntheticLambda4;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$$ExternalSyntheticLambda4;->f$2:Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$$ExternalSyntheticLambda4;->f$3:Landroid/os/Handler;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$$ExternalSyntheticLambda4;->f$4:Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$DownloadTask;

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$$ExternalSyntheticLambda4;->f$5:Lkotlin/jvm/functions/Function2;

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$$ExternalSyntheticLambda4;->f$6:Lkotlin/jvm/functions/Function1;

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$$ExternalSyntheticLambda4;->f$7:Lkotlin/jvm/functions/Function1;

    invoke-static/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller;->$r8$lambda$jFuonFpBIqaHr2Vm3VL_HBgXhb8(Landroid/content/Context;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;Landroid/os/Handler;Lcom/chimeragaming/pixelnavigator/updates/AppUpdateInstaller$DownloadTask;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method
