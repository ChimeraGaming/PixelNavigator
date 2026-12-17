.class public final Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Terrain;
.super Ljava/lang/Object;
.source "DragonWarriorState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Terrain"
.end annotation


# instance fields
.field public final index:I

.field public final tile:I

.field public final x:I

.field public final y:I


# direct methods
.method constructor <init>(IIII)V
    .locals 0

    .line 109
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Terrain;->index:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Terrain;->tile:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Terrain;->x:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Terrain;->y:I

    return-void
.end method


# virtual methods
.method public chest()Z
    .locals 2

    .line 110
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Terrain;->tile:I

    const/16 v1, 0x22

    if-eq v0, v1, :cond_1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Terrain;->tile:I

    const/16 v1, 0x23

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public closed()Z
    .locals 2

    .line 111
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Terrain;->tile:I

    const/16 v1, 0x22

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
