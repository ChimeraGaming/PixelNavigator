.class public final Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;
.super Ljava/lang/Object;
.source "FinalFantasyIIIState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Snapshot"
.end annotation


# instance fields
.field public final actors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Actor;",
            ">;"
        }
    .end annotation
.end field

.field public final battle:Z

.field public final cameraX:I

.field public final cameraY:I

.field public final direction:I

.field public final field:Z

.field public final frame:I

.field public final mapId:I

.field public final palette:[B

.field public final playerVisible:Z

.field public final ram:[B

.field public final sram:[B

.field public final tileX:I

.field public final tileY:I

.field public final transitioning:Z

.field public final vehicle:I

.field public final world:Z

.field public final worldId:I

.field public final x:I

.field public final y:I


# direct methods
.method constructor <init>([B[BIIZZZIIIIIILjava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[BIIZZZIIIIII",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Actor;",
            ">;)V"
        }
    .end annotation

    .line 107
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 108
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->ram:[B

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->sram:[B

    const/16 p2, 0x3c0

    const/16 v0, 0x3e0

    invoke-static {p1, p2, v0}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p2

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->palette:[B

    .line 109
    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->mapId:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->worldId:I

    iput-boolean p5, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->world:Z

    iput-boolean p6, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->field:Z

    iput-boolean p7, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->battle:Z

    const/4 p2, 0x1

    const/4 p3, 0x0

    if-nez p6, :cond_0

    if-nez p7, :cond_0

    move p4, p2

    goto :goto_0

    :cond_0
    move p4, p3

    :goto_0
    iput-boolean p4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->transitioning:Z

    .line 110
    const/16 p4, 0x20

    if-nez p5, :cond_1

    if-lt p8, p4, :cond_1

    add-int/lit8 p8, p8, -0x40

    :cond_1
    shl-int/lit8 p6, p8, 0x4

    const/16 p7, 0x35

    invoke-static {p1, p7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->u([BI)I

    move-result p7

    add-int/2addr p6, p7

    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->cameraX:I

    if-nez p5, :cond_2

    if-lt p9, p4, :cond_2

    add-int/lit8 p9, p9, -0x40

    :cond_2
    shl-int/lit8 p4, p9, 0x4

    const/16 p6, 0x36

    invoke-static {p1, p6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->u([BI)I

    move-result p6

    add-int/2addr p4, p6

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->cameraY:I

    iput p10, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->tileX:I

    iput p11, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->tileY:I

    iput p12, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->x:I

    iput p13, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->y:I

    .line 111
    const/16 p4, 0x33

    invoke-static {p1, p4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->u([BI)I

    move-result p4

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->direction:I

    const/16 p4, 0xf0

    invoke-static {p1, p4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->word([BI)I

    move-result p4

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->frame:I

    if-eqz p5, :cond_3

    const/16 p4, 0x42

    invoke-static {p1, p4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->u([BI)I

    move-result p4

    goto :goto_1

    :cond_3
    move p4, p3

    :goto_1
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->vehicle:I

    const/16 p4, 0x7e

    invoke-static {p1, p4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->u([BI)I

    move-result p1

    and-int/lit16 p1, p1, 0x80

    if-nez p1, :cond_4

    goto :goto_2

    :cond_4
    move p2, p3

    :goto_2
    iput-boolean p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->playerVisible:Z

    .line 112
    invoke-static {p14}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->actors:Ljava/util/List;

    .line 113
    return-void
.end method


# virtual methods
.method public job()I
    .locals 3

    .line 116
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->sram:[B

    const/16 v1, 0xe

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->u([BI)I

    move-result v0

    and-int/lit16 v0, v0, 0xc0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->sram:[B

    add-int/lit16 v2, v0, 0x102

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->u([BI)I

    move-result v1

    and-int/lit8 v2, v1, 0x20

    if-eqz v2, :cond_0

    const/16 v0, 0x16

    goto :goto_0

    :cond_0
    and-int/lit8 v1, v1, 0x8

    if-eqz v1, :cond_1

    const/16 v0, 0x17

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->sram:[B

    add-int/lit16 v0, v0, 0x100

    invoke-static {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->u([BI)I

    move-result v0

    :goto_0
    return v0
.end method

.method public mapKey()Ljava/lang/String;
    .locals 4

    .line 114
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->world:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "w"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->worldId:I

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_0
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->worldId:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "m1-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->mapId:I

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "m"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->mapId:I

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->worldId:I

    const/4 v3, 0x2

    if-lt v2, v3, :cond_2

    const/16 v2, 0x100

    goto :goto_1

    :cond_2
    const/4 v2, 0x0

    :goto_1
    add-int/2addr v1, v2

    goto :goto_0

    :goto_2
    return-object v0
.end method

.method public treasureCollected(I)Z
    .locals 2

    .line 115
    if-ltz p1, :cond_0

    const/16 v0, 0x200

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->sram:[B

    shr-int/lit8 v1, p1, 0x3

    add-int/lit8 v1, v1, 0x40

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->u([BI)I

    move-result v0

    and-int/lit8 p1, p1, 0x7

    const/4 v1, 0x1

    shl-int p1, v1, p1

    and-int/2addr p1, v0

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method
