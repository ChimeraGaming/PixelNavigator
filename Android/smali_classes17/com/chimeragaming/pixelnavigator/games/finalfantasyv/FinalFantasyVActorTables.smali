.class final Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;
.super Ljava/lang/Object;
.source "FinalFantasyVActorGraphics.java"


# static fields
.field private static final REQUIRED:[[I


# instance fields
.field private final data:[[B


# direct methods
.method static constructor <clinit>()V
    .locals 13

    .line 118
    const v0, 0x11dee6

    const/16 v1, 0x30

    filled-new-array {v0, v1}, [I

    move-result-object v2

    const v0, 0x129758

    const/16 v1, 0x88c

    filled-new-array {v0, v1}, [I

    move-result-object v3

    const v0, 0x12a018

    filled-new-array {v0, v1}, [I

    move-result-object v4

    const v0, 0x125800

    const/16 v1, 0x500

    filled-new-array {v0, v1}, [I

    move-result-object v5

    const v0, 0x128fd8

    const/16 v1, 0x37

    filled-new-array {v0, v1}, [I

    move-result-object v6

    const v0, 0x12900f

    const/4 v1, 0x4

    filled-new-array {v0, v1}, [I

    move-result-object v7

    const v0, 0x129013

    const/16 v8, 0x40

    filled-new-array {v0, v8}, [I

    move-result-object v8

    const v0, 0x125d80

    const/16 v9, 0x1e0

    filled-new-array {v0, v9}, [I

    move-result-object v9

    const v0, 0x125f60

    const/16 v10, 0x20

    filled-new-array {v0, v10}, [I

    move-result-object v10

    const v0, 0x125f74

    const/16 v11, 0x8

    filled-new-array {v0, v11}, [I

    move-result-object v11

    const v0, 0x129336

    filled-new-array {v0, v1}, [I

    move-result-object v12

    filled-new-array/range {v2 .. v12}, [[I

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;->REQUIRED:[[I

    return-void
.end method

.method constructor <init>([B)V
    .locals 8

    .line 120
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 119
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;->REQUIRED:[[I

    array-length v0, v0

    new-array v0, v0, [[B

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;->data:[[B

    .line 121
    if-eqz p1, :cond_8

    array-length v0, p1

    const/16 v1, 0x1933

    if-ne v0, v1, :cond_8

    const/4 v0, 0x0

    aget-byte v1, p1, v0

    const/16 v2, 0x46

    if-ne v1, v2, :cond_8

    const/4 v1, 0x1

    aget-byte v3, p1, v1

    if-ne v3, v2, :cond_8

    const/4 v2, 0x2

    aget-byte v2, p1, v2

    const/16 v3, 0x35

    if-ne v2, v3, :cond_8

    const/4 v2, 0x3

    aget-byte v2, p1, v2

    const/16 v3, 0x41

    if-ne v2, v3, :cond_8

    const/4 v2, 0x4

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;->read([BI)I

    move-result v2

    if-ne v2, v1, :cond_8

    const/16 v2, 0x8

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;->read([BI)I

    move-result v2

    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;->REQUIRED:[[I

    array-length v3, v3

    if-ne v2, v3, :cond_8

    .line 122
    nop

    .line 123
    const/16 v2, 0xc

    move v3, v0

    :goto_0
    sget-object v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;->REQUIRED:[[I

    array-length v4, v4

    if-ge v3, v4, :cond_2

    .line 124
    add-int/lit8 v4, v2, 0x8

    array-length v5, p1

    if-gt v4, v5, :cond_1

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;->read([BI)I

    move-result v5

    add-int/lit8 v2, v2, 0x4

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;->read([BI)I

    move-result v2

    .line 125
    sget-object v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;->REQUIRED:[[I

    aget-object v6, v6, v3

    aget v6, v6, v0

    if-ne v5, v6, :cond_0

    sget-object v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;->REQUIRED:[[I

    aget-object v5, v5, v3

    aget v5, v5, v1

    if-ne v2, v5, :cond_0

    array-length v5, p1

    sub-int/2addr v5, v4

    if-gt v2, v5, :cond_0

    .line 126
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;->data:[[B

    add-int/2addr v2, v4

    invoke-static {p1, v4, v2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v4

    aput-object v4, v5, v3

    .line 123
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 125
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Invalid actor table range"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 124
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Truncated actor tables"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 128
    :cond_2
    array-length p1, p1

    if-ne v2, p1, :cond_7

    .line 129
    move p1, v0

    :goto_1
    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;->REQUIRED:[[I

    array-length v2, v2

    if-ge p1, v2, :cond_6

    move v2, v0

    :goto_2
    if-ge v2, p1, :cond_5

    .line 130
    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;->REQUIRED:[[I

    aget-object v3, v3, p1

    aget v3, v3, v0

    sget-object v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;->REQUIRED:[[I

    aget-object v4, v4, v2

    aget v4, v4, v0

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    sget-object v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;->REQUIRED:[[I

    aget-object v4, v4, p1

    aget v4, v4, v0

    sget-object v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;->REQUIRED:[[I

    aget-object v5, v5, p1

    aget v5, v5, v1

    add-int/2addr v4, v5

    sget-object v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;->REQUIRED:[[I

    aget-object v5, v5, v2

    aget v5, v5, v0

    sget-object v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;->REQUIRED:[[I

    aget-object v6, v6, v2

    aget v6, v6, v1

    add-int/2addr v5, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 131
    nop

    :goto_3
    if-ge v3, v4, :cond_4

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;->data:[[B

    aget-object v5, v5, p1

    sget-object v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;->REQUIRED:[[I

    aget-object v6, v6, p1

    aget v6, v6, v0

    sub-int v6, v3, v6

    aget-byte v5, v5, v6

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;->data:[[B

    aget-object v6, v6, v2

    sget-object v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;->REQUIRED:[[I

    aget-object v7, v7, v2

    aget v7, v7, v0

    sub-int v7, v3, v7

    aget-byte v6, v6, v7

    if-ne v5, v6, :cond_3

    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Inconsistent actor table overlap"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 129
    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_5
    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    .line 133
    :cond_6
    return-void

    .line 128
    :cond_7
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Invalid actor table size"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 121
    :cond_8
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Invalid actor tables"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static read([BI)I
    .locals 2

    .line 137
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    add-int/lit8 v1, p1, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x18

    or-int/2addr p0, v0

    return p0
.end method


# virtual methods
.method byteAt(I)I
    .locals 4

    .line 134
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;->REQUIRED:[[I

    array-length v2, v2

    if-ge v1, v2, :cond_1

    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;->REQUIRED:[[I

    aget-object v2, v2, v1

    aget v2, v2, v0

    if-lt p1, v2, :cond_0

    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;->REQUIRED:[[I

    aget-object v2, v2, v1

    aget v2, v2, v0

    sub-int v2, p1, v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;->data:[[B

    aget-object v3, v3, v1

    array-length v3, v3

    if-ge v2, v3, :cond_0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;->data:[[B

    aget-object v2, v2, v1

    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;->REQUIRED:[[I

    aget-object v1, v3, v1

    aget v0, v1, v0

    sub-int/2addr p1, v0

    aget-byte p1, v2, p1

    and-int/lit16 p1, p1, 0xff

    return p1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Missing actor table byte"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method half(I)I
    .locals 1

    .line 135
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;->byteAt(I)I

    move-result v0

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;->byteAt(I)I

    move-result p1

    shl-int/lit8 p1, p1, 0x8

    or-int/2addr p1, v0

    return p1
.end method

.method word(I)I
    .locals 1

    .line 136
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;->half(I)I

    move-result v0

    add-int/lit8 p1, p1, 0x2

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;->half(I)I

    move-result p1

    shl-int/lit8 p1, p1, 0x10

    or-int/2addr p1, v0

    return p1
.end method
