.class public final synthetic Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/chimeragaming/pixelnavigator/ui/RetroArchVerificationProfile;


# direct methods
.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/ui/RetroArchVerificationProfile;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda4;->f$0:Lcom/chimeragaming/pixelnavigator/ui/RetroArchVerificationProfile;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda4;->f$0:Lcom/chimeragaming/pixelnavigator/ui/RetroArchVerificationProfile;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->lambda$launchVerification$25(Lcom/chimeragaming/pixelnavigator/ui/RetroArchVerificationProfile;)V

    return-void
.end method
