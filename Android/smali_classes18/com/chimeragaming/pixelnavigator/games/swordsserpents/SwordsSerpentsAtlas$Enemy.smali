.class public final Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Enemy;
.super Ljava/lang/Object;
.source "SwordsSerpentsAtlas.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Enemy"
.end annotation


# instance fields
.field public final id:I

.field public final maxHp:I

.field public final model:I

.field public final nativeRecord:[B

.field public final palette:I


# direct methods
.method constructor <init>(Lorg/json/JSONObject;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "id"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Enemy;->id:I

    const-string v0, "model"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Enemy;->model:I

    const-string v0, "palette"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Enemy;->palette:I

    const-string v0, "hp"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Enemy;->maxHp:I

    const-string v0, "bytes"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas;->ints(Lorg/json/JSONArray;)[I

    move-result-object p1

    array-length v0, p1

    const/16 v1, 0x10

    if-ne v0, v1, :cond_1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Enemy;->model:I

    const/4 v2, 0x2

    if-lt v0, v2, :cond_1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Enemy;->model:I

    const/16 v2, 0x1c

    if-gt v0, v2, :cond_1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Enemy;->palette:I

    const/4 v2, 0x3

    if-gt v0, v2, :cond_1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Enemy;->maxHp:I

    const/4 v2, 0x1

    if-lt v0, v2, :cond_1

    new-array v0, v1, [B

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Enemy;->nativeRecord:[B

    const/4 v0, 0x0

    :goto_0
    if-ge v0, v1, :cond_0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/swordsserpents/SwordsSerpentsAtlas$Enemy;->nativeRecord:[B

    aget v3, p1, v0

    int-to-byte v3, v3

    aput-byte v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void

    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Native enemy identity"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
