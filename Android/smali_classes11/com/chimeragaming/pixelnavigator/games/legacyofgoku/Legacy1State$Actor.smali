.class public final Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;
.super Ljava/lang/Object;
.source "Legacy1State.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Actor"
.end annotation


# instance fields
.field public final callback:J

.field public final direction:I

.field public final graphics:I

.field public final hp:I

.field public final index:I

.field public final maxHp:I

.field public final player:Z

.field public final pointer:J

.field public final resource:J

.field public final table:J

.field public final type:I

.field public final x:I

.field public final y:I


# direct methods
.method constructor <init>(JIIIJIIJJIIIZ)V
    .locals 3

    .line 85
    move-object v0, p0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 86
    move-wide v1, p1

    iput-wide v1, v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;->pointer:J

    move v1, p3

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;->x:I

    move v1, p4

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;->y:I

    move v1, p5

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;->graphics:I

    move-wide v1, p6

    iput-wide v1, v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;->table:J

    move v1, p8

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;->direction:I

    move v1, p9

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;->index:I

    .line 87
    move-wide v1, p10

    iput-wide v1, v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;->resource:J

    move-wide v1, p12

    iput-wide v1, v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;->callback:J

    move/from16 v1, p14

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;->type:I

    move/from16 v1, p15

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;->hp:I

    move/from16 v1, p16

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;->maxHp:I

    move/from16 v1, p17

    iput-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;->player:Z

    .line 88
    return-void
.end method
