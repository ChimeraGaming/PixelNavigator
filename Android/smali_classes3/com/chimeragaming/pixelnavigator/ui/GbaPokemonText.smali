.class public final Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonText;
.super Ljava/lang/Object;
.source "GbaPokemonText.java"


# static fields
.field private static final CHARS:[C


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 5
    const/16 v0, 0x100

    new-array v0, v0, [C

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonText;->CHARS:[C

    .line 7
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonText;->CHARS:[C

    const/16 v1, 0x20

    const/4 v2, 0x0

    aput-char v1, v0, v2

    .line 8
    nop

    .line 9
    move v0, v2

    :goto_0
    const-string v1, "\u00c0\u00c1\u00c2\u00c7\u00c8\u00c9\u00ca\u00cb\u00cc"

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v0, v3, :cond_0

    sget-object v3, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonText;->CHARS:[C

    add-int/lit8 v4, v0, 0x1

    invoke-virtual {v1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    aput-char v0, v3, v4

    move v0, v4

    goto :goto_0

    .line 10
    :cond_0
    const/16 v0, 0x2b

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    .line 12
    nop

    .line 13
    move v3, v2

    :goto_1
    if-ge v3, v0, :cond_1

    sget-object v4, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonText;->CHARS:[C

    aget v5, v1, v3

    const-string v6, "\u00ce\u00cf\u00d2\u00d3\u00d4\u0152\u00d9\u00da\u00db\u00d1\u00df\u00e0\u00e1\u00e7\u00e8\u00e9\u00ea\u00eb\u00ec\u00ee\u00ef\u00f2\u00f3\u00f4\u0153\u00f9\u00fa\u00fb\u00f1\u00ba\u00aa&+=;\u00bf\u00a1\u00cd%()\u00e2\u00ed"

    invoke-virtual {v6, v3}, Ljava/lang/String;->charAt(I)C

    move-result v6

    aput-char v6, v4, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 14
    :cond_1
    nop

    .line 15
    move v0, v2

    :goto_2
    const-string v1, "!?.-\u00b7\u2026\u201c\u201d\u2018\'\u2642\u2640\u00a5,\u00d7/"

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v0, v3, :cond_2

    sget-object v3, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonText;->CHARS:[C

    add-int/lit16 v4, v0, 0xab

    invoke-virtual {v1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    aput-char v1, v3, v4

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 16
    :cond_2
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonText;->CHARS:[C

    const/16 v1, 0xad

    const/16 v3, 0x2e

    aput-char v3, v0, v1

    .line 17
    move v0, v2

    :goto_3
    const/16 v1, 0xa

    if-ge v0, v1, :cond_3

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonText;->CHARS:[C

    add-int/lit16 v3, v0, 0xa1

    add-int/lit8 v4, v0, 0x30

    int-to-char v4, v4

    aput-char v4, v1, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 18
    :cond_3
    move v0, v2

    :goto_4
    const/16 v1, 0x1a

    if-ge v0, v1, :cond_4

    .line 19
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonText;->CHARS:[C

    add-int/lit16 v3, v0, 0xbb

    add-int/lit8 v4, v0, 0x41

    int-to-char v4, v4

    aput-char v4, v1, v3

    .line 20
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonText;->CHARS:[C

    add-int/lit16 v3, v0, 0xd5

    add-int/lit8 v4, v0, 0x61

    int-to-char v4, v4

    aput-char v4, v1, v3

    .line 18
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 22
    :cond_4
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonText;->CHARS:[C

    const/16 v1, 0xf0

    const/16 v3, 0x3a

    aput-char v3, v0, v1

    .line 23
    nop

    .line 24
    nop

    :goto_5
    const-string v0, "\u00c4\u00d6\u00dc\u00e4\u00f6\u00fc"

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v2, v1, :cond_5

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonText;->CHARS:[C

    add-int/lit16 v3, v2, 0xf1

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    aput-char v0, v1, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    .line 25
    :cond_5
    return-void

    nop

    :array_0
    .array-data 4
        0xb
        0xc
        0xd
        0xe
        0xf
        0x10
        0x11
        0x12
        0x13
        0x14
        0x15
        0x16
        0x17
        0x19
        0x1a
        0x1b
        0x1c
        0x1d
        0x1e
        0x20
        0x21
        0x22
        0x23
        0x24
        0x25
        0x26
        0x27
        0x28
        0x29
        0x2a
        0x2b
        0x2d
        0x2e
        0x35
        0x36
        0x51
        0x52
        0x5a
        0x5b
        0x5c
        0x5d
        0x68
        0x6f
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static encode(Ljava/lang/String;I)[B
    .locals 6

    .line 48
    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-gt v0, p1, :cond_4

    .line 49
    new-array p1, p1, [B

    .line 50
    const/4 v0, -0x1

    invoke-static {p1, v0}, Ljava/util/Arrays;->fill([BB)V

    .line 51
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_3

    .line 52
    nop

    .line 53
    move v3, v1

    :goto_1
    sget-object v4, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonText;->CHARS:[C

    array-length v4, v4

    if-ge v3, v4, :cond_1

    sget-object v4, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonText;->CHARS:[C

    aget-char v4, v4, v3

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-ne v4, v5, :cond_0

    goto :goto_2

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    move v3, v0

    .line 54
    :goto_2
    if-ltz v3, :cond_2

    .line 55
    int-to-byte v3, v3

    aput-byte v3, p1, v2

    .line 51
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 54
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "That character is not in Crown\'s keyboard."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 57
    :cond_3
    return-object p1

    .line 48
    :cond_4
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Choose a name of up to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " characters."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static nickname([B)Ljava/lang/String;
    .locals 2

    .line 30
    if-eqz p0, :cond_1

    array-length v0, p0

    const/16 v1, 0x12

    if-ge v0, v1, :cond_0

    goto :goto_0

    .line 31
    :cond_0
    const/16 v0, 0x8

    const/16 v1, 0xa

    invoke-static {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonText;->text([BII)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 30
    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static text([BII)Ljava/lang/String;
    .locals 4

    .line 35
    const/4 v0, 0x0

    if-eqz p0, :cond_5

    if-ltz p1, :cond_5

    if-ltz p2, :cond_5

    add-int v1, p1, p2

    array-length v2, p0

    if-le v1, v2, :cond_0

    goto :goto_3

    .line 36
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, p2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 37
    nop

    :goto_0
    if-ge p1, v1, :cond_3

    .line 38
    aget-byte p2, p0, p1

    const/16 v3, 0xff

    and-int/2addr p2, v3

    .line 39
    if-ne p2, v3, :cond_1

    goto :goto_1

    .line 40
    :cond_1
    sget-object v3, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonText;->CHARS:[C

    aget-char p2, v3, p2

    .line 41
    if-nez p2, :cond_2

    return-object v0

    .line 42
    :cond_2
    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 37
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 44
    :cond_3
    :goto_1
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 45
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_4

    goto :goto_2

    :cond_4
    move-object v0, p0

    :goto_2
    return-object v0

    .line 35
    :cond_5
    :goto_3
    return-object v0
.end method
