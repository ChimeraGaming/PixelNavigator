.class public final Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoves;
.super Ljava/lang/Object;
.source "TreJohtoFieldMoves.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static fieldName(I)Ljava/lang/String;
    .locals 0

    .line 11
    sparse-switch p0, :sswitch_data_0

    .line 26
    const/4 p0, 0x0

    return-object p0

    .line 25
    :sswitch_0
    const-string p0, "Dive"

    return-object p0

    .line 24
    :sswitch_1
    const-string p0, "Secret Power"

    return-object p0

    .line 23
    :sswitch_2
    const-string p0, "Rock Smash"

    return-object p0

    .line 22
    :sswitch_3
    const-string p0, "Sweet Scent"

    return-object p0

    .line 21
    :sswitch_4
    const-string p0, "Milk Drink"

    return-object p0

    .line 20
    :sswitch_5
    const-string p0, "Flash"

    return-object p0

    .line 19
    :sswitch_6
    const-string p0, "Soft-Boiled"

    return-object p0

    .line 18
    :sswitch_7
    const-string p0, "Waterfall"

    return-object p0

    .line 17
    :sswitch_8
    const-string p0, "Teleport"

    return-object p0

    .line 16
    :sswitch_9
    const-string p0, "Dig"

    return-object p0

    .line 15
    :sswitch_a
    const-string p0, "Strength"

    return-object p0

    .line 14
    :sswitch_b
    const-string p0, "Surf"

    return-object p0

    .line 13
    :sswitch_c
    const-string p0, "Fly"

    return-object p0

    .line 12
    :sswitch_d
    const-string p0, "Cut"

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        0xf -> :sswitch_d
        0x13 -> :sswitch_c
        0x39 -> :sswitch_b
        0x46 -> :sswitch_a
        0x5b -> :sswitch_9
        0x64 -> :sswitch_8
        0x7f -> :sswitch_7
        0x87 -> :sswitch_6
        0x94 -> :sswitch_5
        0xd0 -> :sswitch_4
        0xe6 -> :sswitch_3
        0xf9 -> :sswitch_2
        0x122 -> :sswitch_1
        0x123 -> :sswitch_0
    .end sparse-switch
.end method

.method private static label(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;I)Ljava/lang/String;
    .locals 4

    .line 31
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    aget v0, v0, p1

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoves;->fieldName(I)Ljava/lang/String;

    move-result-object v0

    .line 32
    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 33
    :cond_0
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moveNames:[Ljava/lang/String;

    aget-object p0, p0, p1

    .line 34
    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    .line 35
    :cond_1
    const-string p1, "-"

    const-string v1, ""

    invoke-virtual {v0, p1, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    .line 36
    invoke-virtual {p0, p1, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v3, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 37
    invoke-virtual {v2, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    move-object v0, p0

    :cond_2
    return-object v0

    .line 34
    :cond_3
    :goto_0
    return-object v0
.end method

.method public static moveId(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;Ljava/lang/String;)I
    .locals 4

    .line 42
    const/4 v0, 0x0

    if-eqz p0, :cond_3

    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    if-nez v1, :cond_3

    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->linkMode:Z

    if-nez v1, :cond_3

    if-nez p1, :cond_0

    goto :goto_1

    .line 43
    :cond_0
    move v1, v0

    :goto_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    array-length v2, v2

    if-ge v1, v2, :cond_2

    .line 44
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    aget v2, v2, v1

    .line 45
    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoves;->label(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;I)Ljava/lang/String;

    move-result-object v3

    .line 46
    if-eqz v3, :cond_1

    invoke-virtual {v3, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    return v2

    .line 43
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 48
    :cond_2
    return v0

    .line 42
    :cond_3
    :goto_1
    return v0
.end method

.method public static partyChoices(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;I)[Ljava/lang/String;
    .locals 5

    .line 53
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 54
    const-string v1, "Summary"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 55
    const/4 v1, 0x0

    if-eqz p0, :cond_1

    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    if-nez v2, :cond_1

    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->linkMode:Z

    if-nez v2, :cond_1

    .line 56
    move v2, v1

    :goto_0
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    array-length v3, v3

    if-ge v2, v3, :cond_1

    .line 57
    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoves;->label(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;I)Ljava/lang/String;

    move-result-object v3

    .line 58
    if-eqz v3, :cond_0

    invoke-interface {v0, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 59
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 56
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 62
    :cond_1
    const/4 v2, 0x1

    if-le p1, v2, :cond_2

    const-string p1, "Switch"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 63
    :cond_2
    if-eqz p0, :cond_3

    iget-boolean p0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    if-nez p0, :cond_3

    const-string p0, "Item"

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 64
    :cond_3
    const-string p0, "Cancel"

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 65
    new-array p0, v1, [Ljava/lang/String;

    invoke-interface {v0, p0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    return-object p0
.end method
