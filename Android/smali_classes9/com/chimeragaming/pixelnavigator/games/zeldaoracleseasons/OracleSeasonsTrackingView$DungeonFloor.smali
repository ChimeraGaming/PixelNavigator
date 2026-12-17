.class final Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonFloor;
.super Ljava/lang/Object;
.source "OracleSeasonsTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "DungeonFloor"
.end annotation


# instance fields
.field final baseFloor:I

.field final dungeon:I

.field final floor:I

.field final group:I

.field final maxColumn:I

.field final maxRow:I

.field final minColumn:I

.field final minRow:I

.field final positions:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "[I>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lorg/json/JSONObject;)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 1544
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1543
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonFloor;->positions:Ljava/util/HashMap;

    .line 1545
    const-string v0, "dungeon"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonFloor;->dungeon:I

    const-string v0, "group"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonFloor;->group:I

    .line 1546
    const-string v0, "floor"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonFloor;->floor:I

    const-string v0, "baseFloor"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonFloor;->baseFloor:I

    .line 1547
    nop

    .line 1548
    const-string v0, "rooms"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 1549
    const/16 v0, 0x8

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    move v4, v3

    move v1, v0

    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v2, v5, :cond_0

    .line 1550
    invoke-virtual {p1, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 1551
    const-string v6, "column"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    const-string v7, "row"

    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    .line 1552
    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonFloor;->positions:Ljava/util/HashMap;

    const-string v9, "room"

    invoke-virtual {v5, v9}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v6, v7}, [I

    move-result-object v9

    invoke-virtual {v8, v5, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1553
    invoke-static {v0, v6}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v1, v7}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 1554
    invoke-static {v3, v6}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-static {v4, v7}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 1549
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1556
    :cond_0
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonFloor;->minColumn:I

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonFloor;->minRow:I

    iput v3, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonFloor;->maxColumn:I

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonFloor;->maxRow:I

    .line 1557
    return-void
.end method
