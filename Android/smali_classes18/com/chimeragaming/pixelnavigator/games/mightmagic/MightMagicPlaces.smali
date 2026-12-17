.class public final Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces;
.super Ljava/lang/Object;
.source "MightMagicPlaces.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;
    }
.end annotation


# static fields
.field static final SCRIPT_BANK:[I

.field static final SOURCE:[Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;


# direct methods
.method static constructor <clinit>()V
    .locals 18

    .line 10
    const/16 v0, 0x1f

    new-array v0, v0, [Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;

    new-instance v9, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;

    const-string v7, "HOUSE"

    const-string v8, "HS"

    const/4 v2, 0x1

    const/4 v3, 0x4

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/16 v6, 0x84

    move-object v1, v9

    invoke-direct/range {v1 .. v8}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;-><init>(IIIIILjava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x0

    aput-object v9, v0, v1

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;

    const-string v16, "INN"

    const-string v17, "IN"

    const/4 v11, 0x1

    const/16 v12, 0x8

    const/4 v13, 0x3

    const/4 v14, 0x2

    const/16 v15, 0x80

    move-object v10, v1

    invoke-direct/range {v10 .. v17}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;-><init>(IIIIILjava/lang/String;Ljava/lang/String;)V

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;

    const-string v9, "BLACKSMITH"

    const-string v10, "BS"

    const/4 v5, 0x6

    const/4 v6, 0x5

    const/4 v7, 0x3

    const/16 v8, 0x81

    move-object v3, v1

    invoke-direct/range {v3 .. v10}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;-><init>(IIIIILjava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x2

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;

    const-string v9, "MARKET"

    const-string v10, "MK"

    const/16 v5, 0xa

    const/4 v7, 0x1

    const/16 v8, 0x82

    move-object v3, v1

    invoke-direct/range {v3 .. v10}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;-><init>(IIIIILjava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x3

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;

    const-string v9, "TRAINING"

    const-string v10, "TR"

    const/16 v5, 0xd

    const/16 v6, 0xb

    const/4 v7, 0x0

    const/16 v8, 0x85

    move-object v3, v1

    invoke-direct/range {v3 .. v10}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;-><init>(IIIIILjava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x4

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;

    const-string v9, "GUILD"

    const-string v10, "GL"

    const/4 v5, 0x2

    const/16 v6, 0xd

    const/4 v7, 0x1

    const/16 v8, 0x8c

    move-object v3, v1

    invoke-direct/range {v3 .. v10}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;-><init>(IIIIILjava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x5

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;

    const-string v9, "TAVERN"

    const-string v10, "TV"

    const/16 v5, 0xb

    const/16 v6, 0xe

    const/16 v8, 0x83

    move-object v3, v1

    invoke-direct/range {v3 .. v10}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;-><init>(IIIIILjava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x6

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;

    const-string v9, "TAVERN"

    const-string v10, "TV"

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x6

    const/4 v7, 0x3

    move-object v3, v1

    invoke-direct/range {v3 .. v10}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;-><init>(IIIIILjava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x7

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;

    const-string v9, "HOUSE"

    const-string v10, "HS"

    const/16 v5, 0xe

    const/4 v7, 0x1

    const/16 v8, 0x84

    move-object v3, v1

    invoke-direct/range {v3 .. v10}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;-><init>(IIIIILjava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x8

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;

    const-string v9, "MARKET"

    const-string v10, "MK"

    const/4 v5, 0x2

    const/16 v6, 0xb

    const/16 v8, 0x82

    move-object v3, v1

    invoke-direct/range {v3 .. v10}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;-><init>(IIIIILjava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x9

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;

    const-string v9, "INN"

    const-string v10, "IN"

    const/4 v5, 0x3

    const/16 v6, 0xc

    const/16 v8, 0x80

    move-object v3, v1

    invoke-direct/range {v3 .. v10}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;-><init>(IIIIILjava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0xa

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;

    const-string v9, "TRAINING"

    const-string v10, "TR"

    const/4 v5, 0x6

    const/16 v6, 0xd

    const/4 v7, 0x2

    const/16 v8, 0x85

    move-object v3, v1

    invoke-direct/range {v3 .. v10}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;-><init>(IIIIILjava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0xb

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;

    const-string v9, "BLACKSMITH"

    const-string v10, "BS"

    const/16 v5, 0xc

    const/16 v8, 0x81

    move-object v3, v1

    invoke-direct/range {v3 .. v10}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;-><init>(IIIIILjava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0xc

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;

    const-string v9, "TAVERN"

    const-string v10, "TV"

    const/4 v4, 0x3

    const/16 v5, 0x8

    const/4 v6, 0x5

    const/4 v7, 0x1

    const/16 v8, 0x83

    move-object v3, v1

    invoke-direct/range {v3 .. v10}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;-><init>(IIIIILjava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0xd

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;

    const-string v9, "HOUSE"

    const-string v10, "HS"

    const/16 v6, 0xb

    const/4 v7, 0x2

    const/16 v8, 0x84

    move-object v3, v1

    invoke-direct/range {v3 .. v10}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;-><init>(IIIIILjava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0xe

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;

    const-string v9, "TRAINING"

    const-string v10, "TR"

    const/16 v5, 0xa

    const/16 v8, 0x85

    move-object v3, v1

    invoke-direct/range {v3 .. v10}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;-><init>(IIIIILjava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0xf

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;

    const-string v9, "BLACKSMITH"

    const-string v10, "BS"

    const/16 v5, 0xc

    const/16 v6, 0xc

    const/4 v7, 0x1

    const/16 v8, 0x81

    move-object v3, v1

    invoke-direct/range {v3 .. v10}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;-><init>(IIIIILjava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x10

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;

    const-string v9, "INN"

    const-string v10, "IN"

    const/16 v5, 0xe

    const/16 v6, 0xd

    const/16 v8, 0x80

    move-object v3, v1

    invoke-direct/range {v3 .. v10}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;-><init>(IIIIILjava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x11

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;

    const-string v9, "MARKET"

    const-string v10, "MK"

    const/16 v5, 0xc

    const/16 v6, 0xe

    const/16 v8, 0x82

    move-object v3, v1

    invoke-direct/range {v3 .. v10}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;-><init>(IIIIILjava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x12

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;

    const-string v9, "TRAINING"

    const-string v10, "TR"

    const/4 v4, 0x4

    const/16 v5, 0xb

    const/4 v6, 0x2

    const/4 v7, 0x3

    const/16 v8, 0x85

    move-object v3, v1

    invoke-direct/range {v3 .. v10}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;-><init>(IIIIILjava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x13

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;

    const-string v9, "BLACKSMITH"

    const-string v10, "BS"

    const/4 v6, 0x4

    const/16 v8, 0x81

    move-object v3, v1

    invoke-direct/range {v3 .. v10}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;-><init>(IIIIILjava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x14

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;

    const-string v9, "TAVERN"

    const-string v10, "TV"

    const/4 v6, 0x6

    const/16 v8, 0x83

    move-object v3, v1

    invoke-direct/range {v3 .. v10}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;-><init>(IIIIILjava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x15

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;

    const-string v9, "INN"

    const-string v10, "IN"

    const/16 v6, 0x8

    const/16 v8, 0x80

    move-object v3, v1

    invoke-direct/range {v3 .. v10}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;-><init>(IIIIILjava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x16

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;

    const-string v9, "MARKET"

    const-string v10, "MK"

    const/16 v6, 0xa

    const/16 v8, 0x82

    move-object v3, v1

    invoke-direct/range {v3 .. v10}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;-><init>(IIIIILjava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x17

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;

    const-string v9, "HOUSE"

    const-string v10, "HS"

    const/16 v6, 0xc

    const/16 v8, 0x84

    move-object v3, v1

    invoke-direct/range {v3 .. v10}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;-><init>(IIIIILjava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x18

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;

    const-string v9, "INN"

    const-string v10, "IN"

    const/4 v4, 0x5

    const/4 v5, 0x4

    const/4 v6, 0x4

    const/4 v7, 0x2

    const/16 v8, 0x80

    move-object v3, v1

    invoke-direct/range {v3 .. v10}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;-><init>(IIIIILjava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x19

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;

    const-string v9, "MARKET"

    const-string v10, "MK"

    const/4 v5, 0x6

    const/4 v6, 0x5

    const/16 v8, 0x82

    move-object v3, v1

    invoke-direct/range {v3 .. v10}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;-><init>(IIIIILjava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x1a

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;

    const-string v9, "HOUSE"

    const-string v10, "HS"

    const/16 v5, 0xb

    const/16 v8, 0x84

    move-object v3, v1

    invoke-direct/range {v3 .. v10}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;-><init>(IIIIILjava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x1b

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;

    const-string v9, "BLACKSMITH"

    const-string v10, "BS"

    const/4 v5, 0x3

    const/16 v6, 0x9

    const/4 v7, 0x0

    const/16 v8, 0x81

    move-object v3, v1

    invoke-direct/range {v3 .. v10}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;-><init>(IIIIILjava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x1c

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;

    const-string v9, "TAVERN"

    const-string v10, "TV"

    const/4 v5, 0x5

    const/16 v8, 0x83

    move-object v3, v1

    invoke-direct/range {v3 .. v10}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;-><init>(IIIIILjava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x1d

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;

    const-string v9, "TRAINING"

    const-string v10, "TR"

    const/16 v5, 0xb

    const/16 v8, 0x85

    move-object v3, v1

    invoke-direct/range {v3 .. v10}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;-><init>(IIIIILjava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x1e

    aput-object v1, v0, v2

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces;->SOURCE:[Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;

    .line 41
    const/16 v0, 0x37

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces;->SCRIPT_BANK:[I

    return-void

    nop

    :array_0
    .array-data 4
        0xa
        0x0
        0x0
        0x0
        0x0
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x2
        0x2
        0x2
        0x2
        0x2
        0x2
        0x2
        0x3
        0x3
        0x3
        0x3
        0x3
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x8
        0x6
        0x6
        0x6
        0x6
        0x6
        0x7
        0x3
        0x7
        0x7
        0x7
        0x8
        0x8
        0x8
        0x8
        0x8
        0x9
        0x9
        0x9
        0x9
        0x9
        0x4
        0xa
        0xa
        0xa
        0xa
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static at(III)Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;
    .locals 5

    .line 44
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces;->SOURCE:[Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    iget v4, v3, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;->level:I

    if-ne v4, p0, :cond_0

    iget v4, v3, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;->x:I

    if-ne v4, p1, :cond_0

    iget v4, v3, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;->y:I

    if-ne v4, p2, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static count(I)I
    .locals 5

    .line 43
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces;->SOURCE:[Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v4, v0, v2

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;->level:I

    if-ne v4, p0, :cond_0

    add-int/lit8 v3, v3, 0x1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v3
.end method

.method public static scriptBank(I)I
    .locals 1

    .line 42
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces;->SCRIPT_BANK:[I

    add-int/lit8 p0, p0, -0x1

    aget p0, v0, p0

    return p0
.end method
