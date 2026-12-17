.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Guide;
.super Ljava/lang/Object;
.source "Bof3Guide.java"


# static fields
.field private static final LEVELS:[[I


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 5
    const/4 v0, 0x2

    new-array v1, v0, [I

    const/4 v2, 0x1

    aput v0, v1, v2

    const/4 v0, 0x0

    const/16 v3, 0xc8

    aput v3, v1, v0

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v0, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[I

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Guide;->LEVELS:[[I

    .line 7
    const/16 v0, 0xa

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    const/4 v3, 0x3

    invoke-static {v2, v3, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Guide;->set(II[I)V

    .line 8
    const/16 v1, 0x60

    const/16 v2, 0x16

    const/16 v3, 0x17

    filled-new-array {v2, v3, v1}, [I

    move-result-object v1

    const/4 v2, 0x4

    const/4 v4, 0x7

    invoke-static {v2, v4, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Guide;->set(II[I)V

    .line 9
    const/16 v1, 0xd

    new-array v2, v1, [I

    fill-array-data v2, :array_1

    invoke-static {v4, v0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Guide;->set(II[I)V

    .line 10
    const/16 v2, 0xb

    new-array v4, v2, [I

    fill-array-data v4, :array_2

    const/16 v5, 0x8

    invoke-static {v5, v2, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Guide;->set(II[I)V

    .line 11
    const/16 v4, 0x9

    new-array v4, v4, [I

    fill-array-data v4, :array_3

    invoke-static {v0, v1, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Guide;->set(II[I)V

    .line 12
    const/4 v4, 0x6

    new-array v4, v4, [I

    fill-array-data v4, :array_4

    const/16 v5, 0xc

    const/16 v6, 0xf

    invoke-static {v5, v6, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Guide;->set(II[I)V

    .line 13
    const/16 v4, 0x1b

    new-array v4, v4, [I

    fill-array-data v4, :array_5

    const/16 v7, 0x12

    invoke-static {v6, v7, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Guide;->set(II[I)V

    .line 14
    new-array v1, v1, [I

    fill-array-data v1, :array_6

    const/16 v4, 0x14

    invoke-static {v4, v3, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Guide;->set(II[I)V

    .line 15
    new-array v0, v0, [I

    fill-array-data v0, :array_7

    const/16 v1, 0x1a

    invoke-static {v3, v1, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Guide;->set(II[I)V

    .line 16
    new-array v0, v5, [I

    fill-array-data v0, :array_8

    const/16 v3, 0x1d

    invoke-static {v1, v3, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Guide;->set(II[I)V

    .line 17
    new-array v0, v2, [I

    fill-array-data v0, :array_9

    const/16 v1, 0x20

    invoke-static {v3, v1, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Guide;->set(II[I)V

    .line 18
    const/16 v0, 0x15

    new-array v0, v0, [I

    fill-array-data v0, :array_a

    const/16 v1, 0x21

    const/16 v2, 0x26

    invoke-static {v1, v2, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Guide;->set(II[I)V

    .line 19
    const/16 v0, 0xae

    const/16 v1, 0xc6

    filled-new-array {v0, v1}, [I

    move-result-object v0

    const/16 v1, 0x2a

    invoke-static {v2, v1, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Guide;->set(II[I)V

    .line 20
    return-void

    :array_0
    .array-data 4
        0x7
        0x8
        0x9
        0xa
        0xe
        0x11
        0x13
        0x18
        0x1d
        0x21
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3
        0x5
        0x6
        0xd
        0xf
        0x10
        0x12
        0x14
        0x1a
        0x1b
        0x1c
        0x5f
    .end array-data

    :array_2
    .array-data 4
        0xb
        0xc
        0x25
        0x26
        0x27
        0x29
        0x2d
        0x32
        0x33
        0x38
        0x63
    .end array-data

    :array_3
    .array-data 4
        0x28
        0x2a
        0x2c
        0x30
        0x36
        0x3f
        0x40
        0x41
        0x44
    .end array-data

    :array_4
    .array-data 4
        0x31
        0x34
        0x4e
        0x4f
        0x50
        0x51
    .end array-data

    :array_5
    .array-data 4
        0x2e
        0x39
        0x3a
        0x43
        0x45
        0x46
        0x47
        0x48
        0x49
        0x4a
        0x4c
        0x4d
        0x52
        0x53
        0x54
        0x55
        0x57
        0x58
        0x5b
        0x5c
        0x5e
        0x61
        0x62
        0x64
        0x66
        0x67
        0xaf
    .end array-data

    :array_6
    .array-data 4
        0x1
        0x2
        0x15
        0x20
        0x23
        0x2b
        0x6c
        0x6d
        0x6e
        0x73
        0x75
        0x76
        0x77
    .end array-data

    :array_7
    .array-data 4
        0x4b
        0x68
        0x69
        0x6a
        0x6b
        0x78
        0x79
        0x7f
        0x80
        0x85
    .end array-data

    :array_8
    .array-data 4
        0x56
        0x82
        0x83
        0x84
        0x86
        0x87
        0x88
        0x89
        0x8a
        0x8b
        0x8c
        0xbc
    .end array-data

    :array_9
    .array-data 4
        0x7e
        0x8f
        0x90
        0x91
        0x92
        0x96
        0x97
        0x98
        0x9b
        0xbd
        0xc4
    .end array-data

    :array_a
    .array-data 4
        0x93
        0x94
        0x95
        0x9d
        0x9e
        0x9f
        0xa0
        0xa1
        0xa2
        0xa3
        0xa4
        0xa5
        0xa6
        0xa7
        0xa8
        0xa9
        0xaa
        0xab
        0xac
        0xad
        0xc5
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static arena(I)I
    .locals 1

    .line 32
    const/16 v0, 0x14

    sparse-switch p0, :sswitch_data_0

    .line 33
    return p0

    :sswitch_0
    const/16 p0, 0x7d

    return p0

    :sswitch_1
    const/16 p0, 0x7c

    return p0

    :sswitch_2
    return v0

    :sswitch_3
    const/16 p0, 0x6e

    return p0

    :sswitch_4
    const/16 p0, 0x49

    return p0

    :sswitch_5
    const/16 p0, 0x48

    return p0

    .line 32
    :sswitch_6
    const/16 p0, 0x40

    return p0

    :sswitch_7
    const/16 p0, 0x3f

    return p0

    :sswitch_8
    const/16 p0, 0x1d

    return p0

    :sswitch_9
    return v0

    :sswitch_data_0
    .sparse-switch
        0x10 -> :sswitch_9
        0x21 -> :sswitch_8
        0x2d -> :sswitch_7
        0x41 -> :sswitch_6
        0x57 -> :sswitch_5
        0x58 -> :sswitch_4
        0x73 -> :sswitch_3
        0x79 -> :sswitch_2
        0x97 -> :sswitch_1
        0x98 -> :sswitch_0
    .end sparse-switch
.end method

.method public static label(I)Ljava/lang/String;
    .locals 4

    .line 24
    if-ltz p0, :cond_3

    const/16 v0, 0xc8

    if-ge p0, v0, :cond_3

    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Guide;->LEVELS:[[I

    aget-object v0, v0, p0

    const/4 v1, 0x0

    aget v0, v0, v1

    if-nez v0, :cond_0

    goto :goto_0

    .line 25
    :cond_0
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Guide;->LEVELS:[[I

    aget-object v0, v0, p0

    .line 26
    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState;->frame:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;

    .line 27
    if-eqz v2, :cond_2

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->phase:I

    const/16 v3, 0x8

    if-lt v2, v3, :cond_2

    if-eqz p0, :cond_1

    const/4 v2, 0x3

    if-eq p0, v2, :cond_1

    const/4 v2, 0x5

    if-eq p0, v2, :cond_1

    const/4 v2, 0x6

    if-eq p0, v2, :cond_1

    const/16 v2, 0xd

    if-eq p0, v2, :cond_1

    const/16 v2, 0xf

    if-eq p0, v2, :cond_1

    const/16 v2, 0x10

    if-eq p0, v2, :cond_1

    const/16 v2, 0x12

    if-eq p0, v2, :cond_1

    const/16 v2, 0x31

    if-ne p0, v2, :cond_2

    .line 28
    :cond_1
    const-string p0, "SUGGESTED LEVEL 20-23"

    return-object p0

    .line 29
    :cond_2
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SUGGESTED LEVEL "

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    aget v1, v0, v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "-"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/4 v1, 0x1

    aget v0, v0, v1

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 24
    :cond_3
    :goto_0
    const-string p0, "SUGGESTED LEVEL --"

    return-object p0
.end method

.method private static varargs set(II[I)V
    .locals 5

    .line 22
    array-length v0, p2

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_0

    aget v3, p2, v2

    sget-object v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Guide;->LEVELS:[[I

    aget-object v4, v4, v3

    aput p0, v4, v1

    sget-object v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Guide;->LEVELS:[[I

    aget-object v3, v4, v3

    const/4 v4, 0x1

    aput p1, v3, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
