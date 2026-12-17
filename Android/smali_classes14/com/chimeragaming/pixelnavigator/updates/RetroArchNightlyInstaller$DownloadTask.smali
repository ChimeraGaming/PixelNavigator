.class public final Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller$DownloadTask;
.super Ljava/lang/Object;
.source "RetroArchNightlyInstaller.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DownloadTask"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0000\u0018\u00002\u00020\u0001B\t\u0008\u0000\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0006\u0010\n\u001a\u00020\u000bR\u001a\u0010\u0004\u001a\u00020\u0005X\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\"\u0004\u0008\u0008\u0010\t\u00a8\u0006\u000c"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller$DownloadTask;",
        "",
        "<init>",
        "()V",
        "cancelled",
        "",
        "getCancelled$app_debug",
        "()Z",
        "setCancelled$app_debug",
        "(Z)V",
        "cancel",
        "",
        "app_debug"
    }
    k = 0x1
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private volatile cancelled:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final cancel()V
    .locals 1

    .line 20
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller$DownloadTask;->cancelled:Z

    return-void
.end method

.method public final getCancelled$app_debug()Z
    .locals 1

    .line 19
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller$DownloadTask;->cancelled:Z

    return v0
.end method

.method public final setCancelled$app_debug(Z)V
    .locals 0
    .param p1, "<set-?>"    # Z

    .line 19
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/updates/RetroArchNightlyInstaller$DownloadTask;->cancelled:Z

    return-void
.end method
