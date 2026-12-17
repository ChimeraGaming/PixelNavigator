.class public final Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;
.super Ljava/lang/Object;
.source "MainActivity.kt"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/MainActivity;->showAssetPackInstaller(Lcom/chimeragaming/pixelnavigator/GameProfile;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;ZLkotlin/jvm/functions/Function0;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1$WhenMappings;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000)\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J \u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\u00082\u0006\u0010\n\u001a\u00020\u000bH\u0016J\u0008\u0010\u000c\u001a\u00020\u0003H\u0016J\u0010\u0010\r\u001a\u00020\u00032\u0006\u0010\n\u001a\u00020\u000bH\u0016\u00a8\u0006\u000e"
    }
    d2 = {
        "com/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1",
        "Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Listener;",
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


# instance fields
.field final synthetic $clock:Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$clock$1;

.field final synthetic $clockHandler:Landroid/os/Handler;

.field final synthetic $currentTask:Landroid/widget/TextView;

.field final synthetic $dim:I

.field final synthetic $green:I

.field final synthetic $onInstalled:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $partCount:I

.field final synthetic $percentage:Landroid/widget/TextView;

.field final synthetic $progress:Landroid/widget/ProgressBar;

.field final synthetic $purple:I

.field final synthetic $retry:Landroid/widget/Button;

.field final synthetic $screenActive:Ljava/util/concurrent/atomic/AtomicBoolean;

.field final synthetic $stepNames:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $stepViews:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $taskDetail:Landroid/widget/TextView;

.field final synthetic $terminal:Ljava/util/concurrent/atomic/AtomicBoolean;

.field final synthetic $thisInstallTask:Lkotlin/jvm/internal/Ref$ObjectRef;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/MainActivity;


# direct methods
.method public static synthetic $r8$lambda$rwxbGVazY7rhklgX8yXuYz1k34w(Lkotlin/jvm/functions/Function0;Ljava/util/concurrent/atomic/AtomicBoolean;Lcom/chimeragaming/pixelnavigator/MainActivity;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->onComplete$lambda$0(Lkotlin/jvm/functions/Function0;Ljava/util/concurrent/atomic/AtomicBoolean;Lcom/chimeragaming/pixelnavigator/MainActivity;)V

    return-void
.end method

.method constructor <init>(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/widget/TextView;Landroid/widget/TextView;ILjava/util/concurrent/atomic/AtomicBoolean;Lcom/chimeragaming/pixelnavigator/MainActivity;Ljava/util/List;Ljava/util/List;IIILandroid/widget/ProgressBar;Landroid/widget/TextView;Lkotlin/jvm/internal/Ref$ObjectRef;Landroid/os/Handler;Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$clock$1;Lkotlin/jvm/functions/Function0;Landroid/widget/Button;)V
    .locals 16
    .param p1, "$terminal"    # Ljava/util/concurrent/atomic/AtomicBoolean;
    .param p2, "$currentTask"    # Landroid/widget/TextView;
    .param p3, "$taskDetail"    # Landroid/widget/TextView;
    .param p4, "$partCount"    # I
    .param p5, "$screenActive"    # Ljava/util/concurrent/atomic/AtomicBoolean;
    .param p6, "$receiver"    # Lcom/chimeragaming/pixelnavigator/MainActivity;
    .param p7, "$stepViews"    # Ljava/util/List;
    .param p8, "$stepNames"    # Ljava/util/List;
    .param p9, "$green"    # I
    .param p10, "$purple"    # I
    .param p11, "$dim"    # I
    .param p12, "$progress"    # Landroid/widget/ProgressBar;
    .param p13, "$percentage"    # Landroid/widget/TextView;
    .param p14, "$thisInstallTask"    # Lkotlin/jvm/internal/Ref$ObjectRef;
    .param p15, "$clockHandler"    # Landroid/os/Handler;
    .param p16, "$clock"    # Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$clock$1;
    .param p17, "$onInstalled"    # Lkotlin/jvm/functions/Function0;
    .param p18, "$retry"    # Landroid/widget/Button;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/atomic/AtomicBoolean;",
            "Landroid/widget/TextView;",
            "Landroid/widget/TextView;",
            "I",
            "Ljava/util/concurrent/atomic/AtomicBoolean;",
            "Lcom/chimeragaming/pixelnavigator/MainActivity;",
            "Ljava/util/List<",
            "+",
            "Landroid/widget/TextView;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;III",
            "Landroid/widget/ProgressBar;",
            "Landroid/widget/TextView;",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;",
            ">;",
            "Landroid/os/Handler;",
            "Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$clock$1;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Landroid/widget/Button;",
            ")V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$terminal:Ljava/util/concurrent/atomic/AtomicBoolean;

    move-object/from16 v2, p2

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$currentTask:Landroid/widget/TextView;

    move-object/from16 v3, p3

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$taskDetail:Landroid/widget/TextView;

    move/from16 v4, p4

    iput v4, v0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$partCount:I

    move-object/from16 v5, p5

    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$screenActive:Ljava/util/concurrent/atomic/AtomicBoolean;

    move-object/from16 v6, p6

    iput-object v6, v0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->this$0:Lcom/chimeragaming/pixelnavigator/MainActivity;

    move-object/from16 v7, p7

    iput-object v7, v0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$stepViews:Ljava/util/List;

    move-object/from16 v8, p8

    iput-object v8, v0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$stepNames:Ljava/util/List;

    move/from16 v9, p9

    iput v9, v0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$green:I

    move/from16 v10, p10

    iput v10, v0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$purple:I

    move/from16 v11, p11

    iput v11, v0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$dim:I

    move-object/from16 v12, p12

    iput-object v12, v0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$progress:Landroid/widget/ProgressBar;

    move-object/from16 v13, p13

    iput-object v13, v0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$percentage:Landroid/widget/TextView;

    move-object/from16 v14, p14

    iput-object v14, v0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$thisInstallTask:Lkotlin/jvm/internal/Ref$ObjectRef;

    move-object/from16 v15, p15

    iput-object v15, v0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$clockHandler:Landroid/os/Handler;

    move-object/from16 v1, p16

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$clock:Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$clock$1;

    move-object/from16 v1, p17

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$onInstalled:Lkotlin/jvm/functions/Function0;

    move-object/from16 v1, p18

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$retry:Landroid/widget/Button;

    .line 1575
    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final onComplete$lambda$0(Lkotlin/jvm/functions/Function0;Ljava/util/concurrent/atomic/AtomicBoolean;Lcom/chimeragaming/pixelnavigator/MainActivity;)V
    .locals 1
    .param p0, "$onInstalled"    # Lkotlin/jvm/functions/Function0;
    .param p1, "$screenActive"    # Ljava/util/concurrent/atomic/AtomicBoolean;
    .param p2, "this$0"    # Lcom/chimeragaming/pixelnavigator/MainActivity;

    .line 1623
    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/MainActivity;->access$showAssetPackInstaller$canUpdateInstaller(Ljava/util/concurrent/atomic/AtomicBoolean;Lcom/chimeragaming/pixelnavigator/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    :cond_0
    return-void
.end method


# virtual methods
.method public onComplete()V
    .locals 9

    .line 1614
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$screenActive:Ljava/util/concurrent/atomic/AtomicBoolean;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->this$0:Lcom/chimeragaming/pixelnavigator/MainActivity;

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/MainActivity;->access$showAssetPackInstaller$canUpdateInstaller(Ljava/util/concurrent/atomic/AtomicBoolean;Lcom/chimeragaming/pixelnavigator/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$terminal:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 1615
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->this$0:Lcom/chimeragaming/pixelnavigator/MainActivity;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/MainActivity;->access$getAssetPackInstallTask$p(Lcom/chimeragaming/pixelnavigator/MainActivity;)Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$thisInstallTask:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v1, v1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->this$0:Lcom/chimeragaming/pixelnavigator/MainActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/MainActivity;->access$setAssetPackInstallTask$p(Lcom/chimeragaming/pixelnavigator/MainActivity;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;)V

    .line 1616
    :cond_1
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$stepViews:Ljava/util/List;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$stepNames:Ljava/util/List;

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$green:I

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$purple:I

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$dim:I

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$stepViews:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v7

    const/4 v8, 0x0

    invoke-static/range {v2 .. v8}, Lcom/chimeragaming/pixelnavigator/MainActivity;->access$showAssetPackInstaller$updateSteps(Ljava/util/List;Ljava/util/List;IIIILjava/lang/Integer;)V

    .line 1617
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$currentTask:Landroid/widget/TextView;

    const-string v1, "[\u2713] Map setup complete"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1618
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$currentTask:Landroid/widget/TextView;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$green:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1619
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$taskDetail:Landroid/widget/TextView;

    const-string v1, "The verified map pack is ready for live tracking."

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1620
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$progress:Landroid/widget/ProgressBar;

    const/16 v1, 0x3e8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 1621
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$percentage:Landroid/widget/TextView;

    const-string v1, "100%"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1622
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$clockHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$clock:Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$clock$1;

    check-cast v1, Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1623
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->this$0:Lcom/chimeragaming/pixelnavigator/MainActivity;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$onInstalled:Lkotlin/jvm/functions/Function0;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$screenActive:Ljava/util/concurrent/atomic/AtomicBoolean;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->this$0:Lcom/chimeragaming/pixelnavigator/MainActivity;

    new-instance v4, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1$$ExternalSyntheticLambda0;

    invoke-direct {v4, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1$$ExternalSyntheticLambda0;-><init>(Lkotlin/jvm/functions/Function0;Ljava/util/concurrent/atomic/AtomicBoolean;Lcom/chimeragaming/pixelnavigator/MainActivity;)V

    const-wide/16 v1, 0x28a

    invoke-virtual {v0, v4, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1624
    return-void

    .line 1614
    :cond_2
    :goto_0
    return-void
.end method

.method public onError(Ljava/lang/String;)V
    .locals 5
    .param p1, "message"    # Ljava/lang/String;

    const-string v0, "message"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1627
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$screenActive:Ljava/util/concurrent/atomic/AtomicBoolean;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->this$0:Lcom/chimeragaming/pixelnavigator/MainActivity;

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/MainActivity;->access$showAssetPackInstaller$canUpdateInstaller(Ljava/util/concurrent/atomic/AtomicBoolean;Lcom/chimeragaming/pixelnavigator/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$terminal:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 1628
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->this$0:Lcom/chimeragaming/pixelnavigator/MainActivity;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/MainActivity;->access$getAssetPackInstallTask$p(Lcom/chimeragaming/pixelnavigator/MainActivity;)Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$thisInstallTask:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v1, v1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->this$0:Lcom/chimeragaming/pixelnavigator/MainActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/MainActivity;->access$setAssetPackInstallTask$p(Lcom/chimeragaming/pixelnavigator/MainActivity;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$InstallTask;)V

    .line 1629
    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$currentTask:Landroid/widget/TextView;

    const-string v1, "[!] Map setup paused"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1630
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$currentTask:Landroid/widget/TextView;

    const/16 v1, 0x78

    const/16 v3, 0x69

    const/16 v4, 0xf5

    invoke-static {v4, v1, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1631
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$taskDetail:Landroid/widget/TextView;

    move-object v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1632
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$retry:Landroid/widget/Button;

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 1633
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$clockHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$clock:Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$clock$1;

    check-cast v1, Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->this$0:Lcom/chimeragaming/pixelnavigator/MainActivity;

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/ErrorExplainer;->show(Landroid/app/Activity;Ljava/lang/String;)V

    .line 1634
    return-void

    .line 1627
    :cond_2
    :goto_0
    return-void
.end method

.method public onProgress(JJLjava/lang/String;)V
    .locals 5
    .param p1, "downloadedBytes"    # J
    .param p3, "totalBytes"    # J
    .param p5, "message"    # Ljava/lang/String;

    const-string v0, "message"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1607
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$screenActive:Ljava/util/concurrent/atomic/AtomicBoolean;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->this$0:Lcom/chimeragaming/pixelnavigator/MainActivity;

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/MainActivity;->access$showAssetPackInstaller$canUpdateInstaller(Ljava/util/concurrent/atomic/AtomicBoolean;Lcom/chimeragaming/pixelnavigator/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$terminal:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 1608
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$progress:Landroid/widget/ProgressBar;

    const-wide/16 v1, 0x0

    cmp-long v1, p3, v1

    const/4 v2, 0x0

    if-gtz v1, :cond_1

    goto :goto_0

    :cond_1
    const-wide/16 v3, 0x3e8

    mul-long/2addr v3, p1

    div-long/2addr v3, p3

    long-to-int v1, v3

    const/16 v3, 0x3e8

    invoke-static {v1, v2, v3}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v2

    :goto_0
    invoke-virtual {v0, v2}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 1609
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$percentage:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$progress:Landroid/widget/ProgressBar;

    invoke-virtual {v1}, Landroid/widget/ProgressBar;->getProgress()I

    move-result v1

    div-int/lit8 v1, v1, 0xa

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "%"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1610
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$taskDetail:Landroid/widget/TextView;

    move-object v1, p5

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1611
    return-void

    .line 1607
    :cond_2
    :goto_1
    return-void
.end method

.method public onStage(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;)V
    .locals 9
    .param p1, "stage"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;

    const-string v0, "stage"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1577
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$screenActive:Ljava/util/concurrent/atomic/AtomicBoolean;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->this$0:Lcom/chimeragaming/pixelnavigator/MainActivity;

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/MainActivity;->access$showAssetPackInstaller$canUpdateInstaller(Ljava/util/concurrent/atomic/AtomicBoolean;Lcom/chimeragaming/pixelnavigator/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$terminal:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    .line 1578
    :cond_0
    sget-object v0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackManager$Stage;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0

    .line 1599
    :pswitch_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$stepViews:Ljava/util/List;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$stepNames:Ljava/util/List;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$green:I

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$purple:I

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$dim:I

    const/4 v0, 0x5

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/4 v6, 0x5

    invoke-static/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/MainActivity;->access$showAssetPackInstaller$updateSteps(Ljava/util/List;Ljava/util/List;IIIILjava/lang/Integer;)V

    .line 1600
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$currentTask:Landroid/widget/TextView;

    const-string v1, "[*] Verifying installation\u2026"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1601
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$taskDetail:Landroid/widget/TextView;

    const-string v1, "Checking the installed file count before live tracking starts."

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_1

    .line 1594
    :pswitch_1
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$stepViews:Ljava/util/List;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$stepNames:Ljava/util/List;

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$green:I

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$purple:I

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$dim:I

    const/4 v0, 0x4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/4 v7, 0x4

    invoke-static/range {v2 .. v8}, Lcom/chimeragaming/pixelnavigator/MainActivity;->access$showAssetPackInstaller$updateSteps(Ljava/util/List;Ljava/util/List;IIIILjava/lang/Integer;)V

    .line 1595
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$currentTask:Landroid/widget/TextView;

    const-string v1, "[*] Extracting map package\u2026"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1596
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$taskDetail:Landroid/widget/TextView;

    const-string v1, "Unpacking verified map files into private app storage."

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 1585
    :pswitch_2
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$stepViews:Ljava/util/List;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$stepNames:Ljava/util/List;

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$green:I

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$purple:I

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$dim:I

    const/4 v0, 0x3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/4 v7, 0x3

    invoke-static/range {v2 .. v8}, Lcom/chimeragaming/pixelnavigator/MainActivity;->access$showAssetPackInstaller$updateSteps(Ljava/util/List;Ljava/util/List;IIIILjava/lang/Integer;)V

    .line 1586
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$currentTask:Landroid/widget/TextView;

    const-string v1, "[*] Downloading map package\u2026"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1587
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$taskDetail:Landroid/widget/TextView;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$partCount:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    .line 1588
    const-string v1, "Downloading one verified part. Completed downloads are kept for resume."

    check-cast v1, Ljava/lang/CharSequence;

    goto :goto_0

    .line 1590
    :cond_1
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$partCount:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Downloading "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " verified parts, up to three at once. Completed parts are kept for resume."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    .line 1587
    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 1580
    :pswitch_3
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$stepViews:Ljava/util/List;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$stepNames:Ljava/util/List;

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$green:I

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$purple:I

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$dim:I

    const/4 v0, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/4 v7, 0x2

    invoke-static/range {v2 .. v8}, Lcom/chimeragaming/pixelnavigator/MainActivity;->access$showAssetPackInstaller$updateSteps(Ljava/util/List;Ljava/util/List;IIIILjava/lang/Integer;)V

    .line 1581
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$currentTask:Landroid/widget/TextView;

    const-string v1, "[*] Preparing map package\u2026"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1582
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/MainActivity$showAssetPackInstaller$listener$1;->$taskDetail:Landroid/widget/TextView;

    const-string v1, "Checking the hosted package manifest and local cache."

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1604
    :goto_1
    return-void

    .line 1577
    :cond_2
    :goto_2
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
