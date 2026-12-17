.class final Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Source;
.super Ljava/lang/Object;
.source "DragonWarriorIIIAtlas.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Source"
.end annotation


# instance fields
.field final count:I

.field final graphics0:[B

.field final graphics1:[B

.field final metatiles:[B

.field final palette:[B


# direct methods
.method constructor <init>([B)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 261
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 262
    array-length v0, p1

    const/16 v1, 0x18

    if-lt v0, v1, :cond_1

    const/4 v0, 0x0

    aget-byte v0, p1, v0

    const/16 v2, 0x44

    if-ne v0, v2, :cond_1

    const/4 v0, 0x1

    aget-byte v2, p1, v0

    const/16 v3, 0x33

    if-ne v2, v3, :cond_1

    const/4 v2, 0x2

    aget-byte v2, p1, v2

    const/16 v3, 0x42

    if-ne v2, v3, :cond_1

    const/4 v2, 0x3

    aget-byte v2, p1, v2

    const/16 v3, 0x47

    if-ne v2, v3, :cond_1

    const/4 v2, 0x4

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->integer([BI)I

    move-result v2

    if-ne v2, v0, :cond_1

    .line 263
    const/16 v2, 0x8

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->integer([BI)I

    move-result v3

    iput v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Source;->count:I

    const/16 v3, 0xc

    invoke-static {p1, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->integer([BI)I

    move-result v3

    const/16 v4, 0x10

    invoke-static {p1, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->integer([BI)I

    move-result v4

    const/16 v5, 0x14

    invoke-static {p1, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;->integer([BI)I

    move-result v5

    .line 264
    iget v6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Source;->count:I

    if-lt v6, v0, :cond_0

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Source;->count:I

    const/16 v7, 0x400

    if-gt v6, v7, :cond_0

    const/16 v6, 0x1000

    if-ne v3, v6, :cond_0

    if-lt v4, v0, :cond_0

    const/16 v0, 0x1011

    if-gt v4, v0, :cond_0

    const/16 v0, 0x80

    if-ne v5, v0, :cond_0

    array-length v0, p1

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Source;->count:I

    mul-int/2addr v6, v2

    add-int/2addr v6, v1

    add-int/2addr v6, v3

    add-int/2addr v6, v4

    add-int/2addr v6, v5

    if-ne v0, v6, :cond_0

    .line 265
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Source;->count:I

    mul-int/2addr v0, v2

    add-int/2addr v0, v1

    invoke-static {p1, v1, v0}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v1

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Source;->metatiles:[B

    add-int/2addr v3, v0

    invoke-static {p1, v0, v3}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Source;->graphics0:[B

    add-int/2addr v4, v3

    invoke-static {p1, v3, v4}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Source;->graphics1:[B

    add-int/2addr v5, v4

    invoke-static {p1, v4, v5}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$Source;->palette:[B

    .line 266
    return-void

    .line 264
    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Incomplete native map dictionary"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 262
    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Invalid native map dictionary"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
