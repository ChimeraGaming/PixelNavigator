.class public final Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryFieldEvent;
.super Ljava/lang/Object;
.source "WizardryFieldEvent.java"


# instance fields
.field public final a:I

.field public final b:I

.field public final c:I

.field public final code:Ljava/lang/String;

.field public final detail:Ljava/lang/String;

.field public final hazard:Z

.field public final level:I

.field public final roomGuard:Z

.field public final title:Ljava/lang/String;

.field public final type:I

.field public final x:I

.field public final y:I


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0
.end method

.method private constructor <init>(IIIIIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryFieldEvent;->level:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryFieldEvent;->x:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryFieldEvent;->y:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryFieldEvent;->type:I

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryFieldEvent;->a:I

    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryFieldEvent;->b:I

    iput p7, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryFieldEvent;->c:I

    iput-object p8, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryFieldEvent;->title:Ljava/lang/String;

    iput-object p9, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryFieldEvent;->code:Ljava/lang/String;

    iput-object p10, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryFieldEvent;->detail:Ljava/lang/String;

    iput-boolean p11, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryFieldEvent;->hazard:Z

    iput-boolean p12, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryFieldEvent;->roomGuard:Z

    return-void
.end method

.method public static create(IIIIIIILjava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryFieldEvent;
    .locals 14

    .line 8
    move v1, p0

    move v2, p1

    move/from16 v3, p2

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move-object/from16 v0, p7

    const/4 v4, 0x1

    if-lt v1, v4, :cond_4

    const/16 v8, 0xa

    if-gt v1, v8, :cond_4

    if-ltz v2, :cond_4

    const/16 v9, 0x13

    if-gt v2, v9, :cond_4

    if-ltz v3, :cond_4

    if-gt v3, v9, :cond_4

    if-ltz v5, :cond_4

    const/16 v10, 0xff

    if-gt v5, v10, :cond_4

    if-ltz v6, :cond_4

    if-gt v6, v10, :cond_4

    if-ltz v7, :cond_4

    if-gt v7, v10, :cond_4

    .line 9
    nop

    .line 10
    const/4 v10, 0x0

    const-string v11, "!"

    sparse-switch p3, :sswitch_data_0

    .line 20
    const/4 v0, 0x0

    return-object v0

    .line 19
    :sswitch_0
    const-string v0, "Castle return"

    const-string v4, "C"

    const-string v8, "Returns the party to the Castle."

    move-object v9, v4

    move v11, v10

    move v12, v11

    move-object v10, v8

    move-object v8, v0

    goto/16 :goto_2

    .line 18
    :sswitch_1
    const-string v0, "Lethal hazard"

    const-string v8, "Entering this tile kills living party members."

    move v12, v10

    move-object v9, v11

    move v11, v4

    move-object v10, v8

    move-object v8, v0

    goto/16 :goto_2

    .line 17
    :sswitch_2
    const-string v0, "Spell-blocking area"

    const-string v8, "M"

    const-string v9, "The maze effect here prevents the party\'s spell action."

    move v11, v4

    move v12, v10

    move-object v10, v9

    move-object v9, v8

    move-object v8, v0

    goto/16 :goto_2

    .line 16
    :sswitch_3
    if-nez v0, :cond_0

    const-string v0, "Requires a particular item in the current party. The item is not consumed."

    goto :goto_0

    :cond_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Requires "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " in the current party. The item is not consumed."

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    const-string v4, "Item gate"

    const-string v8, "G"

    move-object v9, v8

    move v11, v10

    move v12, v11

    move-object v10, v0

    move-object v8, v4

    goto/16 :goto_2

    .line 15
    :sswitch_4
    const-string v0, "Room encounter"

    const-string v8, "An encounter can trigger while this room\'s encounter is active. This is not a permanent item claim."

    move v12, v4

    move-object v9, v11

    move v11, v10

    move-object v10, v8

    move-object v8, v0

    goto/16 :goto_2

    .line 14
    :sswitch_5
    const-string v0, "Spinner"

    const-string v4, "S"

    const-string v8, "Changes the party\'s facing. The live position marker follows the resulting direction."

    move-object v9, v4

    move v11, v10

    move v12, v11

    move-object v10, v8

    move-object v8, v0

    goto/16 :goto_2

    .line 13
    :sswitch_6
    const-string v0, "Damage trap"

    const-string v8, "Can damage living party members. The game checks whether each character avoids the trap."

    move v12, v10

    move-object v9, v11

    move v11, v4

    move-object v10, v8

    move-object v8, v0

    goto/16 :goto_2

    .line 12
    :sswitch_7
    if-lt v5, v4, :cond_1

    if-gt v6, v8, :cond_1

    if-gt v5, v6, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Choose a destination from level "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " to level "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " in the game."

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v4, "Elevator"

    const-string v8, "E"

    move-object v9, v8

    move v11, v10

    move v12, v11

    move-object v10, v0

    move-object v8, v4

    goto :goto_2

    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Native elevator range"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 11
    :sswitch_8
    if-gt v5, v9, :cond_3

    if-gt v6, v9, :cond_3

    if-gt v7, v8, :cond_3

    if-nez v7, :cond_2

    const-string v0, "Returns to the Castle."

    goto :goto_1

    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "To level "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " ("

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ", "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ")."

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1
    const-string v4, "Teleport"

    const-string v8, "T"

    move-object v9, v8

    move v11, v10

    move v12, v11

    move-object v10, v0

    move-object v8, v4

    .line 22
    :goto_2
    new-instance v13, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryFieldEvent;

    move-object v0, v13

    move v1, p0

    move v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    invoke-direct/range {v0 .. v12}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryFieldEvent;-><init>(IIIIIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)V

    return-object v13

    .line 11
    :cond_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Native destination"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 8
    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Native event bounds"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :sswitch_data_0
    .sparse-switch
        0x2 -> :sswitch_8
        0x8 -> :sswitch_7
        0xe -> :sswitch_6
        0x10 -> :sswitch_5
        0x12 -> :sswitch_4
        0x14 -> :sswitch_3
        0x18 -> :sswitch_2
        0x1a -> :sswitch_1
        0x1c -> :sswitch_8
        0x1e -> :sswitch_0
        0x24 -> :sswitch_4
    .end sparse-switch
.end method


# virtual methods
.method public visible(Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;)Z
    .locals 2

    .line 24
    if-eqz p1, :cond_1

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;->level:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryFieldEvent;->level:I

    if-ne v0, v1, :cond_1

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryFieldEvent;->roomGuard:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryFieldEvent;->c:I

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryFieldEvent;->x:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryFieldEvent;->y:I

    invoke-virtual {p1, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryState$Snapshot;->encounterActive(II)Z

    move-result p1

    if-eqz p1, :cond_1

    :cond_0
    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
