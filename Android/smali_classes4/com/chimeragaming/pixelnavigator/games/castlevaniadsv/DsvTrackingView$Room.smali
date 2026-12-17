.class final Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;
.super Ljava/lang/Object;
.source "DsvTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Room"
.end annotation


# instance fields
.field final affineType:I

.field final file:Ljava/lang/String;

.field final height:I

.field final markers:[Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;

.field final name:Ljava/lang/String;

.field final objects:[Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$GatePlacement;

.field final overlay:Ljava/lang/String;

.field final platformFiles:[Ljava/lang/String;

.field final platformX:I

.field final platformY:I

.field final pointer:J

.field final room:I

.field final width:I


# direct methods
.method constructor <init>(Lorg/json/JSONObject;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 548
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 549
    const-string v0, "pointer"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;->pointer:J

    const-string v0, "width"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;->width:I

    const-string v0, "height"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;->height:I

    .line 550
    const-string v0, "room"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;->room:I

    const-string v0, "name"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;->name:Ljava/lang/String;

    const-string v0, "file"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;->file:Ljava/lang/String;

    .line 551
    const-string v0, "overlay"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v1

    const-string v2, ""

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1, v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_0
    iput-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;->overlay:Ljava/lang/String;

    .line 552
    const-string v0, "affineType"

    const/16 v1, 0x1e

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;->affineType:I

    .line 553
    const-string v0, "platform"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 554
    if-nez v0, :cond_1

    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    const-string v1, "frames"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 555
    :goto_1
    const/4 v2, 0x0

    if-nez v1, :cond_2

    move v3, v2

    goto :goto_2

    :cond_2
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    :goto_2
    new-array v3, v3, [Ljava/lang/String;

    iput-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;->platformFiles:[Ljava/lang/String;

    .line 556
    move v3, v2

    :goto_3
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;->platformFiles:[Ljava/lang/String;

    array-length v4, v4

    if-ge v3, v4, :cond_3

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;->platformFiles:[Ljava/lang/String;

    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 557
    :cond_3
    if-nez v0, :cond_4

    move v1, v2

    goto :goto_4

    :cond_4
    const-string v1, "x"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v1

    :goto_4
    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;->platformX:I

    .line 558
    if-nez v0, :cond_5

    move v0, v2

    goto :goto_5

    :cond_5
    const-string v1, "y"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    :goto_5
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;->platformY:I

    .line 559
    const-string v0, "markers"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 560
    if-nez v0, :cond_6

    move v1, v2

    goto :goto_6

    :cond_6
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    :goto_6
    new-array v1, v1, [Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;->markers:[Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;

    .line 561
    move v1, v2

    :goto_7
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;->markers:[Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;

    array-length v3, v3

    if-ge v1, v3, :cond_7

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;->markers:[Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    invoke-direct {v4, v5}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;-><init>(Lorg/json/JSONObject;)V

    aput-object v4, v3, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 562
    :cond_7
    const-string v0, "objects"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 563
    if-nez p1, :cond_8

    move v0, v2

    goto :goto_8

    :cond_8
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    :goto_8
    new-array v0, v0, [Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$GatePlacement;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;->objects:[Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$GatePlacement;

    .line 564
    nop

    :goto_9
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;->objects:[Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$GatePlacement;

    array-length v0, v0

    if-ge v2, v0, :cond_9

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Room;->objects:[Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$GatePlacement;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$GatePlacement;

    invoke-virtual {p1, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    invoke-direct {v1, v3}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$GatePlacement;-><init>(Lorg/json/JSONObject;)V

    aput-object v1, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    .line 565
    :cond_9
    return-void
.end method
