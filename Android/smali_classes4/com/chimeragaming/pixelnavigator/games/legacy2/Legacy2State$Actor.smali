.class public final Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;
.super Ljava/lang/Object;
.source "Legacy2State.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Actor"
.end annotation


# instance fields
.field public final depth:F

.field public final frame:J

.field public final graphics:[B

.field public final hp:I

.field public final maxHp:I

.field public final player:Z

.field public final pointer:J

.field public final x:F

.field public final y:F


# direct methods
.method constructor <init>(JJFFZ)V
    .locals 10

    .line 220
    const/4 v8, 0x0

    const/high16 v9, 0x7fc00000    # Float.NaN

    move-object v0, p0

    move-wide v1, p1

    move-wide v3, p3

    move v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    invoke-direct/range {v0 .. v9}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;-><init>(JJFFZ[BF)V

    .line 221
    return-void
.end method

.method private constructor <init>(JJFFZ[BF)V
    .locals 12

    .line 223
    const/4 v10, -0x1

    const/4 v11, 0x0

    move-object v0, p0

    move-wide v1, p1

    move-wide v3, p3

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move-object/from16 v8, p8

    move/from16 v9, p9

    invoke-direct/range {v0 .. v11}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;-><init>(JJFFZ[BFII)V

    .line 224
    return-void
.end method

.method private constructor <init>(JJFFZ[BFII)V
    .locals 0

    .line 225
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 226
    iput-wide p1, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;->pointer:J

    iput-wide p3, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;->frame:J

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;->x:F

    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;->y:F

    iput-boolean p7, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;->player:Z

    iput-object p8, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;->graphics:[B

    iput p9, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;->depth:F

    iput p10, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;->hp:I

    iput p11, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;->maxHp:I

    .line 227
    return-void
.end method

.method synthetic constructor <init>(JJFFZ[BFIILcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$1;)V
    .locals 0

    .line 212
    invoke-direct/range {p0 .. p11}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;-><init>(JJFFZ[BFII)V

    return-void
.end method

.method synthetic constructor <init>(JJFFZ[BFLcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$1;)V
    .locals 0

    .line 212
    invoke-direct/range {p0 .. p9}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;-><init>(JJFFZ[BF)V

    return-void
.end method
