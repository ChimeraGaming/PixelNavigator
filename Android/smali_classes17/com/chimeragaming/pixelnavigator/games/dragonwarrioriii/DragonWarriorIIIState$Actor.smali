.class public final Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;
.super Ljava/lang/Object;
.source "DragonWarriorIIIState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Actor"
.end annotation


# instance fields
.field public final bank:I

.field public final behindBG:Z

.field public final flags:I

.field public final flipX:Z

.field public final flipY:Z

.field public final height:I

.field public final index:I

.field public final nativeActor:Z

.field public final palette:I

.field public final player:Z

.field public final rawX:I

.field public final rawY:I

.field public final screenX:I

.field public final screenY:I

.field public final tile:I

.field public final width:I

.field public final worldX:I

.field public final worldY:I

.field public final x:I

.field public final y:I


# direct methods
.method public constructor <init>(IIIIII)V
    .locals 13

    .line 186
    add-int/lit8 v9, p3, -0x8

    add-int/lit8 v10, p2, -0x10

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move v7, v9

    move v8, v10

    invoke-direct/range {v0 .. v12}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;-><init>(IIIIIIIIIIZZ)V

    return-void
.end method

.method public constructor <init>(IIIIIIIIIIZZ)V
    .locals 1

    .line 187
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 184
    const/16 v0, 0x8

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->width:I

    .line 188
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->index:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->rawY:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->rawX:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->tile:I

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->flags:I

    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->height:I

    iput p7, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->screenX:I

    iput p8, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->screenY:I

    .line 189
    iput p9, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->worldX:I

    iput p10, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->worldY:I

    iput p9, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->x:I

    iput p10, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->y:I

    shr-int/lit8 p1, p5, 0x3

    const/4 p2, 0x1

    and-int/2addr p1, p2

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->bank:I

    and-int/lit8 p1, p5, 0x7

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->palette:I

    and-int/lit8 p1, p5, 0x20

    const/4 p3, 0x0

    if-eqz p1, :cond_0

    move p1, p2

    goto :goto_0

    :cond_0
    move p1, p3

    :goto_0
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->flipX:Z

    and-int/lit8 p1, p5, 0x40

    if-eqz p1, :cond_1

    move p1, p2

    goto :goto_1

    :cond_1
    move p1, p3

    :goto_1
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->flipY:Z

    and-int/lit16 p1, p5, 0x80

    if-eqz p1, :cond_2

    goto :goto_2

    :cond_2
    move p2, p3

    :goto_2
    iput-boolean p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->behindBG:Z

    .line 190
    iput-boolean p11, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->nativeActor:Z

    iput-boolean p12, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;->player:Z

    .line 191
    return-void
.end method
