.class public final synthetic Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/view/View;

.field public final synthetic f$1:Lorg/json/JSONObject;

.field public final synthetic f$2:Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$Target;

.field public final synthetic f$3:Ljava/lang/Object;

.field public final synthetic f$4:Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;

.field public final synthetic f$5:I


# direct methods
.method public synthetic constructor <init>(Landroid/view/View;Lorg/json/JSONObject;Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$Target;Ljava/lang/Object;Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$$ExternalSyntheticLambda0;->f$0:Landroid/view/View;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$$ExternalSyntheticLambda0;->f$1:Lorg/json/JSONObject;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$$ExternalSyntheticLambda0;->f$2:Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$Target;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$$ExternalSyntheticLambda0;->f$3:Ljava/lang/Object;

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$$ExternalSyntheticLambda0;->f$4:Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;

    iput p6, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$$ExternalSyntheticLambda0;->f$5:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$$ExternalSyntheticLambda0;->f$0:Landroid/view/View;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$$ExternalSyntheticLambda0;->f$1:Lorg/json/JSONObject;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$$ExternalSyntheticLambda0;->f$2:Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$Target;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$$ExternalSyntheticLambda0;->f$3:Ljava/lang/Object;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$$ExternalSyntheticLambda0;->f$4:Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$$ExternalSyntheticLambda0;->f$5:I

    invoke-static/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->lambda$open$1(Landroid/view/View;Lorg/json/JSONObject;Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$Target;Ljava/lang/Object;Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;I)V

    return-void
.end method
