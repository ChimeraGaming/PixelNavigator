.class public final Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;
.super Ljava/lang/Object;
.source "WizardryState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Snapshot"
.end annotation


# instance fields
.field public final battle:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle;

.field public final battleMode:Z

.field public final facing:I

.field public final inventoryReady:Z

.field public final level:I

.field private final owned:[Z

.field public final party:I

.field private roomEvents:[B

.field public final x:I

.field public final y:I


# direct methods
.method constructor <init>(IIIII)V
    .locals 7

    .line 9
    const/4 v6, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;-><init>(IIIII[Z)V

    return-void
.end method

.method constructor <init>(IIIII[Z)V
    .locals 9

    .line 10
    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move-object v6, p6

    invoke-direct/range {v0 .. v8}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;-><init>(IIIII[ZZLcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle;)V

    return-void
.end method

.method constructor <init>(IIIII[ZZLcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle;)V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p7, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;->battleMode:Z

    iput-object p8, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;->battle:Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle;

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;->level:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;->x:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;->y:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;->facing:I

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;->party:I

    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;->owned:[Z

    if-eqz p6, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;->inventoryReady:Z

    return-void
.end method

.method static synthetic access$002(Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;[B)[B
    .locals 0

    .line 7
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;->roomEvents:[B

    return-object p1
.end method


# virtual methods
.method public encounterActive(II)Z
    .locals 2

    .line 12
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;->roomEvents:[B

    if-eqz v0, :cond_0

    if-ltz p1, :cond_0

    const/16 v0, 0x14

    if-ge p1, v0, :cond_0

    if-ltz p2, :cond_0

    if-ge p2, v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;->roomEvents:[B

    mul-int/lit8 p2, p2, 0x4

    div-int/lit8 v1, p1, 0x8

    add-int/2addr p2, v1

    aget-byte p2, v0, p2

    and-int/lit8 p1, p1, 0x7

    const/16 v0, 0x80

    shr-int p1, v0, p1

    and-int/2addr p1, p2

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public hasItem(I)Z
    .locals 1

    .line 13
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;->owned:[Z

    if-eqz v0, :cond_0

    if-ltz p1, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;->owned:[Z

    array-length v0, v0

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;->owned:[Z

    aget-boolean p1, v0, p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
