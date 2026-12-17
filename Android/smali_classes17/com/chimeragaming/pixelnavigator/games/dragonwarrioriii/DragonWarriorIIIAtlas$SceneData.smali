.class final Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$SceneData;
.super Ljava/lang/Object;
.source "DragonWarriorIIIAtlas.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "SceneData"
.end annotation


# instance fields
.field final attributes:[B

.field final backgroundX:I

.field final objects:[B

.field final tilemap:[B


# direct methods
.method constructor <init>([B[B[BI)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 175
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 176
    array-length v0, p1

    const/16 v1, 0x400

    if-ne v0, v1, :cond_2

    array-length v0, p2

    if-ne v0, v1, :cond_2

    array-length v0, p3

    const/16 v1, 0x4c0

    if-ne v0, v1, :cond_2

    const/16 v0, 0x30

    if-ne p4, v0, :cond_2

    .line 177
    array-length v0, p2

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-byte v2, p2, v1

    and-int/lit8 v2, v2, 0x8

    if-nez v2, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Unresolved waterfall background bank"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 178
    :cond_1
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$SceneData;->tilemap:[B

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$SceneData;->attributes:[B

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$SceneData;->objects:[B

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIAtlas$SceneData;->backgroundX:I

    .line 179
    return-void

    .line 176
    :cond_2
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Invalid original waterfall scene data"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
