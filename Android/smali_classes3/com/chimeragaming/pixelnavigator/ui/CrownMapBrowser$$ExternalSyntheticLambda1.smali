.class public final synthetic Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Landroid/view/View;

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;Ljava/lang/String;Landroid/view/View;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$$ExternalSyntheticLambda1;->f$0:Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$$ExternalSyntheticLambda1;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$$ExternalSyntheticLambda1;->f$2:Landroid/view/View;

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$$ExternalSyntheticLambda1;->f$3:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$$ExternalSyntheticLambda1;->f$0:Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$$ExternalSyntheticLambda1;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$$ExternalSyntheticLambda1;->f$2:Landroid/view/View;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$$ExternalSyntheticLambda1;->f$3:I

    invoke-static {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->lambda$open$1(Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;Ljava/lang/String;Landroid/view/View;I)V

    return-void
.end method
