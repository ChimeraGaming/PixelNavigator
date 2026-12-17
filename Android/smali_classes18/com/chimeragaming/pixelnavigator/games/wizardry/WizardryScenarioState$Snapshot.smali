.class public final Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;
.super Ljava/lang/Object;
.source "WizardryScenarioState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Snapshot"
.end annotation


# instance fields
.field public final battle:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle;

.field public final battleMode:Z

.field final encounterCells:[B

.field final eventTypes:[B

.field public final facing:I

.field public final level:I

.field public final party:I

.field final partyItems:[Z

.field final rosterItems:[Z

.field public final x:I

.field public final y:I


# direct methods
.method constructor <init>(IIIIIZLcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle;[B[Z[Z[B)V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;->level:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;->x:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;->y:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;->facing:I

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;->party:I

    iput-boolean p6, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;->battleMode:Z

    iput-object p7, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;->battle:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle;

    iput-object p8, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;->eventTypes:[B

    iput-object p9, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;->partyItems:[Z

    iput-object p10, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;->rosterItems:[Z

    iput-object p11, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;->encounterCells:[B

    return-void
.end method


# virtual methods
.method public encounterActive(I)Z
    .locals 1

    .line 9
    if-ltz p1, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;->encounterCells:[B

    array-length v0, v0

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;->encounterCells:[B

    aget-byte p1, v0, p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public eventIs(II)Z
    .locals 1

    .line 12
    if-ltz p1, :cond_0

    const/16 v0, 0x10

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;->eventTypes:[B

    mul-int/lit8 p1, p1, 0x4

    aget-byte p1, v0, p1

    and-int/lit16 p1, p1, 0xff

    if-ne p1, p2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public hasItem(I)Z
    .locals 1

    .line 10
    if-ltz p1, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;->partyItems:[Z

    array-length v0, v0

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;->partyItems:[Z

    aget-boolean p1, v0, p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public rosterHasItem(I)Z
    .locals 1

    .line 11
    if-ltz p1, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;->rosterItems:[Z

    array-length v0, v0

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;->rosterItems:[Z

    aget-boolean p1, v0, p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
