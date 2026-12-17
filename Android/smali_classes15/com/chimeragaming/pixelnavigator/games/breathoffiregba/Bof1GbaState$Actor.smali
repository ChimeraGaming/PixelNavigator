.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;
.super Ljava/lang/Object;
.source "Bof1GbaState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Actor"
.end annotation


# instance fields
.field public final count:I

.field public enemySlot:I

.field public final flip:Z

.field public final frame:I

.field public final palette:I

.field public final player:Z

.field public final tile:I

.field public final transform:I

.field public final x:I

.field public final y:I


# direct methods
.method constructor <init>(IIIIIIIZZ)V
    .locals 1

    .line 124
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 122
    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;->enemySlot:I

    .line 125
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;->x:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;->y:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;->frame:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;->count:I

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;->tile:I

    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;->palette:I

    iput p7, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;->transform:I

    iput-boolean p8, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;->flip:Z

    iput-boolean p9, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;->player:Z

    .line 126
    return-void
.end method
