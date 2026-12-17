.class public final Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;
.super Landroid/view/View;
.source "OdysseyNativeMenus.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus$Operations;
    }
.end annotation


# static fields
.field private static final BASE:Ljava/lang/String; = "odyssey_native/"

.field private static final INK:I = -0x9b9b9c

.field private static final NATURES:[Ljava/lang/String;

.field private static final TYPES:[Ljava/lang/String;

.field private static final WHITE:I = -0x1


# instance fields
.field private final abilities:Lorg/json/JSONObject;

.field private bagCursor:I

.field private bagReady:Z

.field private bagScroll:I

.field private final changed:Ljava/lang/Runnable;

.field private final characters:Lorg/json/JSONObject;

.field private choosingItem:Z

.field private choosingTarget:Z

.field private final destination:Landroid/graphics/RectF;

.field private downX:F

.field private downY:F

.field private final font:[B

.field private final frame:Landroid/graphics/Bitmap;

.field private final glyphs:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private message:Ljava/lang/String;

.field private mode:Ljava/lang/String;

.field private moveCursor:I

.field private moveDetail:Z

.field private moveFrom:I

.field private final moves:Lorg/json/JSONObject;

.field private operations:Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus$Operations;

.field private optionRow:I

.field private options:[Ljava/lang/String;

.field private final paint:Landroid/graphics/Paint;

.field private party:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;",
            ">;"
        }
    .end annotation
.end field

.field private partyCursor:I

.field private partyReady:Z

.field private pendingAction:Ljava/lang/String;

.field private pendingItem:I

.field private final pictures:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private pocket:I

.field private pockets:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;",
            ">;"
        }
    .end annotation
.end field

.field private final scaledPaint:Landroid/graphics/Paint;

.field private selected:I

.field private final smallFont:[B

.field private final smallWidths:[B

.field private summaryPage:I

.field private targetFrom:I

.field private tossAmount:I

.field private tossMaximum:I

.field private tossStage:I

.field private final widths:[B


# direct methods
.method static constructor <clinit>()V
    .locals 25

    .line 25
    const-string v23, "Careful"

    const-string v24, "Quirky"

    const-string v0, "Hardy"

    const-string v1, "Lonely"

    const-string v2, "Brave"

    const-string v3, "Adamant"

    const-string v4, "Naughty"

    const-string v5, "Bold"

    const-string v6, "Docile"

    const-string v7, "Relaxed"

    const-string v8, "Impish"

    const-string v9, "Lax"

    const-string v10, "Timid"

    const-string v11, "Hasty"

    const-string v12, "Serious"

    const-string v13, "Jolly"

    const-string v14, "Naive"

    const-string v15, "Modest"

    const-string v16, "Mild"

    const-string v17, "Quiet"

    const-string v18, "Bashful"

    const-string v19, "Rash"

    const-string v20, "Calm"

    const-string v21, "Gentle"

    const-string v22, "Sassy"

    filled-new-array/range {v0 .. v24}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->NATURES:[Ljava/lang/String;

    .line 26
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

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->TYPES:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/Runnable;)V
    .locals 26
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 49
    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 27
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->paint:Landroid/graphics/Paint;

    .line 28
    new-instance v1, Landroid/graphics/Paint;

    const/4 v2, 0x2

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->scaledPaint:Landroid/graphics/Paint;

    .line 29
    const/16 v1, 0xa0

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v3, 0xf0

    invoke-static {v3, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->frame:Landroid/graphics/Bitmap;

    .line 30
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->destination:Landroid/graphics/RectF;

    .line 31
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->pictures:Ljava/util/Map;

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->glyphs:Ljava/util/Map;

    .line 35
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->pockets:Ljava/util/List;

    .line 36
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->party:Ljava/util/List;

    .line 37
    const-string v1, "Bag"

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->mode:Ljava/lang/String;

    const-string v1, ""

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->message:Ljava/lang/String;

    .line 38
    const/4 v2, -0x1

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->selected:I

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->moveFrom:I

    .line 40
    iput v2, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->targetFrom:I

    .line 41
    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->pendingAction:Ljava/lang/String;

    .line 49
    move-object/from16 v1, p2

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->changed:Ljava/lang/Runnable;

    .line 50
    const-string v1, "font_normal.bin"

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->asset(Ljava/lang/String;)[B

    move-result-object v1

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->font:[B

    const-string v1, "width_normal.bin"

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->asset(Ljava/lang/String;)[B

    move-result-object v1

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->widths:[B

    const-string v1, "font_small.bin"

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->asset(Ljava/lang/String;)[B

    move-result-object v1

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->smallFont:[B

    const-string v1, "width_small.bin"

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->asset(Ljava/lang/String;)[B

    move-result-object v1

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->smallWidths:[B

    .line 51
    new-instance v1, Lorg/json/JSONObject;

    new-instance v2, Ljava/lang/String;

    const-string v3, "font_map.json"

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->asset(Ljava/lang/String;)[B

    move-result-object v3

    const-string v4, "UTF-8"

    invoke-direct {v2, v3, v4}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->characters:Lorg/json/JSONObject;

    .line 52
    new-instance v1, Lorg/json/JSONObject;

    new-instance v2, Ljava/lang/String;

    const-string v3, "moves.json"

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->asset(Ljava/lang/String;)[B

    move-result-object v3

    invoke-direct {v2, v3, v4}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->moves:Lorg/json/JSONObject;

    new-instance v1, Lorg/json/JSONObject;

    new-instance v2, Ljava/lang/String;

    const-string v3, "abilities.json"

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->asset(Ljava/lang/String;)[B

    move-result-object v3

    invoke-direct {v2, v3, v4}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->abilities:Lorg/json/JSONObject;

    .line 53
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->font:[B

    array-length v1, v1

    const v2, 0x8000

    if-ne v1, v2, :cond_1

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->widths:[B

    array-length v1, v1

    const/16 v2, 0x200

    if-ne v1, v2, :cond_1

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->smallFont:[B

    array-length v1, v1

    const/16 v3, 0x4000

    if-ne v1, v3, :cond_1

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->smallWidths:[B

    array-length v1, v1

    if-ne v1, v2, :cond_1

    .line 54
    const-string v24, "party_action_frame.png"

    const-string v25, "party_action_prompt.png"

    const-string v3, "bag_background.png"

    const-string v4, "bag_sprite.png"

    const-string v5, "bag_sprite_balls.png"

    const-string v6, "bag_sprite_key_open.png"

    const-string v7, "bag_arrow.png"

    const-string v8, "bag_arrow_left.png"

    const-string v9, "party_background.png"

    const-string v10, "party_empty_slots.png"

    const-string v11, "party_slot_selected.png"

    const-string v12, "party_slot_idle.png"

    const-string v13, "icon_plusle.png"

    const-string v14, "icon_minun.png"

    const-string v15, "icon_medica.png"

    const-string v16, "summary_background.png"

    const-string v17, "summary_stats_base.png"

    const-string v18, "summary_moves_base.png"

    const-string v19, "summary_detail_base.png"

    const-string v20, "summary_plusle.png"

    const-string v21, "summary_minun.png"

    const-string v22, "summary_shiny_star.png"

    const-string v23, "summary_ball.png"

    filled-new-array/range {v3 .. v25}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/16 v4, 0x17

    if-ge v3, v4, :cond_0

    aget-object v4, v1, v3

    .line 57
    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->picture(Ljava/lang/String;)Landroid/graphics/Bitmap;

    .line 54
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 58
    :cond_0
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 59
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->scaledPaint:Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setDither(Z)V

    .line 60
    const-string v1, "Odyssey Bag and Party menus"

    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 61
    return-void

    .line 53
    :cond_1
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Odyssey native font unavailable"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private adjacentPocket(I)I
    .locals 2

    .line 122
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->pocket:I

    :goto_0
    add-int/2addr v0, p1

    if-ltz v0, :cond_1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->pockets:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 123
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->pockets:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;->items:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    return v0

    .line 122
    :cond_0
    goto :goto_0

    .line 125
    :cond_1
    const/4 p1, -0x1

    return p1
.end method

.method private adjustScroll()V
    .locals 2

    .line 130
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->bagCursor:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->bagScroll:I

    if-ge v0, v1, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->bagCursor:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->bagScroll:I

    :cond_0
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->bagCursor:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->bagScroll:I

    add-int/lit8 v1, v1, 0x6

    if-lt v0, v1, :cond_1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->bagCursor:I

    add-int/lit8 v0, v0, -0x5

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->bagScroll:I

    :cond_1
    return-void
.end method

.method private asset(Ljava/lang/String;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 63
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "odyssey_native/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonBundleInput;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    .line 64
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 65
    :goto_0
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 66
    :cond_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 67
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 66
    :cond_1
    return-object v0

    .line 63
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

.method private bag(Landroid/graphics/Canvas;)V
    .locals 12

    .line 219
    const-string v0, "bag_background.png"

    const/4 v1, 0x0

    invoke-direct {p0, p1, v0, v1, v1}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 220
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->pocket:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-ne v0, v3, :cond_0

    const-string v0, "bag_sprite_key_open.png"

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->pocket:I

    if-ne v0, v2, :cond_1

    const-string v0, "bag_sprite_balls.png"

    goto :goto_0

    :cond_1
    const-string v0, "bag_sprite.png"

    :goto_0
    const/16 v4, 0x20

    const/16 v5, 0xf

    invoke-direct {p0, p1, v0, v5, v4}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 221
    const/4 v0, -0x1

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->adjacentPocket(I)I

    move-result v0

    if-ltz v0, :cond_2

    const-string v0, "bag_arrow_left.png"

    const/16 v4, 0x40

    invoke-direct {p0, p1, v0, v1, v4}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 222
    :cond_2
    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->adjacentPocket(I)I

    move-result v0

    if-ltz v0, :cond_3

    const/16 v0, 0x46

    const/16 v3, 0x41

    const-string v4, "bag_arrow.png"

    invoke-direct {p0, p1, v4, v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 223
    :cond_3
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->pockets:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "Items"

    goto :goto_1

    :cond_4
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->pocket:I

    if-ne v0, v2, :cond_5

    const-string v0, "Pok\u00e9 Ball"

    goto :goto_1

    :cond_5
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->pockets:Ljava/util/List;

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->pocket:I

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;->name:Ljava/lang/String;

    .line 224
    :goto_1
    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->crop(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v8

    const/4 v10, 0x5

    const/4 v11, -0x1

    const/16 v9, 0x1d

    move-object v6, p0

    move-object v7, p1

    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->label(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 225
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->bagReady:Z

    if-nez v0, :cond_6

    const/16 v6, 0x82

    const/4 v7, -0x1

    const-string v4, "Waiting for game RAM..."

    const/16 v5, 0x2d

    move-object v2, p0

    move-object v3, p1

    invoke-direct/range {v2 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->label(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    return-void

    .line 226
    :cond_6
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->items()Ljava/util/List;

    move-result-object v0

    .line 227
    move v2, v1

    :goto_2
    const/4 v3, 0x6

    if-ge v2, v3, :cond_a

    .line 228
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->bagScroll:I

    add-int/2addr v3, v2

    mul-int/lit8 v4, v2, 0x10

    add-int/lit8 v4, v4, 0x8

    .line 229
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    if-ge v3, v5, :cond_7

    .line 230
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    move-object v11, v5

    check-cast v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    .line 231
    iget-object v5, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->name:Ljava/lang/String;

    const/16 v6, 0x11

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->crop(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0x60

    const v10, -0x9b9b9c

    move-object v5, p0

    move-object v6, p1

    move v9, v4

    invoke-direct/range {v5 .. v10}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->label(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u00d7 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v6, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->quantity:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0xde

    move-object v5, p0

    move-object v6, p1

    invoke-direct/range {v5 .. v10}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->right(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 232
    goto :goto_3

    :cond_7
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    if-ne v3, v5, :cond_8

    const/16 v8, 0x60

    const v10, -0x9b9b9c

    const-string v7, "Cancel"

    move-object v5, p0

    move-object v6, p1

    move v9, v4

    invoke-direct/range {v5 .. v10}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->label(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 233
    :cond_8
    :goto_3
    iget v5, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->bagCursor:I

    if-ne v3, v5, :cond_9

    const/16 v8, 0x56

    const v10, -0x9b9b9c

    const-string v7, "\u25b6"

    move-object v5, p0

    move-object v6, p1

    move v9, v4

    invoke-direct/range {v5 .. v10}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->label(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 227
    :cond_9
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 235
    :cond_a
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->message:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_b

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->bagCursor:I

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_b

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->bagCursor:I

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->description:Ljava/lang/String;

    goto :goto_4

    :cond_b
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->message:Ljava/lang/String;

    .line 236
    :goto_4
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_d

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->bagCursor:I

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-lt v2, v3, :cond_c

    const-string v2, "Close Bag"

    goto :goto_5

    :cond_c
    const-string v2, ""

    .line 237
    :cond_d
    :goto_5
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->bagCursor:I

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_e

    .line 238
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->bagCursor:I

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->itemIcon(I)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 239
    if-eqz v0, :cond_e

    const/high16 v3, 0x42f80000    # 124.0f

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->paint:Landroid/graphics/Paint;

    const/high16 v5, 0x41000000    # 8.0f

    invoke-virtual {p1, v0, v5, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 241
    :cond_e
    const-string v0, "\\n"

    invoke-virtual {v2, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v2, v0

    const/16 v3, 0x72

    move v9, v3

    :goto_6
    if-ge v1, v2, :cond_10

    aget-object v3, v0, v1

    const/16 v4, 0x22

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->crop(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0x2e

    const/4 v8, -0x1

    move-object v3, p0

    move-object v4, p1

    move v7, v9

    invoke-direct/range {v3 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->label(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    add-int/lit8 v9, v9, 0xe

    const/16 v3, 0x8e

    if-le v9, v3, :cond_f

    goto :goto_7

    :cond_f
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 242
    :cond_10
    :goto_7
    return-void
.end method

.method private chooseOption()V
    .locals 7

    .line 136
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->options:[Ljava/lang/String;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->optionRow:I

    aget-object v0, v0, v1

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->options:[Ljava/lang/String;

    const/4 v1, 0x0

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->optionRow:I

    .line 137
    const-string v2, "Cancel"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->update()V

    return-void

    .line 138
    :cond_0
    const-string v3, "Summary"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->partyCursor:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->selected:I

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->summaryPage:I

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->moveCursor:I

    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->moveFrom:I

    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->moveDetail:Z

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->update()V

    return-void

    .line 139
    :cond_1
    const-string v3, "Switch"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_2

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->partyCursor:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->targetFrom:I

    const-string v0, "switch"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->pendingAction:Ljava/lang/String;

    iput-boolean v4, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->choosingTarget:Z

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->update()V

    return-void

    .line 140
    :cond_2
    const-string v3, "Item"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v5, "Take"

    const-string v6, "Give"

    if-eqz v3, :cond_4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->party:Ljava/util/List;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->partyCursor:I

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->heldItem:I

    const/4 v3, 0x2

    if-nez v0, :cond_3

    new-array v0, v3, [Ljava/lang/String;

    aput-object v6, v0, v1

    aput-object v2, v0, v4

    goto :goto_0

    :cond_3
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    aput-object v6, v0, v1

    aput-object v5, v0, v4

    aput-object v2, v0, v3

    :goto_0
    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->options:[Ljava/lang/String;

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->update()V

    return-void

    .line 141
    :cond_4
    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->party:Ljava/util/List;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->partyCursor:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v2, "take"

    const/4 v4, 0x0

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    return-void

    .line 142
    :cond_5
    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->mode:Ljava/lang/String;

    const-string v3, "Party"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 143
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->partyCursor:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->targetFrom:I

    iput-boolean v4, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->choosingItem:Z

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->bagScroll:I

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->bagCursor:I

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->pocket:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->update()V

    return-void

    .line 145
    :cond_6
    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->bagCursor:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->items()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-lt v2, v3, :cond_7

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->update()V

    return-void

    .line 146
    :cond_7
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->items()Ljava/util/List;

    move-result-object v2

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->bagCursor:I

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    iput v3, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->pendingItem:I

    .line 147
    const-string v3, "Toss"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->tossStage:I

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->tossAmount:I

    iget v0, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->quantity:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->tossMaximum:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->update()V

    return-void

    .line 148
    :cond_8
    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9

    const-string v0, "give"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->pendingAction:Ljava/lang/String;

    iput-boolean v4, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->choosingTarget:Z

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->partyCursor:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->update()V

    return-void

    .line 149
    :cond_9
    const-string v3, "Use"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 150
    iget v0, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    const/16 v3, 0x22

    if-lt v0, v3, :cond_a

    iget v0, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    const/16 v3, 0x25

    if-le v0, v3, :cond_b

    :cond_a
    iget v0, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    const/16 v3, 0x8a

    if-ne v0, v3, :cond_c

    :cond_b
    const-string v0, "Choose a move in the game."

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->message:Ljava/lang/String;

    goto :goto_3

    .line 151
    :cond_c
    iget v0, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    const/16 v3, 0xd

    if-lt v0, v3, :cond_d

    iget v0, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    const/16 v3, 0x21

    if-le v0, v3, :cond_11

    :cond_d
    iget v0, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    const/16 v3, 0x26

    if-eq v0, v3, :cond_11

    iget v0, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    const/16 v3, 0x85

    if-lt v0, v3, :cond_e

    iget v0, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    const/16 v3, 0x8e

    if-gt v0, v3, :cond_e

    goto :goto_2

    .line 152
    :cond_e
    iget v0, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    const/16 v1, 0x53

    if-eq v0, v1, :cond_10

    iget v0, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    const/16 v1, 0x54

    if-eq v0, v1, :cond_10

    iget v0, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    const/16 v1, 0x56

    if-ne v0, v1, :cond_f

    goto :goto_1

    .line 153
    :cond_f
    const-string v0, "Use this item in the game."

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->message:Ljava/lang/String;

    goto :goto_3

    .line 152
    :cond_10
    :goto_1
    iget v4, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v2, "use"

    const/4 v3, 0x0

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    return-void

    .line 151
    :cond_11
    :goto_2
    const-string v0, "use"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->pendingAction:Ljava/lang/String;

    iput-boolean v4, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->choosingTarget:Z

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->partyCursor:I

    .line 154
    :goto_3
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->update()V

    return-void

    .line 156
    :cond_12
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->update()V

    .line 157
    return-void
.end method

.method private clipped(Landroid/graphics/Canvas;Ljava/lang/String;III)V
    .locals 8

    .line 295
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    add-int/lit8 v1, p4, 0x10

    invoke-virtual {p1, p3, p4, p5, v1}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    const v7, -0x9b9b9c

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    move v6, p4

    invoke-direct/range {v2 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->label(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    return-void
.end method

.method private static crop(Ljava/lang/String;I)Ljava/lang/String;
    .locals 1

    .line 112
    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-gt v0, p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V
    .locals 1

    .line 75
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->pictures:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/graphics/Bitmap;

    if-eqz p2, :cond_0

    int-to-float p3, p3

    int-to-float p4, p4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    :cond_0
    return-void
.end method

.method private glyph(II)Landroid/graphics/Bitmap;
    .locals 12

    .line 77
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->glyphs:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    if-eqz v1, :cond_0

    return-object v1

    .line 78
    :cond_0
    const/16 v1, 0x100

    new-array v1, v1, [I

    const v2, -0x9b9b9c

    if-ne p2, v2, :cond_1

    const v2, -0x474748

    goto :goto_0

    :cond_1
    const v2, -0xcececf

    .line 79
    :goto_0
    const/4 v3, 0x0

    move v4, v3

    :goto_1
    const/16 v5, 0xe

    const/16 v6, 0x10

    if-ge v4, v5, :cond_5

    move v5, v3

    :goto_2
    if-ge v5, v6, :cond_4

    .line 80
    mul-int/lit8 v7, p1, 0x40

    div-int/lit8 v8, v4, 0x8

    const/4 v9, 0x2

    mul-int/2addr v8, v9

    div-int/lit8 v10, v5, 0x8

    add-int/2addr v8, v10

    mul-int/2addr v8, v6

    add-int/2addr v7, v8

    and-int/lit8 v8, v4, 0x7

    mul-int/2addr v8, v9

    add-int/2addr v7, v8

    .line 81
    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->font:[B

    aget-byte v8, v8, v7

    and-int/lit16 v8, v8, 0xff

    iget-object v10, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->font:[B

    const/4 v11, 0x1

    add-int/2addr v7, v11

    aget-byte v7, v10, v7

    and-int/lit16 v7, v7, 0xff

    shl-int/lit8 v7, v7, 0x8

    or-int/2addr v7, v8

    .line 82
    and-int/lit8 v8, v5, 0x7

    rsub-int/lit8 v8, v8, 0x7

    mul-int/2addr v8, v9

    shr-int/2addr v7, v8

    and-int/lit8 v7, v7, 0x3

    .line 83
    mul-int/lit8 v8, v4, 0x10

    add-int/2addr v8, v5

    if-ne v7, v11, :cond_2

    move v7, p2

    goto :goto_3

    :cond_2
    if-ne v7, v9, :cond_3

    move v7, v2

    goto :goto_3

    :cond_3
    move v7, v3

    :goto_3
    aput v7, v1, v8

    .line 79
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 85
    :cond_5
    sget-object p1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v6, v6, p1}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->glyphs:Ljava/util/Map;

    invoke-interface {p2, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method private itemIcon(I)Landroid/graphics/Bitmap;
    .locals 2

    .line 128
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "icons/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ".png"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->picture(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    const/4 p1, 0x0

    return-object p1
.end method

.method private items()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;",
            ">;"
        }
    .end annotation

    .line 120
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->pockets:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->pockets:Ljava/util/List;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->pocket:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;->items:Ljava/util/List;

    :goto_0
    return-object v0
.end method

.method private label(Landroid/graphics/Canvas;Ljava/lang/String;III)V
    .locals 6

    .line 88
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 89
    add-int/lit8 v1, v0, 0x1

    invoke-virtual {p2, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->characters:Lorg/json/JSONObject;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->characters:Lorg/json/JSONObject;

    const-string v4, "?"

    const/16 v5, 0xac

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v2, v0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    .line 90
    invoke-direct {p0, v0, p5}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->glyph(II)Landroid/graphics/Bitmap;

    move-result-object v2

    int-to-float v3, p3

    int-to-float v4, p4

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->widths:[B

    aget-byte v0, v2, v0

    and-int/lit16 v0, v0, 0xff

    add-int/2addr p3, v0

    .line 88
    move v0, v1

    goto :goto_0

    .line 92
    :cond_0
    return-void
.end method

.method private labelWidth(Ljava/lang/String;)I
    .locals 6

    .line 93
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v0, v2, :cond_0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->widths:[B

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->characters:Lorg/json/JSONObject;

    add-int/lit8 v4, v0, 0x1

    invoke-virtual {p1, v0, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const/16 v5, 0xac

    invoke-virtual {v3, v0, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    aget-byte v0, v2, v0

    and-int/lit16 v0, v0, 0xff

    add-int/2addr v1, v0

    move v0, v4

    goto :goto_0

    :cond_0
    return v1
.end method

.method private move(I)Lorg/json/JSONObject;
    .locals 1

    .line 301
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->moves:Lorg/json/JSONObject;

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method private static nature(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)Ljava/lang/String;
    .locals 2

    .line 294
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->nature:I

    if-ltz v0, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->nature:I

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->NATURES:[Ljava/lang/String;

    array-length v1, v1

    if-ge v0, v1, :cond_0

    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->NATURES:[Ljava/lang/String;

    iget p0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->nature:I

    aget-object p0, v0, p0

    goto :goto_0

    :cond_0
    const-string p0, "Unknown"

    :goto_0
    return-object p0
.end method

.method private overlay(Landroid/graphics/Canvas;)V
    .locals 16

    .line 370
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->message:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/16 v8, 0x82

    const-string v9, "party_action_prompt.png"

    const-string v10, "Bag"

    const/4 v11, 0x0

    if-nez v0, :cond_0

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->mode:Ljava/lang/String;

    invoke-virtual {v0, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 371
    invoke-direct {v6, v7, v9, v11, v8}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 372
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->message:Ljava/lang/String;

    const/16 v12, 0x26

    invoke-static {v0, v12}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->crop(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x83

    const v5, -0x9b9b9c

    const/4 v3, 0x4

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->small(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 373
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->message:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-le v0, v12, :cond_0

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->message:Ljava/lang/String;

    invoke-virtual {v0, v12}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v12}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->crop(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x8e

    const v5, -0x9b9b9c

    const/4 v3, 0x4

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->small(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 375
    :cond_0
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->options:[Ljava/lang/String;

    const/16 v12, 0x50

    const/16 v13, 0x91

    const-string v14, "party_action_frame.png"

    if-eqz v0, :cond_3

    .line 376
    invoke-direct {v6, v7, v14, v13, v12}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 377
    move v15, v11

    :goto_0
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->options:[Ljava/lang/String;

    array-length v0, v0

    if-ge v15, v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->optionRow:I

    if-ne v15, v1, :cond_1

    const-string v1, "\u25b6"

    goto :goto_1

    :cond_1
    const-string v1, " "

    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->options:[Ljava/lang/String;

    aget-object v1, v1, v15

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    mul-int/lit8 v0, v15, 0xf

    add-int/lit8 v4, v0, 0x58

    const v5, -0x9b9b9c

    const/16 v3, 0x97

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->label(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    add-int/lit8 v15, v15, 0x1

    goto :goto_0

    .line 378
    :cond_2
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->mode:Ljava/lang/String;

    invoke-virtual {v0, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 379
    invoke-direct {v6, v7, v9, v11, v8}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 380
    const/16 v4, 0x82

    const v5, -0x9b9b9c

    const-string v2, "Do what with this"

    const/4 v3, 0x4

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->label(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 381
    const/16 v4, 0x90

    const-string v2, "POK\u00e9MON?"

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->label(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 384
    :cond_3
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->tossStage:I

    if-eqz v0, :cond_5

    .line 385
    invoke-direct {v6, v7, v14, v13, v12}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 386
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Toss \u00d7"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->tossAmount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x5b

    const v5, -0x9b9b9c

    const/16 v3, 0x97

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->label(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 387
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->tossStage:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_4

    const-string v0, "A OK  B Back"

    goto :goto_2

    :cond_4
    const-string v0, "A Yes  B No"

    :goto_2
    move-object v2, v0

    const/16 v4, 0x6d

    const v5, -0x9b9b9c

    const/16 v3, 0x97

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->label(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 389
    :cond_5
    return-void
.end method

.method private party(Landroid/graphics/Canvas;)V
    .locals 14

    .line 280
    const-string v0, "party_background.png"

    const/4 v1, 0x0

    invoke-direct {p0, p1, v0, v1, v1}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 281
    const-string v0, "party_empty_slots.png"

    invoke-direct {p0, p1, v0, v1, v1}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 282
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->partyReady:Z

    if-nez v0, :cond_0

    const/16 v6, 0x89

    const v7, -0x9b9b9c

    const-string v4, "Waiting for game RAM..."

    const/4 v5, 0x4

    move-object v2, p0

    move-object v3, p1

    invoke-direct/range {v2 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->label(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    return-void

    .line 283
    :cond_0
    move v0, v1

    :goto_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->party:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_3

    const/4 v2, 0x6

    if-ge v0, v2, :cond_3

    .line 284
    rem-int/lit8 v2, v0, 0x2

    if-nez v2, :cond_1

    const/16 v3, 0x8

    goto :goto_1

    :cond_1
    const/16 v3, 0x78

    :goto_1
    move v12, v3

    div-int/lit8 v3, v0, 0x2

    mul-int/lit8 v3, v3, 0x2b

    if-nez v2, :cond_2

    move v2, v1

    goto :goto_2

    :cond_2
    const/16 v2, 0xa

    :goto_2
    add-int v13, v3, v2

    .line 285
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->party:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    move-object v10, v2

    check-cast v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    move-object v8, p0

    move-object v9, p1

    move v11, v0

    invoke-direct/range {v8 .. v13}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->slot(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    .line 283
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 287
    :cond_3
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->paint:Landroid/graphics/Paint;

    const v1, -0x928b89

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v6, 0x431f0000    # 159.0f

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    const/high16 v4, 0x43010000    # 129.0f

    const/high16 v5, 0x43370000    # 183.0f

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 288
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->paint:Landroid/graphics/Paint;

    const v1, -0x50506

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v6, 0x431d0000    # 157.0f

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->paint:Landroid/graphics/Paint;

    const/high16 v3, 0x40000000    # 2.0f

    const/high16 v4, 0x43030000    # 131.0f

    const/high16 v5, 0x43350000    # 181.0f

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 289
    const/16 v12, 0x88

    const v13, -0x9b9b9c

    const-string v10, "Choose a POK\u00e9MON."

    const/4 v11, 0x4

    move-object v8, p0

    move-object v9, p1

    invoke-direct/range {v8 .. v13}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->label(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 290
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->paint:Landroid/graphics/Paint;

    const v1, -0xeea625

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->paint:Landroid/graphics/Paint;

    const/high16 v3, 0x43490000    # 201.0f

    const/high16 v4, 0x43040000    # 132.0f

    const/high16 v5, 0x436f0000    # 239.0f

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 291
    const/4 v13, -0x1

    const-string v10, "Cancel"

    const/16 v11, 0xcb

    invoke-direct/range {v8 .. v13}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->label(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 292
    return-void
.end method

.method private partyIcon(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)Landroid/graphics/Bitmap;
    .locals 2

    .line 244
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    const/16 v1, 0x161

    if-ne v0, v1, :cond_0

    iget-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->shiny:Z

    if-eqz v0, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->pictures:Ljava/util/Map;

    const-string v0, "icon_plusle.png"

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;

    return-object p1

    .line 245
    :cond_0
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    const/16 v1, 0x162

    if-ne v0, v1, :cond_1

    iget-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->shiny:Z

    if-eqz v0, :cond_1

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->pictures:Ljava/util/Map;

    const-string v0, "icon_minun.png"

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;

    return-object p1

    .line 246
    :cond_1
    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->sprite:Landroid/graphics/Bitmap;

    return-object p1
.end method

.method private perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V
    .locals 7

    .line 132
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->operations:Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus$Operations;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->operations:Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus$Operations;

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    invoke-interface/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus$Operations;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    goto :goto_0

    .line 133
    :cond_0
    const-string p1, "This action is unavailable."

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->result(Ljava/lang/String;)V

    .line 134
    :goto_0
    return-void
.end method

.method private picture(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 70
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->pictures:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    return-object v0

    .line 71
    :cond_0
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->asset(Ljava/lang/String;)[B

    move-result-object v0

    const/4 v1, 0x0

    array-length v2, v0

    invoke-static {v0, v1, v2}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 72
    if-eqz v0, :cond_1

    .line 73
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->pictures:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0

    .line 72
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Odyssey native image unavailable: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private right(Landroid/graphics/Canvas;Ljava/lang/String;III)V
    .locals 7

    .line 94
    invoke-direct {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->labelWidth(Ljava/lang/String;)I

    move-result v0

    sub-int v4, p3, v0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v5, p4

    move v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->label(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    return-void
.end method

.method private slot(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V
    .locals 15

    .line 249
    move-object v6, p0

    move-object/from16 v7, p1

    move-object/from16 v8, p2

    move/from16 v9, p4

    move/from16 v10, p5

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->partyCursor:I

    const/4 v1, 0x1

    move/from16 v2, p3

    if-ne v2, v0, :cond_0

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->selected:I

    if-gez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 250
    :goto_0
    if-eqz v0, :cond_1

    const-string v2, "party_slot_selected.png"

    goto :goto_1

    :cond_1
    const-string v2, "party_slot_idle.png"

    :goto_1
    invoke-direct {p0, v7, v2, v9, v10}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 251
    invoke-direct {p0, v8}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->partyIcon(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 252
    const/16 v3, 0xa

    const/4 v4, 0x0

    if-eqz v2, :cond_8

    .line 253
    if-eqz v0, :cond_2

    const/16 v5, 0x11

    goto :goto_2

    :cond_2
    const/16 v5, 0xd

    :goto_2
    add-int/2addr v5, v9

    if-eqz v0, :cond_3

    const/16 v11, 0xb

    goto :goto_3

    :cond_3
    move v11, v3

    :goto_3
    add-int/2addr v11, v10

    .line 254
    iget-object v12, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->pictures:Ljava/util/Map;

    const-string v13, "icon_plusle.png"

    invoke-interface {v12, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    if-eq v2, v12, :cond_5

    iget-object v12, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->pictures:Ljava/util/Map;

    const-string v13, "icon_minun.png"

    invoke-interface {v12, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    if-ne v2, v12, :cond_4

    goto :goto_4

    .line 256
    :cond_4
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v12, 0x41b00000    # 22.0f

    div-float/2addr v12, v0

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v0, v0

    const/high16 v13, 0x41b80000    # 23.0f

    div-float/2addr v13, v0

    invoke-static {v12, v13}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 257
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v12

    int-to-float v12, v12

    mul-float/2addr v12, v0

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v12

    invoke-static {v1, v12}, Ljava/lang/Math;->max(II)I

    move-result v12

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v13

    int-to-float v13, v13

    mul-float/2addr v13, v0

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 258
    new-instance v1, Landroid/graphics/Rect;

    rsub-int/lit8 v13, v12, 0x16

    div-int/lit8 v13, v13, 0x2

    add-int/2addr v13, v5

    rsub-int/lit8 v14, v0, 0x17

    div-int/lit8 v14, v14, 0x2

    add-int/2addr v14, v11

    add-int/lit8 v12, v12, 0x16

    div-int/lit8 v12, v12, 0x2

    add-int/2addr v5, v12

    add-int/lit8 v0, v0, 0x17

    div-int/lit8 v0, v0, 0x2

    add-int/2addr v11, v0

    invoke-direct {v1, v13, v14, v5, v11}, Landroid/graphics/Rect;-><init>(IIII)V

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v2, v4, v1, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    goto :goto_7

    .line 254
    :cond_5
    :goto_4
    if-eqz v0, :cond_6

    const/16 v1, 0x13

    goto :goto_5

    :cond_6
    const/16 v1, 0xf

    :goto_5
    add-int/2addr v1, v9

    int-to-float v1, v1

    if-eqz v0, :cond_7

    const/4 v0, 0x3

    goto :goto_6

    :cond_7
    const/4 v0, 0x4

    :goto_6
    add-int/2addr v0, v10

    int-to-float v0, v0

    iget-object v5, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v2, v1, v0, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 261
    :cond_8
    :goto_7
    iget-boolean v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->shiny:Z

    if-eqz v0, :cond_9

    .line 262
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->pictures:Ljava/util/Map;

    const-string v1, "summary_shiny_star.png"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 263
    if-eqz v0, :cond_9

    new-instance v1, Landroid/graphics/Rect;

    add-int/lit8 v2, v9, 0x4

    add-int/lit8 v5, v10, 0xf

    add-int/lit8 v11, v9, 0xb

    add-int/lit8 v12, v10, 0x16

    invoke-direct {v1, v2, v5, v11, v12}, Landroid/graphics/Rect;-><init>(IIII)V

    iget-object v2, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v0, v4, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 265
    :cond_9
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v11

    add-int/lit8 v12, v9, 0x28

    add-int/lit8 v0, v10, 0x4

    add-int/lit8 v13, v9, 0x62

    add-int/lit8 v14, v10, 0x14

    invoke-virtual {v7, v12, v0, v13, v14}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    .line 266
    iget-boolean v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    if-eqz v0, :cond_a

    const-string v0, "Egg"

    goto :goto_8

    :cond_a
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->name:Ljava/lang/String;

    :goto_8
    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->crop(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v4, v10, 0x6

    const/4 v5, -0x1

    move-object v0, p0

    move-object/from16 v1, p1

    move v3, v12

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->label(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    invoke-virtual {v7, v11}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 267
    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->gender:I

    if-nez v0, :cond_b

    add-int/lit8 v4, v10, 0x7

    const v5, -0xae6116

    const-string v2, "\u2642"

    move-object v0, p0

    move-object/from16 v1, p1

    move v3, v13

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->label(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 268
    :cond_b
    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->gender:I

    const/16 v1, 0xfe

    if-ne v0, v1, :cond_c

    add-int/lit8 v4, v10, 0x7

    const v5, -0x12abac

    const-string v2, "\u2640"

    move-object v0, p0

    move-object/from16 v1, p1

    move v3, v13

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->label(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 269
    :cond_c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Lv"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v3, v9, 0x1

    add-int/lit8 v4, v10, 0x1a

    const/4 v5, -0x1

    move-object v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->small(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 270
    iget-boolean v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    if-nez v0, :cond_10

    .line 271
    add-int/lit8 v4, v10, 0x11

    const v5, -0xff1284

    const-string v2, "HP"

    move-object v0, p0

    move-object/from16 v1, p1

    move v3, v12

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->small(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 272
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->paint:Landroid/graphics/Paint;

    const v1, -0xcececf

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    add-int/lit8 v0, v9, 0x37

    int-to-float v1, v0

    int-to-float v2, v14

    add-int/lit8 v0, v9, 0x6a

    int-to-float v3, v0

    add-int/lit8 v0, v10, 0x18

    int-to-float v4, v0

    iget-object v5, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 273
    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    const/4 v1, 0x0

    if-gtz v0, :cond_d

    goto :goto_9

    :cond_d
    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    int-to-float v0, v0

    iget v2, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    int-to-float v2, v2

    div-float/2addr v0, v2

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 274
    :goto_9
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x3f000000    # 0.5f

    cmpl-float v2, v1, v2

    if-lez v2, :cond_e

    const v2, -0xff00b6

    goto :goto_a

    :cond_e
    const v2, 0x3e4ccccd    # 0.2f

    cmpl-float v2, v1, v2

    if-lez v2, :cond_f

    const/16 v2, -0x3ac7

    goto :goto_a

    :cond_f
    const v2, -0xfb2b3

    :goto_a
    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 275
    add-int/lit8 v0, v9, 0x38

    int-to-float v2, v0

    add-int/lit8 v0, v10, 0x15

    int-to-float v3, v0

    const/high16 v0, 0x42440000    # 49.0f

    mul-float/2addr v1, v0

    add-float v4, v2, v1

    add-int/lit8 v0, v10, 0x17

    int-to-float v5, v0

    iget-object v11, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move v1, v2

    move v2, v3

    move v3, v4

    move v4, v5

    move-object v5, v11

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 276
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v3, v9, 0x68

    add-int/lit8 v4, v10, 0x19

    const/4 v5, -0x1

    move-object v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->right(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 278
    :cond_10
    return-void
.end method

.method private small(Landroid/graphics/Canvas;Ljava/lang/String;III)V
    .locals 6

    .line 107
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 108
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->characters:Lorg/json/JSONObject;

    add-int/lit8 v2, v0, 0x1

    invoke-virtual {p2, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->characters:Lorg/json/JSONObject;

    const-string v4, "?"

    const/16 v5, 0xac

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v1, v0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    .line 109
    invoke-direct {p0, v0, p5}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->smallGlyph(II)Landroid/graphics/Bitmap;

    move-result-object v1

    int-to-float v3, p3

    int-to-float v4, p4

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v3, v4, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->smallWidths:[B

    aget-byte v0, v1, v0

    and-int/lit16 v0, v0, 0xff

    add-int/2addr p3, v0

    .line 107
    move v0, v2

    goto :goto_0

    .line 111
    :cond_0
    return-void
.end method

.method private smallGlyph(II)Landroid/graphics/Bitmap;
    .locals 13

    .line 96
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "small:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->glyphs:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    if-eqz v1, :cond_0

    return-object v1

    .line 97
    :cond_0
    const/16 v1, 0x80

    new-array v1, v1, [I

    const v2, -0x9b9b9c

    if-ne p2, v2, :cond_1

    const v2, -0x474748

    goto :goto_0

    :cond_1
    const v2, -0xcececf

    .line 98
    :goto_0
    const/4 v3, 0x0

    move v4, v3

    :goto_1
    const/16 v5, 0xd

    const/16 v6, 0x10

    const/16 v7, 0x8

    if-ge v4, v5, :cond_5

    move v5, v3

    :goto_2
    if-ge v5, v7, :cond_4

    .line 99
    mul-int/lit8 v8, p1, 0x20

    div-int/lit8 v9, v4, 0x8

    mul-int/2addr v9, v6

    add-int/2addr v8, v9

    and-int/lit8 v9, v4, 0x7

    const/4 v10, 0x2

    mul-int/2addr v9, v10

    add-int/2addr v8, v9

    .line 100
    iget-object v9, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->smallFont:[B

    aget-byte v9, v9, v8

    and-int/lit16 v9, v9, 0xff

    iget-object v11, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->smallFont:[B

    const/4 v12, 0x1

    add-int/2addr v8, v12

    aget-byte v8, v11, v8

    and-int/lit16 v8, v8, 0xff

    shl-int/2addr v8, v7

    or-int/2addr v8, v9

    .line 101
    rsub-int/lit8 v9, v5, 0x7

    mul-int/2addr v9, v10

    shr-int/2addr v8, v9

    and-int/lit8 v8, v8, 0x3

    .line 102
    mul-int/lit8 v9, v4, 0x8

    add-int/2addr v9, v5

    if-ne v8, v12, :cond_2

    move v8, p2

    goto :goto_3

    :cond_2
    if-ne v8, v10, :cond_3

    move v8, v2

    goto :goto_3

    :cond_3
    move v8, v3

    :goto_3
    aput v8, v1, v9

    .line 98
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 104
    :cond_5
    sget-object p1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v7, v6, p1}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->glyphs:Ljava/util/Map;

    invoke-interface {p2, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method private summary(Landroid/graphics/Canvas;)V
    .locals 20

    .line 303
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->selected:I

    if-ltz v0, :cond_1b

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->selected:I

    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->party:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    goto/16 :goto_f

    .line 304
    :cond_0
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->party:Ljava/util/List;

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->selected:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    .line 305
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->summaryPage:I

    const/4 v9, 0x1

    if-nez v0, :cond_1

    const-string v0, "summary_background.png"

    goto :goto_0

    :cond_1
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->summaryPage:I

    if-ne v0, v9, :cond_2

    const-string v0, "summary_stats_base.png"

    goto :goto_0

    :cond_2
    iget-boolean v0, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->moveDetail:Z

    if-eqz v0, :cond_3

    const-string v0, "summary_detail_base.png"

    goto :goto_0

    :cond_3
    const-string v0, "summary_moves_base.png"

    :goto_0
    const/4 v10, 0x0

    invoke-direct {v6, v7, v0, v10, v10}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 306
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->name:Ljava/lang/String;

    const/16 v11, 0xc

    invoke-static {v0, v11}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->crop(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x12

    const/16 v5, 0xe9

    const/16 v3, 0xa3

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->clipped(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 307
    iget-boolean v0, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->moveDetail:Z

    if-nez v0, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Lv"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x1e

    const v5, -0x9b9b9c

    const/16 v3, 0xa3

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->label(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 308
    :cond_4
    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->gender:I

    const/16 v1, 0xfe

    if-ne v0, v1, :cond_5

    const/16 v4, 0x12

    const v5, -0x12c5c6

    const-string v2, "\u2640"

    :goto_1
    const/16 v3, 0xe6

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->label(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    goto :goto_2

    :cond_5
    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->gender:I

    if-nez v0, :cond_6

    const/16 v4, 0x12

    const v5, -0xba6918

    const-string v2, "\u2642"

    goto :goto_1

    .line 309
    :cond_6
    :goto_2
    const-string v0, "summary_ball.png"

    const/16 v1, 0xe1

    const/16 v2, 0x11

    invoke-direct {v6, v7, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 310
    iget-boolean v0, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->moveDetail:Z

    const/16 v12, 0x2d

    const/4 v1, 0x0

    const/4 v13, 0x2

    if-nez v0, :cond_a

    .line 311
    iget-boolean v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->shiny:Z

    if-eqz v0, :cond_7

    const-string v0, "summary_shiny_star.png"

    const/16 v2, 0xa0

    invoke-direct {v6, v7, v0, v2, v12}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 312
    :cond_7
    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    const/16 v2, 0x161

    const/16 v3, 0x34

    const/16 v4, 0xb7

    if-ne v0, v2, :cond_8

    iget-boolean v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->shiny:Z

    if-eqz v0, :cond_8

    const-string v0, "summary_plusle.png"

    invoke-direct {v6, v7, v0, v4, v3}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    goto/16 :goto_3

    .line 313
    :cond_8
    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    const/16 v2, 0x162

    if-ne v0, v2, :cond_9

    iget-boolean v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->shiny:Z

    if-eqz v0, :cond_9

    const-string v0, "summary_minun.png"

    invoke-direct {v6, v7, v0, v4, v3}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    goto :goto_3

    .line 314
    :cond_9
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->sprite:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_b

    .line 315
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->sprite:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v2, 0x42280000    # 42.0f

    div-float/2addr v2, v0

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->sprite:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v0, v0

    const/high16 v3, 0x42500000    # 52.0f

    div-float/2addr v3, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 316
    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->sprite:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v9, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    iget-object v3, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->sprite:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v9, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 317
    iget-object v3, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->sprite:Landroid/graphics/Bitmap;

    new-instance v4, Landroid/graphics/Rect;

    div-int/lit8 v5, v2, 0x2

    rsub-int v5, v5, 0xcc

    div-int/lit8 v14, v0, 0x2

    rsub-int/lit8 v14, v14, 0x4e

    add-int/2addr v2, v9

    div-int/2addr v2, v13

    add-int/lit16 v2, v2, 0xcc

    add-int/2addr v0, v9

    div-int/2addr v0, v13

    add-int/lit8 v0, v0, 0x4e

    invoke-direct {v4, v5, v14, v2, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v3, v1, v4, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 318
    goto :goto_3

    .line 320
    :cond_a
    invoke-direct {v6, v8}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->partyIcon(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_b

    new-instance v2, Landroid/graphics/Rect;

    const/16 v3, 0x91

    const/16 v4, 0x28

    const/16 v5, 0x7c

    const/16 v14, 0x13

    invoke-direct {v2, v5, v14, v3, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    iget-object v3, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 322
    :cond_b
    :goto_3
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->summaryPage:I

    if-nez v0, :cond_d

    .line 323
    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x1a

    const v5, -0x9b9b9c

    const/16 v3, 0x44

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->label(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 324
    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->name:Ljava/lang/String;

    const/16 v4, 0x26

    const/16 v5, 0xa3

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->clipped(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 325
    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->type1:I

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->type(I)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x32

    const v5, -0x9b9b9c

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->label(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 326
    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ot:Ljava/lang/String;

    const/16 v4, 0x3e

    const/16 v5, 0xa3

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->clipped(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 327
    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->trainerId:I

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x4a

    const v5, -0x9b9b9c

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->label(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 328
    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->heldItem:I

    if-nez v0, :cond_c

    const-string v0, "NONE"

    goto :goto_4

    :cond_c
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->held:Ljava/lang/String;

    :goto_4
    move-object v2, v0

    const/16 v4, 0x56

    const/16 v5, 0xa3

    const/16 v3, 0x44

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->clipped(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 329
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Nature: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v8}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->nature(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v9, "."

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x6f

    const v5, -0x9b9b9c

    const/16 v3, 0x14

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->label(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 330
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Obtained at Lv"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->metLevel:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x89

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->label(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    goto/16 :goto_e

    .line 331
    :cond_d
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->summaryPage:I

    const-string v14, "name"

    const-string v15, "\\n"

    const-string v5, "description"

    const/4 v4, 0x4

    const-string v3, "/"

    if-ne v0, v9, :cond_15

    .line 332
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v9, 0x12

    const v11, -0x9b9b9c

    const/16 v3, 0x7b

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v12, v4

    move v4, v9

    move-object v9, v5

    move v5, v11

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->right(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 333
    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->attack:I

    iget v1, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->defense:I

    iget v2, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->spAttack:I

    iget v3, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->spDefense:I

    iget v4, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->speed:I

    filled-new-array {v0, v1, v2, v3, v4}, [I

    move-result-object v11

    .line 334
    move v5, v10

    :goto_5
    const/16 v4, 0x25

    const/4 v0, 0x5

    if-ge v5, v0, :cond_10

    aget v0, v11, v5

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    mul-int/lit8 v0, v5, 0xc

    add-int/2addr v4, v0

    const/4 v0, 0x3

    if-ne v5, v0, :cond_e

    const v0, -0x6c5717

    :goto_6
    move/from16 v16, v0

    goto :goto_7

    :cond_e
    if-ne v5, v12, :cond_f

    const v0, -0x159cbf

    goto :goto_6

    :cond_f
    const v0, -0x9b9b9c

    goto :goto_6

    :goto_7
    const/16 v3, 0x6d

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v17, v5

    move/from16 v5, v16

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->right(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    add-int/lit8 v5, v17, 0x1

    goto :goto_5

    .line 335
    :cond_10
    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    if-lez v0, :cond_11

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->paint:Landroid/graphics/Paint;

    const v1, -0xde219d

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    int-to-float v0, v0

    const/high16 v1, 0x42380000    # 46.0f

    mul-float/2addr v0, v1

    iget v1, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    add-int/lit8 v0, v0, 0x54

    int-to-float v3, v0

    const/high16 v5, 0x41f00000    # 30.0f

    iget-object v11, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x42a80000    # 84.0f

    const/high16 v2, 0x41e00000    # 28.0f

    move-object/from16 v0, p1

    move v12, v4

    move v4, v5

    move-object v5, v11

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto :goto_8

    :cond_11
    move v12, v4

    .line 336
    :goto_8
    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experience:I

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x6e

    const v5, -0x9b9b9c

    const/16 v3, 0x56

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->right(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 337
    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experienceNextLevel:I

    if-gez v0, :cond_12

    const-string v0, "-"

    goto :goto_9

    :cond_12
    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experienceNextLevel:I

    iget v1, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experience:I

    sub-int/2addr v0, v1

    invoke-static {v10, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    :goto_9
    move-object v2, v0

    const/16 v4, 0x6e

    const v5, -0x9b9b9c

    const/16 v3, 0x7e

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->right(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 338
    const/16 v4, 0x76

    const/4 v5, -0x1

    const-string v2, "EXP"

    const/16 v3, 0x86

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->small(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 339
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->paint:Landroid/graphics/Paint;

    const v1, -0x5b5b54

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v4, 0x42fa0000    # 125.0f

    iget-object v5, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x43160000    # 150.0f

    const/high16 v2, 0x42f20000    # 121.0f

    const/high16 v3, 0x43580000    # 216.0f

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 340
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->paint:Landroid/graphics/Paint;

    const v1, -0x111112

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v5, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x43180000    # 152.0f

    const/high16 v2, 0x42f40000    # 122.0f

    const/high16 v3, 0x43570000    # 215.0f

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 341
    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experienceAtLevel:I

    if-ltz v0, :cond_13

    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experienceNextLevel:I

    iget v1, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experienceAtLevel:I

    if-le v0, v1, :cond_13

    .line 342
    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experience:I

    iget v1, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experienceAtLevel:I

    sub-int/2addr v0, v1

    int-to-float v0, v0

    iget v1, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experienceNextLevel:I

    iget v2, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experienceAtLevel:I

    sub-int/2addr v1, v2

    int-to-float v1, v1

    div-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 343
    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->paint:Landroid/graphics/Paint;

    const v2, -0xffff2b

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v1, 0x427c0000    # 63.0f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    add-int/lit16 v0, v0, 0x98

    int-to-float v3, v0

    const/high16 v4, 0x42fa0000    # 125.0f

    iget-object v5, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x43180000    # 152.0f

    const/high16 v2, 0x42f40000    # 122.0f

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 345
    :cond_13
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->abilities:Lorg/json/JSONObject;

    iget v1, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ability:I

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v8

    .line 346
    if-eqz v8, :cond_14

    invoke-virtual {v8, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x7c

    const/16 v5, 0x84

    const/16 v3, 0x1c

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->clipped(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v15}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    :goto_a
    array-length v0, v8

    if-ge v10, v0, :cond_14

    if-ge v10, v13, :cond_14

    aget-object v0, v8, v10

    invoke-static {v0, v12}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->crop(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    mul-int/lit8 v0, v10, 0xa

    add-int/lit16 v4, v0, 0x8b

    const v5, -0x9b9b9c

    const/16 v3, 0x1c

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->small(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    add-int/lit8 v10, v10, 0x1

    goto :goto_a

    .line 347
    :cond_14
    goto/16 :goto_e

    .line 348
    :cond_15
    move v13, v4

    move-object v9, v5

    move v5, v10

    :goto_b
    const/4 v4, -0x1

    const-string v2, "type"

    if-ge v5, v13, :cond_18

    .line 349
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    aget v0, v0, v5

    invoke-direct {v6, v0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->move(I)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v0, :cond_17

    if-nez v1, :cond_16

    move-object v12, v3

    move/from16 v19, v5

    goto :goto_c

    .line 350
    :cond_16
    mul-int/lit8 v0, v5, 0x1c

    add-int/lit8 v0, v0, 0x15

    invoke-virtual {v1, v2, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    const/16 v4, 0x8

    invoke-direct {v6, v7, v2, v4, v0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->typeBadge(Landroid/graphics/Canvas;III)V

    .line 351
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v4

    add-int/lit8 v2, v0, 0x11

    const/16 v10, 0x2b

    const/16 v13, 0x73

    invoke-virtual {v7, v10, v0, v13, v2}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    invoke-virtual {v1, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v13, -0x1

    move/from16 v18, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v12, v3

    move v3, v10

    move v10, v4

    move/from16 v4, v18

    move/from16 v19, v5

    move v5, v13

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->label(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    invoke-virtual {v7, v10}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 352
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "PP "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->pp:[I

    aget v1, v1, v19

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxPp:[I

    aget v1, v1, v19

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v4, v18, 0xc

    const/4 v5, -0x1

    const/16 v3, 0x6c

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->right(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    goto :goto_c

    .line 349
    :cond_17
    move-object v12, v3

    move/from16 v19, v5

    .line 348
    :goto_c
    add-int/lit8 v5, v19, 0x1

    move-object v3, v12

    const/4 v10, 0x0

    const/16 v12, 0x2d

    const/4 v13, 0x4

    goto/16 :goto_b

    .line 354
    :cond_18
    iget-boolean v0, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->moveDetail:Z

    if-eqz v0, :cond_1a

    .line 355
    const/16 v5, 0x82

    const/4 v10, -0x1

    const-string v3, "Cancel"

    const/16 v11, 0x2a

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v12, v2

    move-object v2, v3

    move v3, v11

    move v11, v4

    move v4, v5

    move v5, v10

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->small(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 356
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->moveCursor:I

    aget v0, v0, v1

    invoke-direct {v6, v0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->move(I)Lorg/json/JSONObject;

    move-result-object v8

    .line 357
    if-eqz v8, :cond_19

    .line 358
    invoke-virtual {v8, v12, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    const/16 v1, 0xb0

    const/16 v2, 0x20

    invoke-direct {v6, v7, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->typeBadge(Landroid/graphics/Canvas;III)V

    .line 359
    const-string v0, "power"

    invoke-virtual {v8, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x2c

    const v5, -0x9b9b9c

    const/16 v3, 0xb6

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->label(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 360
    const-string v0, "accuracy"

    invoke-virtual {v8, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x38

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->label(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 361
    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v15}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    .line 362
    const/4 v10, 0x0

    :goto_d
    array-length v0, v8

    if-ge v10, v0, :cond_19

    const/4 v0, 0x6

    if-ge v10, v0, :cond_19

    aget-object v0, v8, v10

    const/16 v1, 0x17

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->crop(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    mul-int/lit8 v0, v10, 0xa

    add-int/lit8 v4, v0, 0x54

    const v5, -0x9b9b9c

    const/16 v3, 0x79

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->small(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    add-int/lit8 v10, v10, 0x1

    goto :goto_d

    .line 364
    :cond_19
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->paint:Landroid/graphics/Paint;

    const v1, -0xc42631

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->moveCursor:I

    mul-int/lit8 v0, v0, 0x1c

    add-int/lit8 v0, v0, 0x12

    int-to-float v2, v0

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->moveCursor:I

    mul-int/lit8 v0, v0, 0x1c

    const/16 v1, 0x2d

    add-int/2addr v0, v1

    int-to-float v4, v0

    iget-object v5, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x3f800000    # 1.0f

    const/high16 v3, 0x40400000    # 3.0f

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 365
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->moveFrom:I

    if-ltz v0, :cond_1a

    const/16 v4, 0x82

    const/4 v5, -0x1

    const-string v2, "Switch"

    const/16 v3, 0x2b

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->small(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 368
    :cond_1a
    :goto_e
    return-void

    .line 303
    :cond_1b
    :goto_f
    return-void
.end method

.method private static type(I)Ljava/lang/String;
    .locals 1

    .line 293
    if-ltz p0, :cond_0

    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->TYPES:[Ljava/lang/String;

    array-length v0, v0

    if-ge p0, v0, :cond_0

    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->TYPES:[Ljava/lang/String;

    aget-object p0, v0, p0

    goto :goto_0

    :cond_0
    const-string p0, "???"

    :goto_0
    return-object p0
.end method

.method private typeBadge(Landroid/graphics/Canvas;III)V
    .locals 13

    .line 297
    move-object v6, p0

    move v0, p2

    move/from16 v1, p3

    move/from16 v2, p4

    const/16 v3, 0x12

    new-array v4, v3, [I

    fill-array-data v4, :array_0

    .line 298
    iget-object v5, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->paint:Landroid/graphics/Paint;

    if-ltz v0, :cond_0

    if-ge v0, v3, :cond_0

    aget v3, v4, v0

    goto :goto_0

    :cond_0
    const v3, -0x535385

    :goto_0
    invoke-virtual {v5, v3}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float v8, v1

    int-to-float v9, v2

    add-int/lit8 v3, v1, 0x1f

    int-to-float v10, v3

    add-int/lit8 v3, v2, 0x9

    int-to-float v11, v3

    iget-object v12, v6, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->paint:Landroid/graphics/Paint;

    move-object v7, p1

    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 299
    invoke-static {p2}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->type(I)Ljava/lang/String;

    move-result-object v3

    add-int/lit8 v4, v1, 0x1

    add-int/lit8 v5, v2, -0x3

    const v7, -0xbebebf

    move-object v0, p0

    move-object v1, p1

    move-object v2, v3

    move v3, v4

    move v4, v5

    move v5, v7

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->small(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 300
    return-void

    nop

    :array_0
    .array-data 4
        -0x535385
        -0x3fcfd8
        -0x576f10
        -0x5fbf60
        -0x1f3f98
        -0x475fc8
        -0x5747e0
        -0x8fa768
        -0x474730
        -0x975f70
        -0xf7fd0
        -0x976f10
        -0x8737b0
        -0x4bf0
        -0x7a778
        -0x672728
        -0x8fc708
        -0x8fa7b8
    .end array-data
.end method

.method private update()V
    .locals 1

    .line 113
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->invalidate()V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->changed:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->changed:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method


# virtual methods
.method public bag(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;",
            ">;)V"
        }
    .end annotation

    .line 117
    if-nez p1, :cond_0

    return-void

    :cond_0
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->pockets:Ljava/util/List;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->bagReady:Z

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->pocket:I

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lt v0, p1, :cond_1

    const/4 p1, 0x0

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->pocket:I

    :cond_1
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->bagCursor:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->items()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->bagCursor:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->adjustScroll()V

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->update()V

    return-void
.end method

.method public button(I)V
    .locals 12

    .line 159
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->message:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const-string v1, ""

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-nez v0, :cond_2

    if-eq p1, v3, :cond_0

    if-ne p1, v2, :cond_1

    :cond_0
    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->message:Ljava/lang/String;

    :cond_1
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->update()V

    return-void

    .line 160
    :cond_2
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->tossStage:I

    const/16 v4, 0x20

    const/16 v5, 0x80

    const/16 v6, 0x10

    const/4 v7, -0x1

    const/16 v8, 0x40

    const/4 v9, 0x0

    if-eqz v0, :cond_b

    .line 161
    if-ne p1, v2, :cond_3

    iput v9, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->tossStage:I

    goto :goto_2

    .line 162
    :cond_3
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->tossStage:I

    if-ne v0, v3, :cond_9

    .line 163
    if-eq p1, v8, :cond_5

    if-eq p1, v5, :cond_5

    if-eq p1, v6, :cond_5

    if-ne p1, v4, :cond_4

    goto :goto_0

    .line 164
    :cond_4
    if-ne p1, v3, :cond_a

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->tossStage:I

    goto :goto_2

    .line 163
    :cond_5
    :goto_0
    if-ne p1, v6, :cond_6

    const/16 v7, 0xa

    goto :goto_1

    :cond_6
    if-ne p1, v4, :cond_7

    const/16 v7, -0xa

    goto :goto_1

    :cond_7
    if-ne p1, v5, :cond_8

    move v7, v3

    :cond_8
    :goto_1
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->tossMaximum:I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->tossAmount:I

    add-int/2addr v0, v7

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v3, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->tossAmount:I

    goto :goto_2

    .line 165
    :cond_9
    if-ne p1, v3, :cond_a

    iput v9, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->tossStage:I

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->pendingItem:I

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->tossAmount:I

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->tossMaximum:I

    const-string v1, "toss"

    const/4 v2, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    return-void

    .line 166
    :cond_a
    :goto_2
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->update()V

    return-void

    .line 168
    :cond_b
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->options:[Ljava/lang/String;

    if-eqz v0, :cond_11

    .line 169
    if-ne p1, v2, :cond_c

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->options:[Ljava/lang/String;

    goto :goto_4

    .line 170
    :cond_c
    if-eq p1, v8, :cond_e

    if-ne p1, v5, :cond_d

    goto :goto_3

    .line 171
    :cond_d
    if-ne p1, v3, :cond_10

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->chooseOption()V

    return-void

    .line 170
    :cond_e
    :goto_3
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->optionRow:I

    if-ne p1, v8, :cond_f

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->options:[Ljava/lang/String;

    array-length p1, p1

    add-int/lit8 v3, p1, -0x1

    :cond_f
    add-int/2addr v0, v3

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->options:[Ljava/lang/String;

    array-length p1, p1

    rem-int/2addr v0, p1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->optionRow:I

    .line 172
    :cond_10
    :goto_4
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->update()V

    return-void

    .line 174
    :cond_11
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->choosingTarget:Z

    if-eqz v0, :cond_19

    .line 175
    if-ne p1, v2, :cond_12

    iput-boolean v9, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->choosingTarget:Z

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->pendingAction:Ljava/lang/String;

    iput v7, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->targetFrom:I

    goto/16 :goto_7

    .line 176
    :cond_12
    if-eq p1, v8, :cond_15

    if-eq p1, v5, :cond_15

    if-eq p1, v6, :cond_15

    if-ne p1, v4, :cond_13

    goto :goto_6

    .line 177
    :cond_13
    if-ne p1, v3, :cond_18

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->partyCursor:I

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->party:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_18

    .line 178
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->party:Ljava/util/List;

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->partyCursor:I

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    move-object v2, p1

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    .line 179
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->pendingAction:Ljava/lang/String;

    const-string v0, "switch"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_14

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->targetFrom:I

    if-ltz p1, :cond_14

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->party:Ljava/util/List;

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->targetFrom:I

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    move-object v2, p1

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    const/4 v4, 0x0

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->partyCursor:I

    const-string v1, "switch"

    const/4 v3, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    goto :goto_5

    .line 180
    :cond_14
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->pendingAction:Ljava/lang/String;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->pendingItem:I

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    .line 181
    :goto_5
    return-void

    .line 176
    :cond_15
    :goto_6
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->party:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, v3

    invoke-static {v9, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->partyCursor:I

    if-eq p1, v8, :cond_16

    if-ne p1, v6, :cond_17

    :cond_16
    move v3, v7

    :cond_17
    add-int/2addr v1, v3

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v9, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->partyCursor:I

    .line 183
    :cond_18
    :goto_7
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->update()V

    return-void

    .line 185
    :cond_19
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->mode:Ljava/lang/String;

    const-string v1, "Bag"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x4

    const-string v10, "Cancel"

    const/4 v11, 0x3

    if-nez v0, :cond_31

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->choosingItem:Z

    if-eqz v0, :cond_1a

    goto/16 :goto_d

    .line 198
    :cond_1a
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->partyReady:Z

    if-nez v0, :cond_1b

    return-void

    .line 199
    :cond_1b
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->selected:I

    if-ltz v0, :cond_2a

    .line 200
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->moveDetail:Z

    if-eqz v0, :cond_22

    .line 201
    if-ne p1, v2, :cond_1c

    iput-boolean v9, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->moveDetail:Z

    iput v7, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->moveFrom:I

    goto/16 :goto_11

    .line 202
    :cond_1c
    if-eq p1, v8, :cond_20

    if-ne p1, v5, :cond_1d

    goto :goto_8

    .line 203
    :cond_1d
    if-ne p1, v3, :cond_3e

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->party:Ljava/util/List;

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->selected:I

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->moveCursor:I

    aget p1, p1, v0

    if-eqz p1, :cond_3e

    .line 204
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->moveFrom:I

    if-gez p1, :cond_1e

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->moveCursor:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->moveFrom:I

    goto/16 :goto_11

    .line 205
    :cond_1e
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->moveFrom:I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->moveCursor:I

    if-ne p1, v0, :cond_1f

    iput v7, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->moveFrom:I

    goto/16 :goto_11

    .line 206
    :cond_1f
    iget v5, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->moveFrom:I

    iput v7, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->moveFrom:I

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->party:Ljava/util/List;

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->selected:I

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    move-object v3, p1

    check-cast v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    const/4 v4, 0x0

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->moveCursor:I

    const-string v2, "move"

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    return-void

    .line 202
    :cond_20
    :goto_8
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->moveCursor:I

    if-ne p1, v8, :cond_21

    move v3, v7

    :cond_21
    add-int/2addr v0, v3

    invoke-static {v11, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v9, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->moveCursor:I

    goto/16 :goto_11

    .line 208
    :cond_22
    if-ne p1, v2, :cond_23

    iput v7, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->selected:I

    goto/16 :goto_11

    .line 209
    :cond_23
    if-eq p1, v6, :cond_28

    if-ne p1, v4, :cond_24

    goto :goto_9

    .line 210
    :cond_24
    if-eq p1, v8, :cond_25

    if-ne p1, v5, :cond_27

    :cond_25
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->party:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_27

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->selected:I

    if-ne p1, v8, :cond_26

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->party:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    add-int/lit8 v3, p1, -0x1

    :cond_26
    add-int/2addr v0, v3

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->party:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    rem-int/2addr v0, p1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->selected:I

    iput v9, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->moveCursor:I

    goto/16 :goto_11

    .line 211
    :cond_27
    if-ne p1, v3, :cond_3e

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->summaryPage:I

    if-ne p1, v2, :cond_3e

    iput-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->moveDetail:Z

    iput v9, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->moveCursor:I

    goto/16 :goto_11

    .line 209
    :cond_28
    :goto_9
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->summaryPage:I

    if-ne p1, v6, :cond_29

    move v2, v3

    :cond_29
    add-int/2addr v0, v2

    rem-int/2addr v0, v11

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->summaryPage:I

    iput v9, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->moveCursor:I

    goto/16 :goto_11

    .line 212
    :cond_2a
    if-eq p1, v8, :cond_2d

    if-eq p1, v5, :cond_2d

    if-eq p1, v6, :cond_2d

    if-ne p1, v4, :cond_2b

    goto :goto_b

    .line 214
    :cond_2b
    if-ne p1, v3, :cond_30

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->partyCursor:I

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->party:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_30

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->party:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const-string v0, "Item"

    const-string v4, "Summary"

    if-le p1, v3, :cond_2c

    new-array p1, v1, [Ljava/lang/String;

    aput-object v4, p1, v9

    const-string v1, "Switch"

    aput-object v1, p1, v3

    aput-object v0, p1, v2

    aput-object v10, p1, v11

    goto :goto_a

    :cond_2c
    new-array p1, v11, [Ljava/lang/String;

    aput-object v4, p1, v9

    aput-object v0, p1, v3

    aput-object v10, p1, v2

    :goto_a
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->options:[Ljava/lang/String;

    iput v9, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->optionRow:I

    goto/16 :goto_11

    .line 213
    :cond_2d
    :goto_b
    if-eq p1, v8, :cond_2f

    if-ne p1, v6, :cond_2e

    goto :goto_c

    :cond_2e
    move v7, v3

    :cond_2f
    :goto_c
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->party:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    sub-int/2addr p1, v3

    invoke-static {v9, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->partyCursor:I

    add-int/2addr v0, v7

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v9, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->partyCursor:I

    .line 214
    :cond_30
    goto/16 :goto_11

    .line 186
    :cond_31
    :goto_d
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->bagReady:Z

    if-nez v0, :cond_32

    return-void

    .line 187
    :cond_32
    if-eq p1, v6, :cond_33

    if-ne p1, v4, :cond_36

    :cond_33
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->pockets:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_36

    .line 188
    if-ne p1, v6, :cond_34

    goto :goto_e

    :cond_34
    move v3, v7

    :goto_e
    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->adjacentPocket(I)I

    move-result p1

    .line 189
    if-ltz p1, :cond_35

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->pocket:I

    iput v9, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->bagScroll:I

    iput v9, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->bagCursor:I

    .line 190
    :cond_35
    goto/16 :goto_11

    .line 191
    :cond_36
    if-eq p1, v8, :cond_3c

    if-ne p1, v5, :cond_37

    goto/16 :goto_10

    .line 192
    :cond_37
    if-ne p1, v3, :cond_3b

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->bagCursor:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->items()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v0, v4, :cond_3b

    .line 193
    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->choosingItem:Z

    if-eqz p1, :cond_38

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->items()Ljava/util/List;

    move-result-object p1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->bagCursor:I

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    iget v3, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    iput-boolean v9, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->choosingItem:Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->party:Ljava/util/List;

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->targetFrom:I

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    move-object v2, p1

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const-string v1, "give"

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    return-void

    .line 194
    :cond_38
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->pocket:I

    const-string v0, "Use"

    if-ne p1, v3, :cond_39

    new-array p1, v2, [Ljava/lang/String;

    aput-object v0, p1, v9

    aput-object v10, p1, v3

    goto :goto_f

    :cond_39
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->pocket:I

    const-string v4, "Toss"

    const-string v5, "Give"

    if-ne p1, v2, :cond_3a

    new-array p1, v11, [Ljava/lang/String;

    aput-object v5, p1, v9

    aput-object v4, p1, v3

    aput-object v10, p1, v2

    goto :goto_f

    :cond_3a
    new-array p1, v1, [Ljava/lang/String;

    aput-object v0, p1, v9

    aput-object v5, p1, v3

    aput-object v4, p1, v2

    aput-object v10, p1, v11

    :goto_f
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->options:[Ljava/lang/String;

    iput v9, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->optionRow:I

    goto :goto_11

    .line 196
    :cond_3b
    if-ne p1, v2, :cond_3e

    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->choosingItem:Z

    if-eqz p1, :cond_3e

    iput-boolean v9, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->choosingItem:Z

    iput v7, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->targetFrom:I

    goto :goto_11

    .line 191
    :cond_3c
    :goto_10
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->items()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->bagCursor:I

    if-ne p1, v8, :cond_3d

    move v3, v7

    :cond_3d
    add-int/2addr v1, v3

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v9, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->bagCursor:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->adjustScroll()V

    .line 216
    :cond_3e
    :goto_11
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->update()V

    .line 217
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 7

    .line 391
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->frame:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Bitmap;->eraseColor(I)V

    new-instance v0, Landroid/graphics/Canvas;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->frame:Landroid/graphics/Bitmap;

    invoke-direct {v0, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 392
    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->choosingItem:Z

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->mode:Ljava/lang/String;

    const-string v2, "Bag"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->choosingTarget:Z

    if-nez v1, :cond_0

    goto :goto_0

    .line 393
    :cond_0
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->selected:I

    if-ltz v1, :cond_1

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->summary(Landroid/graphics/Canvas;)V

    goto :goto_1

    :cond_1
    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->party(Landroid/graphics/Canvas;)V

    goto :goto_1

    .line 392
    :cond_2
    :goto_0
    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->bag(Landroid/graphics/Canvas;)V

    .line 394
    :goto_1
    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->overlay(Landroid/graphics/Canvas;)V

    .line 395
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x43700000    # 240.0f

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x43200000    # 160.0f

    div-float/2addr v2, v3

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    mul-float/2addr v1, v0

    mul-float/2addr v0, v3

    .line 396
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->destination:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->getWidth()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v3, v1

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->getHeight()I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v5, v0

    div-float/2addr v5, v4

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->getWidth()I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v6, v1

    div-float/2addr v6, v4

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->getHeight()I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v1, v0

    div-float/2addr v1, v4

    invoke-virtual {v2, v3, v5, v6, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 397
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->frame:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->destination:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->scaledPaint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {p1, v0, v3, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 398
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 17

    .line 400
    move-object/from16 v0, p0

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_0

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->downX:F

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->downY:F

    return v2

    .line 401
    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    if-eq v1, v2, :cond_1

    return v2

    .line 402
    :cond_1
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->destination:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    sub-float/2addr v1, v3

    const/high16 v3, 0x43700000    # 240.0f

    mul-float/2addr v1, v3

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->destination:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v4

    div-float/2addr v1, v4

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->destination:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->top:F

    sub-float/2addr v4, v5

    const/high16 v5, 0x43200000    # 160.0f

    mul-float/2addr v4, v5

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->destination:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v6

    div-float/2addr v4, v6

    .line 403
    const/4 v6, 0x0

    cmpg-float v7, v1, v6

    if-ltz v7, :cond_1b

    cmpl-float v3, v1, v3

    if-gez v3, :cond_1b

    cmpg-float v3, v4, v6

    if-ltz v3, :cond_1b

    cmpl-float v3, v4, v5

    if-ltz v3, :cond_2

    goto/16 :goto_7

    .line 404
    :cond_2
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->message:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3

    invoke-virtual {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->button(I)V

    return v2

    .line 405
    :cond_3
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->options:[Ljava/lang/String;

    const/high16 v5, 0x42a00000    # 80.0f

    const/high16 v7, 0x43110000    # 145.0f

    const/4 v8, 0x0

    const/4 v9, 0x2

    if-eqz v3, :cond_5

    cmpl-float v1, v1, v7

    if-ltz v1, :cond_4

    cmpl-float v1, v4, v5

    if-ltz v1, :cond_4

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->options:[Ljava/lang/String;

    array-length v1, v1

    sub-int/2addr v1, v2

    float-to-int v3, v4

    add-int/lit8 v3, v3, -0x58

    div-int/lit8 v3, v3, 0xf

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v8, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->optionRow:I

    invoke-virtual {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->button(I)V

    goto :goto_0

    :cond_4
    invoke-virtual {v0, v9}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->button(I)V

    :goto_0
    return v2

    .line 406
    :cond_5
    iget v3, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->tossStage:I

    if-eqz v3, :cond_7

    cmpl-float v1, v1, v7

    if-ltz v1, :cond_6

    cmpl-float v1, v4, v5

    if-ltz v1, :cond_6

    invoke-virtual {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->button(I)V

    goto :goto_1

    :cond_6
    invoke-virtual {v0, v9}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->button(I)V

    :goto_1
    return v2

    .line 407
    :cond_7
    iget-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->choosingItem:Z

    const/16 v5, 0x20

    const/16 v10, 0x10

    const/high16 v11, 0x42f00000    # 120.0f

    if-nez v3, :cond_16

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->mode:Ljava/lang/String;

    const-string v12, "Bag"

    invoke-virtual {v3, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8

    iget-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->choosingTarget:Z

    if-nez v3, :cond_8

    goto/16 :goto_4

    .line 411
    :cond_8
    iget v3, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->selected:I

    const/high16 v12, 0x43430000    # 195.0f

    const/high16 v13, 0x43020000    # 130.0f

    if-ltz v3, :cond_11

    .line 412
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    iget v14, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->downX:F

    sub-float/2addr v3, v14

    .line 413
    iget-boolean v14, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->moveDetail:Z

    if-nez v14, :cond_a

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v14

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->destination:Landroid/graphics/RectF;

    invoke-virtual {v15}, Landroid/graphics/RectF;->width()F

    move-result v15

    const/high16 v16, 0x41200000    # 10.0f

    div-float v15, v15, v16

    cmpl-float v14, v14, v15

    if-lez v14, :cond_a

    cmpg-float v1, v3, v6

    if-gez v1, :cond_9

    move v5, v10

    :cond_9
    invoke-virtual {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->button(I)V

    return v2

    .line 414
    :cond_a
    iget-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->moveDetail:Z

    const/4 v6, 0x3

    const/high16 v14, 0x42ec0000    # 118.0f

    const/high16 v15, 0x41a00000    # 20.0f

    if-eqz v3, :cond_b

    cmpg-float v3, v1, v14

    if-gez v3, :cond_b

    cmpl-float v3, v4, v15

    if-ltz v3, :cond_b

    cmpg-float v3, v4, v13

    if-gez v3, :cond_b

    float-to-int v1, v4

    add-int/lit8 v1, v1, -0x14

    div-int/lit8 v1, v1, 0x1c

    invoke-static {v6, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v8, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->moveCursor:I

    invoke-virtual {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->button(I)V

    return v2

    .line 415
    :cond_b
    cmpg-float v3, v4, v15

    if-gez v3, :cond_c

    cmpl-float v12, v1, v12

    if-ltz v12, :cond_c

    iget v12, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->summaryPage:I

    if-nez v12, :cond_c

    invoke-virtual {v0, v9}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->button(I)V

    return v2

    .line 416
    :cond_c
    if-gez v3, :cond_d

    cmpl-float v7, v1, v7

    if-ltz v7, :cond_d

    invoke-virtual {v0, v10}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->button(I)V

    return v2

    .line 417
    :cond_d
    if-gez v3, :cond_e

    const/high16 v3, 0x42be0000    # 95.0f

    cmpl-float v3, v1, v3

    if-ltz v3, :cond_e

    invoke-virtual {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->button(I)V

    return v2

    .line 418
    :cond_e
    iget v3, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->summaryPage:I

    if-ne v3, v9, :cond_f

    iget-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->moveDetail:Z

    if-nez v3, :cond_f

    cmpg-float v1, v1, v14

    if-gez v1, :cond_f

    cmpl-float v1, v4, v15

    if-ltz v1, :cond_f

    cmpg-float v1, v4, v13

    if-gez v1, :cond_f

    float-to-int v1, v4

    add-int/lit8 v1, v1, -0x14

    div-int/lit8 v1, v1, 0x1c

    invoke-static {v6, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v8, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->moveCursor:I

    invoke-virtual {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->button(I)V

    return v2

    .line 419
    :cond_f
    cmpl-float v1, v4, v11

    if-ltz v1, :cond_10

    invoke-virtual {v0, v9}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->button(I)V

    return v2

    .line 420
    :cond_10
    goto/16 :goto_6

    .line 421
    :cond_11
    cmpl-float v3, v1, v12

    if-lez v3, :cond_12

    cmpl-float v3, v4, v13

    if-lez v3, :cond_12

    invoke-virtual {v0, v9}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->button(I)V

    return v2

    .line 422
    :cond_12
    cmpg-float v1, v1, v11

    if-gez v1, :cond_13

    move v1, v8

    goto :goto_2

    :cond_13
    move v1, v2

    :goto_2
    const/high16 v3, 0x422c0000    # 43.0f

    cmpg-float v3, v4, v3

    if-gez v3, :cond_14

    move v3, v8

    goto :goto_3

    :cond_14
    const/high16 v3, 0x42ac0000    # 86.0f

    cmpg-float v3, v4, v3

    if-gez v3, :cond_15

    move v3, v2

    goto :goto_3

    :cond_15
    move v3, v9

    .line 423
    :goto_3
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->party:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    sub-int/2addr v4, v2

    invoke-static {v8, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    mul-int/2addr v3, v9

    add-int/2addr v3, v1

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->partyCursor:I

    invoke-virtual {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->button(I)V

    return v2

    .line 408
    :cond_16
    :goto_4
    const/high16 v3, 0x42a40000    # 82.0f

    cmpg-float v3, v1, v3

    if-gez v3, :cond_18

    const/high16 v3, 0x42240000    # 41.0f

    cmpg-float v1, v1, v3

    if-gez v1, :cond_17

    goto :goto_5

    :cond_17
    move v5, v10

    :goto_5
    invoke-virtual {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->button(I)V

    return v2

    .line 409
    :cond_18
    const/high16 v1, 0x41000000    # 8.0f

    cmpl-float v3, v4, v1

    if-ltz v3, :cond_19

    const/high16 v3, 0x42d00000    # 104.0f

    cmpg-float v3, v4, v3

    if-gez v3, :cond_19

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->items()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->bagScroll:I

    sub-float/2addr v4, v1

    const/high16 v1, 0x41800000    # 16.0f

    div-float/2addr v4, v1

    float-to-int v1, v4

    add-int/2addr v5, v1

    invoke-static {v3, v5}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v8, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->bagCursor:I

    invoke-virtual {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->button(I)V

    return v2

    .line 410
    :cond_19
    cmpl-float v1, v4, v11

    if-ltz v1, :cond_1a

    invoke-virtual {v0, v9}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->button(I)V

    return v2

    .line 425
    :cond_1a
    :goto_6
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->performClick()Z

    return v2

    .line 403
    :cond_1b
    :goto_7
    return v2
.end method

.method public operations(Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus$Operations;)V
    .locals 0

    .line 114
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->operations:Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus$Operations;

    return-void
.end method

.method public party(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;",
            ">;)V"
        }
    .end annotation

    .line 118
    if-nez p1, :cond_0

    return-void

    :cond_0
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->party:Ljava/util/List;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->partyReady:Z

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->selected:I

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-lt v1, v2, :cond_1

    const/4 v1, -0x1

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->selected:I

    :cond_1
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->partyCursor:I

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    sub-int/2addr p1, v0

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->partyCursor:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->update()V

    return-void
.end method

.method public performClick()Z
    .locals 1

    .line 427
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    const/4 v0, 0x1

    return v0
.end method

.method public result(Ljava/lang/String;)V
    .locals 1

    .line 115
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->message:Ljava/lang/String;

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->options:[Ljava/lang/String;

    const-string p1, ""

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->pendingAction:Ljava/lang/String;

    const/4 p1, 0x0

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->pendingItem:I

    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->targetFrom:I

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->choosingItem:Z

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->choosingTarget:Z

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->tossStage:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->moveFrom:I

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->moveDetail:Z

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->update()V

    return-void
.end method

.method public show(Ljava/lang/String;I)V
    .locals 3

    .line 116
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->mode:Ljava/lang/String;

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->selected:I

    const/4 p1, 0x0

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->summaryPage:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->moveCursor:I

    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->moveFrom:I

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->moveDetail:Z

    const-string v1, ""

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->message:Ljava/lang/String;

    const/4 v2, 0x0

    iput-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->options:[Ljava/lang/String;

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->pendingAction:Ljava/lang/String;

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->pendingItem:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->targetFrom:I

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->choosingItem:Z

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->choosingTarget:Z

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->tossStage:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->bagScroll:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->bagCursor:I

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->partyCursor:I

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->partyReady:Z

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->bagReady:Z

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->update()V

    return-void
.end method

.method public waiting()V
    .locals 2

    .line 119
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->mode:Ljava/lang/String;

    const-string v1, "Bag"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->bagReady:Z

    goto :goto_0

    :cond_0
    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->partyReady:Z

    :goto_0
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyNativeMenus;->update()V

    return-void
.end method
