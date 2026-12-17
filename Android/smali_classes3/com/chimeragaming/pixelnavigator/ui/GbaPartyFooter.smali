.class public final Lcom/chimeragaming/pixelnavigator/ui/GbaPartyFooter;
.super Ljava/lang/Object;
.source "GbaPartyFooter.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static egg([BLjava/lang/String;Ljava/lang/String;I)Z
    .locals 0

    .line 8
    invoke-static {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord;->decode([BLjava/lang/String;Ljava/lang/String;I)Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;

    move-result-object p0

    .line 9
    if-eqz p0, :cond_0

    iget-boolean p0, p0, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->egg:Z

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
