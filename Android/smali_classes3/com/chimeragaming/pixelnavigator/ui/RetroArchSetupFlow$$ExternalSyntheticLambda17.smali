.class public final synthetic Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda17;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;

.field public final synthetic f$2:J

.field public final synthetic f$3:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;

.field public final synthetic f$4:I

.field public final synthetic f$5:Landroid/net/Uri;

.field public final synthetic f$6:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;ILandroid/net/Uri;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda17;->f$0:Landroid/app/Activity;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda17;->f$1:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;

    iput-wide p3, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda17;->f$2:J

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda17;->f$3:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;

    iput p6, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda17;->f$4:I

    iput-object p7, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda17;->f$5:Landroid/net/Uri;

    iput-object p8, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda17;->f$6:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 8

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda17;->f$0:Landroid/app/Activity;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda17;->f$1:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;

    iget-wide v2, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda17;->f$2:J

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda17;->f$3:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda17;->f$4:I

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda17;->f$5:Landroid/net/Uri;

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda17;->f$6:Ljava/lang/String;

    invoke-static/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->lambda$openVerification$17(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;ILandroid/net/Uri;Ljava/lang/String;)V

    return-void
.end method
