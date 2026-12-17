.class public final Lcom/chimeragaming/pixelnavigator/ui/CrystalPartyRules;
.super Ljava/lang/Object;
.source "CrystalPartyRules.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static options(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;Lorg/json/JSONArray;Lorg/json/JSONArray;)[Ljava/lang/String;
    .locals 11

    .line 20
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    const-string v1, "CANCEL"

    const-string v2, "SWITCH"

    const-string v3, "STATS"

    if-eqz v0, :cond_0

    filled-new-array {v3, v2, v1}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 21
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 22
    iget-boolean v4, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->linkMode:Z

    const/4 v5, 0x0

    if-nez v4, :cond_3

    if-eqz p1, :cond_3

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    array-length v6, v4

    move v7, v5

    :goto_0
    if-ge v7, v6, :cond_3

    aget v8, v4, v7

    move v9, v5

    :goto_1
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v10

    if-ge v9, v10, :cond_2

    if-eqz v8, :cond_1

    invoke-virtual {p1, v9}, Lorg/json/JSONArray;->optInt(I)I

    move-result v10

    if-ne v8, v10, :cond_1

    add-int/lit8 v8, v8, -0x1

    const-string v9, "?"

    invoke-virtual {p2, v8, v9}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_1
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    :cond_2
    :goto_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 23
    :cond_3
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string p1, "MOVE"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 24
    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->linkMode:Z

    if-nez p1, :cond_6

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->heldItem:I

    const/16 p2, 0x9e

    if-eq p1, p2, :cond_5

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->heldItem:I

    const/16 p2, 0xb5

    if-lt p1, p2, :cond_4

    iget p0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->heldItem:I

    const/16 p1, 0xbd

    if-gt p0, p1, :cond_4

    goto :goto_3

    :cond_4
    const-string p0, "ITEM"

    goto :goto_4

    :cond_5
    :goto_3
    const-string p0, "MAIL"

    :goto_4
    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 25
    :cond_6
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p0

    const/16 p1, 0x8

    if-ge p0, p1, :cond_7

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 26
    :cond_7
    new-array p0, v5, [Ljava/lang/String;

    invoke-interface {v0, p0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    return-object p0
.end method

.method static status(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)Ljava/lang/String;
    .locals 1

    .line 11
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    if-nez v0, :cond_0

    const-string p0, "FNT"

    return-object p0

    .line 12
    :cond_0
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->status:I

    and-int/lit8 v0, v0, 0x8

    if-eqz v0, :cond_1

    const-string p0, "PSN"

    return-object p0

    .line 13
    :cond_1
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->status:I

    and-int/lit8 v0, v0, 0x10

    if-eqz v0, :cond_2

    const-string p0, "BRN"

    return-object p0

    .line 14
    :cond_2
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->status:I

    and-int/lit8 v0, v0, 0x20

    if-eqz v0, :cond_3

    const-string p0, "FRZ"

    return-object p0

    .line 15
    :cond_3
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->status:I

    and-int/lit8 v0, v0, 0x40

    if-eqz v0, :cond_4

    const-string p0, "PAR"

    return-object p0

    .line 16
    :cond_4
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->status:I

    and-int/lit8 p0, p0, 0x7

    if-eqz p0, :cond_5

    const-string p0, "SLP"

    return-object p0

    .line 17
    :cond_5
    const-string p0, "OK"

    return-object p0
.end method
