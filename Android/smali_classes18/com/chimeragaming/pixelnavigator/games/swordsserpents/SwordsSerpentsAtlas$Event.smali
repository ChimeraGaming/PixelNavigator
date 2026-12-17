.class public final Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;
.super Ljava/lang/Object;
.source "SwordsSerpentsAtlas.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Event"
.end annotation


# instance fields
.field public final claimAddress:I

.field public final claimMask:I

.field public final destination:[I

.field public final itemId:I

.field public final level:I

.field public final lockAddress:I

.field public final name:Ljava/lang/String;

.field public final parameters:[I

.field public final text:Ljava/lang/String;

.field public final type:I

.field public final x:I

.field public final y:I


# direct methods
.method constructor <init>(ILorg/json/JSONObject;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->level:I

    const-string p1, "x"

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->x:I

    const-string p1, "y"

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->y:I

    const-string p1, "type"

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->type:I

    const-string p1, "name"

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->name:Ljava/lang/String;

    const-string p1, "text"

    const-string v0, ""

    invoke-virtual {p2, p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->text:Ljava/lang/String;

    const-string p1, "itemId"

    const/4 v0, -0x1

    invoke-virtual {p2, p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->itemId:I

    const-string p1, "claimAddress"

    invoke-virtual {p2, p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->claimAddress:I

    const-string p1, "claimMask"

    const/4 v1, 0x0

    invoke-virtual {p2, p1, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->claimMask:I

    const-string p1, "lockAddress"

    invoke-virtual {p2, p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->lockAddress:I

    const-string p1, "parameters"

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->ints(Lorg/json/JSONArray;)[I

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->parameters:[I

    const-string p1, "destination"

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->ints(Lorg/json/JSONArray;)[I

    move-result-object p1

    goto :goto_0

    :cond_0
    new-array p1, v1, [I

    :goto_0
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->destination:[I

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->x:I

    if-ltz p1, :cond_1

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->x:I

    const/16 p2, 0xf

    if-gt p1, p2, :cond_1

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->y:I

    if-ltz p1, :cond_1

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->y:I

    if-gt p1, p2, :cond_1

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->type:I

    if-ltz p1, :cond_1

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->type:I

    const/16 p2, 0x18

    if-gt p1, p2, :cond_1

    return-void

    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Original event bounds"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public code()Ljava/lang/String;
    .locals 3

    .line 22
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->type:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_2

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->destination:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->level:I

    if-ge v0, v2, :cond_0

    const-string v0, "U"

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->destination:[I

    aget v0, v0, v1

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->level:I

    if-le v0, v1, :cond_1

    const-string v0, "D"

    goto :goto_0

    :cond_1
    const-string v0, "S"

    :goto_0
    return-object v0

    :cond_2
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->type:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_e

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->type:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_e

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->type:I

    const/16 v1, 0x10

    if-eq v0, v1, :cond_e

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->type:I

    const/16 v1, 0x15

    if-eq v0, v1, :cond_e

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->type:I

    const/16 v1, 0x18

    if-ne v0, v1, :cond_3

    goto :goto_4

    :cond_3
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->item()Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "I"

    return-object v0

    :cond_4
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->danger()Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v0, "!"

    return-object v0

    :cond_5
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->type:I

    const/16 v1, 0x8

    if-ne v0, v1, :cond_6

    const-string v0, "A"

    return-object v0

    :cond_6
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->type:I

    const/16 v1, 0x9

    if-eq v0, v1, :cond_d

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->type:I

    const/16 v1, 0xe

    if-ne v0, v1, :cond_7

    goto :goto_3

    :cond_7
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->type:I

    const/16 v1, 0xd

    if-ne v0, v1, :cond_8

    const-string v0, "F"

    return-object v0

    :cond_8
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->type:I

    const/16 v1, 0xa

    if-eq v0, v1, :cond_c

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->type:I

    const/16 v1, 0xc

    if-ne v0, v1, :cond_9

    goto :goto_2

    :cond_9
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->type:I

    if-eqz v0, :cond_b

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->type:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_a

    goto :goto_1

    :cond_a
    const-string v0, "Q"

    return-object v0

    :cond_b
    :goto_1
    const-string v0, "?"

    return-object v0

    :cond_c
    :goto_2
    const-string v0, "K"

    return-object v0

    :cond_d
    :goto_3
    const-string v0, "H"

    return-object v0

    :cond_e
    :goto_4
    const-string v0, "T"

    return-object v0
.end method

.method public danger()Z
    .locals 2

    .line 21
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->type:I

    const/4 v1, 0x7

    if-eq v0, v1, :cond_1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->type:I

    const/16 v1, 0xb

    if-eq v0, v1, :cond_1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->type:I

    const/16 v1, 0x16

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

.method public detail(Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;)Ljava/lang/String;
    .locals 10

    .line 25
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->type:I

    const/4 v1, 0x4

    const/4 v2, 0x2

    if-eq v0, v2, :cond_18

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->type:I

    const/4 v3, 0x3

    if-eq v0, v3, :cond_18

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->type:I

    if-eq v0, v1, :cond_18

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->type:I

    const/16 v4, 0x15

    if-ne v0, v4, :cond_0

    goto/16 :goto_4

    .line 26
    :cond_0
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->type:I

    const/16 v4, 0x10

    const/4 v5, 0x7

    const/4 v6, 0x6

    const/4 v7, 0x0

    const/4 v8, 0x5

    const/4 v9, 0x1

    if-ne v0, v4, :cond_1

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Facing "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->parameters:[I

    aget v0, v0, v7

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->compass(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ": "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->parameters:[I

    aget v4, v4, v9

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->parameters:[I

    aget v2, v7, v2

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->parameters:[I

    aget v3, v7, v3

    filled-new-array {v4, v2, v3}, [I

    move-result-object v2

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->arrival([I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, "\nFacing "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->parameters:[I

    aget v1, v2, v1

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->compass(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->parameters:[I

    aget v0, v0, v8

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->parameters:[I

    aget v1, v1, v6

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->parameters:[I

    aget v2, v2, v5

    filled-new-array {v0, v1, v2}, [I

    move-result-object v0

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->arrival([I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 27
    :cond_1
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->type:I

    if-ne v0, v8, :cond_3

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->itemId:I

    if-gez p1, :cond_2

    const-string p1, "Gold can be found here."

    goto :goto_0

    :cond_2
    const-string p1, "The item is given to the first party member with an empty inventory slot. It remains available if all inventories are full. Carrying this item already prevents another copy."

    :goto_0
    return-object p1

    .line 28
    :cond_3
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->type:I

    if-ne v0, v6, :cond_4

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Learn "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->name:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ". The native event records the discovery even when the party has no magician."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 29
    :cond_4
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->type:I

    if-ne v0, v5, :cond_6

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->parameters:[I

    aget v0, v0, v7

    const/16 v1, 0xff

    if-ne v0, v1, :cond_5

    const-string v0, "A native fixed encounter with a randomly selected enemy type."

    goto :goto_1

    :cond_5
    const-string v0, "A fixed native encounter."

    :goto_1
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\nEnemy count: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->parameters:[I

    aget v0, v0, v9

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ". The marker follows the game\'s own encounter flag."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 30
    :cond_6
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->type:I

    const/16 v1, 0xb

    if-ne v0, v1, :cond_7

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->text:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\n\nNative damage value: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->parameters:[I

    aget v0, v0, v9

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " per party member. This hazard repeats."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 31
    :cond_7
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->type:I

    const/16 v1, 0xa

    if-ne v0, v1, :cond_8

    const-string p1, "Unlocks a door. The marker disappears when its native lock flag is fully open."

    return-object p1

    .line 32
    :cond_8
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->type:I

    const/16 v1, 0xc

    if-ne v0, v1, :cond_9

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Native lock sequence switch. Current lock state: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->lockAddress:I

    invoke-virtual {p1, v1}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->flag(I)I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 33
    :cond_9
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->type:I

    const/16 v1, 0xd

    if-ne v0, v1, :cond_a

    const-string p1, "MAGIC FOUNTAIN!\nMAGICIANS MAY DRINK AND...\nThe first visit is dry. Returning restores magicians\' spell points."

    return-object p1

    .line 34
    :cond_a
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->type:I

    const/16 v1, 0xe

    if-ne v0, v1, :cond_b

    const-string p1, "BRING ME THE BLACK CRYSTAL!"

    return-object p1

    .line 35
    :cond_b
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->type:I

    const/16 v1, 0xf

    if-ne v0, v1, :cond_c

    const-string p1, "THERE\'S A SHORT POLE IN THE SAND HERE!"

    return-object p1

    .line 36
    :cond_c
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->type:I

    const/16 v1, 0x11

    if-ne v0, v1, :cond_f

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->rewardVisits:I

    if-nez v0, :cond_d

    const-string p1, "First visit: 1,000 experience."

    goto :goto_2

    :cond_d
    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->rewardVisits:I

    if-ne p1, v9, :cond_e

    const-string p1, "The next visit gives a warning and transports the party away."

    goto :goto_2

    :cond_e
    const-string p1, "Further visits take 1,000 experience and transport the party away."

    :goto_2
    return-object p1

    .line 37
    :cond_f
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->type:I

    const/16 v1, 0x13

    if-ne v0, v1, :cond_10

    const-string p1, "RETURN WHEN YOU HAVE ALL OF THE RUBY TREASURES.\nThe native event counts seven carried Ruby treasures."

    return-object p1

    .line 38
    :cond_10
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->type:I

    const/16 v1, 0x14

    if-ne v0, v1, :cond_11

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Turn left or right seven times to discover the RUBY SWORD and open its lock.\nCurrent turn count: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->spinProgress:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " / 7."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 39
    :cond_11
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->type:I

    const/16 v1, 0x17

    if-ne v0, v1, :cond_12

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "BACK! / FORTH!\nNative pole sequence: back, forth, forth, back.\nCurrent sequence progress: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->poleProgress:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " / 4."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 40
    :cond_12
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->type:I

    const/16 v0, 0x18

    if-ne p1, v0, :cond_13

    const-string p1, "This native teleporter requires facing west after the previous position (15, 3)."

    return-object p1

    .line 41
    :cond_13
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->type:I

    const/16 v0, 0x16

    if-ne p1, v0, :cond_14

    const-string p1, "The native final encounter."

    return-object p1

    .line 42
    :cond_14
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->text:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_15

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->text:Ljava/lang/String;

    return-object p1

    .line 43
    :cond_15
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->type:I

    const/16 v0, 0x8

    if-ne p1, v0, :cond_16

    const-string p1, "WELCOME TO THE ARMORY!"

    goto :goto_3

    :cond_16
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->type:I

    const/16 v0, 0x9

    if-ne p1, v0, :cond_17

    const-string p1, "Native temple service."

    goto :goto_3

    :cond_17
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->name:Ljava/lang/String;

    :goto_3
    return-object p1

    .line 25
    :cond_18
    :goto_4
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->destination:[I

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->arrival([I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->type:I

    if-ne v0, v1, :cond_19

    const-string v0, "\nPress A in the game to continue, or B to stay here."

    goto :goto_5

    :cond_19
    const-string v0, ""

    :goto_5
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public item()Z
    .locals 2

    .line 20
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->type:I

    const/4 v1, 0x5

    if-eq v0, v1, :cond_1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->type:I

    const/4 v1, 0x6

    if-eq v0, v1, :cond_1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->type:I

    const/16 v1, 0x14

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

.method public title()Ljava/lang/String;
    .locals 3

    .line 23
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->type:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_2

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->destination:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->level:I

    if-ge v0, v2, :cond_0

    const-string v0, "Stairs up"

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->destination:[I

    aget v0, v0, v1

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->level:I

    if-le v0, v1, :cond_1

    const-string v0, "Stairs down"

    goto :goto_0

    :cond_1
    const-string v0, "Stairway"

    :goto_0
    return-object v0

    :cond_2
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->name:Ljava/lang/String;

    return-object v0
.end method

.method public visible(Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;)Z
    .locals 3

    .line 19
    const/4 v0, 0x0

    if-eqz p1, :cond_5

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->level:I

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->level:I

    if-eq v1, v2, :cond_0

    goto :goto_0

    :cond_0
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->claimAddress:I

    if-ltz v1, :cond_1

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->claimAddress:I

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->claimMask:I

    invoke-virtual {p1, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->claimed(II)Z

    move-result v1

    if-eqz v1, :cond_1

    return v0

    :cond_1
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->type:I

    const/4 v2, 0x5

    if-ne v1, v2, :cond_2

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->itemId:I

    if-ltz v1, :cond_2

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->itemId:I

    invoke-virtual {p1, v1}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->owns(I)Z

    move-result v1

    if-eqz v1, :cond_2

    return v0

    :cond_2
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->type:I

    const/16 v2, 0xa

    if-ne v1, v2, :cond_3

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->lockAddress:I

    invoke-virtual {p1, v1}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->flag(I)I

    move-result v1

    const/16 v2, 0xff

    if-ne v1, v2, :cond_3

    return v0

    :cond_3
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Event;->type:I

    const/16 v2, 0x14

    if-ne v1, v2, :cond_4

    const/16 v1, 0x33

    invoke-virtual {p1, v1}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsState$Snapshot;->owns(I)Z

    move-result p1

    if-eqz p1, :cond_4

    return v0

    :cond_4
    const/4 p1, 0x1

    return p1

    :cond_5
    :goto_0
    return v0
.end method
