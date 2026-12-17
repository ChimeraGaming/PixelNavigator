.class public final synthetic Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$DetailedCallback;


# instance fields
.field public final synthetic f$0:Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda15;->f$0:Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda15;->f$1:I

    return-void
.end method


# virtual methods
.method public final onFrame(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;[ILandroid/graphics/Bitmap;J)V
    .locals 7

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda15;->f$0:Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$$ExternalSyntheticLambda15;->f$1:I

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-wide v5, p4

    invoke-virtual/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->lambda$pollTreFrame$45$com-chimeragaming-pixelnavigator-ui-PokemonGamePages(ILcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;[ILandroid/graphics/Bitmap;J)V

    return-void
.end method
