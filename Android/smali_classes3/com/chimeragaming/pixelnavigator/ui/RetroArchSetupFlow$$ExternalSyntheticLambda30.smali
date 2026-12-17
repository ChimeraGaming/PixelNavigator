.class public final synthetic Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda30;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$Verification;

.field public final synthetic f$1:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;

.field public final synthetic f$2:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;

.field public final synthetic f$3:Landroid/app/Activity;

.field public final synthetic f$4:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;

.field public final synthetic f$5:J

.field public final synthetic f$6:Lcom/chimeragaming/pixelnavigator/ui/RetroArchVerificationProfile;


# direct methods
.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$Verification;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchVerificationProfile;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda30;->f$0:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$Verification;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda30;->f$1:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda30;->f$2:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda30;->f$3:Landroid/app/Activity;

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda30;->f$4:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;

    iput-wide p6, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda30;->f$5:J

    iput-object p8, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda30;->f$6:Lcom/chimeragaming/pixelnavigator/ui/RetroArchVerificationProfile;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 8

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda30;->f$0:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$Verification;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda30;->f$1:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda30;->f$2:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda30;->f$3:Landroid/app/Activity;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda30;->f$4:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;

    iget-wide v5, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda30;->f$5:J

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda30;->f$6:Lcom/chimeragaming/pixelnavigator/ui/RetroArchVerificationProfile;

    invoke-static/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->lambda$verifySession$33(Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$Verification;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchVerificationProfile;)V

    return-void
.end method
