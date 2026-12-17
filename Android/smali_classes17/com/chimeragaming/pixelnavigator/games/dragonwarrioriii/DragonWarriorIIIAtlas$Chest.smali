.class public final Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Chest;
.super Ljava/lang/Object;
.source "DragonWarriorIIIAtlas.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Chest"
.end annotation


# instance fields
.field public final collected:Z

.field public final id:I

.field public final label:Ljava/lang/String;

.field public final tileX:I

.field public final tileY:I

.field public final type:I

.field public final x:I

.field public final y:I


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Chest;Z)V
    .locals 1

    .line 304
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Chest;->type:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Chest;->type:I

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Chest;->id:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Chest;->id:I

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Chest;->tileX:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Chest;->tileX:I

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Chest;->tileY:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Chest;->tileY:I

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Chest;->x:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Chest;->x:I

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Chest;->y:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Chest;->y:I

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Chest;->label:Ljava/lang/String;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Chest;->label:Ljava/lang/String;

    iput-boolean p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Chest;->collected:Z

    return-void
.end method

.method constructor <init>(Lorg/json/JSONObject;Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 303
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "type"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Chest;->type:I

    const-string v0, "id"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Chest;->id:I

    const-string v0, "tileX"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Chest;->tileX:I

    const-string v0, "tileY"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Chest;->tileY:I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Chest;->tileX:I

    mul-int/lit8 v0, v0, 0x10

    add-int/lit8 v0, v0, 0x8

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Chest;->x:I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Chest;->tileY:I

    mul-int/lit8 v0, v0, 0x10

    add-int/lit8 v0, v0, 0x8

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Chest;->y:I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Chest;->type:I

    const/16 v1, 0xc

    if-ne v0, v1, :cond_0

    const-string v0, "Treasure chest"

    goto :goto_1

    :cond_0
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Chest;->type:I

    const/16 v1, 0x21

    if-ne v0, v1, :cond_1

    const-string v0, "Treasure"

    goto :goto_1

    :cond_1
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Chest;->type:I

    const/16 v1, 0x22

    if-ne v0, v1, :cond_2

    const-string v0, "Pot"

    goto :goto_1

    :cond_2
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Chest;->type:I

    const/16 v1, 0x23

    if-eq v0, v1, :cond_4

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Chest;->type:I

    const/16 v1, 0x24

    if-ne v0, v1, :cond_3

    goto :goto_0

    :cond_3
    const-string v0, "Hidden treasure"

    goto :goto_1

    :cond_4
    :goto_0
    const-string v0, "Dresser"

    :goto_1
    const-string v1, "label"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Chest;->label:Ljava/lang/String;

    invoke-virtual {p0, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Chest;->opened(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Chest;->collected:Z

    return-void
.end method


# virtual methods
.method public opened(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;)Z
    .locals 2

    .line 306
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Chest;->type:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Chest;->id:I

    invoke-virtual {p1, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->treasureCollected(II)Z

    move-result p1

    return p1
.end method

.method public pulse()Z
    .locals 2

    .line 305
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Chest;->type:I

    const/16 v1, 0xc

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
