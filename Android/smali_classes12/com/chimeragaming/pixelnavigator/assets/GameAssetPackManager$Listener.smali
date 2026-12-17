.class public interface abstract Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;
.super Ljava/lang/Object;
.source "GameAssetPackManager.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Listener"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0003\u0008f\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H&J \u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\u00082\u0006\u0010\n\u001a\u00020\u000bH&J\u0008\u0010\u000c\u001a\u00020\u0003H&J\u0010\u0010\r\u001a\u00020\u00032\u0006\u0010\n\u001a\u00020\u000bH&\u00a8\u0006\u000e"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;",
        "",
        "onStage",
        "",
        "stage",
        "Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;",
        "onProgress",
        "downloadedBytes",
        "",
        "totalBytes",
        "message",
        "",
        "onComplete",
        "onError",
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


# virtual methods
.method public abstract onComplete()V
.end method

.method public abstract onError(Ljava/lang/String;)V
.end method

.method public abstract onProgress(JJLjava/lang/String;)V
.end method

.method public abstract onStage(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;)V
.end method
