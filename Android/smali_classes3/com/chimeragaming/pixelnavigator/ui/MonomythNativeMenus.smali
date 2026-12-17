.class public final Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;
.super Landroid/widget/FrameLayout;
.source "MonomythNativeMenus.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus$Operations;
    }
.end annotation


# instance fields
.field private final bag:Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;

.field private giveFromParty:Z

.field private giving:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

.field private onClose:Ljava/lang/Runnable;

.field private operations:Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus$Operations;

.field private final party:Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;

.field private showingBag:Z

.field private targetFromBag:Z


# direct methods
.method public static synthetic $r8$lambda$-3QRxHhu-nVI8x9kC1KqAw_OCEU(Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/Runnable;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 17
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 14
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->showingBag:Z

    .line 17
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;

    invoke-direct {v0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;-><init>(Landroid/content/Context;Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->bag:Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;

    invoke-direct {v0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;-><init>(Landroid/content/Context;Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->party:Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;

    .line 18
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->bag:Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;

    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v0, -0x1

    invoke-direct {p2, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->party:Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;

    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p2, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->party:Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->setVisibility(I)V

    .line 19
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->bag:Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;

    new-instance p2, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;)V

    invoke-virtual {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->operations(Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu$Operations;)V

    .line 26
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->party:Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;

    new-instance p2, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;)V

    invoke-virtual {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->operations(Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu$Operations;)V

    .line 27
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->party:Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;

    new-instance p2, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus$$ExternalSyntheticLambda2;

    invoke-direct {p2, p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus$$ExternalSyntheticLambda2;-><init>(Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;)V

    invoke-virtual {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->onGive(Ljava/util/function/Consumer;)V

    .line 28
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->bag:Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;

    new-instance p2, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus$$ExternalSyntheticLambda3;

    invoke-direct {p2, p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus$$ExternalSyntheticLambda3;-><init>(Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;)V

    invoke-virtual {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->onBack(Ljava/lang/Runnable;)V

    .line 32
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->party:Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;

    new-instance p2, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus$$ExternalSyntheticLambda4;

    invoke-direct {p2, p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus$$ExternalSyntheticLambda4;-><init>(Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;)V

    invoke-virtual {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->onBack(Ljava/lang/Runnable;)V

    .line 33
    return-void
.end method

.method private activate(Z)V
    .locals 4

    .line 34
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->showingBag:Z

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->bag:Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-eqz p1, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    invoke-virtual {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->setVisibility(I)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->party:Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;

    if-eqz p1, :cond_1

    move v1, v2

    :cond_1
    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->setVisibility(I)V

    return-void
.end method

.method private close()V
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->onClose:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->onClose:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method

.method private perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V
    .locals 7

    .line 36
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->operations:Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus$Operations;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->operations:Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus$Operations;

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    invoke-interface/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus$Operations;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    goto :goto_0

    :cond_0
    const-string p1, "This action is unavailable."

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->result(Ljava/lang/String;)V

    .line 37
    :goto_0
    return-void
.end method


# virtual methods
.method public bag(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;",
            ">;)V"
        }
    .end annotation

    .line 42
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->bag:Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->bag(Ljava/util/List;)V

    return-void
.end method

.method public button(I)V
    .locals 1

    .line 45
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->showingBag:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->bag:Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->button(I)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->party:Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->button(I)V

    :goto_0
    return-void
.end method

.method synthetic lambda$new$0$com-chimeragaming-pixelnavigator-ui-MonomythNativeMenus(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V
    .locals 2

    .line 20
    if-nez p2, :cond_2

    const-string v0, "give"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "use"

    if-nez v0, :cond_0

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 21
    :cond_0
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-static {p3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->canUseOnParty(I)Z

    move-result p2

    if-nez p2, :cond_1

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->bag:Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;

    const-string p2, "Use this item in the game."

    invoke-virtual {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->result(Ljava/lang/String;)V

    return-void

    .line 22
    :cond_1
    const/4 p2, 0x1

    iput-boolean p2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->targetFromBag:Z

    const/4 p2, 0x0

    iput-boolean p2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->giveFromParty:Z

    invoke-direct {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->activate(Z)V

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->party:Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;

    invoke-virtual {p2, p1, p3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->chooseTarget(Ljava/lang/String;I)V

    return-void

    .line 24
    :cond_2
    invoke-direct/range {p0 .. p5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    .line 25
    return-void
.end method

.method synthetic lambda$new$1$com-chimeragaming-pixelnavigator-ui-MonomythNativeMenus(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)V
    .locals 2

    .line 27
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->giving:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->giveFromParty:Z

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->targetFromBag:Z

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->activate(Z)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->bag:Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->giveTo(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)V

    return-void
.end method

.method synthetic lambda$new$2$com-chimeragaming-pixelnavigator-ui-MonomythNativeMenus()V
    .locals 2

    .line 29
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->giveFromParty:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->giveFromParty:Z

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->bag:Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->cancelGive()V

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->activate(Z)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->party:Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->giving:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    if-nez v1, :cond_0

    const/4 v1, -0x1

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->giving:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->slot:I

    :goto_0
    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->show(I)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->giving:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    goto :goto_1

    .line 30
    :cond_1
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->close()V

    .line 31
    :goto_1
    return-void
.end method

.method synthetic lambda$new$3$com-chimeragaming-pixelnavigator-ui-MonomythNativeMenus()V
    .locals 1

    .line 32
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->targetFromBag:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->targetFromBag:Z

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->activate(Z)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->bag:Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->show()V

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->close()V

    :goto_0
    return-void
.end method

.method public onClose(Ljava/lang/Runnable;)V
    .locals 0

    .line 39
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->onClose:Ljava/lang/Runnable;

    return-void
.end method

.method public operations(Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus$Operations;)V
    .locals 0

    .line 40
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->operations:Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus$Operations;

    return-void
.end method

.method public party(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;",
            ">;)V"
        }
    .end annotation

    .line 43
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->party:Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->party(Ljava/util/List;)V

    return-void
.end method

.method public registeredItems([I)V
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->bag:Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->registeredItems([I)V

    return-void
.end method

.method public result(Ljava/lang/String;)V
    .locals 2

    .line 48
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->giveFromParty:Z

    if-eqz v0, :cond_1

    const-string v0, "Item was given."

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 49
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->giveFromParty:Z

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->bag:Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->cancelGive()V

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->activate(Z)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->party:Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->giving:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    if-nez v1, :cond_0

    const/4 v1, -0x1

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->giving:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->slot:I

    :goto_0
    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->show(I)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->giving:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->party:Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->result(Ljava/lang/String;)V

    goto :goto_1

    .line 50
    :cond_1
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->showingBag:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->bag:Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->result(Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->party:Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->result(Ljava/lang/String;)V

    .line 51
    :goto_1
    return-void
.end method

.method public show(Ljava/lang/String;I)V
    .locals 1

    .line 41
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->targetFromBag:Z

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->giveFromParty:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->giving:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->bag:Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->cancelGive()V

    const-string v0, "Party"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->activate(Z)V

    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->showingBag:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->bag:Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->show()V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->party:Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;

    invoke-virtual {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->show(I)V

    :goto_0
    return-void
.end method

.method public waiting()V
    .locals 1

    .line 46
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->showingBag:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->bag:Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->waiting()V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMenus;->party:Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->waiting()V

    :goto_0
    return-void
.end method
