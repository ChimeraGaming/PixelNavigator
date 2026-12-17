.class public final synthetic Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda35;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BooleanSupplier;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;

.field public final synthetic f$2:J

.field public final synthetic f$3:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda35;->f$0:Landroid/app/Activity;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda35;->f$1:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;

    iput-wide p3, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda35;->f$2:J

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda35;->f$3:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;

    return-void
.end method


# virtual methods
.method public final getAsBoolean()Z
    .locals 5

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda35;->f$0:Landroid/app/Activity;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda35;->f$1:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;

    iget-wide v2, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda35;->f$2:J

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$$ExternalSyntheticLambda35;->f$3:Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow;->lambda$prepareVerification$18(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$State;JLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupFlow$Target;)Z

    move-result v0

    return v0
.end method
