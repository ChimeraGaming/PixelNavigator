.class public final synthetic Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/lang/Object;

.field public final synthetic f$3:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;ILjava/lang/Object;Landroid/view/View;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$$ExternalSyntheticLambda1;->f$0:Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$$ExternalSyntheticLambda1;->f$1:I

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$$ExternalSyntheticLambda1;->f$2:Ljava/lang/Object;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$$ExternalSyntheticLambda1;->f$3:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$$ExternalSyntheticLambda1;->f$0:Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$$ExternalSyntheticLambda1;->f$1:I

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$$ExternalSyntheticLambda1;->f$2:Ljava/lang/Object;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$$ExternalSyntheticLambda1;->f$3:Landroid/view/View;

    invoke-static {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->lambda$open$0(Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;ILjava/lang/Object;Landroid/view/View;)V

    return-void
.end method
