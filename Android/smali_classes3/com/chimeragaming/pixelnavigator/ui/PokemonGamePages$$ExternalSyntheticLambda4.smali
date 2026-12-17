.class public final synthetic Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;

.field public final synthetic f$1:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;


# direct methods
.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda4;->f$0:Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda4;->f$1:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda4;->f$0:Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda4;->f$1:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    invoke-virtual {v0, v1, p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->lambda$renderParty$71$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;Landroid/view/View;)V

    return-void
.end method
