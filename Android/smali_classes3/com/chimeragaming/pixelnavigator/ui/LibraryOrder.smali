.class public final Lcom/chimeragaming/pixelnavigator/ui/LibraryOrder;
.super Ljava/lang/Object;
.source "LibraryOrder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/LibraryOrder$NamedEntry;
    }
.end annotation


# static fields
.field private static final SORT_KEY:Ljava/lang/String; = "library_game_sort"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static cardName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 103
    const-string v0, "Pok\u00e9mon "

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/16 v1, 0x8

    if-eqz v0, :cond_0

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 104
    :cond_0
    const-string v0, "Pokemon "

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 105
    :cond_1
    return-object p0
.end method

.method private static compare(Ljava/lang/String;Ljava/lang/String;)I
    .locals 7

    .line 109
    const/4 v0, 0x0

    move v1, v0

    .line 110
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v0, v2, :cond_9

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_9

    .line 111
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 112
    const/16 v4, 0x30

    if-lt v2, v4, :cond_7

    const/16 v5, 0x39

    if-gt v2, v5, :cond_7

    if-lt v3, v4, :cond_7

    if-gt v3, v5, :cond_7

    .line 113
    move v2, v0

    .line 114
    :goto_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_0

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-lt v3, v4, :cond_0

    .line 115
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-gt v3, v5, :cond_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 116
    :cond_0
    move v3, v1

    :goto_2
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v6

    if-ge v3, v6, :cond_1

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-lt v6, v4, :cond_1

    .line 117
    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-gt v6, v5, :cond_1

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 118
    :cond_1
    :goto_3
    add-int/lit8 v5, v2, -0x1

    if-ge v0, v5, :cond_2

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-ne v5, v4, :cond_2

    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 119
    :cond_2
    :goto_4
    add-int/lit8 v5, v3, -0x1

    if-ge v1, v5, :cond_3

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-ne v5, v4, :cond_3

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 120
    :cond_3
    sub-int v4, v2, v0

    sub-int/2addr v3, v1

    invoke-static {v4, v3}, Ljava/lang/Integer;->compare(II)I

    move-result v3

    .line 121
    if-eqz v3, :cond_4

    return v3

    .line 122
    :cond_4
    :goto_5
    if-ge v0, v2, :cond_6

    .line 123
    add-int/lit8 v3, v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    add-int/lit8 v4, v1, 0x1

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Character;->compare(CC)I

    move-result v0

    .line 124
    if-eqz v0, :cond_5

    return v0

    .line 125
    :cond_5
    move v0, v3

    move v1, v4

    goto :goto_5

    .line 126
    :cond_6
    goto :goto_6

    .line 127
    :cond_7
    if-eq v2, v3, :cond_8

    invoke-static {v2, v3}, Ljava/lang/Character;->compare(CC)I

    move-result p0

    return p0

    .line 128
    :cond_8
    add-int/lit8 v0, v0, 0x1

    .line 129
    add-int/lit8 v1, v1, 0x1

    .line 131
    :goto_6
    goto/16 :goto_0

    .line 132
    :cond_9
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    sub-int/2addr p0, v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    sub-int/2addr p1, v1

    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method public static compareGames(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .locals 0

    .line 94
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/LibraryOrder;->gameSortName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/LibraryOrder;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/LibraryOrder;->gameSortName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/LibraryOrder;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/LibraryOrder;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private static gameSortName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 79
    const-string v0, "wizardry_proving_grounds_nes"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "Wizardry 1"

    return-object p0

    .line 80
    :cond_0
    const-string v0, "wizardry_knight_of_diamonds_nes"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, "Wizardry 2"

    return-object p0

    .line 81
    :cond_1
    const-string v0, "wizardry_legacy_of_llylgamyn_nes"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p0, "Wizardry 3"

    return-object p0

    .line 82
    :cond_2
    const-string v0, "dragon_warrior_i_ii"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string p0, "Dragon Quest 1 and 2"

    return-object p0

    .line 83
    :cond_3
    const-string v0, "dragon_warrior_iii"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string p0, "Dragon Quest 3"

    return-object p0

    .line 84
    :cond_4
    const-string v0, "dragon_quest_iv"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string p0, "Dragon Quest 4"

    return-object p0

    .line 85
    :cond_5
    const-string v0, "dragon_quest_v_ps2"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    const-string p0, "Dragon Quest 5"

    return-object p0

    .line 86
    :cond_6
    const-string v0, "jak_precursor_legacy_ps2"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const-string p0, "Jak and Daxter 1"

    return-object p0

    .line 87
    :cond_7
    const-string v0, "jak_ii_ps2"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const-string p0, "Jak and Daxter 2"

    return-object p0

    .line 88
    :cond_8
    const-string v0, "jak_3_ps2"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    const-string p0, "Jak and Daxter 3"

    return-object p0

    .line 89
    :cond_9
    const-string v0, "jak_lost_frontier_ps2"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_a

    const-string p0, "Jak and Daxter 4"

    return-object p0

    .line 90
    :cond_a
    return-object p1
.end method

.method private static key(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 98
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/LibraryOrder;->cardName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/text/Normalizer$Form;->NFD:Ljava/text/Normalizer$Form;

    invoke-static {p0, v0}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;

    move-result-object p0

    .line 99
    const-string v0, "\\p{M}+"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 98
    return-object p0
.end method

.method static synthetic lambda$sorted$1(Lcom/chimeragaming/pixelnavigator/ui/LibraryOrder$NamedEntry;Lcom/chimeragaming/pixelnavigator/ui/LibraryOrder$NamedEntry;)I
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/ui/LibraryOrder$NamedEntry;->name:Ljava/lang/String;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/ui/LibraryOrder$NamedEntry;->name:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/LibraryOrder;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$sortedGames$0(Landroid/content/Context;Ljava/lang/reflect/Method;Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 3

    .line 41
    const/4 v0, 0x0

    :try_start_0
    new-array v1, v0, [Ljava/lang/Object;

    invoke-virtual {p1, p2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-static {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/GamePlaytime;->lastLaunch(Landroid/content/Context;Ljava/lang/String;)J

    move-result-wide v1

    .line 42
    new-array p2, v0, [Ljava/lang/Object;

    invoke-virtual {p1, p3, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GamePlaytime;->lastLaunch(Landroid/content/Context;Ljava/lang/String;)J

    move-result-wide p0

    .line 43
    invoke-static {p0, p1, v1, v2}, Ljava/lang/Long;->compare(JJ)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 44
    :catch_0
    move-exception p0

    .line 45
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Cannot read game IDs"

    invoke-direct {p1, p2, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
.end method

.method public static mode(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 16
    const-string v0, "library"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 17
    const-string v0, "library_game_sort"

    const-string v1, "Alphanumerical"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 18
    const-string v0, "Recent"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move-object v1, v0

    :cond_0
    return-object v1
.end method

.method public static setMode(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .line 22
    const-string v0, "library"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 23
    const-string v0, "Recent"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "Alphanumerical"

    :goto_0
    const-string p1, "library_game_sort"

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 24
    return-void
.end method

.method public static sorted(Ljava/util/List;Ljava/lang/String;)Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "*>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "*>;"
        }
    .end annotation

    .line 55
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 57
    :try_start_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 58
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v2, p1, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 59
    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 60
    new-array v5, v3, [Ljava/lang/Object;

    invoke-virtual {v2, v1, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 61
    const-string v5, ""

    .line 62
    const-string v6, "getDisplayName"

    invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_1

    if-eqz v6, :cond_0

    .line 63
    :try_start_1
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    const-string v7, "getId"

    new-array v8, v3, [Ljava/lang/Class;

    invoke-virtual {v6, v7, v8}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    .line 64
    invoke-virtual {v6, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 65
    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v6, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/NoSuchMethodException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_1 .. :try_end_1} :catch_1

    .line 66
    move-object v5, v3

    goto :goto_1

    :catch_0
    move-exception v3

    .line 67
    :cond_0
    :goto_1
    :try_start_2
    new-instance v3, Lcom/chimeragaming/pixelnavigator/ui/LibraryOrder$NamedEntry;

    invoke-static {v5, v2}, Lcom/chimeragaming/pixelnavigator/ui/LibraryOrder;->gameSortName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/ui/LibraryOrder;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/LibraryOrder$NamedEntry;-><init>(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_2 .. :try_end_2} :catch_1

    .line 68
    goto :goto_0

    .line 71
    :cond_1
    nop

    .line 72
    new-instance p0, Lcom/chimeragaming/pixelnavigator/ui/LibraryOrder$$ExternalSyntheticLambda1;

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/LibraryOrder$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {v0, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 73
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 74
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/LibraryOrder$NamedEntry;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/ui/LibraryOrder$NamedEntry;->value:Ljava/lang/Object;

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 75
    :cond_2
    return-object p0

    .line 69
    :catch_1
    move-exception p0

    .line 70
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Cannot read library names"

    invoke-direct {p1, v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
.end method

.method public static sortedGames(Landroid/content/Context;Ljava/util/List;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "*>;)",
            "Ljava/util/List<",
            "*>;"
        }
    .end annotation

    .line 27
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/GamePlaytime;->sync(Landroid/content/Context;)V

    .line 28
    const-string v0, "Recent"

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/LibraryOrder;->mode(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "getDisplayName"

    if-nez v0, :cond_0

    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/ui/LibraryOrder;->sorted(Ljava/util/List;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 29
    :cond_0
    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/ui/LibraryOrder;->sorted(Ljava/util/List;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 31
    nop

    .line 32
    :try_start_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 33
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getId"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 34
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 35
    goto :goto_0

    .line 32
    :cond_1
    const/4 v0, 0x0

    .line 37
    :goto_0
    if-nez v0, :cond_2

    return-object p1

    .line 38
    :cond_2
    nop

    .line 39
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/LibraryOrder$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/LibraryOrder$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;Ljava/lang/reflect/Method;)V

    invoke-static {p1, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0

    .line 48
    return-object p1

    .line 49
    :catch_0
    move-exception p0

    .line 50
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Cannot read game IDs"

    invoke-direct {p1, v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
.end method
