.class public final Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;
.super Ljava/lang/Object;
.source "Gen3BattleDexReader.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00006\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u000f\n\u0002\u0010\u0015\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u00085\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001B\u00d5\u0001\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\u0006\u0010\u0007\u001a\u00020\u0005\u0012\u0006\u0010\u0008\u001a\u00020\u0005\u0012\u0006\u0010\t\u001a\u00020\u0005\u0012\u0006\u0010\n\u001a\u00020\u0005\u0012\n\u0008\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u0003\u0012\u0006\u0010\u000c\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\r\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u000e\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\u000f\u001a\u00020\u0005\u0012\n\u0008\u0002\u0010\u0010\u001a\u0004\u0018\u00010\u0005\u0012\n\u0008\u0002\u0010\u0011\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0008\u0002\u0010\u0012\u001a\u00020\u0005\u0012\n\u0008\u0002\u0010\u0013\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0008\u0002\u0010\u0014\u001a\u00020\u0015\u0012\n\u0008\u0002\u0010\u0016\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0008\u0002\u0010\u0017\u001a\u00020\u0005\u0012\u0014\u0008\u0002\u0010\u0018\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0019\u00a2\u0006\u0004\u0008\u001a\u0010\u001bJ\t\u00108\u001a\u00020\u0003H\u00c6\u0003J\t\u00109\u001a\u00020\u0005H\u00c6\u0003J\t\u0010:\u001a\u00020\u0005H\u00c6\u0003J\t\u0010;\u001a\u00020\u0005H\u00c6\u0003J\t\u0010<\u001a\u00020\u0005H\u00c6\u0003J\t\u0010=\u001a\u00020\u0005H\u00c6\u0003J\t\u0010>\u001a\u00020\u0005H\u00c6\u0003J\u0010\u0010?\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003\u00a2\u0006\u0002\u0010&J\t\u0010@\u001a\u00020\u0003H\u00c6\u0003J\t\u0010A\u001a\u00020\u0003H\u00c6\u0003J\t\u0010B\u001a\u00020\u0005H\u00c6\u0003J\t\u0010C\u001a\u00020\u0005H\u00c6\u0003J\u0010\u0010D\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003\u00a2\u0006\u0002\u0010-J\u0010\u0010E\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003\u00a2\u0006\u0002\u0010&J\t\u0010F\u001a\u00020\u0005H\u00c6\u0003J\u0010\u0010G\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003\u00a2\u0006\u0002\u0010&J\t\u0010H\u001a\u00020\u0015H\u00c6\u0003J\u0010\u0010I\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003\u00a2\u0006\u0002\u0010&J\t\u0010J\u001a\u00020\u0005H\u00c6\u0003J\u0015\u0010K\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0019H\u00c6\u0003J\u00ec\u0001\u0010L\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u00052\u0008\u0008\u0002\u0010\t\u001a\u00020\u00052\u0008\u0008\u0002\u0010\n\u001a\u00020\u00052\n\u0008\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u00032\u0008\u0008\u0002\u0010\u000c\u001a\u00020\u00032\u0008\u0008\u0002\u0010\r\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u000e\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u000f\u001a\u00020\u00052\n\u0008\u0002\u0010\u0010\u001a\u0004\u0018\u00010\u00052\n\u0008\u0002\u0010\u0011\u001a\u0004\u0018\u00010\u00032\u0008\u0008\u0002\u0010\u0012\u001a\u00020\u00052\n\u0008\u0002\u0010\u0013\u001a\u0004\u0018\u00010\u00032\u0008\u0008\u0002\u0010\u0014\u001a\u00020\u00152\n\u0008\u0002\u0010\u0016\u001a\u0004\u0018\u00010\u00032\u0008\u0008\u0002\u0010\u0017\u001a\u00020\u00052\u0014\u0008\u0002\u0010\u0018\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0019H\u00c6\u0001\u00a2\u0006\u0002\u0010MJ\u0013\u0010N\u001a\u00020O2\u0008\u0010P\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010Q\u001a\u00020\u0005H\u00d6\u0001J\t\u0010R\u001a\u00020SH\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001c\u0010\u001dR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001e\u0010\u001fR\u0011\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008 \u0010\u001fR\u0011\u0010\u0007\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008!\u0010\u001fR\u0011\u0010\u0008\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\"\u0010\u001fR\u0011\u0010\t\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008#\u0010\u001fR\u0011\u0010\n\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008$\u0010\u001fR\u0015\u0010\u000b\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\n\n\u0002\u0010\'\u001a\u0004\u0008%\u0010&R\u0011\u0010\u000c\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008(\u0010\u001dR\u0011\u0010\r\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008)\u0010\u001dR\u0011\u0010\u000e\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008*\u0010\u001fR\u0011\u0010\u000f\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008+\u0010\u001fR\u0015\u0010\u0010\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\n\n\u0002\u0010.\u001a\u0004\u0008,\u0010-R\u0015\u0010\u0011\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\n\n\u0002\u0010\'\u001a\u0004\u0008/\u0010&R\u0011\u0010\u0012\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u00080\u0010\u001fR\u0015\u0010\u0013\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\n\n\u0002\u0010\'\u001a\u0004\u00081\u0010&R\u0011\u0010\u0014\u001a\u00020\u0015\u00a2\u0006\u0008\n\u0000\u001a\u0004\u00082\u00103R\u0015\u0010\u0016\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\n\n\u0002\u0010\'\u001a\u0004\u00084\u0010&R\u0011\u0010\u0017\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u00085\u0010\u001fR\u001d\u0010\u0018\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0019\u00a2\u0006\u0008\n\u0000\u001a\u0004\u00086\u00107\u00a8\u0006T"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;",
        "",
        "battleMonsAddress",
        "",
        "battleMonSize",
        "",
        "speciesOffset",
        "type1Offset",
        "type2Offset",
        "levelOffset",
        "maxHpOffset",
        "battlersCountAddress",
        "saveBlock1Pointer",
        "romHeaderAddress",
        "maxSpecies",
        "typeAdjustment",
        "type2NoneValue",
        "activeStateAddress",
        "activeStateValue",
        "battleSubstateAddress",
        "excludedBattleSubstates",
        "",
        "directCaughtPlaneOffset",
        "directCaughtBitAdjustment",
        "caughtSpeciesRedirect",
        "Lkotlin/Function1;",
        "<init>",
        "(JIIIIIILjava/lang/Long;JJIILjava/lang/Integer;Ljava/lang/Long;ILjava/lang/Long;[ILjava/lang/Long;ILkotlin/jvm/functions/Function1;)V",
        "getBattleMonsAddress",
        "()J",
        "getBattleMonSize",
        "()I",
        "getSpeciesOffset",
        "getType1Offset",
        "getType2Offset",
        "getLevelOffset",
        "getMaxHpOffset",
        "getBattlersCountAddress",
        "()Ljava/lang/Long;",
        "Ljava/lang/Long;",
        "getSaveBlock1Pointer",
        "getRomHeaderAddress",
        "getMaxSpecies",
        "getTypeAdjustment",
        "getType2NoneValue",
        "()Ljava/lang/Integer;",
        "Ljava/lang/Integer;",
        "getActiveStateAddress",
        "getActiveStateValue",
        "getBattleSubstateAddress",
        "getExcludedBattleSubstates",
        "()[I",
        "getDirectCaughtPlaneOffset",
        "getDirectCaughtBitAdjustment",
        "getCaughtSpeciesRedirect",
        "()Lkotlin/jvm/functions/Function1;",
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
        "component13",
        "component14",
        "component15",
        "component16",
        "component17",
        "component18",
        "component19",
        "component20",
        "copy",
        "(JIIIIIILjava/lang/Long;JJIILjava/lang/Integer;Ljava/lang/Long;ILjava/lang/Long;[ILjava/lang/Long;ILkotlin/jvm/functions/Function1;)Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;",
        "equals",
        "",
        "other",
        "hashCode",
        "toString",
        "",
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
.field private final activeStateAddress:Ljava/lang/Long;

