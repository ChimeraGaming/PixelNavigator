.class public final Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Actor;
.super Ljava/lang/Object;
.source "DragonWarriorState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Actor"
.end annotation


# instance fields
.field public final character:I

.field public final direction:I

.field public final frame:I

.field public final index:I

.field public final palette:I

.field public final party:Z

.field public final player:Z

.field public final tile:I

.field public final x:I

.field public final y:I


# direct methods
.method constructor <init>(IIIIIIIIZZ)V
    .locals 0

    .line 105
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Actor;->index:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Actor;->character:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Actor;->direction:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Actor;->x:I

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Actor;->y:I

    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Actor;->tile:I

    iput p7, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Actor;->palette:I

    iput p8, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Actor;->frame:I

    iput-boolean p9, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Actor;->party:Z

    iput-boolean p10, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Actor;->player:Z

    return-void
.end method
