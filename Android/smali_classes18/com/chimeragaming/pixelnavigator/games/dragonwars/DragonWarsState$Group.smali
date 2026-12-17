.class public final Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Group;
.super Ljava/lang/Object;
.source "DragonWarsState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Group"
.end annotation


# instance fields
.field public final count:I

.field public final distance:I

.field public final hp:I

.field public final id:I

.field public final maxMemberHp:I

.field public final memberHp:I

.field public final model:I

.field public final nameId:I

.field public final paletteId:I

.field public final record:[B

.field public final slot:I


# direct methods
.method constructor <init>([BI)V
    .locals 3

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Group;->slot:I

    mul-int/lit8 p2, p2, 0x10

    add-int/lit8 v0, p2, 0x50

    add-int/lit16 p2, p2, 0x90

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->u([BI)I

    move-result v1

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Group;->id:I

    add-int/lit8 v1, v0, 0x1

    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->u([BI)I

    move-result v1

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Group;->model:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Group;->id:I

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Group;->nameId:I

    add-int/lit8 v1, v0, 0xc

    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->u([BI)I

    move-result v1

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Group;->paletteId:I

    add-int/lit8 v1, v0, 0x7

    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->u([BI)I

    move-result v1

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Group;->count:I

    add-int/lit8 v1, v0, 0x8

    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->u([BI)I

    move-result v1

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Group;->distance:I

    add-int/lit8 v1, v0, 0x2

    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->u([BI)I

    move-result v1

    add-int/lit8 v2, v0, 0x3

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->u([BI)I

    move-result v2

    shl-int/lit8 v2, v2, 0x8

    or-int/2addr v1, v2

    add-int/lit8 v2, v0, 0x4

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->u([BI)I

    move-result v2

    shl-int/lit8 v2, v2, 0x10

    or-int/2addr v1, v2

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Group;->hp:I

    add-int/lit8 v0, v0, 0x5

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->word([BI)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Group;->memberHp:I

    add-int/lit8 v0, p2, 0x2

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->word([BI)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Group;->maxMemberHp:I

    add-int/lit8 v0, p2, 0x10

    invoke-static {p1, p2, v0}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Group;->record:[B

    return-void
.end method