.field private final activeStateValue:I

.field private final battleMonSize:I

.field private final battleMonsAddress:J

.field private final battleSubstateAddress:Ljava/lang/Long;

.field private final battlersCountAddress:Ljava/lang/Long;

.field private final caughtSpeciesRedirect:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final directCaughtBitAdjustment:I

.field private final directCaughtPlaneOffset:Ljava/lang/Long;

.field private final excludedBattleSubstates:[I

.field private final levelOffset:I

.field private final maxHpOffset:I

.field private final maxSpecies:I

.field private final romHeaderAddress:J

.field private final saveBlock1Pointer:J

.field private final speciesOffset:I

.field private final type1Offset:I

.field private final type2NoneValue:Ljava/lang/Integer;

.field private final type2Offset:I

.field private final typeAdjustment:I


# direct methods
.method public static synthetic $r8$lambda$1PwI_Z7LbFjentBjEcXRIeKbuOM(I)I
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->_init_$lambda$0(I)I

    move-result p0

    return p0
.end method

.method public constructor <init>(JIIIIIILjava/lang/Long;JJIILjava/lang/Integer;Ljava/lang/Long;ILjava/lang/Long;[ILjava/lang/Long;ILkotlin/jvm/functions/Function1;)V
    .locals 16
    .param p1, "battleMonsAddress"    # J
    .param p3, "battleMonSize"    # I
    .param p4, "speciesOffset"    # I
    .param p5, "type1Offset"    # I
    .param p6, "type2Offset"    # I
    .param p7, "levelOffset"    # I
    .param p8, "maxHpOffset"    # I
    .param p9, "battlersCountAddress"    # Ljava/lang/Long;
    .param p10, "saveBlock1Pointer"    # J
    .param p12, "romHeaderAddress"    # J
    .param p14, "maxSpecies"    # I
    .param p15, "typeAdjustment"    # I
    .param p16, "type2NoneValue"    # Ljava/lang/Integer;
    .param p17, "activeStateAddress"    # Ljava/lang/Long;
    .param p18, "activeStateValue"    # I
    .param p19, "battleSubstateAddress"    # Ljava/lang/Long;
    .param p20, "excludedBattleSubstates"    # [I
    .param p21, "directCaughtPlaneOffset"    # Ljava/lang/Long;
    .param p22, "directCaughtBitAdjustment"    # I
    .param p23, "caughtSpeciesRedirect"    # Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JIIIIII",
            "Ljava/lang/Long;",
            "JJII",
            "Ljava/lang/Integer;",
            "Ljava/lang/Long;",
            "I",
            "Ljava/lang/Long;",
            "[I",
            "Ljava/lang/Long;",
            "I",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p20

    move-object/from16 v2, p23

    const-string v3, "excludedBattleSubstates"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "caughtSpeciesRedirect"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 13
    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 14
    move-wide/from16 v3, p1

    iput-wide v3, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->battleMonsAddress:J

    .line 15
    move/from16 v5, p3

    iput v5, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->battleMonSize:I

    .line 16
    move/from16 v6, p4

    iput v6, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->speciesOffset:I

    .line 17
    move/from16 v7, p5

    iput v7, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->type1Offset:I

    .line 18
    move/from16 v8, p6

    iput v8, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->type2Offset:I

    .line 19
    move/from16 v9, p7

    iput v9, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->levelOffset:I

    .line 20
    move/from16 v10, p8

    iput v10, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->maxHpOffset:I

    .line 21
    move-object/from16 v11, p9

    iput-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->battlersCountAddress:Ljava/lang/Long;

    .line 22
    move-wide/from16 v12, p10

    iput-wide v12, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->saveBlock1Pointer:J

    .line 23
    move-wide/from16 v14, p12

    iput-wide v14, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->romHeaderAddress:J

    .line 24
    move/from16 v3, p14

    iput v3, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->maxSpecies:I

    .line 25
    move/from16 v4, p15

    iput v4, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->typeAdjustment:I

    .line 27
    move-object/from16 v3, p16

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->type2NoneValue:Ljava/lang/Integer;

    .line 28
    move-object/from16 v3, p17

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->activeStateAddress:Ljava/lang/Long;

    .line 29
    move/from16 v3, p18

    iput v3, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->activeStateValue:I

    .line 30
    move-object/from16 v3, p19

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->battleSubstateAddress:Ljava/lang/Long;

    .line 31
    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->excludedBattleSubstates:[I

    .line 33
    move-object/from16 v1, p21

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->directCaughtPlaneOffset:Ljava/lang/Long;

    .line 35
    move/from16 v1, p22

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->directCaughtBitAdjustment:I

    .line 37
    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->caughtSpeciesRedirect:Lkotlin/jvm/functions/Function1;

    .line 13
    return-void
.end method

.method public synthetic constructor <init>(JIIIIIILjava/lang/Long;JJIILjava/lang/Integer;Ljava/lang/Long;ILjava/lang/Long;[ILjava/lang/Long;ILkotlin/jvm/functions/Function1;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 27

    .line 13
    move/from16 v0, p24

    and-int/lit16 v1, v0, 0x80

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 21
    move-object v12, v2

    goto :goto_0

    .line 13
    :cond_0
    move-object/from16 v12, p9

    :goto_0
    and-int/lit16 v1, v0, 0x200

    if-eqz v1, :cond_1

    .line 23
    const-wide/32 v3, 0x8000100

    move-wide v15, v3

    goto :goto_1

    .line 13
    :cond_1
    move-wide/from16 v15, p12

    :goto_1
    and-int/lit16 v1, v0, 0x400

    if-eqz v1, :cond_2

    .line 24
    const/16 v1, 0x800

    move/from16 v17, v1

    goto :goto_2

    .line 13
    :cond_2
    move/from16 v17, p14

    :goto_2
    and-int/lit16 v1, v0, 0x800

    const/4 v3, 0x0

    if-eqz v1, :cond_3

    .line 25
    move/from16 v18, v3

    goto :goto_3

    .line 13
    :cond_3
    move/from16 v18, p15

    :goto_3
    and-int/lit16 v1, v0, 0x1000

    if-eqz v1, :cond_4

    .line 27
    move-object/from16 v19, v2

    goto :goto_4

    .line 13
    :cond_4
    move-object/from16 v19, p16

    :goto_4
    and-int/lit16 v1, v0, 0x2000

    if-eqz v1, :cond_5

    .line 28
    move-object/from16 v20, v2

    goto :goto_5

    .line 13
    :cond_5
    move-object/from16 v20, p17

    :goto_5
    and-int/lit16 v1, v0, 0x4000

    if-eqz v1, :cond_6

    .line 29
    const/4 v1, 0x3

    move/from16 v21, v1

    goto :goto_6

    .line 13
    :cond_6
    move/from16 v21, p18

    :goto_6
    const v1, 0x8000

    and-int/2addr v1, v0

    if-eqz v1, :cond_7

    .line 30
    move-object/from16 v22, v2

    goto :goto_7

    .line 13
    :cond_7
    move-object/from16 v22, p19

    :goto_7
    const/high16 v1, 0x10000

    and-int/2addr v1, v0

    if-eqz v1, :cond_8

    .line 31
    new-array v1, v3, [I

    move-object/from16 v23, v1

    goto :goto_8

    .line 13
    :cond_8
    move-object/from16 v23, p20

    :goto_8
    const/high16 v1, 0x20000

    and-int/2addr v1, v0

    if-eqz v1, :cond_9

    .line 33
    move-object/from16 v24, v2

    goto :goto_9

    .line 13
    :cond_9
    move-object/from16 v24, p21

    :goto_9
    const/high16 v1, 0x40000

    and-int/2addr v1, v0

    if-eqz v1, :cond_a

    .line 35
    const/4 v1, -0x1

    move/from16 v25, v1

    goto :goto_a

    .line 13
    :cond_a
    move/from16 v25, p22

    :goto_a
    const/high16 v1, 0x80000

    and-int/2addr v0, v1

    if-eqz v0, :cond_b

    .line 37
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout$$ExternalSyntheticLambda0;-><init>()V

    move-object/from16 v26, v0

    goto :goto_b

    .line 13
    :cond_b
    move-object/from16 v26, p23

    :goto_b
    move-object/from16 v3, p0

    move-wide/from16 v4, p1

    move/from16 v6, p3

    move/from16 v7, p4

    move/from16 v8, p5

    move/from16 v9, p6

    move/from16 v10, p7

    move/from16 v11, p8

    move-wide/from16 v13, p10

    invoke-direct/range {v3 .. v26}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;-><init>(JIIIIIILjava/lang/Long;JJIILjava/lang/Integer;Ljava/lang/Long;ILjava/lang/Long;[ILjava/lang/Long;ILkotlin/jvm/functions/Function1;)V

    .line 38
    return-void
.end method

.method private static final _init_$lambda$0(I)I
    .locals 0
    .param p0, "it"    # I

    .line 37
    return p0
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;JIIIIIILjava/lang/Long;JJIILjava/lang/Integer;Ljava/lang/Long;ILjava/lang/Long;[ILjava/lang/Long;ILkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;
    .locals 17

    move-object/from16 v0, p0

    move/from16 v1, p24

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_0

    iget-wide v2, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->battleMonsAddress:J

    goto :goto_0

    :cond_0
    move-wide/from16 v2, p1

    :goto_0
    and-int/lit8 v4, v1, 0x2

    if-eqz v4, :cond_1

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->battleMonSize:I

    goto :goto_1

    :cond_1
    move/from16 v4, p3

    :goto_1
    and-int/lit8 v5, v1, 0x4

    if-eqz v5, :cond_2

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->speciesOffset:I

    goto :goto_2

    :cond_2
    move/from16 v5, p4

    :goto_2
    and-int/lit8 v6, v1, 0x8

    if-eqz v6, :cond_3

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->type1Offset:I

    goto :goto_3

    :cond_3
    move/from16 v6, p5

    :goto_3
    and-int/lit8 v7, v1, 0x10

    if-eqz v7, :cond_4

    iget v7, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->type2Offset:I

    goto :goto_4

    :cond_4
    move/from16 v7, p6

    :goto_4
    and-int/lit8 v8, v1, 0x20

    if-eqz v8, :cond_5

    iget v8, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->levelOffset:I

    goto :goto_5

    :cond_5
    move/from16 v8, p7

    :goto_5
    and-int/lit8 v9, v1, 0x40

    if-eqz v9, :cond_6

    iget v9, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->maxHpOffset:I

    goto :goto_6

    :cond_6
    move/from16 v9, p8

    :goto_6
    and-int/lit16 v10, v1, 0x80

    if-eqz v10, :cond_7

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->battlersCountAddress:Ljava/lang/Long;

    goto :goto_7

    :cond_7
    move-object/from16 v10, p9

    :goto_7
    and-int/lit16 v11, v1, 0x100

    if-eqz v11, :cond_8

    iget-wide v11, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->saveBlock1Pointer:J

    goto :goto_8

    :cond_8
    move-wide/from16 v11, p10

    :goto_8
    and-int/lit16 v13, v1, 0x200

    if-eqz v13, :cond_9

    iget-wide v13, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->romHeaderAddress:J

    goto :goto_9

    :cond_9
    move-wide/from16 v13, p12

    :goto_9
    and-int/lit16 v15, v1, 0x400

    if-eqz v15, :cond_a

    iget v15, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->maxSpecies:I

    goto :goto_a

    :cond_a
    move/from16 v15, p14

    :goto_a
    move/from16 p14, v15

    and-int/lit16 v15, v1, 0x800

    if-eqz v15, :cond_b

    iget v15, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->typeAdjustment:I

    goto :goto_b

    :cond_b
    move/from16 v15, p15

    :goto_b
    move/from16 p15, v15

    and-int/lit16 v15, v1, 0x1000

    if-eqz v15, :cond_c

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->type2NoneValue:Ljava/lang/Integer;

    goto :goto_c

    :cond_c
    move-object/from16 v15, p16

    :goto_c
    move-object/from16 p16, v15

    and-int/lit16 v15, v1, 0x2000

    if-eqz v15, :cond_d

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->activeStateAddress:Ljava/lang/Long;

    goto :goto_d

    :cond_d
    move-object/from16 v15, p17

    :goto_d
    move-object/from16 p17, v15

    and-int/lit16 v15, v1, 0x4000

    if-eqz v15, :cond_e

    iget v15, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->activeStateValue:I

    goto :goto_e

    :cond_e
    move/from16 v15, p18

    :goto_e
    const v16, 0x8000

    and-int v16, v1, v16

    move/from16 p18, v15

    if-eqz v16, :cond_f

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->battleSubstateAddress:Ljava/lang/Long;

    goto :goto_f

    :cond_f
    move-object/from16 v15, p19

    :goto_f
    const/high16 v16, 0x10000

    and-int v16, v1, v16

    move-object/from16 p19, v15

    if-eqz v16, :cond_10

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->excludedBattleSubstates:[I

    goto :goto_10

    :cond_10
    move-object/from16 v15, p20

    :goto_10
    const/high16 v16, 0x20000

    and-int v16, v1, v16

    move-object/from16 p20, v15

    if-eqz v16, :cond_11

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->directCaughtPlaneOffset:Ljava/lang/Long;

    goto :goto_11

    :cond_11
    move-object/from16 v15, p21

    :goto_11
    const/high16 v16, 0x40000

    and-int v16, v1, v16

    move-object/from16 p21, v15

    if-eqz v16, :cond_12

    iget v15, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->directCaughtBitAdjustment:I

    goto :goto_12

    :cond_12
    move/from16 v15, p22

    :goto_12
    const/high16 v16, 0x80000

    and-int v1, v1, v16

    if-eqz v1, :cond_13

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->caughtSpeciesRedirect:Lkotlin/jvm/functions/Function1;

    goto :goto_13

    :cond_13
    move-object/from16 v1, p23

    :goto_13
    move-wide/from16 p1, v2

    move/from16 p3, v4

    move/from16 p4, v5

    move/from16 p5, v6

    move/from16 p6, v7

    move/from16 p7, v8

    move/from16 p8, v9

    move-object/from16 p9, v10

    move-wide/from16 p10, v11

    move-wide/from16 p12, v13

    move/from16 p22, v15

    move-object/from16 p23, v1

    invoke-virtual/range {p0 .. p23}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->copy(JIIIIIILjava/lang/Long;JJIILjava/lang/Integer;Ljava/lang/Long;ILjava/lang/Long;[ILjava/lang/Long;ILkotlin/jvm/functions/Function1;)Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()J
    .locals 2

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->battleMonsAddress:J

    return-wide v0
.end method

.method public final component10()J
    .locals 2

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->romHeaderAddress:J

    return-wide v0
.end method

.method public final component11()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->maxSpecies:I

    return v0
.end method

.method public final component12()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->typeAdjustment:I

    return v0
.end method

.method public final component13()Ljava/lang/Integer;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->type2NoneValue:Ljava/lang/Integer;

    return-object v0
.end method

.method public final component14()Ljava/lang/Long;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->activeStateAddress:Ljava/lang/Long;

    return-object v0
.end method

.method public final component15()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->activeStateValue:I

    return v0
.end method

.method public final component16()Ljava/lang/Long;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->battleSubstateAddress:Ljava/lang/Long;

    return-object v0
.end method

.method public final component17()[I
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->excludedBattleSubstates:[I

    return-object v0
.end method

.method public final component18()Ljava/lang/Long;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->directCaughtPlaneOffset:Ljava/lang/Long;

    return-object v0
.end method

.method public final component19()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->directCaughtBitAdjustment:I

    return v0
.end method

.method public final component2()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->battleMonSize:I

    return v0
.end method

.method public final component20()Lkotlin/jvm/functions/Function1;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->caughtSpeciesRedirect:Lkotlin/jvm/functions/Function1;

    return-object v0
.end method

.method public final component3()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->speciesOffset:I

    return v0
.end method

.method public final component4()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->type1Offset:I

    return v0
.end method

.method public final component5()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->type2Offset:I

    return v0
.end method

.method public final component6()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->levelOffset:I

    return v0
.end method

.method public final component7()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->maxHpOffset:I

    return v0
.end method

.method public final component8()Ljava/lang/Long;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->battlersCountAddress:Ljava/lang/Long;

    return-object v0
.end method

.method public final component9()J
    .locals 2

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->saveBlock1Pointer:J

    return-wide v0
.end method

.method public final copy(JIIIIIILjava/lang/Long;JJIILjava/lang/Integer;Ljava/lang/Long;ILjava/lang/Long;[ILjava/lang/Long;ILkotlin/jvm/functions/Function1;)Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;
    .locals 27
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JIIIIII",
            "Ljava/lang/Long;",
            "JJII",
            "Ljava/lang/Integer;",
            "Ljava/lang/Long;",
            "I",
            "Ljava/lang/Long;",
            "[I",
            "Ljava/lang/Long;",
            "I",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;)",
            "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;"
        }
    .end annotation

    move-wide/from16 v1, p1

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move-object/from16 v9, p9

    move-wide/from16 v10, p10

    move-wide/from16 v12, p12

    move/from16 v14, p14

    move/from16 v15, p15

    move-object/from16 v16, p16

    move-object/from16 v17, p17

    move/from16 v18, p18

    move-object/from16 v19, p19

    move-object/from16 v20, p20

    move-object/from16 v21, p21

    move/from16 v22, p22

    move-object/from16 v23, p23

    const-string v0, "excludedBattleSubstates"

    move-wide/from16 v24, v1

    move-object/from16 v1, p20

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "caughtSpeciesRedirect"

    move-object/from16 v2, p23

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v26, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    move-object/from16 v0, v26

    move-wide/from16 v1, v24

    invoke-direct/range {v0 .. v23}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;-><init>(JIIIIIILjava/lang/Long;JJIILjava/lang/Integer;Ljava/lang/Long;ILjava/lang/Long;[ILjava/lang/Long;ILkotlin/jvm/functions/Function1;)V

    return-object v26
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    iget-wide v3, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->battleMonsAddress:J

    iget-wide v5, v1, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->battleMonsAddress:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_2

    return v2

    :cond_2
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->battleMonSize:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->battleMonSize:I

    if-eq v3, v4, :cond_3

    return v2

    :cond_3
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->speciesOffset:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->speciesOffset:I

    if-eq v3, v4, :cond_4

    return v2

    :cond_4
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->type1Offset:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->type1Offset:I

    if-eq v3, v4, :cond_5

    return v2

    :cond_5
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->type2Offset:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->type2Offset:I

    if-eq v3, v4, :cond_6

    return v2

    :cond_6
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->levelOffset:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->levelOffset:I

    if-eq v3, v4, :cond_7

    return v2

    :cond_7
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->maxHpOffset:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->maxHpOffset:I

    if-eq v3, v4, :cond_8

    return v2

    :cond_8
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->battlersCountAddress:Ljava/lang/Long;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->battlersCountAddress:Ljava/lang/Long;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_9

    return v2

    :cond_9
    iget-wide v3, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->saveBlock1Pointer:J

    iget-wide v5, v1, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->saveBlock1Pointer:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_a

    return v2

    :cond_a
    iget-wide v3, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->romHeaderAddress:J

    iget-wide v5, v1, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->romHeaderAddress:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_b

    return v2

    :cond_b
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->maxSpecies:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->maxSpecies:I

    if-eq v3, v4, :cond_c

    return v2

    :cond_c
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->typeAdjustment:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->typeAdjustment:I

    if-eq v3, v4, :cond_d

    return v2

    :cond_d
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->type2NoneValue:Ljava/lang/Integer;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->type2NoneValue:Ljava/lang/Integer;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_e

    return v2

    :cond_e
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->activeStateAddress:Ljava/lang/Long;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->activeStateAddress:Ljava/lang/Long;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_f

    return v2

    :cond_f
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->activeStateValue:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->activeStateValue:I

    if-eq v3, v4, :cond_10

    return v2

    :cond_10
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->battleSubstateAddress:Ljava/lang/Long;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->battleSubstateAddress:Ljava/lang/Long;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_11

    return v2

    :cond_11
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->excludedBattleSubstates:[I

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->excludedBattleSubstates:[I

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_12

    return v2

    :cond_12
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->directCaughtPlaneOffset:Ljava/lang/Long;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->directCaughtPlaneOffset:Ljava/lang/Long;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_13

    return v2

    :cond_13
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->directCaughtBitAdjustment:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->directCaughtBitAdjustment:I

    if-eq v3, v4, :cond_14

    return v2

    :cond_14
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->caughtSpeciesRedirect:Lkotlin/jvm/functions/Function1;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->caughtSpeciesRedirect:Lkotlin/jvm/functions/Function1;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_15

    return v2

    :cond_15
    return v0
.end method

.method public final getActiveStateAddress()Ljava/lang/Long;
    .locals 1

    .line 28
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->activeStateAddress:Ljava/lang/Long;

    return-object v0
.end method

.method public final getActiveStateValue()I
    .locals 1

    .line 29
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->activeStateValue:I

    return v0
.end method

.method public final getBattleMonSize()I
    .locals 1

    .line 15
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->battleMonSize:I

    return v0
.end method

.method public final getBattleMonsAddress()J
    .locals 2

    .line 14
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->battleMonsAddress:J

    return-wide v0
.end method

.method public final getBattleSubstateAddress()Ljava/lang/Long;
    .locals 1

    .line 30
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->battleSubstateAddress:Ljava/lang/Long;

    return-object v0
.end method

.method public final getBattlersCountAddress()Ljava/lang/Long;
    .locals 1

    .line 21
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->battlersCountAddress:Ljava/lang/Long;

    return-object v0
.end method

.method public final getCaughtSpeciesRedirect()Lkotlin/jvm/functions/Function1;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 37
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->caughtSpeciesRedirect:Lkotlin/jvm/functions/Function1;

    return-object v0
.end method

.method public final getDirectCaughtBitAdjustment()I
    .locals 1

    .line 35
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->directCaughtBitAdjustment:I

    return v0
.end method

.method public final getDirectCaughtPlaneOffset()Ljava/lang/Long;
    .locals 1

    .line 33
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->directCaughtPlaneOffset:Ljava/lang/Long;

    return-object v0
.end method

.method public final getExcludedBattleSubstates()[I
    .locals 1

    .line 31
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->excludedBattleSubstates:[I

    return-object v0
.end method

.method public final getLevelOffset()I
    .locals 1

    .line 19
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->levelOffset:I

    return v0
.end method

.method public final getMaxHpOffset()I
    .locals 1

    .line 20
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->maxHpOffset:I

    return v0
.end method

.method public final getMaxSpecies()I
    .locals 1

    .line 24
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->maxSpecies:I

    return v0
.end method

.method public final getRomHeaderAddress()J
    .locals 2

    .line 23
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->romHeaderAddress:J

    return-wide v0
.end method

.method public final getSaveBlock1Pointer()J
    .locals 2

    .line 22
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->saveBlock1Pointer:J

    return-wide v0
.end method

.method public final getSpeciesOffset()I
    .locals 1

    .line 16
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->speciesOffset:I

    return v0
.end method

.method public final getType1Offset()I
    .locals 1

    .line 17
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->type1Offset:I

    return v0
.end method

.method public final getType2NoneValue()Ljava/lang/Integer;
    .locals 1

    .line 27
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->type2NoneValue:Ljava/lang/Integer;

    return-object v0
.end method

.method public final getType2Offset()I
    .locals 1

    .line 18
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->type2Offset:I

    return v0
.end method

.method public final getTypeAdjustment()I
    .locals 1

    .line 25
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->typeAdjustment:I

    return v0
.end method

.method public hashCode()I
    .locals 6

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->battleMonsAddress:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->battleMonSize:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->speciesOffset:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->type1Offset:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->type2Offset:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->levelOffset:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->maxHpOffset:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->battlersCountAddress:Ljava/lang/Long;

    const/4 v3, 0x0

    if-nez v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->battlersCountAddress:Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_0
    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-wide v4, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->saveBlock1Pointer:J

    invoke-static {v4, v5}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-wide v4, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->romHeaderAddress:J

    invoke-static {v4, v5}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->maxSpecies:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->typeAdjustment:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->type2NoneValue:Ljava/lang/Integer;

    if-nez v2, :cond_1

    move v2, v3

    goto :goto_1

    :cond_1
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->type2NoneValue:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_1
    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->activeStateAddress:Ljava/lang/Long;

    if-nez v2, :cond_2

    move v2, v3

    goto :goto_2

    :cond_2
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->activeStateAddress:Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_2
    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->activeStateValue:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->battleSubstateAddress:Ljava/lang/Long;

    if-nez v2, :cond_3

    move v2, v3

    goto :goto_3

    :cond_3
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->battleSubstateAddress:Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_3
    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->excludedBattleSubstates:[I

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->directCaughtPlaneOffset:Ljava/lang/Long;

    if-nez v2, :cond_4

    goto :goto_4

    :cond_4
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->directCaughtPlaneOffset:Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v3

    :goto_4
    add-int/2addr v1, v3

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->directCaughtBitAdjustment:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->caughtSpeciesRedirect:Lkotlin/jvm/functions/Function1;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 25

    move-object/from16 v0, p0

    iget-wide v1, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->battleMonsAddress:J

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->battleMonSize:I

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->speciesOffset:I

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->type1Offset:I

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->type2Offset:I

    iget v7, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->levelOffset:I

    iget v8, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->maxHpOffset:I

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->battlersCountAddress:Ljava/lang/Long;

    iget-wide v10, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->saveBlock1Pointer:J

    iget-wide v12, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->romHeaderAddress:J

    iget v14, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->maxSpecies:I

    iget v15, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->typeAdjustment:I

    move/from16 v16, v15

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->type2NoneValue:Ljava/lang/Integer;

    move-object/from16 v17, v15

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->activeStateAddress:Ljava/lang/Long;

    move-object/from16 v18, v15

    iget v15, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->activeStateValue:I

    move/from16 v19, v15

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->battleSubstateAddress:Ljava/lang/Long;

    move-object/from16 v20, v15

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->excludedBattleSubstates:[I

    invoke-static {v15}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v15

    move-object/from16 v21, v15

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->directCaughtPlaneOffset:Ljava/lang/Long;

    move-object/from16 v22, v15

    iget v15, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->directCaughtBitAdjustment:I

    move/from16 v23, v15

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;->caughtSpeciesRedirect:Lkotlin/jvm/functions/Function1;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v24, v15

    const-string v15, "Gen3BattleLayout(battleMonsAddress="

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", battleMonSize="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", speciesOffset="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", type1Offset="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", type2Offset="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", levelOffset="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", maxHpOffset="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", battlersCountAddress="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", saveBlock1Pointer="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", romHeaderAddress="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", maxSpecies="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", typeAdjustment="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, v16

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", type2NoneValue="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", activeStateAddress="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", activeStateValue="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, v19

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", battleSubstateAddress="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, v20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", excludedBattleSubstates="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", directCaughtPlaneOffset="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, v22

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", directCaughtBitAdjustment="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, v23

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", caughtSpeciesRedirect="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, v24

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
