.class public final synthetic Lcom/chimeragaming/pixelnavigator/ui/CloverMapBrowser$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:Landroid/view/View;

.field public final synthetic f$2:Lcom/chimeragaming/pixelnavigator/ui/CloverMapBrowser$State;

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Landroid/view/View;Lcom/chimeragaming/pixelnavigator/ui/CloverMapBrowser$State;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverMapBrowser$$ExternalSyntheticLambda1;->f$0:Ljava/lang/String;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverMapBrowser$$ExternalSyntheticLambda1;->f$1:Landroid/view/View;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverMapBrowser$$ExternalSyntheticLambda1;->f$2:Lcom/chimeragaming/pixelnavigator/ui/CloverMapBrowser$State;

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverMapBrowser$$ExternalSyntheticLambda1;->f$3:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverMapBrowser$$ExternalSyntheticLambda1;->f$0:Ljava/lang/String;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverMapBrowser$$ExternalSyntheticLambda1;->f$1:Landroid/view/View;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverMapBrowser$$ExternalSyntheticLambda1;->f$2:Lcom/chimeragaming/pixelnavigator/ui/CloverMapBrowser$State;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverMapBrowser$$ExternalSyntheticLambda1;->f$3:I

    invoke-static {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/CloverMapBrowser;->lambda$open$1(Ljava/lang/String;Landroid/view/View;Lcom/chimeragaming/pixelnavigator/ui/CloverMapBrowser$State;I)V

    return-void
.end method
