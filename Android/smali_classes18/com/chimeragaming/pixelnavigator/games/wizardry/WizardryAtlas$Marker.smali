.class public final Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Marker;
.super Ljava/lang/Object;
.source "WizardryAtlas.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Marker"
.end annotation


# instance fields
.field public final encounter:Z

.field public final itemId:I

.field public final level:I

.field public final title:Ljava/lang/String;

.field public final x:I

.field public final y:I


# direct methods
.method constructor <init>(IIIILjava/lang/String;Z)V
    .locals 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-ltz p2, :cond_0

    const/16 v0, 0x13

    if-gt p2, v0, :cond_0

    if-ltz p3, :cond_0

    if-gt p3, v0, :cond_0

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Marker;->level:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Marker;->x:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Marker;->y:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Marker;->itemId:I

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Marker;->title:Ljava/lang/String;

    iput-boolean p6, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Marker;->encounter:Z

    return-void

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Native marker bounds"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public detail()Ljava/lang/String;
    .locals 1

    .line 18
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Marker;->encounter:Z

    if-eqz v0, :cond_0

    const-string v0, "Fixed encounter. The game asks whether to fight."

    goto :goto_0

    :cond_0
    const-string v0, "Available while no current party member carries this item. Collecting it removes this marker; removing it from the party makes it available again."

    :goto_0
    return-object v0
.end method

.method public visible(Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;)Z
    .locals 2

    .line 17
    if-eqz p1, :cond_1

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;->level:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Marker;->level:I

    if-ne v0, v1, :cond_1

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Marker;->encounter:Z

    if-nez v0, :cond_0

    iget-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;->inventoryReady:Z

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Marker;->itemId:I

    invoke-virtual {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;->hasItem(I)Z

    move-result p1

    if-nez p1, :cond_1

    :cond_0
    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
