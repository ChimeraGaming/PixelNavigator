.class public final Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Stair;
.super Ljava/lang/Object;
.source "WizardryAtlas.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas;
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

.field public final x:I

.field public final y:I


# direct methods
.method constructor <init>(IIIIII)V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Stair;->level:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Stair;->x:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Stair;->y:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Stair;->destX:I

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Stair;->destY:I

    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Stair;->destLevel:I

    return-void
.end method


# virtual methods
.method public detail()Ljava/lang/String;
    .locals 2

    .line 13
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Stair;->destLevel:I

    if-nez v0, :cond_0

    const-string v0, "To the Castle"

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "To level "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Stair;->destLevel:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Stair;->destX:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Stair;->destY:I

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
    .locals 2

    .line 13
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Stair;->destLevel:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryAtlas$Stair;->level:I

    if-ge v0, v1, :cond_0

    const-string v0, "Stairs up"

    goto :goto_0

    :cond_0
    const-string v0, "Stairs down"

    :goto_0
    return-object v0
.end method
