.class final Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;
.super Ljava/lang/Object;
.source "DragonWarriorIIIBackgroundGraphics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Program"
.end annotation


# instance fields
.field final bank:I

.field final destination:I

.field final frames:[[B

.field final length:I

.field final pointers:[I

.field final sourceBank:I


# direct methods
.method constructor <init>(Lorg/json/JSONObject;[[B)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 112
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 113
    const-string v0, "destination"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;->destination:I

    const-string v0, "bank"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;->bank:I

    const-string v0, "sourceBank"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;->sourceBank:I

    .line 114
    const-string v0, "frameCount"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    const-string v1, "sourcePointers"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 115
    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    const/16 v1, 0x8

    if-ne v0, v1, :cond_4

    :cond_0
    if-eqz p2, :cond_4

    array-length v1, p2

    if-ne v1, v0, :cond_4

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ne v1, v0, :cond_4

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;->bank:I

    if-ltz v1, :cond_4

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;->bank:I

    const/4 v2, 0x1

    if-gt v1, v2, :cond_4

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;->destination:I

    const v2, 0x8800

    if-lt v1, v2, :cond_4

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;->destination:I

    const v2, 0x9800

    if-ge v1, v2, :cond_4

    .line 117
    new-array v1, v0, [[B

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;->frames:[[B

    new-array v1, v0, [I

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;->pointers:[I

    const/4 v1, 0x0

    aget-object v3, p2, v1

    array-length v3, v3

    iput v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;->length:I

    .line 118
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;->length:I

    if-eqz v3, :cond_3

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;->length:I

    and-int/lit8 v3, v3, 0xf

    if-nez v3, :cond_3

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;->destination:I

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;->length:I

    add-int/2addr v3, v4

    if-gt v3, v2, :cond_3

    .line 119
    nop

    :goto_0
    if-ge v1, v0, :cond_2

    .line 120
    aget-object v2, p2, v1

    if-eqz v2, :cond_1

    aget-object v2, p2, v1

    array-length v2, v2

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;->length:I

    if-ne v2, v3, :cond_1

    .line 121
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;->frames:[[B

    aget-object v3, p2, v1

    invoke-virtual {v3}, [B->clone()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    aput-object v3, v2, v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;->pointers:[I

    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->getInt(I)I

    move-result v3

    aput v3, v2, v1

    .line 119
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 120
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Native animation frame"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 123
    :cond_2
    return-void

    .line 118
    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Native animation extent"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 116
    :cond_4
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Native animation program"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
