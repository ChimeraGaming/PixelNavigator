.class final Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;
.super Ljava/lang/Object;
.source "OracleSeasonsTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ActorMemory"
.end annotation


# instance fields
.field final dynamic:Z

.field final frames:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/util/ArrayList<",
            "Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;",
            ">;>;"
        }
    .end annotation
.end field

.field icon:Landroid/graphics/Bitmap;

.field final id:I

.field final kind:I

.field final slot:I

.field final subId:I

.field x:I

.field y:I


# direct methods
.method constructor <init>(IIIIIIZ)V
    .locals 1

    .line 1498
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1497
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;->frames:Ljava/util/ArrayList;

    .line 1499
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;->x:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;->y:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;->kind:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;->id:I

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;->subId:I

    .line 1500
    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;->slot:I

    iput-boolean p7, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;->dynamic:Z

    return-void
.end method


# virtual methods
.method hasFrame(Ljava/util/ArrayList;)Z
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;",
            ">;)Z"
        }
    .end annotation

    .line 1503
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;->frames:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    .line 1504
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-eq v3, v4, :cond_0

    goto :goto_0

    .line 1505
    :cond_0
    nop

    .line 1506
    move v3, v2

    :goto_1
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x1

    if-ge v3, v4, :cond_2

    .line 1507
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;

    .line 1508
    iget v7, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;->x:I

    iget v8, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;->x:I

    if-ne v7, v8, :cond_3

    iget v7, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;->y:I

    iget v8, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;->y:I

    if-ne v7, v8, :cond_3

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;->image:Landroid/graphics/Bitmap;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;->image:Landroid/graphics/Bitmap;

    if-eq v4, v6, :cond_1

    goto :goto_2

    .line 1506
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_2
    move v2, v5

    .line 1510
    :cond_3
    :goto_2
    if-eqz v2, :cond_4

    return v5

    .line 1511
    :cond_4
    goto :goto_0

    .line 1512
    :cond_5
    return v2
.end method

.method slotKey()I
    .locals 2

    .line 1501
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;->kind:I

    shl-int/lit8 v0, v0, 0x18

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;->slot:I

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;->id:I

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;->subId:I

    or-int/2addr v0, v1

    return v0
.end method
