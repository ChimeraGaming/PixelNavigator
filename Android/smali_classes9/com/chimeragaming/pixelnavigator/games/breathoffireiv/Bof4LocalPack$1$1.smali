.class Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4LocalPack$1$1;
.super Ljava/lang/Object;
.source "Bof4LocalPack.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4LocalPack$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4LocalPack$1;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4LocalPack$1;)V
    .locals 0

    .line 20
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4LocalPack$1$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4LocalPack$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 20
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4LocalPack$1$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4LocalPack$1;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4LocalPack$1;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4LocalPack$1$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4LocalPack$1;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4LocalPack$1;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->recreate()V

    :cond_0
    return-void
.end method
