.class public final Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;
.super Ljava/lang/Object;
.source "DragonWarriorIIIBackgroundGraphics.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;,
        Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Frame;,
        Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Overlay;
    }
.end annotation


# instance fields
.field cachedFrame:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Frame;

.field cachedState:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;

.field cycleKnown:Z

.field final groups:[[I

.field identity:Ljava/lang/String;

.field lastClock:I

.field lastPhase:I

.field final programs:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;",
            ">;"
        }
    .end annotation
.end field

.field final worlds:[[I


# direct methods
.method public constructor <init>(Lorg/json/JSONObject;Ljava/util/Map;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "[[B>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->programs:Ljava/util/Map;

    .line 18
    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->lastPhase:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->lastClock:I

    .line 24
    const-string v0, "groups"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->tables(Lorg/json/JSONArray;)[[I

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->groups:[[I

    const-string v0, "worlds"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->tables(Lorg/json/JSONArray;)[[I

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->worlds:[[I

    .line 25
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->groups:[[I

    array-length v0, v0

    const/16 v1, 0x80

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->worlds:[[I

    array-length v0, v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 26
    const-string v0, "programs"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 27
    invoke-virtual {p1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 28
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 29
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->programs:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p2, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[B

    invoke-direct {v5, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;-><init>(Lorg/json/JSONObject;[[B)V

    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 30
    goto :goto_0

    .line 31
    :cond_0
    return-void

    .line 25
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Native animation tables"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static pending([BLcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;)I
    .locals 8

    .line 98
    const/16 v0, 0x180

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->u([BI)I

    move-result v0

    const/4 v1, -0x1

    const/16 v2, 0x10

    if-le v0, v2, :cond_0

    return v1

    .line 99
    :cond_0
    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v0, :cond_4

    .line 100
    mul-int/lit8 v5, v4, 0x8

    add-int/lit16 v5, v5, 0x181

    .line 101
    add-int/lit8 v6, v5, 0x2

    invoke-static {p0, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->u([BI)I

    move-result v6

    shl-int/lit8 v6, v6, 0x8

    add-int/lit8 v7, v5, 0x3

    invoke-static {p0, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->u([BI)I

    move-result v7

    or-int/2addr v6, v7

    iget v7, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;->destination:I

    if-ne v6, v7, :cond_3

    add-int/lit8 v6, v5, 0x4

    invoke-static {p0, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->u([BI)I

    move-result v6

    iget v7, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;->sourceBank:I

    if-ne v6, v7, :cond_3

    add-int/lit8 v6, v5, 0x5

    .line 102
    invoke-static {p0, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->u([BI)I

    move-result v6

    iget v7, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;->bank:I

    if-ne v6, v7, :cond_3

    add-int/lit8 v6, v5, 0x6

    invoke-static {p0, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->u([BI)I

    move-result v6

    add-int/lit8 v6, v6, 0x1

    mul-int/2addr v6, v2

    iget v7, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;->length:I

    if-eq v6, v7, :cond_1

    goto :goto_2

    .line 103
    :cond_1
    invoke-static {p0, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->u([BI)I

    move-result v6

    mul-int/lit16 v6, v6, 0x100

    add-int/lit8 v5, v5, 0x1

    invoke-static {p0, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->u([BI)I

    move-result v5

    add-int/2addr v6, v5

    .line 104
    move v5, v3

    :goto_1
    iget-object v7, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;->pointers:[I

    array-length v7, v7

    if-ge v5, v7, :cond_3

    iget-object v7, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;->pointers:[I

    aget v7, v7, v5

    if-ne v7, v6, :cond_2

    return v5

    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 99
    :cond_3
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 106
    :cond_4
    return v1
.end method

.method static tables(Lorg/json/JSONArray;)[[I
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 33
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v0

    new-array v1, v0, [[I

    .line 34
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v0, :cond_1

    .line 35
    invoke-virtual {p0, v3}, Lorg/json/JSONArray;->getJSONArray(I)Lorg/json/JSONArray;

    move-result-object v4

    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v5

    new-array v5, v5, [I

    aput-object v5, v1, v3

    .line 36
    move v5, v2

    :goto_1
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_0

    aget-object v6, v1, v3

    invoke-virtual {v4, v5}, Lorg/json/JSONArray;->getInt(I)I

    move-result v7

    aput v7, v6, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 34
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 38
    :cond_1
    return-object v1
.end method

.method static u([BI)I
    .locals 0

    .line 40
    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    return p0
.end method

.method static unknownBackground()Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Frame;
    .locals 6

    .line 96
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Frame;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Overlay;

    const/16 v2, 0x1000

    const/4 v3, 0x0

    const/4 v4, 0x1

    const v5, 0x8800

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Overlay;-><init>(III[B)V

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Frame;-><init>(Ljava/util/List;)V

    return-object v0
.end method

.method static word([BI)I
    .locals 1

    .line 41
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->u([BI)I

    move-result v0

    add-int/lit8 p1, p1, 0x1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->u([BI)I

    move-result p0

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method


# virtual methods
.method public declared-synchronized frame(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Frame;
    .locals 16

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    monitor-enter p0

    .line 44
    :try_start_0
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->cachedState:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;

    if-ne v0, v2, :cond_0

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->cachedFrame:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Frame;

    if-eqz v2, :cond_0

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->cachedFrame:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Frame;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 45
    :cond_0
    if-eqz v0, :cond_20

    :try_start_1
    iget-boolean v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->field:Z

    if-eqz v2, :cond_20

    iget-boolean v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->transitioning:Z

    if-eqz v2, :cond_1

    goto/16 :goto_11

    .line 46
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->mapKey()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->mapGroup:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->mapVariant:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->world:Z

    const/16 v4, 0xd7b

    if-eqz v3, :cond_2

    const-string v3, ""

    goto :goto_0

    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, ":"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->ram:[B

    invoke-static {v5, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->u([BI)I

    move-result v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_0
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 47
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->ram:[B

    const/16 v5, 0xd7c

    invoke-static {v3, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->u([BI)I

    move-result v3

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->ram:[B

    const/16 v6, 0x2ad

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->word([BI)I

    move-result v5

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->ram:[B

    const/16 v7, 0xd7d

    invoke-static {v6, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->u([BI)I

    move-result v6

    .line 48
    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->identity:Ljava/lang/String;

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const/4 v8, 0x0

    if-eqz v7, :cond_3

    iget v7, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->lastClock:I

    if-ltz v7, :cond_4

    iget v7, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->lastClock:I

    sub-int v7, v5, v7

    const v9, 0xffff

    and-int/2addr v7, v9

    const/16 v9, 0x80

    if-le v7, v9, :cond_4

    .line 49
    :cond_3
    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->identity:Ljava/lang/String;

    iput-boolean v8, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->cycleKnown:Z

    const/4 v2, -0x1

    iput v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->lastPhase:I

    .line 52
    :cond_4
    iget-boolean v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->world:Z

    const/4 v7, 0x1

    if-eqz v2, :cond_6

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->worlds:[[I

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->mapVariant:I

    if-nez v4, :cond_5

    move v4, v8

    goto :goto_1

    :cond_5
    move v4, v7

    :goto_1
    aget-object v2, v2, v4

    goto :goto_2

    .line 54
    :cond_6
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->ram:[B

    invoke-static {v2, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->u([BI)I

    move-result v2

    .line 55
    const/16 v4, 0xff

    if-ne v2, v4, :cond_7

    iput v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->lastPhase:I

    iput v5, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->lastClock:I

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->cachedState:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Frame;

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Frame;-><init>(Ljava/util/List;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->cachedFrame:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Frame;

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->cachedFrame:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Frame;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v0

    .line 56
    :cond_7
    :try_start_2
    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->groups:[[I

    iget v9, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->mapGroup:I

    and-int/lit8 v9, v9, 0x7f

    aget-object v4, v4, v9

    .line 57
    array-length v9, v4

    if-lt v2, v9, :cond_8

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->unknownBackground()Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Frame;

    move-result-object v2

    invoke-virtual {v1, v0, v3, v5, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->remember(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;IILcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Frame;)Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Frame;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-object v0

    .line 58
    :cond_8
    :try_start_3
    aget v2, v4, v2

    filled-new-array {v2}, [I

    move-result-object v2

    .line 60
    :goto_2
    array-length v4, v2

    if-nez v4, :cond_9

    const/4 v4, 0x0

    goto :goto_3

    :cond_9
    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->programs:Ljava/util/Map;

    aget v10, v2, v8

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v4, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;

    .line 61
    :goto_3
    if-nez v4, :cond_a

    move v4, v8

    goto :goto_4

    :cond_a
    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;->frames:[[B

    array-length v4, v4

    .line 62
    :goto_4
    iget v10, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->lastPhase:I

    if-ltz v10, :cond_b

    if-nez v3, :cond_b

    iget v10, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->lastPhase:I

    if-eqz v10, :cond_b

    if-lez v4, :cond_b

    iget v10, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->lastPhase:I

    sub-int/2addr v4, v7

    if-eq v10, v4, :cond_b

    iput-boolean v8, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->cycleKnown:Z

    .line 63
    :cond_b
    iget-boolean v4, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->cycleKnown:Z

    .line 64
    iget-boolean v10, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->world:Z

    if-nez v10, :cond_c

    if-lez v3, :cond_c

    iput-boolean v7, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->cycleKnown:Z

    .line 65
    :cond_c
    iget-boolean v10, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->world:Z

    if-eqz v10, :cond_e

    if-lez v3, :cond_e

    iget-boolean v10, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->cycleKnown:Z

    if-nez v10, :cond_d

    if-gt v3, v7, :cond_d

    const/4 v10, 0x7

    if-lt v6, v10, :cond_e

    :cond_d
    iput-boolean v7, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->cycleKnown:Z

    .line 67
    :cond_e
    iget-boolean v10, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->world:Z

    if-eqz v10, :cond_14

    iget-boolean v10, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->cycleKnown:Z

    if-nez v10, :cond_14

    if-nez v3, :cond_14

    move v10, v8

    :goto_5
    array-length v11, v2

    if-ge v10, v11, :cond_14

    .line 68
    iget-object v11, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->programs:Ljava/util/Map;

    aget v12, v2, v10

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v11, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;

    if-eqz v11, :cond_13

    iget v12, v11, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;->bank:I

    if-eqz v12, :cond_f

    goto :goto_8

    .line 69
    :cond_f
    if-eqz v10, :cond_11

    if-ge v6, v10, :cond_10

    goto :goto_6

    :cond_10
    move v12, v8

    goto :goto_7

    :cond_11
    :goto_6
    iget-object v12, v11, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;->frames:[[B

    array-length v12, v12

    sub-int/2addr v12, v7

    .line 70
    :goto_7
    if-nez v12, :cond_12

    goto :goto_8

    .line 71
    :cond_12
    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->vram0:[B

    iget v14, v11, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;->destination:I

    add-int/lit16 v14, v14, -0x8000

    iget v15, v11, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;->destination:I

    add-int/lit16 v15, v15, -0x8000

    iget v9, v11, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;->length:I

    add-int/2addr v15, v9

    invoke-static {v13, v14, v15}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v9

    .line 72
    iget-object v13, v11, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;->frames:[[B

    aget-object v12, v13, v12

    invoke-static {v9, v12}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v12

    if-eqz v12, :cond_13

    iget-object v11, v11, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;->frames:[[B

    aget-object v11, v11, v8

    invoke-static {v9, v11}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v9

    if-nez v9, :cond_13

    iput-boolean v7, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->cycleKnown:Z

    goto :goto_9

    .line 67
    :cond_13
    :goto_8
    add-int/lit8 v10, v10, 0x1

    goto :goto_5

    .line 74
    :cond_14
    :goto_9
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 75
    move v10, v8

    :goto_a
    array-length v11, v2

    if-ge v10, v11, :cond_1f

    .line 76
    iget-object v11, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->programs:Ljava/util/Map;

    aget v12, v2, v10

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v11, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;

    if-nez v11, :cond_15

    move v12, v7

    goto/16 :goto_10

    .line 77
    :cond_15
    iget v12, v11, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;->bank:I

    if-nez v12, :cond_16

    .line 78
    new-instance v12, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Overlay;

    iget v13, v11, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;->destination:I

    iget v14, v11, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;->length:I

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->vram0:[B

    iget v7, v11, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;->destination:I

    add-int/lit16 v7, v7, -0x8000

    iget v8, v11, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;->destination:I

    add-int/lit16 v8, v8, -0x8000

    iget v11, v11, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;->length:I

    add-int/2addr v8, v11

    invoke-static {v15, v7, v8}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v7

    const/4 v8, 0x0

    invoke-direct {v12, v8, v13, v14, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Overlay;-><init>(III[B)V

    invoke-interface {v9, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v12, 0x1

    goto/16 :goto_10

    .line 80
    :cond_16
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->vram1:[B

    array-length v7, v7

    const/16 v12, 0x2000

    if-ne v7, v12, :cond_17

    .line 81
    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Overlay;

    iget v12, v11, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;->destination:I

    iget v13, v11, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;->length:I

    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->vram1:[B

    iget v15, v11, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;->destination:I

    add-int/lit16 v15, v15, -0x8000

    iget v8, v11, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;->destination:I

    add-int/lit16 v8, v8, -0x8000

    iget v11, v11, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;->length:I

    add-int/2addr v8, v11

    invoke-static {v14, v15, v8}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v8

    const/4 v11, 0x1

    invoke-direct {v7, v11, v12, v13, v8}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Overlay;-><init>(III[B)V

    invoke-interface {v9, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v12, 0x1

    goto :goto_10

    .line 83
    :cond_17
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->ram:[B

    invoke-static {v7, v11}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->pending([BLcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;)I

    move-result v7

    iget-object v8, v11, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;->frames:[[B

    array-length v8, v8

    .line 84
    iget-boolean v12, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->cycleKnown:Z

    if-eqz v12, :cond_18

    if-ge v3, v8, :cond_18

    const/4 v12, 0x1

    goto :goto_b

    :cond_18
    const/4 v12, 0x0

    .line 85
    :goto_b
    if-ltz v7, :cond_19

    .line 86
    add-int v13, v7, v8

    const/4 v14, 0x1

    sub-int/2addr v13, v14

    rem-int/2addr v13, v8

    .line 87
    if-nez v7, :cond_1d

    if-nez v4, :cond_1d

    const/4 v12, 0x0

    goto :goto_e

    .line 88
    :cond_19
    iget-boolean v7, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->world:Z

    if-eqz v7, :cond_1c

    if-eqz v10, :cond_1b

    if-ge v6, v10, :cond_1a

    goto :goto_c

    :cond_1a
    rem-int v7, v3, v8

    goto :goto_d

    :cond_1b
    :goto_c
    add-int v7, v3, v8

    const/4 v13, 0x1

    sub-int/2addr v7, v13

    rem-int/2addr v7, v8

    goto :goto_d

    :cond_1c
    const/4 v13, 0x1

    add-int v7, v3, v8

    sub-int/2addr v7, v13

    rem-int/2addr v7, v8

    :goto_d
    move v13, v7

    .line 89
    :cond_1d
    :goto_e
    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Overlay;

    iget v8, v11, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;->destination:I

    iget v14, v11, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;->length:I

    if-eqz v12, :cond_1e

    iget-object v11, v11, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Program;->frames:[[B

    aget-object v11, v11, v13

    goto :goto_f

    :cond_1e
    const/4 v11, 0x0

    :goto_f
    const/4 v12, 0x1

    invoke-direct {v7, v12, v8, v14, v11}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Overlay;-><init>(III[B)V

    invoke-interface {v9, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 75
    :goto_10
    add-int/lit8 v10, v10, 0x1

    move v7, v12

    const/4 v8, 0x0

    goto/16 :goto_a

    .line 91
    :cond_1f
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Frame;

    invoke-direct {v2, v9}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Frame;-><init>(Ljava/util/List;)V

    invoke-virtual {v1, v0, v3, v5, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->remember(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;IILcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Frame;)Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Frame;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit p0

    return-object v0

    .line 45
    :cond_20
    :goto_11
    :try_start_4
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->reset()V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Frame;

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Frame;-><init>(Ljava/util/List;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    monitor-exit p0

    return-object v0

    .line 43
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method remember(Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;IILcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Frame;)Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Frame;
    .locals 0

    .line 94
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->lastPhase:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->lastClock:I

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->cachedState:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->cachedFrame:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Frame;

    return-object p4
.end method

.method public declared-synchronized reset()V
    .locals 2

    monitor-enter p0

    .line 42
    const/4 v0, 0x0

    :try_start_0
    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->identity:Ljava/lang/String;

    const/4 v1, -0x1

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->lastPhase:I

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->lastClock:I

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->cycleKnown:Z

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->cachedState:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics;->cachedFrame:Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIBackgroundGraphics$Frame;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    .line 42
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
