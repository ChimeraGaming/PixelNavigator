.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;
.super Ljava/lang/Object;
.source "Bof1GbaState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState;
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
            "Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;",
            ">;"
        }
    .end annotation
.end field

.field public final bank:I

.field public battle:Z

.field public cameraX:I

.field public cameraY:I

.field public final changes:[B

.field public enemies:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Enemy;",
            ">;"
        }
    .end annotation
.end field

.field public final flags:[B

.field public final globals:[B

.field public final grid:[B

.field public final io:[B

.field public final low:[B

.field public final map:I

.field public final palette:[B

.field public final patches:[B

.field public final sprites:[B

.field public final tilemaps:[B

.field public final tiles:[B

.field public final treasureFlags:[B

.field public final type:I

.field public vram:[B

.field public final x:I

.field public final y:I


# direct methods
.method constructor <init>(IIIII[B[B[B[B[B[B[B[B[B[B[B[BLjava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIIII[B[B[B[B[B[B[B[B[B[B[B[B",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Actor;",
            ">;)V"
        }
    .end annotation

    .line 149
    move-object v0, p0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 145
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->enemies:Ljava/util/List;

    .line 150
    move v1, p1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->map:I

    move v1, p2

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->bank:I

    move v1, p3

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->type:I

    move v1, p4

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->x:I

    move v1, p5

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->y:I

    move-object v1, p6

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->globals:[B

    move-object v1, p7

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->grid:[B

    .line 151
    move-object v1, p8

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->flags:[B

    move-object v1, p9

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->treasureFlags:[B

    move-object v1, p10

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->palette:[B

    move-object v1, p11

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->tiles:[B

    move-object v1, p12

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->sprites:[B

    move-object v1, p13

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->low:[B

    move-object/from16 v1, p14

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->patches:[B

    move-object/from16 v1, p15

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->changes:[B

    move-object/from16 v1, p16

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->tilemaps:[B

    move-object/from16 v1, p17

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->io:[B

    move-object/from16 v1, p18

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->actors:Ljava/util/List;

    .line 152
    return-void
.end method


# virtual methods
.method public collected(I)Z
    .locals 2

    .line 153
    if-ltz p1, :cond_0

    const/16 v0, 0x100

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->flags:[B

    shr-int/lit8 v1, p1, 0x3

    aget-byte v0, v0, v1

    and-int/lit8 p1, p1, 0x7

    const/4 v1, 0x1

    shl-int p1, v1, p1

    and-int/2addr p1, v0

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public treasureCollected(II)Z
    .locals 1

    .line 154
    if-ltz p1, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->treasureFlags:[B

    array-length v0, v0

    if-ge p1, v0, :cond_0

    if-ltz p2, :cond_0

    const/16 v0, 0x8

    if-ge p2, v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaState$Snapshot;->treasureFlags:[B

    aget-byte p1, v0, p1

    const/4 v0, 0x1

    shl-int p2, v0, p2

    and-int/2addr p1, p2

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
