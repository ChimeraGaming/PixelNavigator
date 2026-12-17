.class public final Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeText;
.super Ljava/lang/Object;
.source "DragonNativeText.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static glyph(I)Ljava/lang/String;
    .locals 2

    .line 5
    const/16 v0, 0xb1

    if-lt p0, v0, :cond_0

    const/16 v1, 0xca

    if-gt p0, v1, :cond_0

    add-int/lit8 p0, p0, 0x41

    sub-int/2addr p0, v0

    :goto_0
    int-to-char p0, p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/16 v0, 0x30

    if-lt p0, v0, :cond_1

    const/16 v0, 0x39

    if-gt p0, v0, :cond_1

    goto :goto_0

    :cond_1
    sparse-switch p0, :sswitch_data_0

    and-int/lit16 p0, p0, 0xff

    const v0, 0xe000

    add-int/2addr p0, v0

    goto :goto_0

    :sswitch_0
    const-string p0, ""

    return-object p0

    :sswitch_1
    const-string p0, "\""

    return-object p0

    :sswitch_2
    const-string p0, "-"

    return-object p0

    :sswitch_3
    const-string p0, "\'"

    return-object p0

    :sswitch_4
    const-string p0, ":"

    return-object p0

    :sswitch_5
    const-string p0, ","

    return-object p0

    :sswitch_6
    const-string p0, " "

    return-object p0

    :sswitch_7
    const-string p0, "."

    return-object p0

    :sswitch_8
    const-string p0, "?"

    return-object p0

    :sswitch_9
    const-string p0, "!"

    return-object p0

    :sswitch_data_0
    .sparse-switch
        0x8a -> :sswitch_9
        0x8b -> :sswitch_8
        0xa1 -> :sswitch_7
        0xb0 -> :sswitch_6
        0xcd -> :sswitch_5
        0xce -> :sswitch_4
        0xcf -> :sswitch_3
        0xd4 -> :sswitch_2
        0xd5 -> :sswitch_1
        0xd6 -> :sswitch_2
        0xff -> :sswitch_0
    .end sparse-switch
.end method

.method static synthetic lambda$text$0(Ljava/lang/StringBuilder;Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;)Z
    .locals 5

    .line 6
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->pc:I

    const v1, 0xe464

    const/4 v2, 0x1

    const/16 v3, 0x622

    if-eq v0, v1, :cond_6

    const v1, 0xe48c

    if-ne v0, v1, :cond_0

    goto :goto_1

    :cond_0
    const v1, 0xe12b

    const/4 v4, 0x0

    if-ne v0, v1, :cond_3

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->memory:[I

    aget p1, p1, v3

    const/16 v0, 0xc

    if-eq p1, v0, :cond_1

    const/16 v0, 0xd

    if-ne p1, v0, :cond_2

    :cond_1
    const/16 p1, 0xa

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_2
    return v4

    :cond_3
    const p0, 0xe429

    if-eq v0, p0, :cond_5

    const p0, 0xe641

    if-eq v0, p0, :cond_5

    const p0, 0xed7f

    if-eq v0, p0, :cond_5

    const p0, 0xed95

    if-eq v0, p0, :cond_5

    const p0, 0xe622

    if-eq v0, p0, :cond_5

    const p0, 0xf236

    if-eq v0, p0, :cond_5

    const p0, 0xe57d

    if-ne v0, p0, :cond_4

    goto :goto_0

    :cond_4
    return v4

    :cond_5
    :goto_0
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->ret()V

    return v2

    :cond_6
    :goto_1
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->memory:[I

    aget v0, v0, v3

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeText;->glyph(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0
.end method

.method public static text([B[IIII)Ljava/lang/String;
    .locals 7

    .line 6
    if-ltz p3, :cond_6

    const/4 v0, 0x4

    if-gt p3, v0, :cond_6

    if-ltz p4, :cond_6

    const/16 v0, 0xff

    if-gt p4, v0, :cond_6

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;-><init>([B)V

    iget-object p0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->memory:[I

    const v0, 0x8000

    const/4 v2, 0x0

    invoke-static {p1, v2, p0, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-virtual {v1, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->bank(I)V

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    new-instance p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeText$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeText$$ExternalSyntheticLambda0;-><init>(Ljava/lang/StringBuilder;)V

    iput-object p1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->hook:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic$Hook;

    if-nez p3, :cond_0

    const p1, 0xf733

    :goto_0
    move v2, p1

    goto :goto_1

    :cond_0
    const/4 p1, 0x1

    const/16 p2, 0x80

    if-ne p3, p1, :cond_2

    if-lt p4, p2, :cond_1

    const p1, 0xf786

    goto :goto_0

    :cond_1
    const p1, 0xf774

    goto :goto_0

    :cond_2
    const/4 p1, 0x2

    if-ne p3, p1, :cond_3

    const p1, 0xf79b

    goto :goto_0

    :cond_3
    const/4 p1, 0x3

    if-ne p3, p1, :cond_4

    const p1, 0xf7ad

    goto :goto_0

    :cond_4
    if-lt p4, p2, :cond_5

    const p1, 0xf7d1

    goto :goto_0

    :cond_5
    const p1, 0xf7bf

    goto :goto_0

    :goto_1
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v4, 0x0

    move v3, p4

    invoke-virtual/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->execute(IIIII)V

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_6
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Native text reference"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
