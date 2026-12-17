.class public final synthetic Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda34;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field public final synthetic f$0:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;


# direct methods
.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda34;->f$0:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda34;->f$0:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->lambda$failure$14(Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;Landroid/content/DialogInterface;)V

    return-void
.end method
