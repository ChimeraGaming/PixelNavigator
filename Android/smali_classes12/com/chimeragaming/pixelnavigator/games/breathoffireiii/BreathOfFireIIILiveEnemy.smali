.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;
.super Ljava/lang/Object;
.source "BreathOfFireIIIBattleReader.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008(\n\u0002\u0010\u000b\n\u0002\u0008\u0004\u0008\u0086\u0008\u0018\u00002\u00020\u0001Bg\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u0012\u0006\u0010\u0008\u001a\u00020\u0003\u0012\u0006\u0010\t\u001a\u00020\u0003\u0012\u0006\u0010\n\u001a\u00020\u0003\u0012\u0006\u0010\u000b\u001a\u00020\u0003\u0012\u0006\u0010\u000c\u001a\u00020\u0003\u0012\u0006\u0010\r\u001a\u00020\u0003\u0012\u0006\u0010\u000e\u001a\u00020\u0003\u0012\u0006\u0010\u000f\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0010\u0010\u0011J\t\u0010 \u001a\u00020\u0003H\u00c6\u0003J\t\u0010!\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\"\u001a\u00020\u0003H\u00c6\u0003J\t\u0010#\u001a\u00020\u0003H\u00c6\u0003J\t\u0010$\u001a\u00020\u0003H\u00c6\u0003J\t\u0010%\u001a\u00020\u0003H\u00c6\u0003J\t\u0010&\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\'\u001a\u00020\u0003H\u00c6\u0003J\t\u0010(\u001a\u00020\u0003H\u00c6\u0003J\t\u0010)\u001a\u00020\u0003H\u00c6\u0003J\t\u0010*\u001a\u00020\u0003H\u00c6\u0003J\t\u0010+\u001a\u00020\u0003H\u00c6\u0003J\u0081\u0001\u0010,\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u00032\u0008\u0008\u0002\u0010\t\u001a\u00020\u00032\u0008\u0008\u0002\u0010\n\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u000b\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u000c\u001a\u00020\u00032\u0008\u0008\u0002\u0010\r\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u000e\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u000f\u001a\u00020\u0003H\u00c6\u0001J\u0013\u0010-\u001a\u00020.2\u0008\u0010/\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u00100\u001a\u00020\u0003H\u00d6\u0001J\t\u00101\u001a\u00020\u0005H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0015R\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0016\u0010\u0013R\u0011\u0010\u0007\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0017\u0010\u0013R\u0011\u0010\u0008\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0018\u0010\u0013R\u0011\u0010\t\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0019\u0010\u0013R\u0011\u0010\n\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001a\u0010\u0013R\u0011\u0010\u000b\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001b\u0010\u0013R\u0011\u0010\u000c\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001c\u0010\u0013R\u0011\u0010\r\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001d\u0010\u0013R\u0011\u0010\u000e\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001e\u0010\u0013R\u0011\u0010\u000f\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001f\u0010\u0013\u00a8\u00062"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;",
        "",
        "slot",
        "",
        "name",
        "",
        "currentHp",
        "maxHp",
        "currentAp",
        "maxAp",
        "power",
        "defense",
        "agility",
        "intelligence",
        "stealItemId",
        "dropItemId",
        "<init>",
        "(ILjava/lang/String;IIIIIIIIII)V",
        "getSlot",
        "()I",
        "getName",
        "()Ljava/lang/String;",
        "getCurrentHp",
        "getMaxHp",
        "getCurrentAp",
        "getMaxAp",
        "getPower",
        "getDefense",
        "getAgility",
        "getIntelligence",
        "getStealItemId",
        "getDropItemId",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "component7",
        "component8",
        "component9",
        "component10",
        "component11",
        "component12",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "toString",
        "app_debug"
    }
    k = 0x1
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final agility:I

.field private final currentAp:I

.field private final currentHp:I

.field private final defense:I

.field private final dropItemId:I

.field private final intelligence:I

.field private final maxAp:I

.field private final maxHp:I

.field private final name:Ljava/lang/String;

.field private final power:I

.field private final slot:I

.field private final stealItemId:I


