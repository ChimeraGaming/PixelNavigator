.class public final Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;
.super Ljava/lang/Object;
.source "WizardryScenarioAtlas.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Marker"
.end annotation


# instance fields
.field public final encounter:Z

.field public final exchange:Z

.field public final index:I

.field public final itemId:I

.field public final level:I

.field public final required:I

.field public final requiredName:Ljava/lang/String;

.field public final title:Ljava/lang/String;

.field public final type:I

.field public final x:I

.field public final y:I


# direct methods
.method constructor <init>(ILorg/json/JSONObject;IILjava/lang/String;ZLjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;->level:I

    const-string p1, "x"

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;->x:I

    const-string p1, "y"

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;->y:I

    const-string p1, "index"

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;->index:I

    const-string p1, "type"

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;->type:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;->itemId:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;->required:I

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;->title:Ljava/lang/String;

    iput-boolean p6, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;->encounter:Z

    if-nez p6, :cond_0

    if-ltz p4, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;->exchange:Z

    iput-object p7, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;->requiredName:Ljava/lang/String;

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;->x:I

    if-ltz p1, :cond_1

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;->x:I

    const/16 p2, 0x13

    if-gt p1, p2, :cond_1

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;->y:I

    if-ltz p1, :cond_1

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;->y:I

    if-gt p1, p2, :cond_1

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;->index:I

    if-ltz p1, :cond_1

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;->index:I

    const/16 p2, 0xf

    if-gt p1, p2, :cond_1

    return-void

    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Marker bounds"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public detail()Ljava/lang/String;
    .locals 2

    .line 20
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;->type:I

    const/16 v1, 0x15

    if-ne v0, v1, :cond_0

    const-string v0, "Enter alone while wearing the complete Knight\'s regalia. The five pieces are exchanged for the Staff of Gnilda."

    goto :goto_0

    :cond_0
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;->encounter:Z

    if-eqz v0, :cond_1

    const-string v0, "Fixed encounter."

    goto :goto_0

    :cond_1
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;->exchange:Z

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Requires "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;->requiredName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ". The required item is exchanged for this reward."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_2
    const-string v0, "An item can be found here."

    :goto_0
    return-object v0
.end method

.method public visible(Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;)Z
    .locals 2

    .line 19
    if-eqz p1, :cond_3

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;->level:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;->level:I

    if-ne v0, v1, :cond_3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;->index:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;->type:I

    invoke-virtual {p1, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;->eventIs(II)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;->encounter:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;->required:I

    invoke-virtual {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;->rosterHasItem(I)Z

    move-result v0

    if-nez v0, :cond_3

    :cond_0
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;->exchange:Z

    if-nez v0, :cond_1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;->type:I

    const/16 v1, 0xc

    if-ne v0, v1, :cond_2

    :cond_1
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioAtlas$Marker;->itemId:I

    invoke-virtual {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;->hasItem(I)Z

    move-result p1

    if-nez p1, :cond_3

    :cond_2
    const/4 p1, 0x1

    goto :goto_0

    :cond_3
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
