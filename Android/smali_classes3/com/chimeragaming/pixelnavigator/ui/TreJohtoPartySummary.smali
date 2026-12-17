.class public final Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;
.super Ljava/lang/Object;
.source "TreJohtoPartySummary.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;
    }
.end annotation


# static fields
.field public static final BATTLE_MOVES:I = 0x2

.field public static final CONTEST_MOVES:I = 0x3

.field private static final DARK:I = -0xdfabac

.field public static final INFO:I = 0x0

.field private static final INK:I = -0xbfb9b6

.field private static final LAVENDER:I = -0x154a12

.field private static final MINT:I = -0x6b3063

.field private static final NATURES:[Ljava/lang/String;

.field public static final PAGE_COUNT:I = 0x4

.field public static final SKILLS:I = 0x1

.field private static final TITLES:[Ljava/lang/String;

.field private static final TYPES:[Ljava/lang/String;

.field private static final WHITE:I = -0x60008


# instance fields
.field private final characters:Lorg/json/JSONObject;

.field private final context:Landroid/content/Context;

.field private final font:[B

.field private final glyphs:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private final paint:Landroid/graphics/Paint;

.field private species:Lorg/json/JSONArray;

.field private final sprites:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private final widths:[B


# direct methods
.method static constructor <clinit>()V
    .locals 26

    .line 23
    const-string v0, "BATTLE MOVES"

    const-string v1, "CONTEST MOVES"

    const-string v2, "POK\u00c9MON INFO"

    const-string v3, "POK\u00c9MON SKILLS"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->TITLES:[Ljava/lang/String;

    .line 24
    const-string v24, "Careful"

    const-string v25, "Quirky"

    const-string v1, "Hardy"

    const-string v2, "Lonely"

    const-string v3, "Brave"

    const-string v4, "Adamant"

    const-string v5, "Naughty"

    const-string v6, "Bold"

    const-string v7, "Docile"

    const-string v8, "Relaxed"

    const-string v9, "Impish"

    const-string v10, "Lax"

    const-string v11, "Timid"

    const-string v12, "Hasty"

    const-string v13, "Serious"

    const-string v14, "Jolly"

    const-string v15, "Naive"

    const-string v16, "Modest"

    const-string v17, "Mild"

    const-string v18, "Quiet"

    const-string v19, "Bashful"

    const-string v20, "Rash"

    const-string v21, "Calm"

    const-string v22, "Gentle"

    const-string v23, "Sassy"

    filled-new-array/range {v1 .. v25}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->NATURES:[Ljava/lang/String;

    .line 25
    const-string v17, "DRAGON"

    const-string v18, "DARK"

    const-string v1, "NORMAL"

    const-string v2, "FIGHT"

    const-string v3, "FLYING"

    const-string v4, "POISON"

    const-string v5, "GROUND"

    const-string v6, "ROCK"

    const-string v7, "BUG"

    const-string v8, "GHOST"

    const-string v9, "STEEL"

    const-string v10, "???"

    const-string v11, "FIRE"

    const-string v12, "WATER"

    const-string v13, "GRASS"

    const-string v14, "ELECTR"

    const-string v15, "PSYCHIC"

    const-string v16, "ICE"

    filled-new-array/range {v1 .. v18}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->TYPES:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 5

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->paint:Landroid/graphics/Paint;

    .line 38
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->sprites:Ljava/util/Map;

    .line 39
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->glyphs:Ljava/util/Map;

    .line 45
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->context:Landroid/content/Context;

    .line 46
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->paint:Landroid/graphics/Paint;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 47
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 48
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->paint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 49
    nop

    .line 51
    :try_start_0
    const-string p1, "games/pokemon_team_rocket_edition_dragonsden/hud/native/font_normal.bin"

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->read(Ljava/lang/String;)[B

    move-result-object p1

    .line 52
    const-string v0, "games/pokemon_team_rocket_edition_dragonsden/hud/native/width_normal.bin"

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->read(Ljava/lang/String;)[B

    move-result-object v0

    .line 53
    new-instance v1, Lorg/json/JSONObject;

    new-instance v2, Ljava/lang/String;

    const-string v3, "games/pokemon_team_rocket_edition_dragonsden/hud/native/font_map.json"

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->read(Ljava/lang/String;)[B

    move-result-object v3

    const-string v4, "UTF-8"

    invoke-direct {v2, v3, v4}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 54
    array-length v2, p1

    const v3, 0x8000

    if-ne v2, v3, :cond_0

    array-length v2, v0

    const/16 v3, 0x200

    if-ne v2, v3, :cond_0

    .line 55
    goto :goto_0

    .line 54
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Incomplete native font"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 55
    :catch_0
    move-exception p1

    const/4 p1, 0x0

    move-object v0, p1

    move-object v1, v0

    .line 56
    :goto_0
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->font:[B

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->widths:[B

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->characters:Lorg/json/JSONObject;

    .line 57
    return-void
.end method

.method private background(Landroid/graphics/Canvas;I)V
    .locals 9

    .line 249
    const/4 v7, 0x2

    if-nez p2, :cond_0

    const v0, -0xbd7070

    :goto_0
    move v8, v0

    goto :goto_1

    :cond_0
    const/4 v0, 0x1

    if-ne p2, v0, :cond_1

    const v0, -0xacbb4a

    goto :goto_0

    :cond_1
    if-ne p2, v7, :cond_2

    const v0, -0xc6d534

    goto :goto_0

    :cond_2
    const v0, -0xa07800

    goto :goto_0

    .line 250
    :goto_1
    const/16 v5, 0xf0

    const/16 v6, 0xa0

    const v2, -0xdfabac

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->rect(Landroid/graphics/Canvas;IIIII)V

    .line 251
    const/16 v3, 0x50

    const/16 v4, 0x10

    move v2, v8

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->rect(Landroid/graphics/Canvas;IIIII)V

    .line 252
    const/16 v5, 0x4f

    const/16 v6, 0x9e

    const v2, -0x6b3063

    const/4 v3, 0x1

    const/16 v4, 0x11

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->rect(Landroid/graphics/Canvas;IIIII)V

    .line 253
    const/16 v5, 0xf0

    const/16 v6, 0x10

    const v2, -0x104c0f

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->rect(Landroid/graphics/Canvas;IIIII)V

    .line 254
    const v2, -0x154a12

    const/16 v4, 0xd

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->rect(Landroid/graphics/Canvas;IIIII)V

    .line 255
    const/4 v0, 0x0

    :goto_2
    const/4 v1, 0x4

    const/high16 v8, 0x40e00000    # 7.0f

    if-ge v0, v1, :cond_4

    .line 256
    mul-int/lit8 v1, v0, 0x10

    add-int/lit8 v1, v1, 0x5e

    .line 257
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->paint:Landroid/graphics/Paint;

    if-ne p2, v0, :cond_3

    const v3, -0x70c01

    goto :goto_3

    :cond_3
    const v3, -0x6cbc5b

    :goto_3
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 258
    int-to-float v1, v1

    const/high16 v2, 0x40400000    # 3.0f

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v8, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 255
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 260
    :cond_4
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->TITLES:[Ljava/lang/String;

    aget-object v2, v0, p2

    const v5, -0x60008

    const/16 v6, 0xa

    const/4 v3, 0x2

    const/16 v4, 0xc

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 261
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->paint:Landroid/graphics/Paint;

    const v1, -0x12d6dc

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 262
    const/high16 v0, 0x40a00000    # 5.0f

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x43410000    # 193.0f

    invoke-virtual {p1, v2, v8, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 263
    const/16 v6, 0x9

    const-string v2, "A"

    const/16 v3, 0xbe

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 264
    if-ge p2, v7, :cond_5

    const-string v0, "CANCEL"

    goto :goto_4

    :cond_5
    const-string v0, "INFO"

    :goto_4
    move-object v2, v0

    const v5, -0xbfb9b6

    const/16 v6, 0x9

    const/16 v3, 0xc8

    const/16 v4, 0xc

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 265
    return-void
.end method

.method private common(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;I)V
    .locals 8

    .line 268
    if-eqz p4, :cond_0

    const/4 v2, 0x1

    if-ne p4, v2, :cond_2

    .line 269
    :cond_0
    iget v1, p3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->regionalDex:I

    if-ltz v1, :cond_1

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget v0, p3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->regionalDex:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v2, "%03d"

    invoke-static {v1, v2, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    const-string v0, "---"

    .line 270
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "No."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const v5, -0x376fb2

    const/16 v6, 0x9

    const/4 v3, 0x3

    const/16 v4, 0x1b

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 272
    :cond_2
    const/4 v0, 0x0

    move v7, v0

    :goto_1
    const/4 v0, 0x3

    if-ge v7, v0, :cond_4

    rem-int/lit8 v0, v7, 0x2

    if-nez v0, :cond_3

    const v0, -0x2c162c

    goto :goto_2

    :cond_3
    const v0, -0xb0415

    :goto_2
    move v2, v0

    mul-int/lit8 v0, v7, 0xd

    add-int/lit8 v4, v0, 0x1d

    add-int/lit8 v6, v0, 0x1e

    const/4 v3, 0x6

    const/16 v5, 0x4d

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->rect(Landroid/graphics/Canvas;IIIII)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 273
    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "battle_dex/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->shiny:Z

    if-eqz v1, :cond_5

    const-string v1, "shiny/"

    goto :goto_3

    :cond_5
    const-string v1, ""

    :goto_3
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".png"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->sprite(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 274
    if-nez v0, :cond_6

    iget-object v0, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->sprite:Landroid/graphics/Bitmap;

    .line 275
    :cond_6
    if-eqz v0, :cond_7

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->paint:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v1, 0x41f80000    # 31.0f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->paint:Landroid/graphics/Paint;

    const/high16 v3, 0x41100000    # 9.0f

    invoke-virtual {p1, v0, v3, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 276
    :cond_7
    iget-object v0, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->name:Ljava/lang/String;

    const/16 v1, 0xc

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->fit(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    const v5, -0x60008

    const/16 v6, 0xa

    const/4 v3, 0x4

    const/16 v4, 0x74

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 277
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->name:Ljava/lang/String;

    const/16 v2, 0xb

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->fit(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v6, 0x9

    const/16 v4, 0x80

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 278
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Lv"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v6, 0xa

    const/16 v3, 0x1d

    const/16 v4, 0x92

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 279
    iget-boolean v0, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->shiny:Z

    if-eqz v0, :cond_8

    const/16 v5, -0x1eac

    const/16 v6, 0xc

    const-string v2, "*"

    const/16 v3, 0x41

    const/16 v4, 0x8d

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 280
    :cond_8
    iget v0, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->gender:I

    const/16 v1, 0xfe

    if-ne v0, v1, :cond_9

    const v5, -0x1c9392

    const/16 v6, 0xa

    const-string v2, "\u2640"

    const/16 v3, 0x44

    const/16 v4, 0x94

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    goto :goto_4

    .line 281
    :cond_9
    iget v0, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->gender:I

    if-nez v0, :cond_a

    const v5, -0xa76423

    const/16 v6, 0xa

    const-string v2, "\u2642"

    const/16 v3, 0x44

    const/16 v4, 0x94

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 282
    :cond_a
    :goto_4
    const/16 v5, 0x12

    const/16 v6, 0x98

    const v2, -0x10130f

    const/4 v3, 0x4

    const/16 v4, 0x89

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->rect(Landroid/graphics/Canvas;IIIII)V

    .line 283
    const/16 v6, 0x90

    const v2, -0x22aeaf

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->rect(Landroid/graphics/Canvas;IIIII)V

    .line 284
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->paint:Landroid/graphics/Paint;

    const v1, -0xbdb4b4

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v0, 0x40400000    # 3.0f

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x41300000    # 11.0f

    const/high16 v3, 0x43100000    # 144.0f

    invoke-virtual {p1, v2, v3, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 285
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->paint:Landroid/graphics/Paint;

    const v1, -0x60008

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v0, 0x3f800000    # 1.0f

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 286
    return-void
.end method

.method private static empty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 360
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    move-object p0, p1

    :cond_1
    return-object p0
.end method

.method private static fit(Ljava/lang/String;I)Ljava/lang/String;
    .locals 2

    .line 361
    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-gt v0, p1, :cond_1

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x1

    sub-int/2addr p1, v1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    const/4 v1, 0x0

    invoke-virtual {p0, v1, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private glyph(II)Landroid/graphics/Bitmap;
    .locals 13

    .line 395
    int-to-long v0, p1

    const/16 v2, 0x20

    shl-long/2addr v0, v2

    int-to-long v2, p2

    const-wide v4, 0xffffffffL

    and-long/2addr v2, v4

    or-long/2addr v0, v2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->glyphs:Ljava/util/Map;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;

    if-eqz v2, :cond_0

    return-object v2

    .line 396
    :cond_0
    const v2, -0xbfb9b6

    if-ne p2, v2, :cond_1

    const v2, -0x474748

    goto :goto_0

    :cond_1
    const v2, -0xa9aba6

    :goto_0
    const/16 v3, 0x100

    new-array v3, v3, [I

    .line 397
    const/4 v4, 0x0

    move v5, v4

    :goto_1
    const/16 v6, 0x10

    if-ge v5, v6, :cond_5

    move v7, v4

    :goto_2
    if-ge v7, v6, :cond_4

    .line 398
    mul-int/lit8 v8, p1, 0x40

    div-int/lit8 v9, v5, 0x8

    const/4 v10, 0x2

    mul-int/2addr v9, v10

    div-int/lit8 v11, v7, 0x8

    add-int/2addr v9, v11

    mul-int/2addr v9, v6

    add-int/2addr v8, v9

    and-int/lit8 v9, v5, 0x7

    mul-int/2addr v9, v10

    add-int/2addr v8, v9

    .line 399
    iget-object v9, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->font:[B

    aget-byte v9, v9, v8

    and-int/lit16 v9, v9, 0xff

    iget-object v11, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->font:[B

    const/4 v12, 0x1

    add-int/2addr v8, v12

    aget-byte v8, v11, v8

    and-int/lit16 v8, v8, 0xff

    shl-int/lit8 v8, v8, 0x8

    or-int/2addr v8, v9

    .line 400
    and-int/lit8 v9, v7, 0x7

    rsub-int/lit8 v9, v9, 0x7

    mul-int/2addr v9, v10

    shr-int/2addr v8, v9

    and-int/lit8 v8, v8, 0x3

    .line 401
    mul-int/lit8 v9, v5, 0x10

    add-int/2addr v9, v7

    if-ne v8, v12, :cond_2

    move v8, p2

    goto :goto_3

    :cond_2
    if-ne v8, v10, :cond_3

    move v8, v2

    goto :goto_3

    :cond_3
    move v8, v4

    :goto_3
    aput v8, v3, v9

    .line 397
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    :cond_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 403
    :cond_5
    sget-object p1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v3, v6, v6, p1}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->glyphs:Ljava/util/Map;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p2, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method private info(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;)V
    .locals 13

    .line 289
    move-object v8, p0

    move-object v9, p1

    move-object v10, p2

    move-object/from16 v11, p3

    const-string v6, "PROFILE"

    const v7, -0x8d391d

    const/16 v2, 0x51

    const/16 v3, 0x12

    const/16 v4, 0xef

    const/16 v5, 0x1f

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->section(Landroid/graphics/Canvas;IIIILjava/lang/String;I)V

    .line 290
    const/16 v5, 0x35

    const v6, -0x110407

    const/16 v2, 0x52

    const/16 v3, 0x20

    const/16 v4, 0xee

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->panel(Landroid/graphics/Canvas;IIIII)V

    .line 291
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "OT/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ot:Ljava/lang/String;

    const/16 v2, 0xa

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->fit(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const v5, -0xbfb9b6

    const/16 v6, 0x9

    const/16 v3, 0x56

    const/16 v4, 0x2a

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 292
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "IDNo."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->trainerId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0xa6

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 293
    const-string v2, "TYPE/"

    const/16 v3, 0x56

    const/16 v4, 0x33

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 294
    iget v0, v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->type1:I

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->typeName(I)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x77

    const/16 v2, 0x2c

    invoke-direct {p0, p1, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->type(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 295
    iget v0, v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->type2:I

    if-ltz v0, :cond_0

    iget v0, v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->type2:I

    iget v1, v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->type1:I

    if-eq v0, v1, :cond_0

    iget v0, v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->type2:I

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->typeName(I)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xa4

    invoke-direct {p0, p1, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->type(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 296
    :cond_0
    const-string v6, "ABILITY"

    const v7, -0x883d24

    const/16 v2, 0x51

    const/16 v3, 0x37

    const/16 v4, 0xef

    const/16 v5, 0x44

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->section(Landroid/graphics/Canvas;IIIILjava/lang/String;I)V

    .line 297
    const/16 v5, 0x5d

    const v6, -0x120812

    const/16 v2, 0x52

    const/16 v3, 0x45

    const/16 v4, 0xee

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->panel(Landroid/graphics/Canvas;IIIII)V

    .line 298
    iget-object v0, v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->abilityName:Ljava/lang/String;

    const/16 v12, 0x16

    invoke-static {v0, v12}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->fit(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    const v5, -0xbfb9b6

    const/16 v6, 0xa

    const/16 v3, 0x56

    const/16 v4, 0x4f

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 299
    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->abilityDescription:Ljava/lang/String;

    const/16 v6, 0x9

    const/4 v7, 0x2

    const/16 v4, 0x59

    const/16 v5, 0x94

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->wrapped(Landroid/graphics/Canvas;Ljava/lang/String;IIIII)V

    .line 300
    const-string v6, "TRAINER MEMO"

    const v7, -0x8e4128

    const/16 v2, 0x51

    const/16 v3, 0x60

    const/16 v4, 0xef

    const/16 v5, 0x6d

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->section(Landroid/graphics/Canvas;IIIILjava/lang/String;I)V

    .line 301
    const/16 v5, 0x9e

    const v6, -0xf0407

    const/16 v2, 0x52

    const/16 v3, 0x6e

    const/16 v4, 0xee

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->panel(Landroid/graphics/Canvas;IIIII)V

    .line 302
    iget v0, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->nature:I

    if-ltz v0, :cond_1

    iget v0, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->nature:I

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->NATURES:[Ljava/lang/String;

    array-length v1, v1

    if-ge v0, v1, :cond_1

    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->NATURES:[Ljava/lang/String;

    iget v1, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->nature:I

    aget-object v0, v0, v1

    goto :goto_0

    :cond_1
    const-string v0, ""

    .line 303
    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " Nature,"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const v5, -0x5eb4dc

    const/16 v6, 0x9

    const/16 v3, 0x56

    const/16 v4, 0x7a

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 304
    :cond_2
    iget v0, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->metLevel:I

    if-lez v0, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "met at Lv."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->metLevel:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const v5, -0xbfb9b6

    const/16 v6, 0x9

    const/16 v3, 0x56

    const/16 v4, 0x88

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 305
    :cond_3
    iget-object v0, v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->metPlace:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->metPlace:Ljava/lang/String;

    invoke-static {v0, v12}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->fit(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    const v5, -0x55b1dc

    const/16 v6, 0x9

    const/16 v3, 0x56

    const/16 v4, 0x97

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 306
    :cond_4
    return-void
.end method

.method private measure(Ljava/lang/String;I)I
    .locals 5

    .line 376
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->font:[B

    if-eqz v0, :cond_2

    const/16 v0, 0xc

    if-gt p2, v0, :cond_2

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v0, v2, :cond_1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->characters:Lorg/json/JSONObject;

    add-int/lit8 v3, v0, 0x1

    invoke-virtual {p1, v0, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const/4 v4, -0x1

    invoke-virtual {v2, v0, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    if-gez v0, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    mul-int/2addr p1, p2

    div-int/lit8 p1, p1, 0x2

    return p1

    :cond_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->widths:[B

    aget-byte v0, v2, v0

    and-int/lit16 v0, v0, 0xff

    add-int/2addr v1, v0

    move v0, v3

    goto :goto_0

    :cond_1
    return v1

    .line 377
    :cond_2
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->paint:Landroid/graphics/Paint;

    int-to-float p2, p2

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->paint:Landroid/graphics/Paint;

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p1

    float-to-int p1, p1

    return p1
.end method

.method private moves(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;Z)V
    .locals 20

    .line 329
    move-object/from16 v0, p2

    move-object/from16 v1, p3

    if-eqz p4, :cond_0

    const v2, -0xaf4779

    goto :goto_0

    :cond_0
    const v2, -0x2ec413

    .line 330
    :goto_0
    const/16 v8, 0x1f

    const-string v9, "MOVES"

    const/16 v5, 0x51

    const/16 v6, 0x12

    const/16 v7, 0xef

    move-object/from16 v3, p0

    move-object/from16 v4, p1

    move v10, v2

    invoke-direct/range {v3 .. v10}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->section(Landroid/graphics/Canvas;IIIILjava/lang/String;I)V

    .line 331
    if-eqz p4, :cond_1

    const v3, -0x93b07

    goto :goto_1

    :cond_1
    const v3, -0x521f19

    :goto_1
    move v10, v3

    const/16 v6, 0x52

    const/16 v7, 0x20

    const/16 v8, 0xee

    const/16 v9, 0x66

    move-object/from16 v4, p0

    move-object/from16 v5, p1

    invoke-direct/range {v4 .. v10}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->panel(Landroid/graphics/Canvas;IIIII)V

    .line 332
    const/4 v11, 0x0

    move v3, v11

    :goto_2
    const/4 v4, 0x4

    if-ge v3, v4, :cond_8

    .line 333
    mul-int/lit8 v4, v3, 0xf

    add-int/lit8 v4, v4, 0x2c

    .line 334
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    aget v5, v5, v3

    .line 335
    if-nez v5, :cond_2

    const-string v6, "-"

    goto :goto_3

    :cond_2
    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->moveNames:[Ljava/lang/String;

    aget-object v6, v6, v3

    if-eqz v6, :cond_3

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->moveNames:[Ljava/lang/String;

    aget-object v6, v6, v3

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_3

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->moveNames:[Ljava/lang/String;

    aget-object v6, v6, v3

    goto :goto_3

    :cond_3
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "MOVE "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 336
    :goto_3
    if-eqz p4, :cond_4

    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->contestTypes:[Ljava/lang/String;

    aget-object v7, v7, v3

    const-string v8, "SMART"

    goto :goto_4

    :cond_4
    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->moveTypes:[Ljava/lang/String;

    aget-object v7, v7, v3

    const-string v8, "???"

    :goto_4
    invoke-static {v7, v8}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->empty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    add-int/lit8 v8, v4, -0x9

    const/16 v9, 0x54

    move-object/from16 v10, p0

    move-object/from16 v15, p1

    invoke-direct {v10, v15, v7, v9, v8}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->type(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 337
    const/16 v7, 0xd

    invoke-static {v6, v7}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->fit(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v14

    const v17, -0xbfb9b6

    const/16 v18, 0x9

    const/16 v6, 0x73

    move-object/from16 v12, p0

    move-object/from16 v13, p1

    move v15, v6

    move/from16 v16, v4

    invoke-direct/range {v12 .. v18}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 338
    if-lez v5, :cond_7

    .line 339
    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->maxPp:[I

    aget v5, v5, v3

    if-lez v5, :cond_5

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->maxPp:[I

    aget v5, v5, v3

    goto :goto_5

    :cond_5
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxPp:[I

    aget v5, v5, v3

    .line 340
    :goto_5
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "PP"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->pp:[I

    aget v7, v7, v3

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    if-lez v5, :cond_6

    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    goto :goto_6

    :cond_6
    const-string v5, "--"

    :goto_6
    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    const v17, -0xbfb9b6

    const/16 v18, 0x8

    const/16 v15, 0xc3

    move-object/from16 v12, p0

    move-object/from16 v13, p1

    move/from16 v16, v4

    invoke-direct/range {v12 .. v18}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 332
    :cond_7
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_2

    .line 343
    :cond_8
    move-object/from16 v10, p0

    const/16 v8, 0x77

    const-string v9, "DESCRIPTION"

    const/16 v5, 0x51

    const/16 v6, 0x6a

    const/16 v7, 0xef

    move-object/from16 v3, p0

    move-object/from16 v4, p1

    move v10, v2

    invoke-direct/range {v3 .. v10}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->section(Landroid/graphics/Canvas;IIIILjava/lang/String;I)V

    .line 344
    if-eqz p4, :cond_9

    const/16 v0, -0xb2f

    goto :goto_7

    :cond_9
    const v0, -0x60008

    :goto_7
    move/from16 v18, v0

    const/16 v14, 0x52

    const/16 v15, 0x78

    const/16 v16, 0xee

    const/16 v17, 0x9e

    move-object/from16 v12, p0

    move-object/from16 v13, p1

    invoke-direct/range {v12 .. v18}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->panel(Landroid/graphics/Canvas;IIIII)V

    .line 345
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->moveDescriptions:[Ljava/lang/String;

    aget-object v0, v0, v11

    if-nez v0, :cond_a

    const-string v0, ""

    goto :goto_8

    :cond_a
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->moveDescriptions:[Ljava/lang/String;

    aget-object v0, v0, v11

    :goto_8
    move-object v14, v0

    .line 346
    const/16 v18, 0x9

    const/16 v19, 0x2

    const/16 v15, 0x57

    const/16 v16, 0x88

    const/16 v17, 0x90

    move-object/from16 v12, p0

    move-object/from16 v13, p1

    invoke-direct/range {v12 .. v19}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->wrapped(Landroid/graphics/Canvas;Ljava/lang/String;IIIII)V

    .line 347
    return-void
.end method

.method private nativeBackground(Landroid/graphics/Canvas;I)Z
    .locals 2

    .line 132
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "hud/native/summary_page_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, ".png"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->sprite(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p2

    .line 133
    if-eqz p2, :cond_1

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    const/16 v1, 0xf0

    if-ne v0, v1, :cond_1

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    const/16 v1, 0xa0

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 134
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->paint:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 135
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {p1, p2, v1, v1, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 136
    const/4 p1, 0x1

    return p1

    .line 133
    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method private nativeBadge(Landroid/graphics/Canvas;Ljava/lang/String;II)V
    .locals 14

    .line 240
    move-object/from16 v0, p2

    const-string v1, "POISON"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const v1, -0x5bbe5c

    :goto_0
    move v3, v1

    goto :goto_4

    :cond_0
    const-string v1, "FLYING"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const v1, -0x536b0a

    goto :goto_0

    .line 241
    :cond_1
    const-string v1, "GRASS"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const v1, -0xa56bcf

    :goto_1
    move v3, v1

    goto :goto_4

    :cond_2
    const-string v1, "DARK"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    const v1, -0x8ca5b6

    goto :goto_1

    .line 242
    :cond_3
    const-string v1, "NORMAL"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const v1, -0x7c848d

    :goto_2
    move v3, v1

    goto :goto_4

    :cond_4
    const-string v1, "SMART"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    const v1, -0x8c63c7

    goto :goto_2

    .line 243
    :cond_5
    const-string v1, "TOUGH"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    const v1, -0x2a4bae

    goto :goto_3

    :cond_6
    const v1, -0x9d9d9e

    :goto_3
    move v3, v1

    .line 244
    :goto_4
    add-int/lit8 v6, p3, 0x21

    add-int/lit8 v11, p4, 0xe

    move-object v1, p0

    move-object v2, p1

    move/from16 v4, p3

    move/from16 v5, p4

    move v7, v11

    invoke-direct/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->rect(Landroid/graphics/Canvas;IIIII)V

    .line 245
    const/4 v1, 0x7

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->fit(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v9

    add-int/lit8 v10, p3, 0x2

    const/4 v12, -0x1

    const/16 v13, 0x8

    move-object v7, p0

    move-object v8, p1

    invoke-direct/range {v7 .. v13}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 246
    return-void
.end method

.method private nativeCommon(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;)V
    .locals 13

    .line 141
    move-object v7, p0

    move-object v8, p1

    move-object v9, p2

    move-object/from16 v10, p3

    const/16 v5, 0x2b

    const/16 v6, 0x1f

    const v2, -0x63215c

    const/4 v3, 0x4

    const/16 v4, 0x12

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->rect(Landroid/graphics/Canvas;IIIII)V

    .line 142
    iget v0, v10, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->regionalDex:I

    if-ltz v0, :cond_0

    iget v0, v10, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->regionalDex:I

    goto :goto_0

    :cond_0
    iget v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    const/16 v1, 0x29

    if-ne v0, v1, :cond_1

    const/16 v0, 0x41

    goto :goto_0

    :cond_1
    iget v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    .line 143
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "No"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v3, "%03d"

    invoke-static {v2, v3, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const v5, -0x90922

    const/16 v6, 0x9

    const/4 v3, 0x5

    const/16 v4, 0x1f

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 144
    const/16 v0, 0x20

    move v10, v0

    :goto_1
    const/16 v0, 0x60

    if-ge v10, v0, :cond_4

    .line 145
    and-int/lit8 v11, v10, 0x1

    if-nez v11, :cond_2

    const v0, -0x21190a

    goto :goto_2

    :cond_2
    const v0, -0x90922

    :goto_2
    move v2, v0

    add-int/lit8 v12, v10, 0x1

    const/16 v3, 0x9

    const/16 v5, 0x48

    move-object v0, p0

    move-object v1, p1

    move v4, v10

    move v6, v12

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->rect(Landroid/graphics/Canvas;IIIII)V

    .line 146
    if-nez v11, :cond_3

    .line 147
    const/16 v3, 0x9

    const/16 v5, 0xa

    const v2, -0x90922

    move-object v0, p0

    move-object v1, p1

    move v4, v10

    move v6, v12

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->rect(Landroid/graphics/Canvas;IIIII)V

    .line 148
    const/16 v3, 0x47

    const/16 v5, 0x48

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->rect(Landroid/graphics/Canvas;IIIII)V

    .line 144
    :cond_3
    move v10, v12

    goto :goto_1

    .line 151
    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "battle_dex/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->shiny:Z

    if-eqz v1, :cond_5

    const-string v1, "shiny/"

    goto :goto_3

    :cond_5
    const-string v1, ""

    :goto_3
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".png"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->sprite(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 152
    if-nez v0, :cond_6

    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->sprite:Landroid/graphics/Bitmap;

    .line 153
    :cond_6
    const/4 v10, -0x1

    if-eqz v0, :cond_7

    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v1, 0x42000000    # 32.0f

    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->paint:Landroid/graphics/Paint;

    const/high16 v3, 0x41100000    # 9.0f

    invoke-virtual {p1, v0, v3, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 154
    :cond_7
    const/16 v5, 0x4d

    const/16 v6, 0x8e

    const v2, -0x63215c

    const/4 v3, 0x4

    const/16 v4, 0x63

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->rect(Landroid/graphics/Canvas;IIIII)V

    .line 155
    const/16 v6, 0x90

    const v2, -0x9d4b75

    const/16 v4, 0x8e

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->rect(Landroid/graphics/Canvas;IIIII)V

    .line 156
    const/16 v6, 0xa0

    const v2, -0xff959e

    const/16 v4, 0x90

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->rect(Landroid/graphics/Canvas;IIIII)V

    .line 157
    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->name:Ljava/lang/String;

    const/16 v1, 0xc

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->fit(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    const/4 v5, -0x1

    const/16 v6, 0xa

    const/4 v3, 0x5

    const/16 v4, 0x72

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 158
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->name:Ljava/lang/String;

    const/16 v2, 0xb

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->fit(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x82

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 159
    const-string v0, "hud/native/summary_ball.png"

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->sprite(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 160
    if-eqz v0, :cond_8

    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v1, 0x42f00000    # 120.0f

    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {p1, v0, v3, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 161
    :cond_8
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Lv"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v5, -0x1

    const/16 v6, 0xa

    const/16 v3, 0x1f

    const/16 v4, 0x90

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 162
    iget v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->gender:I

    const/16 v1, 0xfe

    if-ne v0, v1, :cond_9

    const v5, -0x42a5ae

    const/16 v6, 0xa

    const-string v2, "\u2640"

    const/16 v3, 0x42

    const/16 v4, 0x90

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    goto :goto_4

    .line 163
    :cond_9
    iget v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->gender:I

    if-nez v0, :cond_a

    const v5, -0x9d6322

    const/16 v6, 0xa

    const-string v2, "\u2642"

    const/16 v3, 0x42

    const/16 v4, 0x90

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 164
    :cond_a
    :goto_4
    return-void
.end method

.method private nativeInfo(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;)V
    .locals 8

    .line 168
    const/16 v5, 0xee

    const/16 v6, 0x30

    const v2, -0x63215c

    const/16 v3, 0x55

    const/16 v4, 0x21

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->rect(Landroid/graphics/Canvas;IIIII)V

    .line 169
    const/16 v6, 0x40

    const v2, -0x90001

    const/16 v4, 0x30

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->rect(Landroid/graphics/Canvas;IIIII)V

    .line 170
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "OT/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ot:Ljava/lang/String;

    const/16 v2, 0xb

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->fit(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v5, -0x1

    const/16 v6, 0x9

    const/16 v3, 0x56

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 171
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "IDNo"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->trainerId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0xad

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 172
    const-string v2, "TYPE/"

    const/16 v3, 0x56

    const/16 v4, 0x3f

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 173
    iget v0, p3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->type1:I

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->typeName(I)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x77

    const/16 v2, 0x31

    invoke-direct {p0, p1, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->nativeBadge(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 174
    iget v0, p3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->type2:I

    if-ltz v0, :cond_0

    iget v0, p3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->type2:I

    iget v1, p3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->type1:I

    if-eq v0, v1, :cond_0

    iget v0, p3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->type2:I

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->typeName(I)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xa3

    invoke-direct {p0, p1, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->nativeBadge(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 175
    :cond_0
    const/16 v5, 0xee

    const/16 v6, 0x58

    const v2, -0x63215c

    const/16 v3, 0x55

    const/16 v4, 0x4a

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->rect(Landroid/graphics/Canvas;IIIII)V

    .line 176
    const/16 v6, 0x67

    const v2, -0x90001

    const/16 v4, 0x58

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->rect(Landroid/graphics/Canvas;IIIII)V

    .line 177
    iget-object v0, p3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->abilityName:Ljava/lang/String;

    const/16 v1, 0x18

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->fit(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    const v5, -0xb5bec7

    const/16 v6, 0xa

    const/16 v3, 0x57

    const/16 v4, 0x59

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 178
    iget-object v2, p3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->abilityDescription:Ljava/lang/String;

    const/16 v6, 0x9

    const/4 v7, 0x1

    const/16 v4, 0x68

    const/16 v5, 0x93

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->wrapped(Landroid/graphics/Canvas;Ljava/lang/String;IIIII)V

    .line 179
    const/16 v5, 0xee

    const/16 v6, 0x9f

    const v2, -0x90001

    const/16 v3, 0x55

    const/16 v4, 0x71

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->rect(Landroid/graphics/Canvas;IIIII)V

    .line 180
    iget v0, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->nature:I

    if-ltz v0, :cond_1

    iget v0, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->nature:I

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->NATURES:[Ljava/lang/String;

    array-length v1, v1

    if-ge v0, v1, :cond_1

    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->NATURES:[Ljava/lang/String;

    iget v1, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->nature:I

    aget-object v0, v0, v1

    goto :goto_0

    :cond_1
    const-string v0, ""

    .line 181
    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " Nature,"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const v5, -0x19f7f8

    const/16 v6, 0x9

    const/16 v3, 0x57

    const/16 v4, 0x80

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 182
    :cond_2
    iget v0, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->metLevel:I

    if-lez v0, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "met at Lv"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->metLevel:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const v5, -0xb5bec7

    const/16 v6, 0x9

    const/16 v3, 0x57

    const/16 v4, 0x8f

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 183
    :cond_3
    iget-object v0, p3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->metPlace:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->metPlace:Ljava/lang/String;

    const/16 v1, 0x17

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->fit(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    const v5, -0x19f7f8

    const/16 v6, 0x9

    const/16 v3, 0x57

    const/16 v4, 0x9e

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 184
    :cond_4
    return-void
.end method

.method private nativeMoves(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;Z)V
    .locals 17

    .line 219
    move-object/from16 v0, p2

    move-object/from16 v1, p3

    if-eqz p4, :cond_0

    const v2, -0x115b01

    goto :goto_0

    :cond_0
    const v2, -0x532122

    :goto_0
    move v5, v2

    .line 220
    nop

    .line 221
    const/16 v8, 0xee

    const/16 v9, 0x5f

    const/16 v6, 0x54

    const/16 v7, 0x22

    move-object/from16 v3, p0

    move-object/from16 v4, p1

    invoke-direct/range {v3 .. v9}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->rect(Landroid/graphics/Canvas;IIIII)V

    .line 222
    const/4 v2, 0x0

    move v3, v2

    :goto_1
    const/4 v4, 0x4

    if-ge v3, v4, :cond_8

    .line 223
    mul-int/lit8 v4, v3, 0xf

    add-int/lit8 v4, v4, 0x22

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    aget v5, v5, v3

    .line 224
    if-nez v5, :cond_1

    const-string v6, "-"

    goto :goto_2

    :cond_1
    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->moveNames:[Ljava/lang/String;

    aget-object v6, v6, v3

    if-eqz v6, :cond_2

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->moveNames:[Ljava/lang/String;

    aget-object v6, v6, v3

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_2

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->moveNames:[Ljava/lang/String;

    aget-object v6, v6, v3

    goto :goto_2

    :cond_2
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "MOVE "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 225
    :goto_2
    if-lez v5, :cond_4

    if-eqz p4, :cond_3

    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->contestTypes:[Ljava/lang/String;

    aget-object v7, v7, v3

    const-string v8, "SMART"

    goto :goto_3

    :cond_3
    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->moveTypes:[Ljava/lang/String;

    aget-object v7, v7, v3

    const-string v8, "???"

    :goto_3
    invoke-static {v7, v8}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->empty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0x54

    move-object/from16 v15, p0

    move-object/from16 v14, p1

    invoke-direct {v15, v14, v7, v8, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->nativeBadge(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    goto :goto_4

    :cond_4
    move-object/from16 v15, p0

    move-object/from16 v14, p1

    .line 226
    :goto_4
    const/16 v7, 0xd

    invoke-static {v6, v7}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->fit(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v11

    add-int/lit8 v4, v4, 0xe

    const/16 v6, 0x9

    const/16 v12, 0x77

    const v7, -0xb5bec7

    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move v13, v4

    move v14, v7

    move v15, v6

    invoke-direct/range {v9 .. v15}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 227
    if-lez v5, :cond_7

    .line 228
    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->maxPp:[I

    aget v5, v5, v3

    if-lez v5, :cond_5

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->maxPp:[I

    aget v5, v5, v3

    goto :goto_5

    :cond_5
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxPp:[I

    aget v5, v5, v3

    .line 229
    :goto_5
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "PP"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->pp:[I

    aget v8, v8, v3

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, "/"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    if-lez v5, :cond_6

    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    goto :goto_6

    :cond_6
    const-string v5, "--"

    :goto_6
    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    const/16 v12, 0xc2

    const/16 v15, 0x9

    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move v13, v4

    move v14, v7

    invoke-direct/range {v9 .. v15}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 230
    goto :goto_7

    :cond_7
    const/16 v12, 0xd9

    const/16 v15, 0x9

    const-string v11, "--"

    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move v13, v4

    move v14, v7

    invoke-direct/range {v9 .. v15}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 222
    :goto_7
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_1

    .line 232
    :cond_8
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->moveDescriptions:[Ljava/lang/String;

    aget-object v0, v0, v2

    if-nez v0, :cond_9

    const-string v0, ""

    goto :goto_8

    :cond_9
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->moveDescriptions:[Ljava/lang/String;

    aget-object v0, v0, v2

    .line 233
    :goto_8
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_b

    .line 234
    if-eqz p4, :cond_a

    const/16 v1, -0x933

    goto :goto_9

    :cond_a
    const v1, -0x9000a

    :goto_9
    move v11, v1

    const/16 v14, 0xee

    const/16 v15, 0x99

    const/16 v12, 0x54

    const/16 v13, 0x79

    move-object/from16 v9, p0

    move-object/from16 v10, p1

    invoke-direct/range {v9 .. v15}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->rect(Landroid/graphics/Canvas;IIIII)V

    .line 235
    const/16 v15, 0x9

    const/16 v16, 0x2

    const/16 v12, 0x56

    const/16 v13, 0x87

    const/16 v14, 0x94

    move-object v11, v0

    invoke-direct/range {v9 .. v16}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->wrapped(Landroid/graphics/Canvas;Ljava/lang/String;IIIII)V

    .line 237
    :cond_b
    return-void
.end method

.method private nativeSkills(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;)V
    .locals 22

    .line 188
    move-object/from16 v0, p2

    move-object/from16 v1, p3

    const/16 v7, 0x9f

    const/16 v8, 0x2c

    const v4, -0x90012

    const/16 v5, 0x54

    const/16 v6, 0x21

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->rect(Landroid/graphics/Canvas;IIIII)V

    .line 189
    const/16 v14, 0xee

    const/16 v15, 0x2c

    const v11, -0x90012

    const/16 v12, 0xa4

    const/16 v13, 0x21

    move-object/from16 v9, p0

    move-object/from16 v10, p1

    invoke-direct/range {v9 .. v15}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->rect(Landroid/graphics/Canvas;IIIII)V

    .line 190
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->held:Ljava/lang/String;

    if-eqz v2, :cond_1

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->held:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->held:Ljava/lang/String;

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_1
    :goto_0
    const-string v2, "NONE"

    .line 191
    :goto_1
    const/16 v3, 0xc

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->fit(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    const v9, -0xb5bec7

    const/16 v10, 0x9

    const/16 v7, 0x69

    const/16 v8, 0x2f

    move-object/from16 v4, p0

    move-object/from16 v5, p1

    invoke-direct/range {v4 .. v10}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 192
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->ribbon:Ljava/lang/String;

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->fit(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0xb9

    invoke-direct/range {v4 .. v10}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 193
    const/16 v16, 0x82

    const/16 v17, 0x67

    const v13, -0x322185

    const/16 v14, 0x54

    const/16 v15, 0x3b

    move-object/from16 v11, p0

    move-object/from16 v12, p1

    invoke-direct/range {v11 .. v17}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->rect(Landroid/graphics/Canvas;IIIII)V

    const/16 v7, 0xb0

    const/16 v8, 0x67

    const v4, -0x90012

    const/16 v5, 0x82

    const/16 v6, 0x3b

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->rect(Landroid/graphics/Canvas;IIIII)V

    .line 194
    const/16 v14, 0xd8

    const/16 v15, 0x67

    const v11, -0x322185

    const/16 v12, 0xb0

    const/16 v13, 0x3b

    move-object/from16 v9, p0

    move-object/from16 v10, p1

    invoke-direct/range {v9 .. v15}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->rect(Landroid/graphics/Canvas;IIIII)V

    const/16 v7, 0xee

    const/16 v5, 0xd8

    invoke-direct/range {v2 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->rect(Landroid/graphics/Canvas;IIIII)V

    .line 195
    const-string v2, "ATTACK"

    const-string v3, "DEFENSE"

    const-string v4, "HP"

    filled-new-array {v4, v2, v3}, [Ljava/lang/String;

    move-result-object v2

    .line 196
    const-string v3, "SP.DEF"

    const-string v4, "SPEED"

    const-string v5, "SP.ATK"

    filled-new-array {v5, v3, v4}, [Ljava/lang/String;

    move-result-object v3

    .line 197
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->attack:I

    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->defense:I

    invoke-static {v6}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    filled-new-array {v4, v5, v6}, [Ljava/lang/String;

    move-result-object v4

    .line 198
    iget v5, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->spAttack:I

    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->spDefense:I

    invoke-static {v6}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    iget v7, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->speed:I

    invoke-static {v7}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v7

    filled-new-array {v5, v6, v7}, [Ljava/lang/String;

    move-result-object v5

    .line 199
    const/4 v6, 0x0

    move v7, v6

    :goto_2
    const/4 v8, 0x3

    if-ge v7, v8, :cond_2

    .line 200
    mul-int/lit8 v8, v7, 0xf

    add-int/lit8 v8, v8, 0x48

    .line 201
    aget-object v11, v2, v7

    const/4 v14, -0x1

    const/16 v15, 0x9

    const/16 v12, 0x57

    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move v13, v8

    invoke-direct/range {v9 .. v15}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 202
    aget-object v11, v4, v7

    const v14, -0xb5bec7

    const/16 v12, 0x85

    invoke-direct/range {v9 .. v15}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 203
    aget-object v11, v3, v7

    const/4 v14, -0x1

    const/16 v12, 0xb1

    invoke-direct/range {v9 .. v15}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 204
    aget-object v11, v5, v7

    const v14, -0xb5bec7

    const/16 v12, 0xdc

    invoke-direct/range {v9 .. v15}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 199
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 206
    :cond_2
    const/16 v13, 0xa8

    const/16 v14, 0x96

    const v10, -0x322185

    const/16 v11, 0x54

    const/16 v12, 0x72

    move-object/from16 v8, p0

    move-object/from16 v9, p1

    invoke-direct/range {v8 .. v14}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->rect(Landroid/graphics/Canvas;IIIII)V

    const/16 v20, 0xee

    const/16 v21, 0x96

    const v17, -0x90012

    const/16 v18, 0xa8

    const/16 v19, 0x72

    move-object/from16 v15, p0

    move-object/from16 v16, p1

    invoke-direct/range {v15 .. v21}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->rect(Landroid/graphics/Canvas;IIIII)V

    .line 207
    const/4 v12, -0x1

    const/16 v13, 0x9

    const-string v9, "EXP.POINTS"

    const/16 v10, 0x56

    const/16 v11, 0x84

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    invoke-direct/range {v7 .. v13}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 208
    iget v2, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experience:I

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v9

    const v12, -0xb5bec7

    const/16 v10, 0xd7

    invoke-direct/range {v7 .. v13}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 209
    const/16 v19, -0x1

    const/16 v20, 0x9

    const-string v16, "NEXT LV."

    const/16 v17, 0x56

    const/16 v18, 0x94

    move-object/from16 v14, p0

    move-object/from16 v15, p1

    invoke-direct/range {v14 .. v20}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 210
    iget v2, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->experienceNextLevel:I

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experience:I

    if-le v2, v3, :cond_3

    .line 211
    iget v2, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->experienceNextLevel:I

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experience:I

    sub-int/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v9

    const v12, -0xb5bec7

    const/16 v13, 0x9

    const/16 v10, 0xdd

    const/16 v11, 0x94

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    invoke-direct/range {v7 .. v13}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 212
    :cond_3
    iget v2, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experienceAtLevel:I

    const/16 v3, 0x64

    if-ltz v2, :cond_4

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->experienceNextLevel:I

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experienceAtLevel:I

    if-le v2, v4, :cond_4

    .line 213
    iget v2, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experience:I

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experienceAtLevel:I

    sub-int/2addr v2, v4

    mul-int/2addr v2, v3

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->experienceNextLevel:I

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experienceAtLevel:I

    sub-int/2addr v1, v0

    div-int/2addr v2, v1

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v6, v0}, Ljava/lang/Math;->max(II)I

    move-result v6

    goto :goto_3

    :cond_4
    nop

    .line 214
    :goto_3
    const/16 v12, 0xef

    const/16 v13, 0x9d

    const v9, -0x8ca52b

    const/16 v10, 0xa5

    const/16 v11, 0x98

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    invoke-direct/range {v7 .. v13}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->rect(Landroid/graphics/Canvas;IIIII)V

    .line 215
    mul-int/lit8 v6, v6, 0x43

    div-int/2addr v6, v3

    add-int/lit16 v12, v6, 0xaa

    const/16 v13, 0x9b

    const v9, -0x1121e8

    const/16 v10, 0xaa

    const/16 v11, 0x99

    invoke-direct/range {v7 .. v13}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->rect(Landroid/graphics/Canvas;IIIII)V

    .line 216
    return-void
.end method

.method public static next(I)I
    .locals 0

    .line 60
    add-int/lit8 p0, p0, 0x1

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->page(I)I

    move-result p0

    return p0
.end method

.method public static page(I)I
    .locals 0

    .line 59
    rem-int/lit8 p0, p0, 0x4

    add-int/lit8 p0, p0, 0x4

    rem-int/lit8 p0, p0, 0x4

    return p0
.end method

.method private pageControls(Landroid/graphics/Canvas;)V
    .locals 13

    .line 124
    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x9

    if-ge v0, v1, :cond_0

    .line 125
    rsub-int/lit8 v1, v0, 0x4

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    rsub-int/lit8 v1, v1, 0x5

    .line 126
    rsub-int v5, v1, 0xa6

    add-int/lit8 v10, v0, 0x3

    add-int/lit8 v12, v0, 0x4

    const v4, -0x6cbc5b

    const/16 v7, 0xa6

    move-object v2, p0

    move-object v3, p1

    move v6, v10

    move v8, v12

    invoke-direct/range {v2 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->rect(Landroid/graphics/Canvas;IIIII)V

    .line 127
    add-int/lit16 v11, v1, 0xae

    const v8, -0x6cbc5b

    const/16 v9, 0xae

    move-object v6, p0

    move-object v7, p1

    invoke-direct/range {v6 .. v12}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->rect(Landroid/graphics/Canvas;IIIII)V

    .line 124
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 129
    :cond_0
    return-void
.end method

.method public static pageFromTap(FFI)I
    .locals 4

    .line 64
    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    const/high16 v1, 0x41880000    # 17.0f

    if-ltz v0, :cond_0

    cmpg-float v2, p1, v1

    if-gez v2, :cond_0

    const/high16 v2, 0x42ac0000    # 86.0f

    cmpl-float v2, p0, v2

    if-ltz v2, :cond_0

    const/high16 v2, 0x43160000    # 150.0f

    cmpg-float v2, p0, v2

    if-gez v2, :cond_0

    float-to-int p0, p0

    add-int/lit8 p0, p0, -0x56

    div-int/lit8 p0, p0, 0x10

    const/4 p1, 0x0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    const/4 p1, 0x3

    invoke-static {p1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    return p0

    .line 65
    :cond_0
    const/high16 v2, 0x432b0000    # 171.0f

    if-ltz v0, :cond_1

    cmpg-float v3, p1, v1

    if-gez v3, :cond_1

    const/high16 v3, 0x431c0000    # 156.0f

    cmpl-float v3, p0, v3

    if-ltz v3, :cond_1

    cmpg-float v3, p0, v2

    if-gez v3, :cond_1

    invoke-static {p2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->previous(I)I

    move-result p0

    return p0

    .line 66
    :cond_1
    if-ltz v0, :cond_2

    cmpg-float p1, p1, v1

    if-gez p1, :cond_2

    cmpl-float p1, p0, v2

    if-ltz p1, :cond_2

    const/high16 p1, 0x433b0000    # 187.0f

    cmpg-float p0, p0, p1

    if-gez p0, :cond_2

    invoke-static {p2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->next(I)I

    move-result p0

    return p0

    .line 67
    :cond_2
    invoke-static {p2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->page(I)I

    move-result p0

    return p0
.end method

.method private panel(Landroid/graphics/Canvas;IIIII)V
    .locals 7

    .line 354
    const v2, -0xb4766d

    move-object v0, p0

    move-object v1, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->rect(Landroid/graphics/Canvas;IIIII)V

    add-int/lit8 v3, p2, 0x2

    add-int/lit8 v4, p3, 0x2

    add-int/lit8 v5, p4, -0x2

    add-int/lit8 v6, p5, -0x2

    move v2, p6

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->rect(Landroid/graphics/Canvas;IIIII)V

    return-void
.end method

.method public static previous(I)I
    .locals 0

    .line 61
    add-int/lit8 p0, p0, -0x1

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->page(I)I

    move-result p0

    return p0
.end method

.method private read(Ljava/lang/String;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 414
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonBundleInput;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    .line 415
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x1000

    new-array v1, v1, [B

    .line 416
    :goto_0
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 417
    :cond_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 418
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 417
    :cond_1
    return-object v0

    .line 414
    :catchall_0
    move-exception v0

    if-eqz p1, :cond_2

    :try_start_1
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    throw v0
.end method

.method private rect(Landroid/graphics/Canvas;IIIII)V
    .locals 1

    .line 379
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float p2, p3

    int-to-float p3, p4

    int-to-float p4, p5

    int-to-float p5, p6

    iget-object p6, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {p1 .. p6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private section(Landroid/graphics/Canvas;IIIILjava/lang/String;I)V
    .locals 16

    .line 351
    const v2, -0xbc795d

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->rect(Landroid/graphics/Canvas;IIIII)V

    add-int/lit8 v6, p2, 0x2

    add-int/lit8 v7, p3, 0x2

    add-int/lit8 v8, p4, -0x2

    add-int/lit8 v13, p5, -0x2

    move-object/from16 v3, p0

    move-object/from16 v4, p1

    move/from16 v5, p7

    move v9, v13

    invoke-direct/range {v3 .. v9}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->rect(Landroid/graphics/Canvas;IIIII)V

    .line 352
    add-int/lit8 v12, p2, 0xc

    const v14, -0x60008

    const/16 v15, 0x9

    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move-object/from16 v11, p6

    invoke-direct/range {v9 .. v15}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 353
    return-void
.end method

.method private skills(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;)V
    .locals 19

    .line 309
    move-object/from16 v0, p2

    move-object/from16 v1, p3

    const-string v8, "ITEM"

    const v9, -0x172ad6

    const/16 v4, 0x51

    const/16 v5, 0x12

    const/16 v6, 0x9d

    const/16 v7, 0x1e

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v9}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->section(Landroid/graphics/Canvas;IIIILjava/lang/String;I)V

    .line 310
    const-string v16, "RIBBON"

    const v17, -0x172ad6

    const/16 v12, 0xa1

    const/16 v13, 0x12

    const/16 v14, 0xef

    const/16 v15, 0x1e

    move-object/from16 v10, p0

    move-object/from16 v11, p1

    invoke-direct/range {v10 .. v17}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->section(Landroid/graphics/Canvas;IIIILjava/lang/String;I)V

    .line 311
    const/16 v7, 0x2b

    const v8, -0x80615

    const/16 v4, 0x52

    const/16 v5, 0x1f

    const/16 v6, 0x9e

    invoke-direct/range {v2 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->panel(Landroid/graphics/Canvas;IIIII)V

    const/16 v14, 0x2b

    const v15, -0x80615

    const/16 v11, 0xa2

    const/16 v12, 0x1f

    const/16 v13, 0xee

    move-object/from16 v9, p0

    move-object/from16 v10, p1

    invoke-direct/range {v9 .. v15}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->panel(Landroid/graphics/Canvas;IIIII)V

    .line 312
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->held:Ljava/lang/String;

    if-eqz v2, :cond_1

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->held:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->held:Ljava/lang/String;

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_1
    :goto_0
    const-string v2, "NONE"

    :goto_1
    const/16 v3, 0xc

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->fit(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    const v9, -0xbfb9b6

    const/16 v10, 0x9

    const/16 v7, 0x58

    const/16 v8, 0x28

    move-object/from16 v4, p0

    move-object/from16 v5, p1

    invoke-direct/range {v4 .. v10}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 313
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->ribbon:Ljava/lang/String;

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->fit(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0xa9

    invoke-direct/range {v4 .. v10}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 314
    const-string v17, "STATS"

    const v18, -0x2048c6

    const/16 v13, 0x51

    const/16 v14, 0x2e

    const/16 v15, 0xef

    const/16 v16, 0x3b

    move-object/from16 v11, p0

    move-object/from16 v12, p1

    invoke-direct/range {v11 .. v18}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->section(Landroid/graphics/Canvas;IIIILjava/lang/String;I)V

    .line 315
    const/16 v7, 0x72

    const v8, -0xc0618

    const/16 v4, 0x52

    const/16 v5, 0x3c

    const/16 v6, 0xee

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->panel(Landroid/graphics/Canvas;IIIII)V

    .line 316
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0x55

    const/16 v8, 0x47

    const-string v5, "HP"

    move-object/from16 v3, p0

    move-object/from16 v4, p1

    invoke-direct/range {v3 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->stat(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;II)V

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->spAttack:I

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0xab

    const-string v5, "SP.ATK"

    invoke-direct/range {v3 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->stat(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;II)V

    .line 317
    iget v2, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->attack:I

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0x55

    const/16 v8, 0x52

    const-string v5, "ATTACK"

    invoke-direct/range {v3 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->stat(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;II)V

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->spDefense:I

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0xab

    const-string v5, "SP.DEF"

    invoke-direct/range {v3 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->stat(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;II)V

    .line 318
    iget v2, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->defense:I

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0x55

    const/16 v8, 0x5d

    const-string v5, "DEFENSE"

    invoke-direct/range {v3 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->stat(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;II)V

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->speed:I

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0xab

    const-string v5, "SPEED"

    invoke-direct/range {v3 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->stat(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;II)V

    .line 319
    const-string v15, "EXP."

    const v16, -0x1b3cc6

    const/16 v11, 0x51

    const/16 v12, 0x75

    const/16 v13, 0xef

    const/16 v14, 0x82

    move-object/from16 v9, p0

    move-object/from16 v10, p1

    invoke-direct/range {v9 .. v16}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->section(Landroid/graphics/Canvas;IIIILjava/lang/String;I)V

    .line 320
    const/16 v7, 0x9e

    const v8, -0xc0618

    const/16 v4, 0x52

    const/16 v5, 0x83

    const/16 v6, 0xee

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->panel(Landroid/graphics/Canvas;IIIII)V

    .line 321
    iget v2, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experience:I

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0x56

    const/16 v8, 0x8e

    const-string v5, "EXP.POINTS"

    move-object/from16 v3, p0

    move-object/from16 v4, p1

    invoke-direct/range {v3 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->stat(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;II)V

    .line 322
    iget v2, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->experienceNextLevel:I

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experience:I

    if-le v2, v3, :cond_2

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->experienceNextLevel:I

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experience:I

    sub-int/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0x56

    const/16 v8, 0x9a

    const-string v5, "NEXT LV."

    move-object/from16 v3, p0

    move-object/from16 v4, p1

    invoke-direct/range {v3 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->stat(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;II)V

    .line 323
    :cond_2
    iget v2, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experienceAtLevel:I

    const/4 v3, 0x0

    const/16 v4, 0x64

    if-ltz v2, :cond_3

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->experienceNextLevel:I

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experienceAtLevel:I

    if-le v2, v5, :cond_3

    .line 324
    iget v2, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experience:I

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experienceAtLevel:I

    sub-int/2addr v2, v5

    mul-int/2addr v2, v4

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->experienceNextLevel:I

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experienceAtLevel:I

    sub-int/2addr v1, v0

    div-int/2addr v2, v1

    goto :goto_2

    :cond_3
    move v2, v3

    .line 323
    :goto_2
    invoke-static {v4, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 325
    const/16 v10, 0xeb

    const/16 v11, 0x9c

    const v7, -0x787667

    const/16 v8, 0xae

    const/16 v9, 0x99

    move-object/from16 v5, p0

    move-object/from16 v6, p1

    invoke-direct/range {v5 .. v11}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->rect(Landroid/graphics/Canvas;IIIII)V

    mul-int/lit8 v0, v0, 0x3b

    div-int/2addr v0, v4

    add-int/lit16 v6, v0, 0xaf

    const/16 v7, 0x9b

    const/16 v3, -0x27d6

    const/16 v4, 0xaf

    const/16 v5, 0x9a

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    invoke-direct/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->rect(Landroid/graphics/Canvas;IIIII)V

    .line 326
    return-void
.end method

.method private sprite(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 4

    .line 406
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->sprites:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->sprites:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;

    return-object p1

    .line 407
    :cond_0
    nop

    .line 408
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "games/pokemon_team_rocket_edition_dragonsden/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonBundleInput;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 409
    :try_start_1
    invoke-static {v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 410
    if-eqz v1, :cond_2

    :try_start_2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    .line 408
    :catchall_0
    move-exception v2

    if-eqz v1, :cond_1

    :try_start_3
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v1

    :try_start_4
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw v2
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 410
    :catch_0
    move-exception v1

    .line 411
    :cond_2
    :goto_1
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->sprites:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method private stat(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;II)V
    .locals 7

    .line 349
    const v5, -0xbfb9b6

    const/16 v6, 0x8

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p4

    move v4, p5

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    mul-int/lit8 p2, p2, 0x5

    rsub-int/lit8 p2, p2, 0x46

    const/16 v0, 0x1b

    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    add-int v3, p4, p2

    move-object v0, p0

    move-object v2, p3

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    return-void
.end method

.method private text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V
    .locals 6

    .line 381
    if-nez p2, :cond_0

    return-void

    .line 382
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->font:[B

    if-eqz v0, :cond_4

    const/16 v0, 0xc

    if-gt p6, v0, :cond_4

    .line 383
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, -0x1

    if-ge v1, v2, :cond_2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->characters:Lorg/json/JSONObject;

    add-int/lit8 v4, v1, 0x1

    invoke-virtual {p2, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    if-gez v1, :cond_1

    move v1, v0

    goto :goto_1

    :cond_1
    move v1, v4

    goto :goto_0

    :cond_2
    const/4 v1, 0x1

    .line 384
    :goto_1
    if-eqz v1, :cond_4

    .line 385
    iget-object p6, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->paint:Landroid/graphics/Paint;

    const v1, -0x60008

    invoke-virtual {p6, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 386
    nop

    :goto_2
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p6

    if-ge v0, p6, :cond_3

    .line 387
    iget-object p6, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->characters:Lorg/json/JSONObject;

    add-int/lit8 v1, v0, 0x1

    invoke-virtual {p2, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p6, v0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p6

    .line 388
    invoke-direct {p0, p6, p5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->glyph(II)Landroid/graphics/Bitmap;

    move-result-object v0

    int-to-float v2, p3

    add-int/lit8 v4, p4, -0xe

    int-to-float v4, v4

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v4, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->widths:[B

    aget-byte p6, v0, p6

    and-int/lit16 p6, p6, 0xff

    add-int/2addr p3, p6

    .line 386
    move v0, v1

    goto :goto_2

    .line 389
    :cond_3
    return-void

    .line 392
    :cond_4
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->paint:Landroid/graphics/Paint;

    int-to-float p6, p6

    invoke-virtual {p5, p6}, Landroid/graphics/Paint;->setTextSize(F)V

    int-to-float p3, p3

    int-to-float p4, p4

    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, p5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 393
    return-void
.end method

.method private type(Landroid/graphics/Canvas;Ljava/lang/String;II)V
    .locals 8

    .line 356
    const-string v0, "POISON"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, -0x569e64

    :goto_0
    move v3, v0

    goto :goto_1

    :cond_0
    const-string v0, "FLYING"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const v0, -0x646d39

    goto :goto_0

    :cond_1
    const-string v0, "GRASS"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const v0, -0xa356bc

    goto :goto_0

    :cond_2
    const-string v0, "DARK"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const v0, -0x8fa6b6

    goto :goto_0

    :cond_3
    const-string v0, "NORMAL"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const v0, -0x575f78

    goto :goto_0

    :cond_4
    const v0, -0x877875

    goto :goto_0

    .line 357
    :goto_1
    add-int/lit8 v6, p3, 0x27

    add-int/lit8 v7, p4, 0xa

    move-object v1, p0

    move-object v2, p1

    move v4, p3

    move v5, p4

    invoke-direct/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->rect(Landroid/graphics/Canvas;IIIII)V

    const/4 v0, 0x7

    invoke-static {p2, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->fit(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    add-int/lit8 v4, p3, 0x2

    add-int/lit8 v5, p4, 0x8

    const v6, -0x60008

    const/16 v7, 0x8

    invoke-direct/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 358
    return-void
.end method

.method private static typeName(I)Ljava/lang/String;
    .locals 1

    .line 359
    if-ltz p0, :cond_0

    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->TYPES:[Ljava/lang/String;

    array-length v0, v0

    if-ge p0, v0, :cond_0

    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->TYPES:[Ljava/lang/String;

    aget-object p0, v0, p0

    goto :goto_0

    :cond_0
    const-string p0, "???"

    :goto_0
    return-object p0
.end method

.method private wrapped(Landroid/graphics/Canvas;Ljava/lang/String;IIIII)V
    .locals 16

    .line 363
    if-nez p2, :cond_0

    return-void

    .line 364
    :cond_0
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 365
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    move/from16 v3, p7

    if-ge v2, v3, :cond_4

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_4

    .line 366
    move-object v4, v0

    .line 367
    :goto_1
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_1

    move-object/from16 v5, p0

    move/from16 v14, p6

    invoke-direct {v5, v4, v14}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->measure(Ljava/lang/String;I)I

    move-result v7

    move/from16 v15, p5

    if-le v7, v15, :cond_2

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v7

    sub-int/2addr v7, v6

    invoke-virtual {v4, v1, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    :cond_1
    move-object/from16 v5, p0

    move/from16 v15, p5

    move/from16 v14, p6

    .line 368
    :cond_2
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v7

    if-ge v6, v7, :cond_3

    .line 369
    const/16 v6, 0x20

    invoke-virtual {v4, v6}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v6

    if-lez v6, :cond_3

    invoke-virtual {v4, v1, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 371
    :cond_3
    mul-int/lit8 v6, v2, 0xa

    add-int v11, p4, v6

    const v12, -0xbfb9b6

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move-object v9, v4

    move/from16 v10, p3

    move/from16 v13, p6

    invoke-direct/range {v7 .. v13}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIII)V

    .line 372
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 365
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    move-object/from16 v5, p0

    .line 374
    return-void
.end method


# virtual methods
.method public details(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;
    .locals 5

    .line 72
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;-><init>()V

    .line 73
    iget v1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->type1:I

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->type1:I

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->type2:I

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->type2:I

    .line 74
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->abilityName:Ljava/lang/String;

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->abilityName:Ljava/lang/String;

    .line 75
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->abilityDescription:Ljava/lang/String;

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->abilityDescription:Ljava/lang/String;

    .line 76
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->metPlace:Ljava/lang/String;

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->metPlace:Ljava/lang/String;

    .line 77
    iget v1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experienceNextLevel:I

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->experienceNextLevel:I

    .line 78
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxPp:[I

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->maxPp:[I

    const/4 v3, 0x0

    const/4 v4, 0x4

    invoke-static {v1, v3, v2, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 79
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moveNames:[Ljava/lang/String;

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->moveNames:[Ljava/lang/String;

    invoke-static {v1, v3, v2, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 80
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moveTypes:[Ljava/lang/String;

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->moveTypes:[Ljava/lang/String;

    invoke-static {v1, v3, v2, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 81
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->contestTypes:[Ljava/lang/String;

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->contestTypes:[Ljava/lang/String;

    invoke-static {v1, v3, v2, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 83
    :try_start_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->species:Lorg/json/JSONArray;

    if-nez v1, :cond_0

    new-instance v1, Lorg/json/JSONArray;

    new-instance v2, Ljava/lang/String;

    const-string v3, "games/pokemon_team_rocket_edition_dragonsden/battle_dex/species.json"

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->read(Ljava/lang/String;)[B

    move-result-object v3

    const-string v4, "UTF-8"

    invoke-direct {v2, v3, v4}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v1, v2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->species:Lorg/json/JSONArray;

    .line 84
    :cond_0
    iget v1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    if-lez v1, :cond_2

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->species:Lorg/json/JSONArray;

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-gt v1, v2, :cond_2

    .line 85
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->species:Lorg/json/JSONArray;

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    .line 86
    if-eqz v1, :cond_2

    const-string v2, "id"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    if-ne v2, p1, :cond_2

    .line 87
    iget p1, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->type1:I

    const/4 v2, -0x1

    if-gez p1, :cond_1

    const-string p1, "type1"

    invoke-virtual {v1, p1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->type1:I

    .line 88
    :cond_1
    iget p1, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->type2:I

    if-gez p1, :cond_2

    const-string p1, "type2"

    invoke-virtual {v1, p1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->type2:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 91
    :catch_0
    move-exception p1

    :cond_2
    :goto_0
    nop

    .line 92
    return-object v0
.end method

.method public draw(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;I)V
    .locals 1

    .line 95
    invoke-virtual {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->details(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;

    move-result-object v0

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->draw(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;ILcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;)V

    return-void
.end method

.method public draw(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;ILcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;)V
    .locals 3

    .line 97
    if-nez p2, :cond_0

    return-void

    .line 98
    :cond_0
    if-nez p4, :cond_1

    invoke-virtual {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->details(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;

    move-result-object p4

    .line 99
    :cond_1
    invoke-static {p3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->page(I)I

    move-result p3

    .line 100
    invoke-direct {p0, p1, p3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->nativeBackground(Landroid/graphics/Canvas;I)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    .line 101
    invoke-direct {p0, p1, p2, p4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->nativeCommon(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;)V

    .line 102
    packed-switch p3, :pswitch_data_0

    .line 106
    invoke-direct {p0, p1, p2, p4, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->nativeMoves(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;Z)V

    goto :goto_0

    .line 105
    :pswitch_0
    invoke-direct {p0, p1, p2, p4, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->nativeMoves(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;Z)V

    goto :goto_0

    .line 104
    :pswitch_1
    invoke-direct {p0, p1, p2, p4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->nativeSkills(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;)V

    goto :goto_0

    .line 103
    :pswitch_2
    invoke-direct {p0, p1, p2, p4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->nativeInfo(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;)V

    .line 108
    :goto_0
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->pageControls(Landroid/graphics/Canvas;)V

    .line 109
    return-void

    .line 111
    :cond_2
    invoke-direct {p0, p1, p3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->background(Landroid/graphics/Canvas;I)V

    .line 112
    invoke-direct {p0, p1, p2, p4, p3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->common(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;I)V

    .line 113
    packed-switch p3, :pswitch_data_1

    .line 117
    invoke-direct {p0, p1, p2, p4, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->moves(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;Z)V

    goto :goto_1

    .line 116
    :pswitch_3
    invoke-direct {p0, p1, p2, p4, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->moves(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;Z)V

    goto :goto_1

    .line 115
    :pswitch_4
    invoke-direct {p0, p1, p2, p4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->skills(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;)V

    goto :goto_1

    .line 114
    :pswitch_5
    invoke-direct {p0, p1, p2, p4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->info(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;)V

    .line 119
    :goto_1
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->pageControls(Landroid/graphics/Canvas;)V

    .line 120
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
    .end packed-switch
.end method
