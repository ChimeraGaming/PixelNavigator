.class public final synthetic Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$$ExternalSyntheticLambda7;->f$0:Landroid/app/Activity;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$$ExternalSyntheticLambda7;->f$1:Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$$ExternalSyntheticLambda7;->f$0:Landroid/app/Activity;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$$ExternalSyntheticLambda7;->f$1:Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->lambda$report$6(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;)V

    return-void
.end method
