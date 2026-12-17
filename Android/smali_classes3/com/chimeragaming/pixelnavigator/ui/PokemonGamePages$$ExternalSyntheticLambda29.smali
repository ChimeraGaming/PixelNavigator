.class public final synthetic Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda29;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/lang/Exception;


# direct methods
.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;ILjava/lang/Exception;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda29;->f$0:Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda29;->f$1:I

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda29;->f$2:Ljava/lang/Exception;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda29;->f$0:Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda29;->f$1:I

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda29;->f$2:Ljava/lang/Exception;

    invoke-virtual {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->lambda$openTreNativeMenu$32$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(ILjava/lang/Exception;)V

    return-void
.end method
