.class public final synthetic Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda42;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/util/List;

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;Ljava/lang/String;Ljava/util/List;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda42;->f$0:Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda42;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda42;->f$2:Ljava/util/List;

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda42;->f$3:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda42;->f$0:Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda42;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda42;->f$2:Ljava/util/List;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda42;->f$3:I

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->lambda$refresh$66$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(Ljava/lang/String;Ljava/util/List;I)V

    return-void
.end method
