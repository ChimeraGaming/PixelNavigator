.class public final synthetic Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:Landroid/net/Uri;

.field public final synthetic f$2:Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Landroid/net/Uri;Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$$ExternalSyntheticLambda6;->f$0:Landroid/app/Activity;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$$ExternalSyntheticLambda6;->f$1:Landroid/net/Uri;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$$ExternalSyntheticLambda6;->f$2:Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$$ExternalSyntheticLambda6;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$$ExternalSyntheticLambda6;->f$0:Landroid/app/Activity;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$$ExternalSyntheticLambda6;->f$1:Landroid/net/Uri;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$$ExternalSyntheticLambda6;->f$2:Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$$ExternalSyntheticLambda6;->f$3:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;->lambda$selection$3(Landroid/app/Activity;Landroid/net/Uri;Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$State;Ljava/lang/String;)V

    return-void
.end method