# direct methods
.method public constructor <init>(ILjava/lang/String;IIIIIIIIII)V
    .locals 1
    .param p1, "slot"    # I
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "currentHp"    # I
    .param p4, "maxHp"    # I
    .param p5, "currentAp"    # I
    .param p6, "maxAp"    # I
    .param p7, "power"    # I
    .param p8, "defense"    # I
    .param p9, "agility"    # I
    .param p10, "intelligence"    # I
    .param p11, "stealItemId"    # I
    .param p12, "dropItemId"    # I

    const-string v0, "name"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->slot:I

    .line 7
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->name:Ljava/lang/String;

    .line 8
    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->currentHp:I

    .line 9
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->maxHp:I

    .line 10
    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->currentAp:I

    .line 11
    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->maxAp:I

    .line 12
    iput p7, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->power:I

    .line 13
    iput p8, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->defense:I

    .line 14
    iput p9, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->agility:I

    .line 15
    iput p10, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->intelligence:I

    .line 16
    iput p11, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->stealItemId:I

    .line 17
    iput p12, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->dropItemId:I

    .line 5
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;ILjava/lang/String;IIIIIIIIIIILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;
    .locals 13

    move-object v0, p0

    move/from16 v1, p13

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_0

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->slot:I

    goto :goto_0

    :cond_0
    move v2, p1

    :goto_0
    and-int/lit8 v3, v1, 0x2

    if-eqz v3, :cond_1

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->name:Ljava/lang/String;

    goto :goto_1

    :cond_1
    move-object v3, p2

    :goto_1
    and-int/lit8 v4, v1, 0x4

    if-eqz v4, :cond_2

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->currentHp:I

    goto :goto_2

    :cond_2
    move/from16 v4, p3

    :goto_2
    and-int/lit8 v5, v1, 0x8

    if-eqz v5, :cond_3

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->maxHp:I

    goto :goto_3

    :cond_3
    move/from16 v5, p4

    :goto_3
    and-int/lit8 v6, v1, 0x10

    if-eqz v6, :cond_4

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->currentAp:I

    goto :goto_4

    :cond_4
    move/from16 v6, p5

    :goto_4
    and-int/lit8 v7, v1, 0x20

    if-eqz v7, :cond_5

    iget v7, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->maxAp:I

    goto :goto_5

    :cond_5
    move/from16 v7, p6

    :goto_5
    and-int/lit8 v8, v1, 0x40

    if-eqz v8, :cond_6

    iget v8, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->power:I

    goto :goto_6

    :cond_6
    move/from16 v8, p7

    :goto_6
    and-int/lit16 v9, v1, 0x80

    if-eqz v9, :cond_7

    iget v9, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->defense:I

    goto :goto_7

    :cond_7
    move/from16 v9, p8

    :goto_7
    and-int/lit16 v10, v1, 0x100

    if-eqz v10, :cond_8

    iget v10, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->agility:I

    goto :goto_8

    :cond_8
    move/from16 v10, p9

    :goto_8
    and-int/lit16 v11, v1, 0x200

    if-eqz v11, :cond_9

    iget v11, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->intelligence:I

    goto :goto_9

    :cond_9
    move/from16 v11, p10

    :goto_9
    and-int/lit16 v12, v1, 0x400

    if-eqz v12, :cond_a

    iget v12, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->stealItemId:I

    goto :goto_a

    :cond_a
    move/from16 v12, p11

    :goto_a
    and-int/lit16 v1, v1, 0x800

    if-eqz v1, :cond_b

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->dropItemId:I

    goto :goto_b

    :cond_b
    move/from16 v1, p12

    :goto_b
    move p1, v2

    move-object p2, v3

    move/from16 p3, v4

    move/from16 p4, v5

    move/from16 p5, v6

    move/from16 p6, v7

    move/from16 p7, v8

    move/from16 p8, v9

    move/from16 p9, v10

    move/from16 p10, v11

    move/from16 p11, v12

    move/from16 p12, v1

    invoke-virtual/range {p0 .. p12}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->copy(ILjava/lang/String;IIIIIIIIII)Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->slot:I

    return v0
.end method

.method public final component10()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->intelligence:I

    return v0
.end method

.method public final component11()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->stealItemId:I

    return v0
.end method

.method public final component12()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->dropItemId:I

    return v0
.end method

