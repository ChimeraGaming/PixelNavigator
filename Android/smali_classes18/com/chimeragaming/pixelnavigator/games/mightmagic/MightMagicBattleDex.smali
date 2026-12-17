.class final Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;
.super Ljava/lang/Object;
.source "MightMagicBattleDex.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;,
        Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Frame;
    }
.end annotation


# instance fields
.field final dialog:Landroid/app/Dialog;

.field final panel:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;

.field rendered:Ljava/lang/String;

.field state:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;


# direct methods
.method constructor <init>(Landroid/view/View;Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;)V
    .locals 3

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    const-string v0, ""

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;->rendered:Ljava/lang/String;

    .line 13
    new-instance v0, Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;->dialog:Landroid/app/Dialog;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;->dialog:Landroid/app/Dialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;-><init>(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;->panel:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;->panel:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;

    const-string v1, "might_battledex"

    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->setTag(Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;->dialog:Landroid/app/Dialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCancelable(Z)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;->dialog:Landroid/app/Dialog;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;->panel:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;

    invoke-virtual {v0, v2}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const v2, 0x106000d

    invoke-virtual {v0, v2}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    invoke-virtual {v0, v1}, Landroid/view/Window;->setWindowAnimations(I)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;->dialog:Landroid/app/Dialog;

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

    invoke-virtual {p0, p2}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;->update(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;)V

    .line 14
    return-void
.end method


# virtual methods
.method close()V
    .locals 1

    .line 16
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method public fits()Z
    .locals 1

    .line 17
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;->panel:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;

    iget-boolean v0, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->allFits:Z

    return v0
.end method

.method update(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;)V
    .locals 3

    .line 15
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;->state:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;->state:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->encounter:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle;

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    iget-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->battle:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;->state:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;

    if-eqz p1, :cond_1

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->encounter:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle;

    if-eqz v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->encounter:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle;->describe()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->encounter:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle;

    invoke-virtual {v2, p1}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattle;->bribe(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_1
    const-string p1, "No active battle."

    :goto_1
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;->rendered:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;->rendered:Ljava/lang/String;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;->panel:Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex$Panel;->invalidate()V

    :cond_2
    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicBattleDex;->close()V

    :cond_3
    return-void
.end method
