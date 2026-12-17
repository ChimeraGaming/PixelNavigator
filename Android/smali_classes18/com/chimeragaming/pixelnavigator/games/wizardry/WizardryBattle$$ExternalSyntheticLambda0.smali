.class public final synthetic Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle$Memory;


# instance fields
.field public final synthetic f$0:[B

.field public final synthetic f$1:[B


# direct methods
.method public synthetic constructor <init>([B[B)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle$$ExternalSyntheticLambda0;->f$0:[B

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle$$ExternalSyntheticLambda0;->f$1:[B

    return-void
.end method


# virtual methods
.method public final byteAt(I)I
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle$$ExternalSyntheticLambda0;->f$0:[B

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle$$ExternalSyntheticLambda0;->f$1:[B

    invoke-static {v0, v1, p1}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle;->lambda$decode$0([B[BI)I

    move-result p1

    return p1
.end method
