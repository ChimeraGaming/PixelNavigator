.class Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4LocalPack$1;
.super Ljava/lang/Object;
.source "Bof4LocalPack.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4LocalPack;->start(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$staging:Ljava/io/File;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 19
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4LocalPack$1;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4LocalPack$1;->val$staging:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 20
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4LocalPack$1;->val$activity:Landroid/app/Activity;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4LocalPack$1;->val$staging:Ljava/io/File;

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4LocalPack;->access$000(Landroid/app/Activity;Ljava/io/File;)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4LocalPack$1;->val$activity:Landroid/app/Activity;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4LocalPack$1$1;

    invoke-direct {v2, p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4LocalPack$1$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4LocalPack$1;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 22
    :catchall_0
    move-exception v1

    goto :goto_1

    .line 21
    :catch_0
    move-exception v1

    :try_start_1
    const-string v2, "Bof4MapPack"

    const-string v3, "Local map install failed"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 22
    :goto_0
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4LocalPack;->access$102(Z)Z

    .line 23
    return-void

    .line 22
    :goto_1
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4LocalPack;->access$102(Z)Z

    throw v1
.end method
