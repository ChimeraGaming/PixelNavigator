.class public final Lcom/chimeragaming/pixelnavigator/ui/PokemonDexTypeLabels;
.super Ljava/lang/Object;
.source "PokemonDexTypeLabels.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static name(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 7
    const/16 v0, 0x17

    if-ne p1, v0, :cond_1

    const-string p1, "pokemon_clover"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 8
    const-string p1, "pokemon_unbound"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 9
    const-string p1, "pokemon_hyper_emerald"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 10
    const-string p1, "pokemon_odyssey_ii_demo"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 11
    :cond_0
    const-string p0, "FAIRY"

    return-object p0

    .line 13
    :cond_1
    return-object p2
.end method
