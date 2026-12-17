.class final Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;
.super Ljava/lang/Object;
.source "DsvTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Marker"
.end annotation


# instance fields
.field final allSouls:Z

.field final boss:Z

.field final bossFlag:I

.field final candle:Z

.field final category:Ljava/lang/String;

.field final conditionFlag:I

.field final conditionType:I

.field final conditional:Z

.field final enemy:Z

.field final enemyId:I

.field final flag:I

.field final flipX:Z

.field final flipY:Z

.field final hardMode:Z

.field final hp:I

.field icon:Landroid/graphics/Bitmap;

.field final iconFile:Ljava/lang/String;

.field maxHp:I

.field final name:Ljava/lang/String;

.field final uniqueId:I

.field final x:F

.field final y:F


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;)V
    .locals 2

    .line 604
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 605
    iget-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->enemy:Z

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->enemy:Z

    iget-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->candle:Z

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->candle:Z

    .line 606
    if-nez p4, :cond_0

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->x:F

    goto :goto_0

    :cond_0
    iget v0, p4, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->x:F

    :goto_0
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->x:F

    if-nez p4, :cond_1

    iget p4, p1, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->y:F

    goto :goto_1

    :cond_1
    iget p4, p4, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->y:F

    :goto_1
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->y:F

    .line 607
    iget p4, p1, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->uniqueId:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->uniqueId:I

    const/4 p4, -0x1

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->flag:I

    .line 608
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->hp:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->hp:I

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->enemy:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->subtype:I

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities;->ariaBoss(I)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    goto :goto_2

    :cond_2
    move v0, v1

    :goto_2
    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->boss:Z

    .line 609
    iget-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->flipX:Z

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->flipX:Z

    iget-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->flipY:Z

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->flipY:Z

    .line 610
    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;->subtype:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->enemyId:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->conditionFlag:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->conditionType:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->bossFlag:I

    .line 611
    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->conditional:Z

    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->allSouls:Z

    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->hardMode:Z

    .line 612
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->name:Ljava/lang/String;

    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->enemy:Z

    if-eqz p1, :cond_3

    const-string p1, "Live enemy"

    goto :goto_3

    :cond_3
    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->candle:Z

    if-eqz p1, :cond_4

    const-string p1, "Breakable candle"

    goto :goto_3

    :cond_4
    const-string p1, "Loose pickup"

    :goto_3
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->category:Ljava/lang/String;

    .line 613
    if-nez p3, :cond_5

    const-string p1, ""

    goto :goto_4

    :cond_5
    iget-object p1, p3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->iconFile:Ljava/lang/String;

    :goto_4
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->iconFile:Ljava/lang/String;

    .line 614
    if-nez p3, :cond_6

    const/4 p1, 0x0

    goto :goto_5

    :cond_6
    iget-object p1, p3, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->icon:Landroid/graphics/Bitmap;

    :goto_5
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->icon:Landroid/graphics/Bitmap;

    .line 615
    return-void
.end method

.method constructor <init>(Lorg/json/JSONObject;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 592
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 593
    const-string v0, "kind"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "enemy"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->enemy:Z

    .line 594
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "candle"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->candle:Z

    .line 595
    const-string v0, "x"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->x:F

    const-string v0, "y"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->y:F

    const-string v0, "flag"

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->flag:I

    .line 596
    const-string v0, "uniqueId"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->uniqueId:I

    .line 597
    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->hp:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->boss:Z

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->flipY:Z

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->flipX:Z

    .line 598
    const-string v2, "id"

    invoke-virtual {p1, v2, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->enemyId:I

    const-string v2, "bossFlag"

    invoke-virtual {p1, v2, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->bossFlag:I

    .line 599
    const-string v2, "conditionType"

    invoke-virtual {p1, v2, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->conditionType:I

    const-string v0, "conditionFlag"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->conditionFlag:I

    .line 600
    const-string v0, "name"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->name:Ljava/lang/String;

    const-string v0, "category"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->category:Ljava/lang/String;

    .line 601
    const-string v0, "icon"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->iconFile:Ljava/lang/String;

    const-string v0, "hardMode"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->hardMode:Z

    .line 602
    const-string v0, "allSouls"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->allSouls:Z

    const-string v0, "conditional"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvTrackingView$Marker;->conditional:Z

    .line 603
    return-void
.end method
