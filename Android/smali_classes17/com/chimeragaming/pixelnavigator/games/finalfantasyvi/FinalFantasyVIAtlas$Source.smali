.class final Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Source;
.super Ljava/lang/Object;
.source "FinalFantasyVIAtlas.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Source"
.end annotation


# instance fields
.field backdrop:I

.field effects:[I

.field geometry:[B

.field final layer3:[B

.field final planes:[Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Plane;

.field previous:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Rendered;

.field previousPixels:[[I

.field final tiles:[[I


# direct methods
.method constructor <init>([B)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 199
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 197
    const/4 v0, 0x2

    new-array v1, v0, [I

    const/4 v2, 0x1

    const/16 v3, 0x400

    aput v3, v1, v2

    const/4 v4, 0x0

    aput v0, v1, v4

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v5, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[I

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Source;->tiles:[[I

    const/16 v1, 0x40

    new-array v5, v1, [B

    iput-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Source;->layer3:[B

    .line 198
    const/4 v5, 0x4

    new-array v6, v5, [Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Plane;

    iput-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Source;->planes:[Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Plane;

    .line 200
    array-length v6, p1

    const/16 v7, 0x1048

    if-ne v6, v7, :cond_2

    aget-byte v6, p1, v4

    const/16 v7, 0x46

    if-ne v6, v7, :cond_2

    aget-byte v2, p1, v2

    const/16 v6, 0x36

    if-ne v2, v6, :cond_2

    aget-byte v2, p1, v0

    const/16 v6, 0x42

    if-ne v2, v6, :cond_2

    const/4 v2, 0x3

    aget-byte v2, p1, v2

    const/16 v6, 0x47

    if-ne v2, v6, :cond_2

    invoke-static {p1, v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->word([BI)J

    move-result-wide v5

    const-wide/16 v7, 0x1

    cmp-long v2, v5, v7

    if-nez v2, :cond_2

    .line 201
    const/16 v2, 0x8

    move v5, v4

    :goto_0
    if-ge v5, v0, :cond_1

    move v6, v4

    :goto_1
    if-ge v6, v3, :cond_0

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Source;->tiles:[[I

    aget-object v7, v7, v5

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result v8

    aput v8, v7, v6

    add-int/lit8 v2, v2, 0x2

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Source;->layer3:[B

    invoke-static {p1, v2, v0, v4, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 202
    return-void

    .line 200
    :cond_2
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Invalid native background source"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method word(I[[B[I[III)I
    .locals 2

    .line 204
    aget v0, p3, p1

    mul-int/lit8 v0, v0, 0x10

    invoke-static {p5, v0}, Ljava/lang/Math;->floorMod(II)I

    move-result p5

    aget p4, p4, p1

    mul-int/lit8 p4, p4, 0x10

    invoke-static {p6, p4}, Ljava/lang/Math;->floorMod(II)I

    move-result p4

    aget-object p2, p2, p1

    ushr-int/lit8 p6, p5, 0x4

    ushr-int/lit8 v0, p4, 0x4

    aget p3, p3, p1

    mul-int/2addr v0, p3

    add-int/2addr p6, v0

    aget-byte p2, p2, p6

    and-int/lit16 p2, p2, 0xff

    ushr-int/lit8 p3, p5, 0x3

    const/4 p5, 0x1

    and-int/2addr p3, p5

    ushr-int/lit8 p4, p4, 0x3

    and-int/2addr p4, p5

    .line 205
    const/4 p6, 0x2

    if-ge p1, p6, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Source;->tiles:[[I

    aget-object p1, v0, p1

    and-int/lit16 v0, p2, 0xf0

    shl-int/lit8 p6, v0, 0x2

    and-int/lit8 p2, p2, 0xf

    shl-int/2addr p2, p5

    or-int/2addr p2, p6

    or-int/2addr p2, p3

    shl-int/lit8 p3, p4, 0x5

    or-int/2addr p2, p3

    aget p1, p1, p2

    return p1

    .line 206
    :cond_0
    and-int/lit8 p1, p2, 0x3f

    shl-int/lit8 v0, p1, 0x2

    and-int/lit16 p2, p2, 0xc0

    ushr-int/lit8 p2, p2, 0x4

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Source;->layer3:[B

    aget-byte p1, v1, p1

    and-int/lit8 p1, p1, 0x70

    or-int/2addr p1, p2

    shl-int/lit8 p1, p1, 0x8

    or-int/2addr p1, v0

    and-int/lit16 p2, p1, 0x400

    const/4 v0, 0x0

    if-eqz p2, :cond_1

    goto :goto_0

    :cond_1
    move p5, v0

    :goto_0
    and-int/lit16 p2, p1, 0x800

    if-eqz p2, :cond_2

    move v0, p6

    :cond_2
    or-int p2, p5, v0

    .line 207
    mul-int/2addr p4, p6

    add-int/2addr p3, p4

    xor-int/2addr p2, p3

    add-int/2addr p1, p2

    return p1
.end method
