.class public final Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;
.super Ljava/lang/Object;
.source "FinalFantasyIIIAtlas.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;,
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$Chest;
    }
.end annotation


# static fields
.field private static final COLORS:[I

.field public static final ROOT:Ljava/lang/String; = "games/final_fantasy_iii_nes/"


# instance fields
.field private final context:Landroid/content/Context;

.field private current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;

.field private final files:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "[B>;"
        }
    .end annotation
.end field

.field private final maps:[Lorg/json/JSONObject;

.field private previousDynamic:[B

.field private previousFlags:[B

.field private previousGraphics:[B

.field private previousPalette:[B

.field private final worldOneMaps:[Lorg/json/JSONObject;

.field private final worlds:[Lorg/json/JSONObject;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 32
    const/16 v0, 0x40

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->COLORS:[I

    return-void

    :array_0
    .array-data 4
        0x666666
        0x2a88
        0x1412a7
        0x3b00a4
        0x5c007e
        0x6e0040
        0x6c0600
        0x561d00
        0x333500
        0xb4800
        0x5200
        0x4f08
        0x404d
        0x0
        0x0
        0x0
        0xadadad
        0x155fd9
        0x4240ff
        0x7527fe
        0xa01acc
        0xb71e7b
        0xb53120
        0x994e00
        0x6b6d00
        0x388700
        0xc9300
        0x8f32
        0x7c8d
        0x0
        0x0
        0x0
        0xfffeff
        0x64b0ff
        0x9290ff    # 1.3459997E-38f
        0xc676ff
        0xf36aff
        0xfe6ecc
        0xfe8170
        0xea9e22
        0xbcbe00
        0x88d800
        0x5ce430
        0x45e082
        0x48cdde
        0x4f4f4f
        0x0
        0x0
        0xfffeff
        0xc0dfff
        0xd3d2ff
        0xe8c8ff
        0xfbc2ff
        0xfec4ea
        0xfeccc5
        0xf7d8a5
        0xe4e594
        0xcfef96
        0xbdf4ab
        0xb3f3cc
        0xb5ebf2
        0xb8b8b8
        0x0
        0x0
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    const/16 v0, 0x200

    new-array v0, v0, [Lorg/json/JSONObject;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->maps:[Lorg/json/JSONObject;

    const/16 v0, 0x100

    new-array v0, v0, [Lorg/json/JSONObject;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->worldOneMaps:[Lorg/json/JSONObject;

    const/4 v0, 0x5

    new-array v0, v0, [Lorg/json/JSONObject;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->worlds:[Lorg/json/JSONObject;

    .line 27
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$1;

    const/16 v1, 0x8

    const/high16 v2, 0x3f400000    # 0.75f

    const/4 v3, 0x1

    invoke-direct {v0, p0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;IFZ)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->files:Ljava/util/LinkedHashMap;

    .line 35
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    move-object p1, v0

    :goto_0
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->context:Landroid/content/Context;

    .line 36
    new-instance p1, Lorg/json/JSONObject;

    new-instance v0, Ljava/lang/String;

    const-string v1, "maps/catalog.json"

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->bytes(Ljava/lang/String;)[B

    move-result-object v1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, v1, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {p1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 37
    const-string v0, "schema"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    if-ne v0, v3, :cond_4

    const-string v0, "game"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "final_fantasy_iii_nes"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 38
    const-string v0, "maps"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_1
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    const-string v4, "id"

    if-ge v2, v3, :cond_1

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->maps:[Lorg/json/JSONObject;

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    aput-object v3, v5, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 39
    :cond_1
    const-string v0, "world1Maps"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    move v2, v1

    :goto_2
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_2

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->worldOneMaps:[Lorg/json/JSONObject;

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    aput-object v3, v5, v6

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 40
    :cond_2
    const-string v0, "worlds"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    :goto_3
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v1, v0, :cond_3

    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->worlds:[Lorg/json/JSONObject;

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    aput-object v0, v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 41
    :cond_3
    return-void

    .line 37
    :cond_4
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Unsupported Final Fantasy III map pack"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static backgroundGraphics([BLcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;)[B
    .locals 12

    .line 80
    const/16 v0, 0x288

    const/16 v1, 0x1288

    invoke-static {p0, v0, v1}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p0

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->ram:[B

    const/16 v1, 0x6d

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->u([BI)I

    move-result v0

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->ram:[B

    const/16 v2, 0x6e

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->u([BI)I

    move-result v1

    .line 81
    and-int/lit8 v2, v0, 0xf

    mul-int/lit8 v2, v2, 0xb

    and-int/lit8 v2, v2, 0xf

    .line 82
    const/4 v3, 0x0

    const/4 v4, 0x1

    move v6, v3

    move v5, v4

    :goto_0
    if-gt v5, v2, :cond_0

    mul-int/lit8 v7, v5, 0x3

    and-int/lit8 v7, v7, 0xf

    shl-int v7, v4, v7

    or-int/2addr v6, v7

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 83
    :cond_0
    iget-boolean v2, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->world:Z

    const/16 v5, 0x10

    const/16 v7, 0x8

    if-eqz v2, :cond_5

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->worldId:I

    const/4 v8, 0x4

    if-lt v2, v8, :cond_5

    .line 84
    move v2, v3

    :goto_1
    if-ge v2, v5, :cond_c

    .line 85
    mul-int/lit8 v9, v2, 0x2

    add-int/lit16 v9, v9, 0x1f00

    .line 86
    shl-int v10, v4, v2

    and-int/2addr v10, v6

    if-nez v10, :cond_3

    and-int/lit8 v10, v0, 0x10

    if-eqz v10, :cond_1

    goto :goto_3

    :cond_1
    iget-object v10, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->sram:[B

    and-int/lit8 v11, v1, 0x4

    if-nez v11, :cond_2

    move v11, v4

    goto :goto_2

    :cond_2
    move v11, v3

    :goto_2
    invoke-static {v10, v9, v11}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->waterPair([BIZ)I

    move-result v9

    goto :goto_4

    :cond_3
    :goto_3
    iget-object v10, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->sram:[B

    invoke-static {v10, v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->u([BI)I

    move-result v10

    iget-object v11, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->sram:[B

    add-int/lit8 v9, v9, 0x1

    invoke-static {v11, v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->u([BI)I

    move-result v9

    shl-int/2addr v9, v7

    or-int/2addr v9, v10

    .line 87
    :goto_4
    if-ge v2, v7, :cond_4

    const/16 v10, 0x800

    goto :goto_5

    :cond_4
    const/16 v10, 0x900

    :goto_5
    add-int/2addr v10, v7

    and-int/lit8 v11, v2, 0x7

    add-int/2addr v10, v11

    int-to-byte v11, v9

    aput-byte v11, p0, v10

    add-int/2addr v10, v5

    ushr-int/2addr v9, v7

    int-to-byte v9, v9

    aput-byte v9, p0, v10

    .line 84
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 90
    :cond_5
    and-int/lit16 v2, v0, 0x80

    if-eqz v2, :cond_8

    move v2, v3

    :goto_6
    if-ge v2, v5, :cond_8

    .line 91
    mul-int/lit8 v8, v2, 0x2

    add-int/lit16 v8, v8, 0x1f00

    .line 92
    shl-int v9, v4, v2

    and-int/2addr v9, v6

    if-nez v9, :cond_7

    and-int/lit8 v9, v0, 0x10

    if-eqz v9, :cond_6

    goto :goto_7

    :cond_6
    iget-object v9, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->sram:[B

    invoke-static {v9, v8, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->waterPair([BIZ)I

    move-result v8

    goto :goto_8

    :cond_7
    :goto_7
    iget-object v9, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->sram:[B

    invoke-static {v9, v8}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->u([BI)I

    move-result v9

    iget-object v10, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->sram:[B

    add-int/lit8 v8, v8, 0x1

    invoke-static {v10, v8}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->u([BI)I

    move-result v8

    shl-int/2addr v8, v7

    or-int/2addr v8, v9

    .line 93
    :goto_8
    div-int/lit8 v9, v2, 0x8

    mul-int/lit8 v9, v9, 0x20

    add-int/lit16 v9, v9, 0x220

    and-int/lit8 v10, v2, 0x7

    add-int/2addr v9, v10

    int-to-byte v10, v8

    aput-byte v10, p0, v9

    add-int/2addr v9, v5

    ushr-int/2addr v8, v7

    int-to-byte v8, v8

    aput-byte v8, p0, v9

    .line 90
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 95
    :cond_8
    and-int/lit16 v0, v1, 0x80

    if-eqz v0, :cond_c

    .line 96
    and-int/lit8 v0, v1, 0xf

    div-int/lit8 v0, v0, 0x2

    .line 97
    nop

    :goto_9
    if-ge v3, v7, :cond_c

    .line 98
    if-lez v3, :cond_9

    if-le v3, v0, :cond_a

    :cond_9
    and-int/lit8 v2, v1, 0x10

    if-eqz v2, :cond_b

    :cond_a
    move v2, v3

    goto :goto_a

    :cond_b
    add-int/lit8 v2, v3, 0x1

    and-int/lit8 v2, v2, 0x7

    :goto_a
    mul-int/lit8 v2, v2, 0x2

    add-int/lit16 v2, v2, 0x1f20

    .line 99
    add-int/lit16 v6, v3, 0x260

    iget-object v8, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->sram:[B

    aget-byte v8, v8, v2

    aput-byte v8, p0, v6

    add-int/lit16 v6, v3, 0x270

    iget-object v8, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->sram:[B

    add-int/2addr v2, v4

    aget-byte v2, v8, v2

    aput-byte v2, p0, v6

    .line 97
    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    .line 103
    :cond_c
    return-object p0
.end method

.method public static color(I)I
    .locals 1

    .line 33
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->COLORS:[I

    and-int/lit8 p0, p0, 0x3f

    aget p0, v0, p0

    const/high16 v0, -0x1000000

    or-int/2addr p0, v0

    return p0
.end method

.method static compatible([B[B)Z
    .locals 5

    .line 60
    array-length v0, p0

    array-length v1, p1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    return v2

    .line 61
    :cond_0
    move v0, v2

    :goto_0
    array-length v1, p0

    if-ge v0, v1, :cond_6

    .line 62
    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->u([BI)I

    move-result v1

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->u([BI)I

    move-result v3

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->normalTile(I)I

    move-result v3

    .line 63
    if-ne v3, v1, :cond_1

    goto :goto_1

    .line 64
    :cond_1
    const/16 v4, 0x7c

    if-ne v1, v4, :cond_2

    const/16 v4, 0x7d

    if-ne v3, v4, :cond_2

    goto :goto_1

    .line 65
    :cond_2
    const/16 v4, 0x70

    if-lt v1, v4, :cond_3

    const/16 v4, 0x71

    if-gt v1, v4, :cond_3

    const/16 v4, 0x7e

    if-ne v3, v4, :cond_3

    goto :goto_1

    .line 66
    :cond_3
    const/16 v4, 0x5b

    if-eq v1, v4, :cond_4

    const/16 v4, 0x5c

    if-ne v1, v4, :cond_5

    :cond_4
    add-int/lit8 v1, v1, 0x2

    if-ne v3, v1, :cond_5

    .line 61
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 67
    :cond_5
    return v2

    .line 69
    :cond_6
    const/4 p0, 0x1

    return p0
.end method

.method static normalTile(I)I
    .locals 2

    .line 51
    const/16 v0, 0x80

    if-ge p0, v0, :cond_0

    return p0

    .line 52
    :cond_0
    const/16 v1, 0xc0

    if-ge p0, v1, :cond_1

    sub-int/2addr p0, v0

    shr-int/lit8 p0, p0, 0x4

    add-int/lit8 p0, p0, 0x70

    return p0

    .line 53
    :cond_1
    const/16 v0, 0xd0

    if-ge p0, v0, :cond_2

    sub-int/2addr p0, v1

    shr-int/lit8 p0, p0, 0x2

    add-int/lit8 p0, p0, 0x74

    return p0

    .line 54
    :cond_2
    const/16 v0, 0xe0

    if-ge p0, v0, :cond_3

    const/16 p0, 0x7c

    return p0

    .line 55
    :cond_3
    const/16 v1, 0xf0

    if-ge p0, v1, :cond_4

    sub-int/2addr p0, v0

    shr-int/lit8 p0, p0, 0x2

    add-int/lit8 p0, p0, 0x78

    return p0

    .line 56
    :cond_4
    sub-int/2addr p0, v1

    shr-int/lit8 p0, p0, 0x2

    add-int/lit8 p0, p0, 0x60

    return p0
.end method

.method static u([BI)I
    .locals 1

    .line 49
    if-ltz p1, :cond_0

    array-length v0, p0

    if-ge p1, v0, :cond_0

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static waterPair([BIZ)I
    .locals 1

    .line 72
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->u([BI)I

    move-result v0

    add-int/lit8 p1, p1, 0x1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->u([BI)I

    move-result p0

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    .line 73
    const p1, 0xffff

    if-eqz p2, :cond_0

    shl-int/lit8 p2, p0, 0x1

    ushr-int/lit8 p0, p0, 0xf

    goto :goto_0

    :cond_0
    ushr-int/lit8 p2, p0, 0x1

    shl-int/lit8 p0, p0, 0xf

    :goto_0
    or-int/2addr p0, p2

    and-int/2addr p0, p1

    return p0
.end method


# virtual methods
.method bytes(Ljava/lang/String;)[B
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 43
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->files:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-eqz v0, :cond_0

    return-object v0

    .line 44
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "games/final_fantasy_iii_nes/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetOpener;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    :try_start_0
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 45
    const/16 v2, 0x2000

    :try_start_1
    new-array v2, v2, [B

    :goto_0
    invoke-virtual {v0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_1

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 46
    :cond_1
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->files:Ljava/util/LinkedHashMap;

    invoke-virtual {v3, p1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 47
    :try_start_2
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 46
    :cond_2
    return-object v2

    .line 44
    :catchall_0
    move-exception p1

    :try_start_3
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v1

    :try_start_4
    invoke-virtual {p1, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p1

    if-eqz v0, :cond_3

    :try_start_5
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception v0

    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_2
    throw p1
.end method

.method public declared-synchronized map(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;
    .locals 46
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    monitor-enter p0

    .line 106
    :try_start_0
    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->mapId:I

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->worldId:I

    const/4 v4, 0x2

    const/4 v6, 0x0

    if-lt v3, v4, :cond_0

    const/16 v3, 0x100

    goto :goto_0

    :cond_0
    move v3, v6

    :goto_0
    add-int/2addr v2, v3

    .line 107
    iget-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->world:Z

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-eqz v3, :cond_2

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->worldId:I

    if-ltz v2, :cond_1

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->worldId:I

    const/4 v3, 0x5

    if-ge v2, v3, :cond_1

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->worlds:[Lorg/json/JSONObject;

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->worldId:I

    aget-object v2, v2, v3

    goto :goto_1

    :cond_1
    move-object v2, v7

    goto :goto_1

    :cond_2
    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->worldId:I

    if-ne v3, v8, :cond_3

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->worldOneMaps:[Lorg/json/JSONObject;

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->mapId:I

    aget-object v2, v2, v3

    goto :goto_1

    :cond_3
    if-ltz v2, :cond_1

    const/16 v3, 0x200

    if-ge v2, v3, :cond_1

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->maps:[Lorg/json/JSONObject;

    aget-object v2, v3, v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 108
    :goto_1
    if-nez v2, :cond_4

    monitor-exit p0

    return-object v7

    .line 109
    :cond_4
    :try_start_1
    const-string v3, "key"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;

    if-eqz v3, :cond_6

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->key:Ljava/lang/String;

    invoke-virtual {v10, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    goto :goto_2

    :cond_5
    move v3, v6

    goto :goto_3

    :cond_6
    :goto_2
    move v3, v8

    .line 110
    :goto_3
    const-string v9, "layout"

    invoke-virtual {v2, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v1, v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->bytes(Ljava/lang/String;)[B

    move-result-object v9

    const-string v11, "source"

    invoke-virtual {v2, v11}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v1, v11}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->bytes(Ljava/lang/String;)[B

    move-result-object v11

    .line 111
    iget-boolean v15, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->world:Z

    .line 112
    array-length v12, v11

    const/16 v13, 0x1298

    if-ne v12, v13, :cond_3f

    aget-byte v12, v11, v6

    const/16 v13, 0x46

    if-ne v12, v13, :cond_3f

    aget-byte v12, v11, v8

    const/16 v13, 0x33

    if-ne v12, v13, :cond_3f

    aget-byte v12, v11, v4

    if-eqz v15, :cond_7

    const/16 v13, 0x57

    goto :goto_4

    :cond_7
    const/16 v13, 0x42

    :goto_4
    if-ne v12, v13, :cond_3f

    const/4 v12, 0x3

    aget-byte v13, v11, v12

    const/16 v14, 0x47

    if-ne v13, v14, :cond_3f

    const/4 v13, 0x4

    invoke-static {v11, v13}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->u([BI)I

    move-result v14

    if-ne v14, v8, :cond_3f

    .line 113
    nop

    .line 114
    if-nez v15, :cond_8

    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->sram:[B

    array-length v14, v14

    const/16 v13, 0x1800

    if-lt v14, v13, :cond_8

    .line 115
    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->sram:[B

    const/16 v4, 0x1400

    invoke-static {v14, v4, v13}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v4

    .line 116
    invoke-static {v9, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->compatible([B[B)Z

    move-result v9
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v9, :cond_9

    monitor-exit p0

    return-object v7

    .line 118
    :cond_8
    move-object v4, v9

    :cond_9
    :try_start_2
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->ram:[B

    const/16 v13, 0x3c0

    const/16 v14, 0x3d0

    invoke-static {v9, v13, v14}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v14

    .line 120
    array-length v9, v14

    move v13, v6

    :goto_5
    const/16 v12, 0x40

    if-ge v13, v9, :cond_b

    aget-byte v8, v14, v13
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    and-int/lit16 v8, v8, 0xff

    if-lt v8, v12, :cond_a

    monitor-exit p0

    return-object v7

    :cond_a
    add-int/lit8 v13, v13, 0x1

    const/4 v8, 0x1

    const/4 v12, 0x3

    goto :goto_5

    .line 121
    :cond_b
    :try_start_3
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->sram:[B

    const/16 v8, 0x80

    invoke-static {v7, v12, v8}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v7

    .line 122
    invoke-static {v11, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->backgroundGraphics([BLcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;)[B

    move-result-object v13

    .line 123
    const/16 v9, 0x2e

    if-eqz v15, :cond_c

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->sram:[B

    const/16 v12, 0x2f

    invoke-static {v8, v9, v12}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v8

    goto :goto_6

    :cond_c
    new-array v8, v6, [B

    .line 124
    :goto_6
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->ram:[B

    const/16 v6, 0x500

    const/16 v9, 0x400

    invoke-static {v12, v9, v6}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v6

    .line 125
    if-nez v3, :cond_d

    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;

    invoke-static {v12}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->access$000(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;)[B

    move-result-object v12

    invoke-static {v12, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v12

    if-eqz v12, :cond_d

    const/4 v12, 0x1

    goto :goto_7

    :cond_d
    const/4 v12, 0x0

    :goto_7
    if-nez v3, :cond_e

    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;

    invoke-static {v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->access$100(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;)[B

    move-result-object v9

    invoke-static {v9, v6}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v9

    if-eqz v9, :cond_e

    const/4 v9, 0x1

    goto :goto_8

    :cond_e
    const/4 v9, 0x0

    .line 126
    :goto_8
    if-nez v3, :cond_f

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->previousPalette:[B

    invoke-static {v5, v14}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v5

    if-eqz v5, :cond_f

    const/4 v5, 0x1

    goto :goto_9

    :cond_f
    const/4 v5, 0x0

    :goto_9
    if-nez v3, :cond_10

    move-object/from16 v23, v6

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->previousGraphics:[B

    invoke-static {v6, v13}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v6

    if-eqz v6, :cond_11

    const/4 v6, 0x1

    goto :goto_a

    :cond_10
    move-object/from16 v23, v6

    :cond_11
    const/4 v6, 0x0

    .line 127
    :goto_a
    if-nez v3, :cond_12

    move-object/from16 v24, v4

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->previousFlags:[B

    invoke-static {v4, v7}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v4

    if-eqz v4, :cond_13

    const/4 v4, 0x1

    goto :goto_b

    :cond_12
    move-object/from16 v24, v4

    :cond_13
    const/4 v4, 0x0

    :goto_b
    if-nez v3, :cond_14

    move-object/from16 v25, v7

    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->previousDynamic:[B

    invoke-static {v7, v8}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v7

    if-eqz v7, :cond_15

    const/4 v7, 0x1

    goto :goto_c

    :cond_14
    move-object/from16 v25, v7

    :cond_15
    const/4 v7, 0x0

    .line 128
    :goto_c
    if-eqz v12, :cond_16

    if-eqz v9, :cond_16

    if-eqz v5, :cond_16

    if-eqz v6, :cond_16

    if-eqz v4, :cond_16

    if-eqz v7, :cond_16

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit p0

    return-object v0

    .line 129
    :cond_16
    move-object/from16 v26, v8

    move-object/from16 v27, v10

    const/16 v8, 0x100

    :try_start_4
    new-array v10, v8, [Z

    .line 130
    if-nez v6, :cond_1a

    const/4 v6, 0x0

    :goto_d
    const/16 v8, 0x100

    if-ge v6, v8, :cond_1a

    const/4 v8, 0x0

    :goto_e
    move/from16 v29, v9

    const/16 v9, 0x10

    if-ge v8, v9, :cond_19

    if-nez v3, :cond_18

    mul-int/lit8 v9, v6, 0x10

    add-int/2addr v9, v8

    move/from16 v30, v12

    aget-byte v12, v13, v9

    move/from16 v31, v4

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->previousGraphics:[B

    aget-byte v4, v4, v9

    if-eq v12, v4, :cond_17

    goto :goto_f

    :cond_17
    add-int/lit8 v8, v8, 0x1

    move/from16 v9, v29

    move/from16 v12, v30

    move/from16 v4, v31

    goto :goto_e

    :cond_18
    move/from16 v31, v4

    move/from16 v30, v12

    :goto_f
    const/4 v4, 0x1

    aput-boolean v4, v10, v6

    goto :goto_10

    :cond_19
    move/from16 v31, v4

    move/from16 v30, v12

    :goto_10
    add-int/lit8 v6, v6, 0x1

    move/from16 v9, v29

    move/from16 v12, v30

    move/from16 v4, v31

    goto :goto_d

    :cond_1a
    move/from16 v31, v4

    move/from16 v29, v9

    move/from16 v30, v12

    .line 131
    if-eqz v3, :cond_1b

    const/16 v4, 0x100

    new-array v6, v4, [[I

    move-object v4, v6

    goto :goto_11

    :cond_1b
    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->access$200(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;)[[I

    move-result-object v4

    invoke-virtual {v4}, [[I->clone()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [[I

    :goto_11
    if-eqz v3, :cond_1c

    const/16 v6, 0x100

    new-array v8, v6, [[B

    move-object v6, v8

    goto :goto_12

    :cond_1c
    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;

    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->access$300(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;)[[B

    move-result-object v6

    invoke-virtual {v6}, [[B->clone()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [[B

    :goto_12
    if-eqz v3, :cond_1d

    const/16 v8, 0x100

    new-array v9, v8, [Landroid/graphics/Bitmap;

    move-object v8, v9

    goto :goto_13

    :cond_1d
    iget-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;

    invoke-static {v8}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->access$400(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;)[Landroid/graphics/Bitmap;

    move-result-object v8

    invoke-virtual {v8}, [Landroid/graphics/Bitmap;->clone()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [Landroid/graphics/Bitmap;

    .line 132
    :goto_13
    const/4 v9, 0x0

    :goto_14
    const/16 v12, 0x100

    if-ge v9, v12, :cond_3a

    .line 133
    if-eqz v15, :cond_1e

    and-int/lit8 v12, v9, 0x7f

    goto :goto_15

    :cond_1e
    invoke-static {v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->normalTile(I)I

    move-result v12

    .line 134
    :goto_15
    if-nez v15, :cond_1f

    move/from16 v32, v12

    const/16 v12, 0x7d

    if-ne v9, v12, :cond_20

    goto :goto_16

    :cond_1f
    move/from16 v32, v12

    .line 135
    :cond_20
    move/from16 v12, v32

    :goto_16
    if-eqz v15, :cond_21

    move-object/from16 v32, v2

    const/16 v2, 0x40

    if-lt v12, v2, :cond_22

    const/16 v2, 0x100

    goto :goto_17

    :cond_21
    move-object/from16 v32, v2

    :cond_22
    const/4 v2, 0x0

    :goto_17
    if-eqz v15, :cond_23

    and-int/lit8 v33, v12, 0x3f

    goto :goto_18

    :cond_23
    move/from16 v33, v12

    :goto_18
    if-eqz v15, :cond_24

    const/16 v34, 0x40

    goto :goto_19

    :cond_24
    const/16 v34, 0x80

    .line 136
    :goto_19
    move/from16 v35, v2

    add-int/lit16 v2, v12, 0x208

    invoke-static {v11, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->u([BI)I

    move-result v2

    move-object/from16 v36, v8

    const/4 v8, 0x3

    and-int/2addr v2, v8

    .line 137
    if-eqz v15, :cond_27

    iget v8, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->worldId:I

    move/from16 v39, v2

    const/4 v2, 0x3

    if-ne v8, v2, :cond_28

    .line 138
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->sram:[B

    const/16 v8, 0x2e

    invoke-static {v2, v8}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->u([BI)I

    move-result v2

    .line 139
    const/16 v8, 0x40

    if-lt v12, v8, :cond_25

    const/16 v8, 0x43

    if-gt v12, v8, :cond_25

    add-int/lit8 v8, v12, -0x40

    const/16 v17, 0x2

    shl-int v8, v17, v8

    and-int/2addr v8, v2

    if-eqz v8, :cond_26

    const/16 v8, 0x208

    invoke-static {v11, v8}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->u([BI)I

    move-result v8

    const/4 v12, 0x3

    and-int/2addr v8, v12

    const/4 v12, 0x0

    const/16 v33, 0x0

    const/16 v35, 0x0

    goto :goto_1a

    :cond_25
    const/16 v17, 0x2

    .line 140
    :cond_26
    move/from16 v8, v39

    :goto_1a
    move/from16 v39, v8

    const/16 v8, 0x4a

    if-ne v12, v8, :cond_29

    and-int/lit8 v2, v2, 0x20

    if-eqz v2, :cond_29

    const/16 v2, 0x20b

    invoke-static {v11, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->u([BI)I

    move-result v2

    const/4 v8, 0x3

    and-int/2addr v2, v8

    move/from16 v39, v2

    const/4 v2, 0x0

    const/16 v33, 0x3

    goto :goto_1b

    .line 137
    :cond_27
    move/from16 v39, v2

    :cond_28
    const/16 v17, 0x2

    .line 142
    :cond_29
    move/from16 v2, v35

    :goto_1b
    if-nez v3, :cond_2c

    if-eqz v5, :cond_2c

    if-nez v7, :cond_2b

    if-eqz v15, :cond_2b

    iget v8, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->worldId:I

    const/4 v12, 0x3

    if-ne v8, v12, :cond_2b

    and-int/lit8 v8, v9, 0x7f

    const/16 v12, 0x40

    if-lt v8, v12, :cond_2a

    const/16 v12, 0x43

    if-le v8, v12, :cond_2c

    :cond_2a
    const/16 v12, 0x4a

    if-ne v8, v12, :cond_2b

    goto :goto_1c

    :cond_2b
    const/4 v8, 0x0

    goto :goto_1d

    :cond_2c
    :goto_1c
    const/4 v8, 0x1

    .line 143
    :goto_1d
    if-nez v8, :cond_2e

    const/4 v12, 0x0

    :goto_1e
    move/from16 v35, v5

    const/4 v5, 0x4

    if-ge v12, v5, :cond_2f

    add-int/lit8 v5, v2, 0x8

    add-int v5, v5, v33

    mul-int v37, v12, v34

    add-int v5, v5, v37

    invoke-static {v11, v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->u([BI)I

    move-result v5

    aget-boolean v5, v10, v5

    if-eqz v5, :cond_2d

    const/4 v8, 0x1

    goto :goto_1f

    :cond_2d
    add-int/lit8 v12, v12, 0x1

    move/from16 v5, v35

    goto :goto_1e

    :cond_2e
    move/from16 v35, v5

    .line 144
    :cond_2f
    :goto_1f
    if-nez v8, :cond_30

    move/from16 v37, v7

    move-object/from16 v40, v10

    move-object/from16 v41, v11

    const/16 v5, 0x10

    const/16 v16, 0x4

    goto/16 :goto_28

    .line 145
    :cond_30
    const/16 v5, 0x100

    new-array v8, v5, [I

    new-array v12, v5, [B

    .line 146
    const/4 v5, 0x0

    :goto_20
    move/from16 v37, v7

    const/4 v7, 0x4

    if-ge v5, v7, :cond_35

    .line 147
    add-int/lit8 v7, v2, 0x8

    add-int v7, v7, v33

    mul-int v38, v5, v34

    add-int v7, v7, v38

    invoke-static {v11, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->u([BI)I

    move-result v7

    const/16 v28, 0x10

    mul-int/lit8 v7, v7, 0x10

    .line 148
    move/from16 v38, v2

    const/4 v2, 0x0

    :goto_21
    move-object/from16 v40, v10

    const/16 v10, 0x8

    if-ge v2, v10, :cond_34

    move-object/from16 v41, v11

    const/4 v11, 0x0

    :goto_22
    if-ge v11, v10, :cond_33

    .line 149
    add-int v10, v7, v2

    invoke-static {v13, v10}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->u([BI)I

    move-result v43

    rsub-int/lit8 v44, v11, 0x7

    shr-int v43, v43, v44

    const/16 v19, 0x1

    and-int/lit8 v43, v43, 0x1

    add-int/lit8 v10, v10, 0x8

    invoke-static {v13, v10}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->u([BI)I

    move-result v10

    shr-int v10, v10, v44

    and-int/lit8 v10, v10, 0x1

    shl-int/lit8 v10, v10, 0x1

    or-int v10, v43, v10

    .line 150
    shr-int/lit8 v43, v5, 0x1

    const/16 v42, 0x8

    mul-int/lit8 v43, v43, 0x8

    add-int v43, v43, v2

    const/16 v28, 0x10

    mul-int/lit8 v43, v43, 0x10

    and-int/lit8 v44, v5, 0x1

    mul-int/lit8 v44, v44, 0x8

    add-int v43, v43, v44

    add-int v43, v43, v11

    .line 151
    if-nez v10, :cond_31

    move/from16 v45, v7

    const/4 v7, 0x0

    const/16 v16, 0x4

    goto :goto_23

    :cond_31
    const/16 v16, 0x4

    mul-int/lit8 v44, v39, 0x4

    add-int v44, v44, v10

    move/from16 v45, v7

    move/from16 v7, v44

    :goto_23
    invoke-static {v14, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->u([BI)I

    move-result v7

    invoke-static {v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->color(I)I

    move-result v7

    aput v7, v8, v43

    if-nez v10, :cond_32

    const/4 v7, 0x0

    goto :goto_24

    :cond_32
    const/4 v7, 0x1

    :goto_24
    int-to-byte v7, v7

    aput-byte v7, v12, v43

    .line 148
    add-int/lit8 v11, v11, 0x1

    move/from16 v10, v42

    move/from16 v7, v45

    goto :goto_22

    :cond_33
    move/from16 v45, v7

    const/16 v16, 0x4

    add-int/lit8 v2, v2, 0x1

    move-object/from16 v10, v40

    move-object/from16 v11, v41

    goto :goto_21

    .line 146
    :cond_34
    move-object/from16 v41, v11

    const/16 v16, 0x4

    add-int/lit8 v5, v5, 0x1

    move/from16 v7, v37

    move/from16 v2, v38

    move-object/from16 v10, v40

    goto/16 :goto_20

    .line 154
    :cond_35
    move/from16 v16, v7

    move-object/from16 v40, v10

    move-object/from16 v41, v11

    if-nez v3, :cond_36

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->access$200(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;)[[I

    move-result-object v2

    aget-object v2, v2, v9

    invoke-static {v2, v8}, Ljava/util/Arrays;->equals([I[I)Z

    move-result v2

    if-eqz v2, :cond_36

    const/4 v2, 0x1

    goto :goto_25

    :cond_36
    const/4 v2, 0x0

    .line 155
    :goto_25
    if-eqz v2, :cond_37

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->access$200(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;)[[I

    move-result-object v5

    aget-object v5, v5, v9

    goto :goto_26

    :cond_37
    move-object v5, v8

    :goto_26
    aput-object v5, v4, v9

    if-nez v3, :cond_38

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->access$300(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;)[[B

    move-result-object v5

    aget-object v5, v5, v9

    invoke-static {v5, v12}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v5

    if-eqz v5, :cond_38

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->access$300(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;)[[B

    move-result-object v5

    aget-object v12, v5, v9

    :cond_38
    aput-object v12, v6, v9

    .line 156
    if-eqz v2, :cond_39

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->access$400(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;)[Landroid/graphics/Bitmap;

    move-result-object v2

    aget-object v2, v2, v9

    const/16 v5, 0x10

    goto :goto_27

    :cond_39
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v5, 0x10

    invoke-static {v8, v5, v5, v2}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    :goto_27
    aput-object v2, v36, v9

    .line 132
    :goto_28
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v2, v32

    move/from16 v5, v35

    move-object/from16 v8, v36

    move/from16 v7, v37

    move-object/from16 v10, v40

    move-object/from16 v11, v41

    goto/16 :goto_14

    .line 158
    :cond_3a
    move-object/from16 v32, v2

    move-object/from16 v36, v8

    const-string v2, "width"

    move-object/from16 v7, v32

    invoke-virtual {v7, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v12

    const-string v2, "height"

    invoke-virtual {v7, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    .line 159
    if-eqz v3, :cond_3b

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v5, 0x1

    invoke-static {v5, v5, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    goto :goto_29

    :cond_3b
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->image:Landroid/graphics/Bitmap;

    .line 161
    :goto_29
    if-eqz v31, :cond_3c

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->chests:Ljava/util/List;

    move-object/from16 v16, v0

    goto :goto_2b

    .line 162
    :cond_3c
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    const-string v8, "chests"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    .line 163
    const/4 v9, 0x0

    :goto_2a
    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v10

    if-ge v9, v10, :cond_3d

    invoke-virtual {v8, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    new-instance v11, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$Chest;

    invoke-direct {v11, v10, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$Chest;-><init>(Lorg/json/JSONObject;Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;)V

    invoke-interface {v5, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v9, v9, 0x1

    goto :goto_2a

    :cond_3d
    move-object/from16 v16, v5

    .line 164
    :goto_2b
    if-eqz v30, :cond_3e

    if-eqz v29, :cond_3e

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;->access$500(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;)[Landroid/graphics/RectF;

    move-result-object v0

    goto :goto_2c

    :cond_3e
    const/16 v0, 0x400

    new-array v0, v0, [Landroid/graphics/RectF;

    :goto_2c
    move-object/from16 v22, v0

    .line 165
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;

    const-string v5, "name"

    invoke-virtual {v7, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    move-object v9, v0

    move-object/from16 v10, v27

    move-object v5, v13

    move v13, v2

    move-object v2, v14

    move-object v14, v3

    move-object/from16 v17, v24

    move-object/from16 v18, v36

    move-object/from16 v19, v4

    move-object/from16 v20, v6

    move-object/from16 v21, v23

    invoke-direct/range {v9 .. v22}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;-><init>(Ljava/lang/String;Ljava/lang/String;IILandroid/graphics/Bitmap;ZLjava/util/List;[B[Landroid/graphics/Bitmap;[[I[[B[B[Landroid/graphics/RectF;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;

    .line 166
    iput-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->previousGraphics:[B

    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->previousPalette:[B

    move-object/from16 v0, v25

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->previousFlags:[B

    move-object/from16 v8, v26

    iput-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->previousDynamic:[B

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas;->current:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIAtlas$MapImage;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    monitor-exit p0

    return-object v0

    .line 112
    :cond_3f
    :try_start_5
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Incomplete native FFIII map dictionary"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 105
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