.method public final component2()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->currentHp:I

    return v0
.end method

.method public final component4()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->maxHp:I

    return v0
.end method

.method public final component5()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->currentAp:I

    return v0
.end method

.method public final component6()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->maxAp:I

    return v0
.end method

.method public final component7()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->power:I

    return v0
.end method

.method public final component8()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->defense:I

    return v0
.end method

.method public final component9()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->agility:I

    return v0
.end method

.method public final copy(ILjava/lang/String;IIIIIIIIII)Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;
    .locals 15

    const-string v0, "name"

    move-object/from16 v14, p2

    invoke-static {v14, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;

    move-object v1, v0

    move/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p9

    move/from16 v11, p10

    move/from16 v12, p11

    move/from16 v13, p12

    invoke-direct/range {v1 .. v13}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;-><init>(ILjava/lang/String;IIIIIIIIII)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->slot:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->slot:I

    if-eq v3, v4, :cond_2

    return v2

    :cond_2
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->name:Ljava/lang/String;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->name:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    return v2

    :cond_3
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->currentHp:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->currentHp:I

    if-eq v3, v4, :cond_4

    return v2

    :cond_4
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->maxHp:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->maxHp:I

    if-eq v3, v4, :cond_5

    return v2

    :cond_5
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->currentAp:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->currentAp:I

    if-eq v3, v4, :cond_6

    return v2

    :cond_6
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->maxAp:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->maxAp:I

    if-eq v3, v4, :cond_7

    return v2

    :cond_7
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->power:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->power:I

    if-eq v3, v4, :cond_8

    return v2

    :cond_8
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->defense:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->defense:I

    if-eq v3, v4, :cond_9

    return v2

    :cond_9
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->agility:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->agility:I

    if-eq v3, v4, :cond_a

    return v2

    :cond_a
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->intelligence:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->intelligence:I

    if-eq v3, v4, :cond_b

    return v2

    :cond_b
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->stealItemId:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->stealItemId:I

    if-eq v3, v4, :cond_c

    return v2

    :cond_c
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->dropItemId:I

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->dropItemId:I

    if-eq v3, v1, :cond_d

    return v2

    :cond_d
    return v0
.end method

.method public final getAgility()I
    .locals 1

    .line 14
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->agility:I

    return v0
.end method

.method public final getCurrentAp()I
    .locals 1

    .line 10
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->currentAp:I

    return v0
.end method

.method public final getCurrentHp()I
    .locals 1

    .line 8
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->currentHp:I

    return v0
.end method

.method public final getDefense()I
    .locals 1

    .line 13
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->defense:I

    return v0
.end method

.method public final getDropItemId()I
    .locals 1

    .line 17
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->dropItemId:I

    return v0
.end method

.method public final getIntelligence()I
    .locals 1

    .line 15
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->intelligence:I

    return v0
.end method

.method public final getMaxAp()I
    .locals 1

    .line 11
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->maxAp:I

    return v0
.end method

.method public final getMaxHp()I
    .locals 1

    .line 9
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->maxHp:I

    return v0
.end method

.method public final getName()Ljava/lang/String;
    .locals 1

    .line 7
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final getPower()I
    .locals 1

    .line 12
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->power:I

    return v0
.end method

.method public final getSlot()I
    .locals 1

    .line 6
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->slot:I

    return v0
.end method

.method public final getStealItemId()I
    .locals 1

    .line 16
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->stealItemId:I

    return v0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->slot:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->name:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->currentHp:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->maxHp:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->currentAp:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->maxAp:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->power:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->defense:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->agility:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->intelligence:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->stealItemId:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->dropItemId:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 14

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->slot:I

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->name:Ljava/lang/String;

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->currentHp:I

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->maxHp:I

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->currentAp:I

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->maxAp:I

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->power:I

    iget v7, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->defense:I

    iget v8, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->agility:I

    iget v9, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->intelligence:I

    iget v10, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->stealItemId:I

    iget v11, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->dropItemId:I

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "BreathOfFireIIILiveEnemy(slot="

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v12, ", name="

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", currentHp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", maxHp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", currentAp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", maxAp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", power="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", defense="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", agility="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", intelligence="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", stealItemId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", dropItemId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
