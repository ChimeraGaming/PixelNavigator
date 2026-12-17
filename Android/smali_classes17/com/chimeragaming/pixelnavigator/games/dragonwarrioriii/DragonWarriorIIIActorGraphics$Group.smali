.class final Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Group;
.super Ljava/lang/Object;
.source "DragonWarriorIIIActorGraphics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Group"
.end annotation


# instance fields
.field final id:I

.field final pieces:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Piece;",
            ">;"
        }
    .end annotation
.end field

.field final player:Z

.field final x:I

.field final y:I


# direct methods
.method constructor <init>(IIIZ)V
    .locals 1

    .line 272
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 271
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Group;->pieces:Ljava/util/List;

    .line 272
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Group;->id:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Group;->x:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Group;->y:I

    iput-boolean p4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIActorGraphics$Group;->player:Z

    return-void
.end method
