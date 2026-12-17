.class public final Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Stair;
.super Ljava/lang/Object;
.source "WizardryScenarioAtlas.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Stair"
.end annotation


# instance fields
.field public final destLevel:I

.field public final destX:I

.field public final destY:I

.field public final level:I

.field final scenario:I

.field public final stairs:Z

.field public final x:I

.field public final y:I


# direct methods
.method constructor <init>(IIIIIIIZ)V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Stair;->level:I

    iput-boolean p8, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Stair;->stairs:Z

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Stair;->x:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Stair;->y:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Stair;->destX:I

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Stair;->destY:I

    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Stair;->destLevel:I

    iput p7, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Stair;->scenario:I

    return-void
.end method


# virtual methods
.method public detail()Ljava/lang/String;
    .locals 2

    .line 14
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Stair;->destLevel:I

    if-nez v0, :cond_0

    const-string v0, "To the Castle"

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "To level "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Stair;->destLevel:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Stair;->destX:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Stair;->destY:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method public title()Ljava/lang/String;
    .locals 1

    .line 13
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Stair;->stairs:Z

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Stair;->up()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "Stairs up"

    goto :goto_0

    :cond_0
    const-string v0, "Stairs down"

    goto :goto_0

    :cond_1
    const-string v0, "Teleport"

    :goto_0
    return-object v0
.end method

.method public up()Z
    .locals 4

    .line 12
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Stair;->scenario:I

    const/4 v1, 0x3

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Stair;->destLevel:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Stair;->level:I

    if-le v0, v1, :cond_1

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Stair;->destLevel:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Stair;->level:I

    if-ge v0, v1, :cond_1

    :goto_0
    goto :goto_1

    :cond_1
    move v2, v3

    :goto_1
    return v2
.end method
