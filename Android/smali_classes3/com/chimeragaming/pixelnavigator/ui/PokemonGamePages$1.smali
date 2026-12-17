.class Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$1;
.super Ljava/lang/Object;
.source "PokemonGamePages.java"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus$Actions;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;-><init>(Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;)V
    .locals 0

    .line 77
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$1;->this$0:Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$swipe$1$com-chimeragaming-pixelnavigator-ui-PokemonGamePages$1(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 79
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$1;->this$0:Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->access$100(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;)Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->swipe(I)V

    return-void
.end method

.method synthetic lambda$tap$0$com-chimeragaming-pixelnavigator-ui-PokemonGamePages$1(II)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 78
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$1;->this$0:Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->access$100(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;)Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuController;->tap(II)V

    return-void
.end method

.method public swipe(I)V
    .locals 2

    .line 79
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$1;->this$0:Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$1$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$1$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$1;I)V

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->access$000(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$NativeAction;)V

    return-void
.end method

.method public tap(II)V
    .locals 2

    .line 78
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$1;->this$0:Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$1$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$1$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$1;II)V

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;->access$000(Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages;Lcom/chimeragaming/pixelnavigator/ui/PokemonGamePages$NativeAction;)V

    return-void
.end method
