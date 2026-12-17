.class final Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;
.super Ljava/lang/Object;
.source "DragonWarriorIIIActorGraphics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Piece"
.end annotation


# instance fields
.field final flags:I

.field final tile:I

.field final x:I

.field final y:I


# direct methods
.method constructor <init>(IIII)V
    .locals 0

    .line 276
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;->x:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;->y:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;->tile:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;->flags:I

    return-void
.end method
