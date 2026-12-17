.class final Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex;
.super Ljava/lang/Object;
.source "BardsTaleBattleDex.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;,
        Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Frame;
    }
.end annotation


# instance fields
.field final dialog:Landroid/app/Dialog;

.field final panel:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;

.field rendered:Ljava/lang/String;

.field state:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;


# direct methods
.method constructor <init>(Landroid/view/View;Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;)V
    .locals 3

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    const-string v0, ""

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex;->rendered:Ljava/lang/String;

    .line 6
    new-instance v0, Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex;->dialog:Landroid/app/Dialog;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex;->dialog:Landroid/app/Dialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;-><init>(Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex;->panel:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex;->panel:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;

    const-string v1, "bard_battledex"

    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;->setTag(Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex;->dialog:Landroid/app/Dialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCancelable(Z)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex;->dialog:Landroid/app/Dialog;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex;->panel:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;

    invoke-virtual {v0, v2}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const v2, 0x106000d

    invoke-virtual {v0, v2}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    invoke-virtual {v0, v1}, Landroid/view/Window;->setWindowAnimations(I)V

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex;->dialog:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    invoke-virtual {p1}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-virtual {p1}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    int-to-float v1, v1

    int-to-float p1, p1

    const v2, 0x3fb33333    # 1.4f

    mul-float/2addr v2, p1

    cmpl-float v2, v1, v2

    if-lez v2, :cond_0

    const v2, 0x3f6147ae    # 0.88f

    goto :goto_0

    :cond_0
    const v2, 0x3f7ae148    # 0.98f

    :goto_0
    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    const v2, 0x3f6b851f    # 0.92f

    mul-float/2addr p1, v2

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {v0, v1, p1}, Landroid/view/Window;->setLayout(II)V

    const/4 p1, 0x2

    invoke-virtual {v0, p1}, Landroid/view/Window;->addFlags(I)V

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {v0, p1}, Landroid/view/Window;->setDimAmount(F)V

    invoke-virtual {p0, p2}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex;->update(Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;)V

    return-void
.end method


# virtual methods
.method close()V
    .locals 1

    .line 8
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method update(Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;)V
    .locals 1

    .line 7
    if-eqz p1, :cond_4

    iget-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->battle:Z

    if-eqz v0, :cond_0

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->encounter:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle;

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex;->state:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;

    iget-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->battle:Z

    if-eqz v0, :cond_3

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->encounter:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle;

    if-eqz v0, :cond_1

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->encounter:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle;->groups:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->encounter:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle;

    if-eqz v0, :cond_2

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->encounter:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle;->describe()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex;->rendered:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex;->rendered:Ljava/lang/String;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex;->panel:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex$Panel;->invalidate()V

    :cond_2
    return-void

    :cond_3
    :goto_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattleDex;->close()V

    :cond_4
    :goto_1
    return-void
.end method
