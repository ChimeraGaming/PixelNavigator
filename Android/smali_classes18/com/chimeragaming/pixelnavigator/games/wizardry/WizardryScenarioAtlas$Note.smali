.class public final Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Note;
.super Ljava/lang/Object;
.source "WizardryScenarioAtlas.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Note"
.end annotation


# instance fields
.field public final cellGuard:Z

.field public final cellIndex:I

.field public final code:Ljava/lang/String;

.field public final detail:Ljava/lang/String;

.field public final hazard:Z

.field public final index:I

.field public final level:I

.field public suppressCrystal:I

.field public final title:Ljava/lang/String;

.field public final type:I

.field public final x:I

.field public final y:I


# direct methods
.method constructor <init>(ILorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZI)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Note;->suppressCrystal:I

    .line 24
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Note;->level:I

    const-string p1, "x"

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Note;->x:I

    const-string p1, "y"

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Note;->y:I

    const-string p1, "index"

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Note;->index:I

    const-string p1, "type"

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Note;->type:I

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Note;->title:Ljava/lang/String;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Note;->detail:Ljava/lang/String;

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Note;->code:Ljava/lang/String;

    iput-boolean p6, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Note;->hazard:Z

    iput-boolean p7, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Note;->cellGuard:Z

    iput p8, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Note;->cellIndex:I

    return-void
.end method


# virtual methods
.method public visible(Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;)Z
    .locals 2

    .line 25
    if-eqz p1, :cond_2

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;->level:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Note;->level:I

    if-ne v0, v1, :cond_2

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Note;->index:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Note;->type:I

    invoke-virtual {p1, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;->eventIs(II)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Note;->cellGuard:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Note;->cellIndex:I

    invoke-virtual {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;->encounterActive(I)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_0
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Note;->suppressCrystal:I

    const/4 v1, 0x1

    if-ltz v0, :cond_1

    invoke-virtual {p1, v1}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;->rosterHasItem(I)Z

    move-result v0

    if-nez v0, :cond_2

    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;->rosterHasItem(I)Z

    move-result v0

    if-nez v0, :cond_2

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Note;->suppressCrystal:I

    invoke-virtual {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;->rosterHasItem(I)Z

    move-result p1

    if-nez p1, :cond_2

    :cond_1
    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    return v1
.end method
