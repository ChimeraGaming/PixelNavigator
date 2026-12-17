.class public final synthetic Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;

.field public final synthetic f$1:Ljava/lang/Exception;

.field public final synthetic f$2:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;Ljava/lang/Exception;Landroid/app/Activity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$$ExternalSyntheticLambda0;->f$0:Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Exception;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$$ExternalSyntheticLambda0;->f$2:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$$ExternalSyntheticLambda0;->f$0:Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Exception;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$$ExternalSyntheticLambda0;->f$2:Landroid/app/Activity;

    invoke-static {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->lambda$failed$5(Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;Ljava/lang/Exception;Landroid/app/Activity;)V

    return-void
.end method
