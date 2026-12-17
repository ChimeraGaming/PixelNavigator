.class public final Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;
.super Landroid/view/View;
.source "CloverNativeMenus.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus$Operations;
    }
.end annotation


# static fields
.field private static final BASE:Ljava/lang/String; = "games/pokemon_clover/hud/native/"

.field private static final DARK:I = -0x95957d

.field private static final INK:I = -0xbebebf

.field private static final NATURES:[Ljava/lang/String;

.field private static final PURPLE:I = -0x53531a

.field private static final TYPES:[Ljava/lang/String;

.field private static final WHITE:I = -0x1


# instance fields
.field private final abilities:Lorg/json/JSONObject;

.field private bagReady:Z

.field private final changed:Ljava/lang/Runnable;

.field private final characters:Lorg/json/JSONObject;

.field private contextKind:I

.field private contextRow:I

.field private cursor:I

.field private final destination:Landroid/graphics/RectF;

.field private downAt:J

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

.field private final moveTypes:Lorg/json/JSONObject;

.field private final moves:Lorg/json/JSONObject;

.field private operations:Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus$Operations;

.field private page:I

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

.field private partyReady:Z

.field private pendingItem:I

.field private pendingUse:I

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

.field private registeredItem:I

.field private scroll:I

.field private selected:I

.field private final smallFont:[B

.field private final smallWidths:[B

.field private switchFrom:I

.field private targetSlot:I

.field private tossMaximum:I

.field private tossName:Ljava/lang/String;

.field private tossQuantity:I

.field private tossRow:I

.field private tossStage:I

.field private final widths:[B


# direct methods
.method static constructor <clinit>()V
    .locals 25

    .line 26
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

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->NATURES:[Ljava/lang/String;

    .line 27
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

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->TYPES:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/Runnable;)V
    .locals 30
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 50
    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 28
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pictures:Ljava/util/Map;

    .line 29
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->glyphs:Ljava/util/Map;

    .line 30
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->paint:Landroid/graphics/Paint;

    .line 31
    const/16 v1, 0xa0

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v3, 0xf0

    invoke-static {v3, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->frame:Landroid/graphics/Bitmap;

    .line 32
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->destination:Landroid/graphics/RectF;

    .line 36
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pockets:Ljava/util/List;

    .line 37
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->party:Ljava/util/List;

    .line 38
    const-string v1, "Bag"

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->mode:Ljava/lang/String;

    .line 39
    const/4 v1, -0x1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->selected:I

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->page:I

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveFrom:I

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->targetSlot:I

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->switchFrom:I

    .line 40
    const-string v1, ""

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->tossName:Ljava/lang/String;

    .line 42
    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->message:Ljava/lang/String;

    .line 50
    move-object/from16 v1, p2

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->changed:Ljava/lang/Runnable;

    .line 51
    const-string v28, "summary_shiny.png"

    const-string v29, "summary_water_type.png"

    const-string v1, "bag_background.png"

    const-string v2, "bag_sprite_items.png"

    const-string v3, "bag_sprite_balls.png"

    const-string v4, "bag_sprite_key_open.png"

    const-string v5, "bag_title_key.png"

    const-string v6, "bag_title_balls.png"

    const-string v7, "bag_arrow_left.png"

    const-string v8, "bag_arrow_right.png"

    const-string v9, "bag_back.png"

    const-string v10, "bag_items_text.png"

    const-string v11, "bag_cancel_text.png"

    const-string v12, "bag_close_text.png"

    const-string v13, "bag_key_action_frame.png"

    const-string v14, "bag_key_action_prompt.png"

    const-string v15, "berry_background.png"

    const-string v16, "berry_title.png"

    const-string v17, "berry_sprite.png"

    const-string v18, "party_background.png"

    const-string v19, "party_frames.png"

    const-string v20, "party_icon_sample.png"

    const-string v21, "party_cancel_ball.png"

    const-string v22, "party_action_frame.png"

    const-string v23, "party_action_prompt.png"

    const-string v24, "summary_info_base.png"

    const-string v25, "summary_skills_base.png"

    const-string v26, "summary_moves_base.png"

    const-string v27, "summary_ball.png"

    filled-new-array/range {v1 .. v29}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/16 v4, 0x1d

    if-ge v3, v4, :cond_0

    aget-object v4, v1, v3

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->picture(Ljava/lang/String;)Landroid/graphics/Bitmap;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 52
    :cond_0
    const-string v1, "font_normal.bin"

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->asset(Ljava/lang/String;)[B

    move-result-object v1

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->font:[B

    const-string v1, "width_normal.bin"

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->asset(Ljava/lang/String;)[B

    move-result-object v1

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->widths:[B

    const-string v1, "font_small.bin"

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->asset(Ljava/lang/String;)[B

    move-result-object v1

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->smallFont:[B

    const-string v1, "width_small.bin"

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->asset(Ljava/lang/String;)[B

    move-result-object v1

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->smallWidths:[B

    new-instance v1, Lorg/json/JSONObject;

    new-instance v3, Ljava/lang/String;

    const-string v4, "font_map.json"

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->asset(Ljava/lang/String;)[B

    move-result-object v4

    const-string v5, "UTF-8"

    invoke-direct {v3, v4, v5}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v1, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->characters:Lorg/json/JSONObject;

    .line 53
    new-instance v1, Lorg/json/JSONObject;

    new-instance v3, Ljava/lang/String;

    const-string v4, "moves.json"

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->asset(Ljava/lang/String;)[B

    move-result-object v4

    invoke-direct {v3, v4, v5}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v1, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moves:Lorg/json/JSONObject;

    new-instance v1, Lorg/json/JSONObject;

    new-instance v3, Ljava/lang/String;

    const-string v4, "move_types.json"

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->asset(Ljava/lang/String;)[B

    move-result-object v4

    invoke-direct {v3, v4, v5}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v1, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveTypes:Lorg/json/JSONObject;

    new-instance v1, Lorg/json/JSONObject;

    new-instance v3, Ljava/lang/String;

    const-string v4, "abilities.json"

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->asset(Ljava/lang/String;)[B

    move-result-object v4

    invoke-direct {v3, v4, v5}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v1, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->abilities:Lorg/json/JSONObject;

    .line 54
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->font:[B

    array-length v1, v1

    const v3, 0x8000

    if-ne v1, v3, :cond_1

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->widths:[B

    array-length v1, v1

    const/16 v3, 0x200

    if-ne v1, v3, :cond_1

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->smallFont:[B

    array-length v1, v1

    const/16 v4, 0x4000

    if-ne v1, v4, :cond_1

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->smallWidths:[B

    array-length v1, v1

    if-ne v1, v3, :cond_1

    .line 55
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    const-string v1, "Clover Bag and Party menus"

    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 56
    return-void

    .line 54
    :cond_1
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Clover native font is incomplete"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private asset(Ljava/lang/String;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 58
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "games/pokemon_clover/hud/native/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonBundleInput;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    .line 59
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x1000

    new-array v1, v1, [B

    :goto_0
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 60
    :cond_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 61
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 60
    :cond_1
    return-object v0

    .line 58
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
    .locals 21

    .line 256
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pocket:I

    const/4 v1, 0x4

    const/4 v9, 0x1

    const/4 v10, 0x0

    if-ne v0, v1, :cond_0

    move v11, v9

    goto :goto_0

    :cond_0
    move v11, v10

    .line 257
    :goto_0
    if-eqz v11, :cond_1

    const-string v0, "berry_background.png"

    goto :goto_1

    :cond_1
    const-string v0, "bag_background.png"

    :goto_1
    invoke-direct {v7, v8, v0, v10, v10}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 258
    const/16 v0, 0x23

    const/16 v1, 0xa

    const/4 v12, 0x3

    const/4 v13, 0x2

    if-eqz v11, :cond_2

    const-string v2, "berry_title.png"

    invoke-direct {v7, v8, v2, v10, v10}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    const-string v2, "berry_sprite.png"

    invoke-direct {v7, v8, v2, v1, v0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    goto :goto_3

    .line 260
    :cond_2
    iget v2, v7, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pocket:I

    if-ne v2, v13, :cond_3

    const-string v2, "bag_sprite_balls.png"

    goto :goto_2

    :cond_3
    iget v2, v7, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pocket:I

    if-ne v2, v9, :cond_4

    iget v2, v7, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->items()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_4

    const-string v2, "bag_sprite_key_open.png"

    goto :goto_2

    :cond_4
    const-string v2, "bag_sprite_items.png"

    :goto_2
    invoke-direct {v7, v8, v2, v1, v0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 261
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pocket:I

    const/16 v1, 0x40

    if-lez v0, :cond_5

    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pocket:I

    if-ge v0, v12, :cond_5

    const-string v0, "bag_arrow_left.png"

    invoke-direct {v7, v8, v0, v10, v1}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 262
    :cond_5
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pocket:I

    if-ge v0, v13, :cond_6

    const-string v0, "bag_arrow_right.png"

    const/16 v2, 0x46

    invoke-direct {v7, v8, v0, v2, v1}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 264
    :cond_6
    :goto_3
    iget-boolean v0, v7, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->bagReady:Z

    if-nez v0, :cond_7

    const/4 v5, -0x1

    const/16 v6, 0x8

    const-string v2, "Waiting for Clover gameplay"

    const/high16 v3, 0x42b80000    # 92.0f

    const/high16 v4, 0x41900000    # 18.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->label(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    return-void

    .line 265
    :cond_7
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pockets:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_8

    const-string v0, "Items"

    goto :goto_4

    :cond_8
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pockets:Ljava/util/List;

    iget v1, v7, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pocket:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;->name:Ljava/lang/String;

    :goto_4
    move-object v2, v0

    .line 266
    const/4 v14, 0x6

    if-nez v11, :cond_c

    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pocket:I

    if-nez v0, :cond_9

    const-string v0, "bag_items_text.png"

    const/16 v1, 0x1d

    invoke-direct {v7, v8, v0, v1, v14}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    goto :goto_6

    :cond_9
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pocket:I

    if-ne v0, v9, :cond_a

    const-string v0, "bag_title_key.png"

    :goto_5
    invoke-direct {v7, v8, v0, v10, v10}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    goto :goto_6

    :cond_a
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pocket:I

    if-ne v0, v13, :cond_b

    const-string v0, "bag_title_balls.png"

    goto :goto_5

    :cond_b
    const/4 v5, -0x1

    const/16 v6, 0x9

    const/high16 v3, 0x41e80000    # 29.0f

    const/high16 v4, 0x41900000    # 18.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->label(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 267
    :cond_c
    :goto_6
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->items()Ljava/util/List;

    move-result-object v15

    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v0

    iget v1, v7, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->scroll:I

    sub-int/2addr v0, v1

    const/4 v6, 0x7

    invoke-static {v6, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v10, v0}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 268
    move v4, v10

    :goto_7
    const/16 v0, 0x11

    if-ge v4, v5, :cond_10

    .line 269
    iget v1, v7, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->scroll:I

    add-int/2addr v1, v4

    invoke-interface {v15, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    mul-int/lit8 v1, v4, 0x10

    add-int/lit8 v2, v1, 0x11

    .line 270
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    iget v1, v7, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->scroll:I

    add-int/2addr v1, v4

    if-ne v0, v1, :cond_d

    int-to-float v1, v2

    const v16, -0x95957d

    const/16 v17, 0x9

    const-string v18, "\u25b6"

    const/high16 v19, 0x42ae0000    # 87.0f

    move-object/from16 v0, p0

    move/from16 v20, v1

    move-object/from16 v1, p1

    move v13, v2

    move-object/from16 v2, v18

    move-object v12, v3

    move/from16 v3, v19

    move/from16 v19, v4

    move/from16 v4, v20

    move/from16 v20, v5

    move/from16 v5, v16

    move v14, v6

    move/from16 v6, v17

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->label(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    goto :goto_8

    :cond_d
    move v13, v2

    move-object v12, v3

    move/from16 v19, v4

    move/from16 v20, v5

    move v14, v6

    .line 271
    :goto_8
    if-eqz v11, :cond_e

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "No"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v12, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    add-int/lit16 v1, v1, -0x83

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, v12, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_9

    :cond_e
    iget-object v0, v12, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->name:Ljava/lang/String;

    :goto_9
    move-object v2, v0

    int-to-float v13, v13

    const/4 v5, -0x1

    const/16 v6, 0x9

    const/high16 v3, 0x42c40000    # 98.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v4, v13

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->label(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 272
    iget v0, v12, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->quantity:I

    if-le v0, v9, :cond_f

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v12, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->quantity:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v5, -0x1

    const/16 v6, 0x9

    const/high16 v3, 0x434a0000    # 202.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v4, v13

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->label(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 268
    :cond_f
    add-int/lit8 v4, v19, 0x1

    move v6, v14

    move/from16 v5, v20

    const/4 v12, 0x3

    const/4 v13, 0x2

    const/4 v14, 0x6

    goto/16 :goto_7

    .line 274
    :cond_10
    move v14, v6

    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v1

    iget v2, v7, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->scroll:I

    sub-int/2addr v1, v2

    invoke-static {v10, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v1, v14}, Ljava/lang/Math;->min(II)I

    move-result v1

    mul-int/lit8 v1, v1, 0x10

    add-int/lit8 v9, v1, 0x11

    .line 275
    if-ne v9, v0, :cond_11

    const-string v0, "bag_cancel_text.png"

    const/16 v1, 0x58

    const/4 v2, 0x6

    invoke-direct {v7, v8, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    goto :goto_a

    .line 276
    :cond_11
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v1

    if-ne v0, v1, :cond_12

    int-to-float v4, v9

    const v5, -0x95957d

    const/16 v6, 0x9

    const-string v2, "\u25b6"

    const/high16 v3, 0x42ae0000    # 87.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->label(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    :cond_12
    int-to-float v4, v9

    const/4 v5, -0x1

    const/16 v6, 0x9

    const-string v2, "Cancel"

    const/high16 v3, 0x42c40000    # 98.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->label(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 277
    :goto_a
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v1

    const/16 v2, 0x7c

    const/16 v3, 0x8

    if-ge v0, v1, :cond_17

    .line 278
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    invoke-interface {v15, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    .line 279
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "icons/"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, ".png"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    if-eqz v11, :cond_13

    const/16 v2, 0x82

    :cond_13
    invoke-direct {v7, v8, v1, v3, v2}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 280
    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->description:Ljava/lang/String;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    .line 281
    nop

    :goto_b
    if-eqz v11, :cond_14

    const/4 v0, 0x2

    goto :goto_c

    :cond_14
    const/4 v0, 0x3

    :goto_c
    array-length v1, v9

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    if-ge v10, v0, :cond_16

    aget-object v2, v9, v10

    if-eqz v11, :cond_15

    const/16 v0, 0x8f

    goto :goto_d

    :cond_15
    const/16 v0, 0x81

    :goto_d
    mul-int/lit8 v1, v10, 0xe

    add-int/2addr v0, v1

    int-to-float v4, v0

    const/4 v5, -0x1

    const/16 v6, 0x8

    const/high16 v3, 0x421c0000    # 39.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->label(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    add-int/lit8 v10, v10, 0x1

    goto :goto_b

    .line 282
    :cond_16
    goto :goto_e

    :cond_17
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pocket:I

    const/4 v1, 0x3

    if-lt v0, v1, :cond_18

    const/4 v5, -0x1

    const/16 v6, 0x8

    const-string v2, "Return to Key Items"

    const/high16 v3, 0x421c0000    # 39.0f

    const/high16 v4, 0x430a0000    # 138.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->label(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    goto :goto_e

    .line 283
    :cond_18
    if-nez v11, :cond_19

    const-string v0, "bag_back.png"

    invoke-direct {v7, v8, v0, v3, v2}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    :cond_19
    if-eqz v11, :cond_1a

    const/4 v5, -0x1

    const/16 v6, 0x8

    const-string v2, "Close Pouch"

    const/high16 v3, 0x421c0000    # 39.0f

    const/high16 v4, 0x43040000    # 132.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->label(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    goto :goto_e

    :cond_1a
    const/16 v0, 0x27

    const/16 v1, 0x84

    const-string v2, "bag_close_text.png"

    invoke-direct {v7, v8, v2, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 284
    :goto_e
    return-void
.end method

.method private clipped(Landroid/graphics/Canvas;Ljava/lang/String;III)V
    .locals 9

    .line 201
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    add-int/lit8 v1, p4, 0xf

    invoke-virtual {p1, p3, p4, p5, v1}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    int-to-float v5, p3

    add-int/lit8 p4, p4, 0xd

    int-to-float v6, p4

    const v7, -0xbebebf

    const/16 v8, 0x8

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    invoke-direct/range {v2 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->label(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    return-void
.end method

.method private containerItem()Z
    .locals 3

    .line 80
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pocket:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->items()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_1

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->items()Ljava/util/List;

    move-result-object v0

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    const/16 v2, 0x16c

    if-eq v0, v2, :cond_0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->items()Ljava/util/List;

    move-result-object v0

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    const/16 v2, 0x16d

    if-ne v0, v2, :cond_1

    :cond_0
    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method private contextAction()V
    .locals 7

    .line 91
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->contextOptions()[Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->contextRow:I

    aget-object v0, v0, v1

    const/4 v1, 0x0

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->contextKind:I

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->contextRow:I

    .line 92
    const-string v2, "Cancel"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, -0x1

    if-eqz v2, :cond_1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->page:I

    if-gez v0, :cond_0

    iput v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->selected:I

    :cond_0
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->update()V

    return-void

    .line 93
    :cond_1
    const-string v2, "Summary"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->page:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->update()V

    return-void

    .line 94
    :cond_2
    const-string v2, "Switch"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->selected:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->switchFrom:I

    iput v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->selected:I

    iput v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->page:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->update()V

    return-void

    .line 95
    :cond_3
    const-string v2, "Item"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/4 v0, 0x2

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->contextKind:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->update()V

    return-void

    .line 96
    :cond_4
    const-string v2, "Open"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v4, 0x1

    if-eqz v2, :cond_7

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pocket:I

    if-ne v2, v4, :cond_7

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->items()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v2, v5, :cond_7

    .line 97
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->items()Ljava/util/List;

    move-result-object v2

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    .line 98
    const/16 v5, 0x16c

    if-eq v2, v5, :cond_5

    const/16 v6, 0x16d

    if-ne v2, v6, :cond_7

    :cond_5
    if-ne v2, v5, :cond_6

    const/4 v0, 0x3

    goto :goto_0

    :cond_6
    const/4 v0, 0x4

    :goto_0
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pocket:I

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->scroll:I

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->update()V

    return-void

    .line 100
    :cond_7
    const-string v2, "Register"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_13

    const-string v2, "Deselect"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    goto/16 :goto_2

    .line 101
    :cond_8
    const-string v2, "Toss"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 102
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->items()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_9

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->items()Ljava/util/List;

    move-result-object v0

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->name:Ljava/lang/String;

    iput-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->tossName:Ljava/lang/String;

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->tossQuantity:I

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->quantity:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->tossMaximum:I

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->tossStage:I

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->tossRow:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->update()V

    :cond_9
    return-void

    .line 104
    :cond_a
    const-string v2, "Use"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v4, "Party"

    if-eqz v2, :cond_d

    .line 105
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->items()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-lt v0, v2, :cond_b

    return-void

    :cond_b
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->items()Ljava/util/List;

    move-result-object v0

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    .line 106
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->targetItem(I)Z

    move-result v2

    if-nez v2, :cond_c

    const-string v0, "Use this item in the game."

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->result(Ljava/lang/String;)V

    return-void

    .line 107
    :cond_c
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pendingUse:I

    iput-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->mode:Ljava/lang/String;

    iput v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->selected:I

    iput v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->page:I

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->update()V

    return-void

    .line 109
    :cond_d
    const-string v2, "Take"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->selected:I

    if-ltz v0, :cond_e

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->selected:I

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->party:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_e

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->party:Ljava/util/List;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->selected:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v2, "take"

    const/4 v4, 0x0

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    :cond_e
    return-void

    .line 110
    :cond_f
    const-string v2, "Give"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 111
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->mode:Ljava/lang/String;

    const-string v2, "Bag"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->items()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-lt v0, v2, :cond_10

    return-void

    :cond_10
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->items()Ljava/util/List;

    move-result-object v0

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pendingItem:I

    iput v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->targetSlot:I

    iput-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->mode:Ljava/lang/String;

    iput v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->selected:I

    iput v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->page:I

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    goto :goto_1

    .line 112
    :cond_11
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->selected:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->targetSlot:I

    iput-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->mode:Ljava/lang/String;

    iput v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->selected:I

    iput v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->page:I

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->scroll:I

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pocket:I

    .line 113
    :goto_1
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->update()V

    .line 115
    :cond_12
    return-void

    .line 100
    :cond_13
    :goto_2
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->items()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_14

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->items()Ljava/util/List;

    move-result-object v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v2, "register"

    const/4 v3, 0x0

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    :cond_14
    return-void
.end method

.method private contextOptions()[Ljava/lang/String;
    .locals 9

    .line 84
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->contextKind:I

    const/4 v1, 0x4

    const/4 v2, 0x2

    const-string v3, "Cancel"

    const/4 v4, 0x1

    if-ne v0, v4, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->party:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const-string v5, "Item"

    const-string v6, "Summary"

    const/4 v7, 0x0

    const/4 v8, 0x3

    if-le v0, v4, :cond_0

    new-array v0, v1, [Ljava/lang/String;

    aput-object v6, v0, v7

    const-string v1, "Switch"

    aput-object v1, v0, v4

    aput-object v5, v0, v2

    aput-object v3, v0, v8

    goto :goto_0

    :cond_0
    new-array v0, v8, [Ljava/lang/String;

    aput-object v6, v0, v7

    aput-object v5, v0, v4

    aput-object v3, v0, v2

    :goto_0
    return-object v0

    .line 85
    :cond_1
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->contextKind:I

    const-string v4, "Give"

    if-ne v0, v2, :cond_2

    const-string v0, "Take"

    filled-new-array {v4, v0, v3}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 86
    :cond_2
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->contextKind:I

    const-string v5, "Use"

    if-ne v0, v1, :cond_5

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->containerItem()Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v5, "Open"

    :cond_3
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->items()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_4

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->items()Ljava/util/List;

    move-result-object v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->registeredItem:I

    if-ne v0, v1, :cond_4

    const-string v0, "Deselect"

    goto :goto_1

    :cond_4
    const-string v0, "Register"

    :goto_1
    filled-new-array {v5, v0, v3}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 87
    :cond_5
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pocket:I

    const-string v6, "Toss"

    if-eq v0, v2, :cond_7

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pocket:I

    if-ne v0, v1, :cond_6

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->items()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_6

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->items()Ljava/util/List;

    move-result-object v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->targetItem(I)Z

    move-result v0

    if-nez v0, :cond_6

    goto :goto_2

    .line 88
    :cond_6
    filled-new-array {v5, v4, v6, v3}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 87
    :cond_7
    :goto_2
    filled-new-array {v4, v6, v3}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V
    .locals 1

    .line 69
    :try_start_0
    invoke-direct {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->picture(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p2

    int-to-float p3, p3

    int-to-float p4, p4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    :goto_0
    return-void
.end method

.method private glyph(II)Landroid/graphics/Bitmap;
    .locals 12

    .line 165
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

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->glyphs:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    if-eqz v1, :cond_0

    return-object v1

    .line 166
    :cond_0
    const/16 v1, 0x100

    new-array v1, v1, [I

    const v2, -0xbebebf

    if-ne p2, v2, :cond_1

    const v2, -0x535354

    goto :goto_0

    :cond_1
    const v2, -0x95957d

    if-ne p2, v2, :cond_2

    const v2, -0x474748

    .line 167
    :cond_2
    :goto_0
    const/4 v3, 0x0

    move v4, v3

    :goto_1
    const/16 v5, 0xe

    const/16 v6, 0x10

    if-ge v4, v5, :cond_6

    move v5, v3

    :goto_2
    if-ge v5, v6, :cond_5

    .line 168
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

    .line 169
    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->font:[B

    aget-byte v8, v8, v7

    and-int/lit16 v8, v8, 0xff

    iget-object v10, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->font:[B

    const/4 v11, 0x1

    add-int/2addr v7, v11

    aget-byte v7, v10, v7

    and-int/lit16 v7, v7, 0xff

    shl-int/lit8 v7, v7, 0x8

    or-int/2addr v7, v8

    .line 170
    and-int/lit8 v8, v5, 0x7

    rsub-int/lit8 v8, v8, 0x7

    mul-int/2addr v8, v9

    shr-int/2addr v7, v8

    and-int/lit8 v7, v7, 0x3

    .line 171
    mul-int/lit8 v8, v4, 0x10

    add-int/2addr v8, v5

    if-ne v7, v11, :cond_3

    move v7, p2

    goto :goto_3

    :cond_3
    if-ne v7, v9, :cond_4

    move v7, v2

    goto :goto_3

    :cond_4
    move v7, v3

    :goto_3
    aput v7, v1, v8

    .line 167
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_5
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 173
    :cond_6
    sget-object p1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v6, v6, p1}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->glyphs:Ljava/util/Map;

    invoke-interface {p2, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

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

    .line 79
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pockets:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pockets:Ljava/util/List;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pocket:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;->items:Ljava/util/List;

    :goto_0
    return-object v0
.end method

.method private label(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V
    .locals 5

    .line 176
    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p3

    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result p4

    add-int/lit8 p4, p4, -0xd

    .line 177
    const/4 p6, 0x0

    :goto_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-ge p6, v0, :cond_0

    .line 178
    add-int/lit8 v0, p6, 0x1

    invoke-virtual {p2, p6, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p6

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->characters:Lorg/json/JSONObject;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->characters:Lorg/json/JSONObject;

    const-string v3, "?"

    const/16 v4, 0xac

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v1, p6, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p6

    .line 179
    invoke-direct {p0, p6, p5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->glyph(II)Landroid/graphics/Bitmap;

    move-result-object v1

    int-to-float v2, p3

    int-to-float v3, p4

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->widths:[B

    aget-byte p6, v1, p6

    and-int/lit16 p6, p6, 0xff

    add-int/2addr p3, p6

    .line 177
    move p6, v0

    goto :goto_0

    .line 181
    :cond_0
    return-void
.end method

.method private labelWidth(Ljava/lang/String;)I
    .locals 8

    .line 199
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v0, v2, :cond_0

    add-int/lit8 v2, v0, 0x1

    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->widths:[B

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->characters:Lorg/json/JSONObject;

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->characters:Lorg/json/JSONObject;

    const-string v6, "?"

    const/16 v7, 0xac

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    invoke-virtual {v4, v0, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    aget-byte v0, v3, v0

    and-int/lit16 v0, v0, 0xff

    add-int/2addr v1, v0

    move v0, v2

    goto :goto_0

    :cond_0
    return v1
.end method

.method private static moveItem(I)Z
    .locals 1

    .line 82
    const/16 v0, 0x22

    if-eq p0, v0, :cond_1

    const/16 v0, 0x23

    if-eq p0, v0, :cond_1

    const/16 v0, 0x8a

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private moveType(I)I
    .locals 2

    .line 254
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveTypes:Lorg/json/JSONObject;

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    const/4 v1, -0x1

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    return p1
.end method

.method private static nature(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)Ljava/lang/String;
    .locals 2

    .line 202
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->nature:I

    if-ltz v0, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->nature:I

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->NATURES:[Ljava/lang/String;

    array-length v1, v1

    if-ge v0, v1, :cond_0

    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->NATURES:[Ljava/lang/String;

    iget p0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->nature:I

    aget-object p0, v0, p0

    goto :goto_0

    :cond_0
    const-string p0, "Unknown"

    :goto_0
    return-object p0
.end method

.method private overlay(Landroid/graphics/Canvas;)V
    .locals 19

    .line 316
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->tossStage:I

    const/16 v8, 0x50

    const/16 v9, 0x72

    const/16 v10, 0x2a

    const-string v11, "bag_key_action_prompt.png"

    const/16 v12, 0x10

    const/16 v13, 0x91

    const-string v14, "party_action_frame.png"

    const-string v15, " "

    const/4 v5, 0x1

    if-eqz v0, :cond_2

    .line 317
    invoke-direct {v6, v7, v11, v10, v9}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 318
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->tossStage:I

    if-ne v0, v5, :cond_0

    const/16 v4, 0x77

    const v16, -0xbebebf

    const-string v2, "Toss how many?"

    const/16 v3, 0x2f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v9, v5

    move/from16 v5, v16

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->smallLabel(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    iget-object v2, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->tossName:Ljava/lang/String;

    const/16 v4, 0x85

    const v5, -0xbebebf

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->smallLabel(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    goto :goto_0

    .line 319
    :cond_0
    move v9, v5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Toss "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->tossQuantity:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->tossName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "?"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x77

    const v5, -0xbebebf

    const/16 v3, 0x2f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->smallLabel(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    const/16 v4, 0x85

    const-string v2, "Are you sure?"

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->smallLabel(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 320
    :goto_0
    invoke-direct {v6, v7, v14, v13, v8}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 321
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->tossStage:I

    if-ne v0, v9, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "x "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->tossQuantity:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " / "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->tossMaximum:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x59

    const v5, -0xbebebf

    const/16 v3, 0x9f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->smallLabel(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    const/16 v4, 0x6b

    const-string v2, "OK"

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->smallLabel(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    const/16 v4, 0x7b

    const-string v2, "Cancel"

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->smallLabel(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    goto :goto_1

    .line 322
    :cond_1
    const/16 v4, 0x59

    const v5, -0xbebebf

    const-string v2, "Yes"

    const/16 v3, 0x9f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->smallLabel(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    const/16 v4, 0x69

    const-string v2, "No"

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->smallLabel(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->tossRow:I

    mul-int/2addr v0, v12

    add-int/lit8 v4, v0, 0x59

    const-string v2, "\u25b6"

    const/16 v3, 0x97

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->smallLabel(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    goto :goto_1

    .line 316
    :cond_2
    move v9, v5

    .line 324
    :goto_1
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->contextKind:I

    const/16 v5, 0x97

    const/16 v16, 0x0

    if-eqz v0, :cond_10

    .line 325
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->contextKind:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_3

    move/from16 v18, v9

    goto :goto_2

    :cond_3
    move/from16 v18, v16

    .line 326
    :goto_2
    if-eqz v18, :cond_5

    const/16 v0, 0x72

    invoke-direct {v6, v7, v11, v10, v0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pocket:I

    if-ne v0, v9, :cond_4

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->items()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->items()Ljava/util/List;

    move-result-object v1

    iget v2, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " is"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    :cond_4
    const-string v0, "Item is"

    :goto_3
    move-object v2, v0

    const/16 v4, 0x77

    const v9, -0xbebebf

    const/16 v3, 0x2f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v10, v5

    move v5, v9

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->smallLabel(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    const/16 v4, 0x85

    const v5, -0xbebebf

    const-string v2, "selected."

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->smallLabel(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    goto :goto_4

    :cond_5
    move v10, v5

    .line 327
    :goto_4
    if-eqz v18, :cond_6

    const-string v0, "bag_key_action_frame.png"

    goto :goto_5

    :cond_6
    move-object v0, v14

    :goto_5
    if-eqz v18, :cond_7

    const/16 v1, 0xaa

    goto :goto_6

    :cond_7
    move v1, v13

    :goto_6
    if-eqz v18, :cond_8

    const/16 v8, 0x62

    :cond_8
    invoke-direct {v6, v7, v0, v1, v8}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 328
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->contextOptions()[Ljava/lang/String;

    move-result-object v8

    move/from16 v9, v16

    :goto_7
    array-length v0, v8

    const/16 v1, 0xd

    const/16 v2, 0x68

    const/16 v3, 0x58

    if-ge v9, v0, :cond_c

    aget-object v4, v8, v9

    if-eqz v18, :cond_9

    const/16 v0, 0xb7

    goto :goto_8

    :cond_9
    const/16 v0, 0x9f

    :goto_8
    move v5, v0

    if-eqz v18, :cond_a

    goto :goto_9

    :cond_a
    move v2, v3

    :goto_9
    if-eqz v18, :cond_b

    move v1, v12

    :cond_b
    mul-int/2addr v1, v9

    add-int v11, v2, v1

    const v17, -0xbebebf

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v4

    move v3, v5

    move v4, v11

    move/from16 v5, v17

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->smallLabel(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    add-int/lit8 v9, v9, 0x1

    goto :goto_7

    .line 329
    :cond_c
    if-eqz v18, :cond_d

    const/16 v0, 0xaf

    move v4, v0

    goto :goto_a

    :cond_d
    move v4, v10

    :goto_a
    if-eqz v18, :cond_e

    goto :goto_b

    :cond_e
    move v2, v3

    :goto_b
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->contextRow:I

    if-eqz v18, :cond_f

    goto :goto_c

    :cond_f
    move v12, v1

    :goto_c
    mul-int/2addr v0, v12

    add-int v5, v2, v0

    const v8, -0xbebebf

    const-string v2, "\u25b6"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v4

    move v4, v5

    move v5, v8

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->smallLabel(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    goto :goto_d

    .line 324
    :cond_10
    move v10, v5

    .line 331
    :goto_d
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->message:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_13

    .line 332
    const/16 v0, 0x60

    invoke-direct {v6, v7, v14, v13, v0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 333
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v8

    const/16 v0, 0xe9

    const/16 v1, 0x9a

    const/16 v2, 0x64

    invoke-virtual {v7, v10, v2, v0, v1}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    .line 334
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->message:Ljava/lang/String;

    invoke-virtual {v0, v15}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    .line 335
    array-length v10, v9

    const-string v11, ""

    const/16 v0, 0x69

    move v12, v0

    move-object v2, v11

    move/from16 v13, v16

    :goto_e
    if-ge v13, v10, :cond_12

    aget-object v14, v9, v13

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0xe

    if-le v0, v1, :cond_11

    const/16 v3, 0x97

    const v5, -0xbebebf

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v4, v12

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->smallLabel(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    add-int/lit8 v12, v12, 0xc

    move-object v2, v11

    :cond_11
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v13, v13, 0x1

    goto :goto_e

    .line 336
    :cond_12
    const/16 v3, 0x97

    const v5, -0xbebebf

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v4, v12

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->smallLabel(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    invoke-virtual {v7, v8}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 338
    :cond_13
    return-void
.end method

.method private party(Landroid/graphics/Canvas;)V
    .locals 16

    .line 286
    move-object/from16 v7, p0

    move-object/from16 v6, p1

    const-string v0, "party_background.png"

    const/4 v8, 0x0

    invoke-direct {v7, v6, v0, v8, v8}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    const-string v0, "party_frames.png"

    invoke-direct {v7, v6, v0, v8, v8}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 287
    iget-boolean v0, v7, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->partyReady:Z

    if-nez v0, :cond_0

    const v5, -0x95957d

    const/16 v8, 0x9

    const-string v2, "Waiting for Clover gameplay"

    const/high16 v3, 0x40a00000    # 5.0f

    const/high16 v4, 0x43130000    # 147.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v6, v8

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->label(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    return-void

    .line 288
    :cond_0
    move v9, v8

    :goto_0
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->party:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x6

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v10, 0x2

    const/4 v11, 0x1

    if-ge v9, v0, :cond_a

    .line 289
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->party:Ljava/util/List;

    invoke-interface {v0, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    .line 290
    const-string v13, "/"

    const-string v14, "Lv"

    const-string v15, "EGG"

    if-nez v9, :cond_7

    .line 291
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->paint:Landroid/graphics/Paint;

    const v1, -0x53531a

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v4, 0x428e0000    # 71.0f

    iget-object v5, v7, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x41400000    # 12.0f

    const/high16 v2, 0x41f80000    # 31.0f

    const/high16 v3, 0x42a60000    # 83.0f

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 292
    iget-boolean v0, v12, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    if-eqz v0, :cond_1

    move-object v2, v15

    goto :goto_1

    :cond_1
    iget-object v0, v12, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->name:Ljava/lang/String;

    move-object v2, v0

    :goto_1
    const/16 v4, 0x22

    const/4 v5, -0x1

    const/16 v3, 0x1f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->smallLabel(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 293
    iget-boolean v0, v12, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    if-nez v0, :cond_6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v12, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x2d

    const/4 v5, -0x1

    const/16 v3, 0x28

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->smallLabel(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 294
    iget v0, v12, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->gender:I

    const/16 v1, 0xfe

    if-ne v0, v1, :cond_2

    const/16 v4, 0x2d

    const v5, -0x109798

    const-string v2, "\u2640"

    :goto_2
    const/16 v3, 0x48

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->smallLabel(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    goto :goto_3

    :cond_2
    iget v0, v12, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->gender:I

    if-nez v0, :cond_3

    const/16 v4, 0x2d

    const v5, -0x9e3711

    const-string v2, "\u2642"

    goto :goto_2

    .line 295
    :cond_3
    :goto_3
    const/16 v4, 0x36

    const/16 v5, -0x34be

    const-string v2, "HP"

    const/16 v3, 0x12

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->smallLabel(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 296
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->paint:Landroid/graphics/Paint;

    const v1, -0xdfdfe0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v4, 0x427c0000    # 63.0f

    iget-object v5, v7, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x41f80000    # 31.0f

    const/high16 v2, 0x42680000    # 58.0f

    const/high16 v3, 0x42a20000    # 81.0f

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 297
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->paint:Landroid/graphics/Paint;

    iget v1, v12, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    mul-int/lit8 v1, v1, 0x4

    iget v2, v12, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    if-le v1, v2, :cond_4

    const v1, -0x9d154c

    goto :goto_4

    :cond_4
    iget v1, v12, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    mul-int/2addr v1, v10

    iget v2, v12, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    if-le v1, v2, :cond_5

    const/16 v1, -0x2ba0

    goto :goto_4

    :cond_5
    const v1, -0x108f90

    :goto_4
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget v0, v12, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    int-to-float v0, v0

    const/high16 v1, 0x423c0000    # 47.0f

    mul-float/2addr v0, v1

    iget v1, v12, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    invoke-static {v11, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    add-int/lit8 v0, v0, 0x20

    int-to-float v3, v0

    const/high16 v4, 0x42780000    # 62.0f

    iget-object v5, v7, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x42000000    # 32.0f

    const/high16 v2, 0x426c0000    # 59.0f

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 298
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, v12, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v12, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x3c

    const/4 v5, -0x1

    const/16 v3, 0x33

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->smallLabel(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 299
    :cond_6
    const-string v0, "party_icon_sample.png"

    const/16 v1, 0x12

    invoke-direct {v7, v6, v0, v8, v1}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    goto :goto_6

    .line 301
    :cond_7
    add-int/lit8 v0, v9, -0x1

    mul-int/lit8 v0, v0, 0x17

    add-int/lit8 v10, v0, 0xb

    .line 302
    iget-boolean v0, v12, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    if-eqz v0, :cond_8

    move-object v2, v15

    goto :goto_5

    :cond_8
    iget-object v0, v12, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->name:Ljava/lang/String;

    move-object v2, v0

    :goto_5
    const/16 v3, 0x67

    const/4 v5, -0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v4, v10

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->smallLabel(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 303
    iget-boolean v0, v12, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    if-nez v0, :cond_9

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v12, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0xaf

    const/4 v5, -0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v4, v10

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->smallLabel(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HP "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v12, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v12, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v4, v10, 0xa

    const/16 v3, 0x67

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->smallLabel(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 288
    :cond_9
    :goto_6
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_0

    .line 306
    :cond_a
    const/16 v0, 0xb7

    const/16 v1, 0x89

    const-string v2, "party_cancel_ball.png"

    invoke-direct {v7, v6, v2, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    const/16 v4, 0x88

    const/4 v5, -0x1

    const-string v2, "Cancel"

    const/16 v3, 0xcc

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->smallLabel(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 307
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->paint:Landroid/graphics/Paint;

    const v1, -0x70708

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v4, 0x431d0000    # 157.0f

    iget-object v5, v7, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x40000000    # 2.0f

    const/high16 v2, 0x43040000    # 132.0f

    const/high16 v3, 0x43350000    # 181.0f

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 308
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->paint:Landroid/graphics/Paint;

    const v1, -0x69696a

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v5, v7, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x40000000    # 2.0f

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 309
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->contextKind:I

    if-eq v0, v11, :cond_f

    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->contextKind:I

    if-ne v0, v10, :cond_b

    goto :goto_7

    .line 310
    :cond_b
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pendingUse:I

    if-lez v0, :cond_c

    const/16 v4, 0x89

    const v5, -0xbebebf

    const-string v2, "Use on which Pokemon?"

    const/4 v3, 0x6

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->smallLabel(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    goto :goto_8

    .line 311
    :cond_c
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pendingItem:I

    if-lez v0, :cond_d

    const/16 v4, 0x89

    const v5, -0xbebebf

    const-string v2, "Give to which Pokemon?"

    const/4 v3, 0x6

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->smallLabel(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    goto :goto_8

    .line 312
    :cond_d
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->switchFrom:I

    if-ltz v0, :cond_e

    const/16 v4, 0x89

    const v5, -0xbebebf

    const-string v2, "Switch with which Pokemon?"

    const/4 v3, 0x6

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->smallLabel(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    goto :goto_8

    .line 313
    :cond_e
    const/16 v4, 0x89

    const v5, -0xbebebf

    const-string v2, "Choose Pokemon or Cancel."

    const/4 v3, 0x6

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->smallLabel(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    goto :goto_8

    .line 309
    :cond_f
    :goto_7
    const-string v0, "party_action_prompt.png"

    const/16 v1, 0x82

    invoke-direct {v7, v6, v0, v10, v1}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 314
    :goto_8
    return-void
.end method

.method private perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V
    .locals 7

    .line 78
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->operations:Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus$Operations;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->operations:Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus$Operations;

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    invoke-interface/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus$Operations;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    goto :goto_0

    :cond_0
    const-string p1, "This action is unavailable."

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->result(Ljava/lang/String;)V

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

    .line 64
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pictures:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    return-object v0

    .line 65
    :cond_0
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->asset(Ljava/lang/String;)[B

    move-result-object v0

    const/4 v1, 0x0

    array-length v2, v0

    invoke-static {v0, v1, v2}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 66
    if-eqz v0, :cond_1

    .line 67
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pictures:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0

    .line 66
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Clover menu asset unavailable: "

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

    .line 200
    invoke-direct {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->labelWidth(Ljava/lang/String;)I

    move-result v0

    sub-int/2addr p3, v0

    int-to-float v3, p3

    add-int/lit8 p4, p4, 0xd

    int-to-float v4, p4

    const/16 v6, 0x8

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v5, p5

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->label(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    return-void
.end method

.method private smallGlyph(II)Landroid/graphics/Bitmap;
    .locals 13

    .line 183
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

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->glyphs:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    if-eqz v1, :cond_0

    return-object v1

    .line 184
    :cond_0
    const/16 v1, 0x80

    new-array v1, v1, [I

    const v2, -0xbebebf

    if-ne p2, v2, :cond_1

    const v2, -0x535354

    goto :goto_0

    :cond_1
    const v2, -0x95957d

    .line 185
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

    .line 186
    mul-int/lit8 v8, p1, 0x20

    div-int/lit8 v9, v4, 0x8

    mul-int/2addr v9, v6

    add-int/2addr v8, v9

    and-int/lit8 v9, v4, 0x7

    const/4 v10, 0x2

    mul-int/2addr v9, v10

    add-int/2addr v8, v9

    .line 187
    iget-object v9, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->smallFont:[B

    aget-byte v9, v9, v8

    and-int/lit16 v9, v9, 0xff

    iget-object v11, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->smallFont:[B

    const/4 v12, 0x1

    add-int/2addr v8, v12

    aget-byte v8, v11, v8

    and-int/lit16 v8, v8, 0xff

    shl-int/2addr v8, v7

    or-int/2addr v8, v9

    .line 188
    rsub-int/lit8 v9, v5, 0x7

    mul-int/2addr v9, v10

    shr-int/2addr v8, v9

    and-int/lit8 v8, v8, 0x3

    .line 189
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

    .line 185
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 191
    :cond_5
    sget-object p1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v7, v6, p1}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->glyphs:Ljava/util/Map;

    invoke-interface {p2, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method private smallLabel(Landroid/graphics/Canvas;Ljava/lang/String;III)V
    .locals 6

    .line 194
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 195
    add-int/lit8 v1, v0, 0x1

    invoke-virtual {p2, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->characters:Lorg/json/JSONObject;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->characters:Lorg/json/JSONObject;

    const-string v4, "?"

    const/16 v5, 0xac

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v2, v0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    .line 196
    invoke-direct {p0, v0, p5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->smallGlyph(II)Landroid/graphics/Bitmap;

    move-result-object v2

    int-to-float v3, p3

    int-to-float v4, p4

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->smallWidths:[B

    aget-byte v0, v2, v0

    and-int/lit16 v0, v0, 0xff

    add-int/2addr p3, v0

    .line 194
    move v0, v1

    goto :goto_0

    .line 198
    :cond_0
    return-void
.end method

.method private summary(Landroid/graphics/Canvas;)V
    .locals 12

    .line 211
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->selected:I

    if-ltz v0, :cond_13

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->selected:I

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->party:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    goto/16 :goto_a

    .line 212
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->party:Ljava/util/List;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->selected:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    .line 213
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->page:I

    const/4 v8, 0x1

    if-nez v0, :cond_1

    const-string v0, "summary_info_base.png"

    goto :goto_0

    :cond_1
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->page:I

    if-ne v0, v8, :cond_2

    const-string v0, "summary_skills_base.png"

    goto :goto_0

    :cond_2
    const-string v0, "summary_moves_base.png"

    :goto_0
    const/4 v9, 0x0

    invoke-direct {p0, p1, v0, v9, v9}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 214
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Lv"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v5, -0x1

    const/16 v6, 0x8

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, 0x41e80000    # 29.0f

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->label(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 215
    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->name:Ljava/lang/String;

    const/16 v4, 0x11

    const/16 v5, 0x65

    const/16 v3, 0x28

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->clipped(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 216
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->gender:I

    const/16 v1, 0xfe

    if-ne v0, v1, :cond_3

    const v5, -0x12abac

    const/16 v6, 0x8

    const-string v2, "\u2640"

    :goto_1
    const/high16 v3, 0x42d40000    # 106.0f

    const/high16 v4, 0x41e80000    # 29.0f

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->label(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    goto :goto_2

    :cond_3
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->gender:I

    if-nez v0, :cond_4

    const v5, -0xad7018

    const/16 v6, 0x8

    const-string v2, "\u2642"

    goto :goto_1

    .line 217
    :cond_4
    :goto_2
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->sprite:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_5

    new-instance v0, Landroid/graphics/Rect;

    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->sprite:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->sprite:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    invoke-direct {v0, v9, v9, v1, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v1, Landroid/graphics/Rect;

    const/16 v2, 0x5b

    const/16 v3, 0x68

    const/16 v4, 0x1b

    const/16 v5, 0x28

    invoke-direct {v1, v4, v5, v2, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v2

    const/high16 v3, 0x426c0000    # 59.0f

    const/4 v4, 0x0

    const/high16 v5, -0x40800000    # -1.0f

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-virtual {p1, v5, v6, v3, v4}, Landroid/graphics/Canvas;->scale(FFFF)V

    iget-object v3, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->sprite:Landroid/graphics/Bitmap;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v0, v1, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    invoke-virtual {p1, v2}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 218
    :cond_5
    const/16 v0, 0x5a

    const/16 v1, 0x48

    const-string v2, "summary_ball.png"

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    iget-boolean v0, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->shiny:Z

    if-eqz v0, :cond_6

    const/16 v0, 0x66

    const/16 v1, 0x1e

    const-string v2, "summary_shiny.png"

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 219
    :cond_6
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->page:I

    if-nez v0, :cond_9

    .line 220
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget v1, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%03d"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x14

    const/16 v5, 0xee

    const/16 v3, 0xa6

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->clipped(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 221
    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->name:Ljava/lang/String;

    const/16 v4, 0x21

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->clipped(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 222
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->type1:I

    if-ltz v0, :cond_7

    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->type1:I

    const/16 v1, 0xa7

    const/16 v2, 0x31

    invoke-direct {p0, p1, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->typeBadge(Landroid/graphics/Canvas;III)V

    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->type2:I

    if-ltz v0, :cond_7

    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->type2:I

    iget v1, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->type1:I

    if-eq v0, v1, :cond_7

    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->type2:I

    const/16 v1, 0xc6

    invoke-direct {p0, p1, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->typeBadge(Landroid/graphics/Canvas;III)V

    .line 223
    :cond_7
    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ot:Ljava/lang/String;

    const/16 v4, 0x41

    const/16 v5, 0xee

    const/16 v3, 0xa6

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->clipped(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 224
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget v1, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->trainerId:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%05d"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x4f

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->clipped(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 225
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->heldItem:I

    if-nez v0, :cond_8

    const-string v0, "None"

    goto :goto_3

    :cond_8
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->held:Ljava/lang/String;

    :goto_3
    move-object v2, v0

    const/16 v4, 0x5f

    const/16 v5, 0xee

    const/16 v3, 0xa6

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->clipped(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 226
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v7}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->nature(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " nature."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x76

    const/16 v5, 0xeb

    const/16 v3, 0x8

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->clipped(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 227
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Met at Lv "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->metLevel:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x83

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->clipped(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    goto/16 :goto_9

    .line 228
    :cond_9
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->page:I

    const-string v10, "/"

    if-ne v0, v8, :cond_d

    .line 229
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x11

    const v5, -0xbebebf

    const/16 v3, 0xed

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->right(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 230
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->attack:I

    iget v1, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->defense:I

    iget v2, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->spAttack:I

    iget v3, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->spDefense:I

    iget v4, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->speed:I

    filled-new-array {v0, v1, v2, v3, v4}, [I

    move-result-object v6

    .line 231
    move v8, v9

    :goto_4
    const/4 v0, 0x5

    if-ge v8, v0, :cond_a

    aget v0, v6, v8

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    mul-int/lit8 v0, v8, 0xd

    add-int/lit8 v4, v0, 0x2b

    const v5, -0xbebebf

    const/16 v3, 0xed

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->right(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_4

    .line 232
    :cond_a
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experience:I

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x72

    const/16 v5, 0x95

    const/16 v3, 0x4a

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->clipped(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 233
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experienceNextLevel:I

    if-gez v0, :cond_b

    const-string v0, "-"

    goto :goto_5

    :cond_b
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experienceNextLevel:I

    iget v1, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experience:I

    sub-int/2addr v0, v1

    invoke-static {v9, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    :goto_5
    move-object v2, v0

    const/16 v4, 0x72

    const/16 v5, 0xeb

    const/16 v3, 0xa2

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->clipped(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 234
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->abilities:Lorg/json/JSONObject;

    iget v1, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ability:I

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x82

    const/16 v3, 0x4a

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->clipped(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 235
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    if-lez v0, :cond_c

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->paint:Landroid/graphics/Paint;

    const v1, -0xa7276a

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    int-to-float v0, v0

    const/high16 v1, 0x42500000    # 52.0f

    mul-float/2addr v0, v1

    iget v1, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    add-int/lit16 v0, v0, 0xb8

    int-to-float v3, v0

    const/high16 v4, 0x420c0000    # 35.0f

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x43380000    # 184.0f

    const/high16 v2, 0x42040000    # 33.0f

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 236
    :cond_c
    goto/16 :goto_9

    .line 237
    :cond_d
    nop

    :goto_6
    const/4 v0, 0x4

    const-string v8, "PP "

    if-ge v9, v0, :cond_f

    .line 238
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    aget v6, v0, v9

    mul-int/lit8 v0, v9, 0x1c

    add-int/lit8 v11, v0, 0x15

    .line 239
    if-gtz v6, :cond_e

    goto :goto_7

    .line 240
    :cond_e
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moves:Lorg/json/JSONObject;

    invoke-static {v6}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "?"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0xa2

    const/16 v5, 0xeb

    move-object v0, p0

    move-object v1, p1

    move v4, v11

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->clipped(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 241
    invoke-direct {p0, v6}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveType(I)I

    move-result v0

    add-int/lit8 v1, v11, 0x1

    const/16 v2, 0x7b

    invoke-direct {p0, p1, v0, v2, v1}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->typeBadge(Landroid/graphics/Canvas;III)V

    .line 242
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->pp:[I

    aget v1, v1, v9

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxPp:[I

    aget v1, v1, v9

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v4, v11, 0xd

    const v5, -0xbebebf

    const/16 v3, 0xec

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->right(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 237
    :goto_7
    add-int/lit8 v9, v9, 0x1

    goto :goto_6

    .line 244
    :cond_f
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pendingUse:I

    if-eqz v0, :cond_10

    const/16 v4, 0x75

    const v5, -0xbebebf

    const-string v2, "Use on which move?"

    const/4 v3, 0x6

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->smallLabel(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    goto :goto_8

    .line 245
    :cond_10
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveFrom:I

    if-ltz v0, :cond_11

    const/16 v4, 0x75

    const v5, -0xbebebf

    const-string v2, "Select second move"

    const/4 v3, 0x6

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->smallLabel(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 246
    :cond_11
    :goto_8
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveDetail:Z

    if-eqz v0, :cond_12

    .line 247
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveCursor:I

    aget v0, v0, v1

    .line 248
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u25b6 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moves:Lorg/json/JSONObject;

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    const-string v3, "Move"

    invoke-virtual {v2, v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const v5, -0xbebebf

    const/16 v6, 0x8

    const/high16 v3, 0x40c00000    # 6.0f

    const/high16 v4, 0x42f00000    # 120.0f

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->label(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 249
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->pp:[I

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveCursor:I

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxPp:[I

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveCursor:I

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/high16 v4, 0x43080000    # 136.0f

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->label(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 250
    const-string v2, "B Cancel"

    const/high16 v4, 0x43170000    # 151.0f

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->label(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 253
    :cond_12
    :goto_9
    return-void

    .line 211
    :cond_13
    :goto_a
    return-void
.end method

.method private static targetItem(I)Z
    .locals 1

    .line 81
    const/16 v0, 0xd

    if-lt p0, v0, :cond_0

    const/16 v0, 0x26

    if-le p0, v0, :cond_1

    :cond_0
    const/16 v0, 0x85

    if-lt p0, v0, :cond_2

    const/16 v0, 0x8e

    if-gt p0, v0, :cond_2

    :cond_1
    const/4 p0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static type(I)Ljava/lang/String;
    .locals 1

    .line 203
    if-ltz p0, :cond_0

    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->TYPES:[Ljava/lang/String;

    array-length v0, v0

    if-ge p0, v0, :cond_0

    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->TYPES:[Ljava/lang/String;

    aget-object p0, v0, p0

    goto :goto_0

    :cond_0
    const-string p0, "?"

    :goto_0
    return-object p0
.end method

.method private typeBadge(Landroid/graphics/Canvas;III)V
    .locals 9

    .line 205
    const/16 v0, 0xb

    if-ne p2, v0, :cond_0

    add-int/lit8 p3, p3, -0x1

    add-int/lit8 p4, p4, -0x1

    const-string p2, "summary_water_type.png"

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    return-void

    .line 206
    :cond_0
    const/16 v0, 0x12

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    .line 207
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->paint:Landroid/graphics/Paint;

    if-ltz p2, :cond_1

    if-ge p2, v0, :cond_1

    aget v0, v1, p2

    goto :goto_0

    :cond_1
    const v0, -0x5f5f60

    :goto_0
    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float v4, p3

    int-to-float v5, p4

    add-int/lit8 v0, p3, 0x1d

    int-to-float v6, v0

    add-int/lit8 v0, p4, 0x9

    int-to-float v7, v0

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->paint:Landroid/graphics/Paint;

    move-object v3, p1

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 208
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->paint:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x40e00000    # 7.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    invoke-static {p2}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->type(I)Ljava/lang/String;

    move-result-object p2

    add-int/lit8 p3, p3, 0x1

    int-to-float p3, p3

    add-int/lit8 p4, p4, 0x7

    int-to-float p4, p4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->paint:Landroid/graphics/Paint;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 209
    return-void

    :array_0
    .array-data 4
        -0x474758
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
        -0x72fd0
        -0x7a778
        -0x672728
        -0x8fc708
        -0x8fa7b8
    .end array-data
.end method

.method private update()V
    .locals 1

    .line 77
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->invalidate()V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->changed:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->changed:Ljava/lang/Runnable;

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

    .line 74
    if-nez p1, :cond_0

    return-void

    :cond_0
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pockets:Ljava/util/List;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->bagReady:Z

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pocket:I

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pockets:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_1

    const/4 p1, 0x0

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pocket:I

    :cond_1
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->items()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->scroll:I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->scroll:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->update()V

    return-void
.end method

.method public button(I)V
    .locals 15

    .line 117
    move-object v6, p0

    move/from16 v0, p1

    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->message:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-nez v1, :cond_2

    if-eq v0, v3, :cond_0

    if-ne v0, v2, :cond_1

    :cond_0
    const-string v0, ""

    iput-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->message:Ljava/lang/String;

    :cond_1
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->update()V

    return-void

    .line 118
    :cond_2
    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->tossStage:I

    const/16 v4, 0x20

    const/16 v5, 0x80

    const/16 v7, 0x10

    const/16 v8, 0x40

    const/4 v9, -0x1

    const/4 v10, 0x0

    if-eqz v1, :cond_d

    .line 119
    if-ne v0, v2, :cond_3

    iput v10, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->tossStage:I

    goto/16 :goto_3

    .line 120
    :cond_3
    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->tossStage:I

    if-ne v1, v3, :cond_9

    .line 121
    if-eq v0, v8, :cond_5

    if-eq v0, v5, :cond_5

    if-eq v0, v7, :cond_5

    if-ne v0, v4, :cond_4

    goto :goto_0

    .line 122
    :cond_4
    if-ne v0, v3, :cond_c

    iput v2, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->tossStage:I

    iput v10, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->tossRow:I

    goto :goto_3

    .line 121
    :cond_5
    :goto_0
    if-ne v0, v7, :cond_6

    const/16 v9, 0xa

    goto :goto_1

    :cond_6
    if-ne v0, v4, :cond_7

    const/16 v9, -0xa

    goto :goto_1

    :cond_7
    if-ne v0, v8, :cond_8

    move v9, v3

    :cond_8
    :goto_1
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->tossMaximum:I

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->tossQuantity:I

    add-int/2addr v1, v9

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->tossQuantity:I

    goto :goto_3

    .line 123
    :cond_9
    if-eq v0, v8, :cond_b

    if-ne v0, v5, :cond_a

    goto :goto_2

    .line 124
    :cond_a
    if-ne v0, v3, :cond_c

    iput v10, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->tossStage:I

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->tossRow:I

    if-nez v0, :cond_c

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->items()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_c

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->items()Ljava/util/List;

    move-result-object v0

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    iget v4, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->tossQuantity:I

    iget v5, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->tossMaximum:I

    const-string v1, "toss"

    const/4 v2, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    goto :goto_3

    .line 123
    :cond_b
    :goto_2
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->tossRow:I

    sub-int/2addr v3, v0

    iput v3, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->tossRow:I

    .line 125
    :cond_c
    :goto_3
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->update()V

    return-void

    .line 127
    :cond_d
    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->contextKind:I

    const-string v11, "Party"

    if-eqz v1, :cond_13

    .line 128
    if-ne v0, v2, :cond_e

    iput v10, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->contextKind:I

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->page:I

    if-gez v0, :cond_12

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->mode:Ljava/lang/String;

    invoke-virtual {v0, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    iput v9, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->selected:I

    goto :goto_5

    .line 129
    :cond_e
    if-eq v0, v8, :cond_10

    if-ne v0, v5, :cond_f

    goto :goto_4

    .line 130
    :cond_f
    if-ne v0, v3, :cond_12

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->contextAction()V

    goto :goto_5

    .line 129
    :cond_10
    :goto_4
    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->contextRow:I

    if-ne v0, v8, :cond_11

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->contextOptions()[Ljava/lang/String;

    move-result-object v0

    array-length v0, v0

    add-int/lit8 v3, v0, -0x1

    :cond_11
    add-int/2addr v1, v3

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->contextOptions()[Ljava/lang/String;

    move-result-object v0

    array-length v0, v0

    rem-int/2addr v1, v0

    iput v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->contextRow:I

    .line 130
    :cond_12
    :goto_5
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->update()V

    return-void

    .line 132
    :cond_13
    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->mode:Ljava/lang/String;

    const-string v12, "Bag"

    invoke-virtual {v1, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v13, 0x4

    const/4 v14, 0x3

    if-eqz v1, :cond_20

    .line 133
    if-eq v0, v7, :cond_1e

    if-ne v0, v4, :cond_14

    goto/16 :goto_8

    .line 134
    :cond_14
    if-eq v0, v8, :cond_1b

    if-ne v0, v5, :cond_15

    goto/16 :goto_7

    .line 135
    :cond_15
    if-ne v0, v3, :cond_18

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->items()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v1, v4, :cond_18

    .line 136
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->items()Ljava/util/List;

    move-result-object v0

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    .line 137
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pocket:I

    if-ne v0, v3, :cond_16

    iput v13, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->contextKind:I

    iput v10, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->contextRow:I

    goto :goto_6

    .line 138
    :cond_16
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->targetSlot:I

    if-ltz v0, :cond_17

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->targetSlot:I

    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->party:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_17

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->party:Ljava/util/List;

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->targetSlot:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    const/4 v5, 0x0

    const/4 v7, 0x0

    const-string v1, "give"

    move-object v0, p0

    move v3, v4

    move v4, v5

    move v5, v7

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    goto :goto_6

    .line 139
    :cond_17
    iput v14, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->contextKind:I

    iput v10, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->contextRow:I

    .line 140
    :goto_6
    goto/16 :goto_f

    .line 141
    :cond_18
    if-ne v0, v3, :cond_19

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->items()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ne v1, v4, :cond_19

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pocket:I

    if-lt v1, v14, :cond_19

    iput v3, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pocket:I

    iput v10, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->scroll:I

    iput v10, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    goto/16 :goto_f

    .line 142
    :cond_19
    if-ne v0, v2, :cond_1a

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pocket:I

    if-lt v1, v14, :cond_1a

    iput v3, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pocket:I

    iput v10, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->scroll:I

    iput v10, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    goto/16 :goto_f

    .line 143
    :cond_1a
    if-ne v0, v2, :cond_41

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->targetSlot:I

    if-ltz v0, :cond_41

    iput-object v11, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->mode:Ljava/lang/String;

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->targetSlot:I

    iput v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->selected:I

    iput v9, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->page:I

    iput v2, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->contextKind:I

    iput v9, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->targetSlot:I

    goto/16 :goto_f

    .line 134
    :cond_1b
    :goto_7
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->items()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    iget v2, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    if-ne v0, v8, :cond_1c

    move v3, v9

    :cond_1c
    add-int/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v10, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->scroll:I

    if-ge v0, v1, :cond_1d

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    iput v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->scroll:I

    :cond_1d
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->scroll:I

    add-int/lit8 v1, v1, 0x7

    if-lt v0, v1, :cond_41

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    add-int/lit8 v0, v0, -0x6

    iput v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->scroll:I

    goto/16 :goto_f

    .line 133
    :cond_1e
    :goto_8
    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pocket:I

    if-ge v1, v14, :cond_41

    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pockets:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v1, v3

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    iget v2, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pocket:I

    if-ne v0, v7, :cond_1f

    goto :goto_9

    :cond_1f
    move v3, v9

    :goto_9
    add-int/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v10, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pocket:I

    iput v10, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->scroll:I

    iput v10, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    goto/16 :goto_f

    .line 144
    :cond_20
    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->selected:I

    if-ltz v1, :cond_36

    .line 145
    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->page:I

    if-gez v1, :cond_22

    if-ne v0, v2, :cond_21

    iput v9, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->selected:I

    goto/16 :goto_f

    :cond_21
    if-ne v0, v3, :cond_41

    iput v3, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->contextKind:I

    iput v10, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->contextRow:I

    goto/16 :goto_f

    .line 146
    :cond_22
    if-ne v0, v2, :cond_25

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pendingUse:I

    if-eqz v0, :cond_23

    iput v9, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->selected:I

    iput v9, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->page:I

    goto/16 :goto_f

    :cond_23
    iget-boolean v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveDetail:Z

    if-eqz v0, :cond_24

    iput-boolean v10, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveDetail:Z

    goto/16 :goto_f

    :cond_24
    iput v9, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->selected:I

    iput v9, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->page:I

    iput v9, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveFrom:I

    goto/16 :goto_f

    .line 147
    :cond_25
    const/16 v1, 0x200

    if-eq v0, v7, :cond_32

    if-eq v0, v4, :cond_32

    const/16 v4, 0x100

    if-eq v0, v4, :cond_32

    if-ne v0, v1, :cond_26

    goto/16 :goto_c

    .line 148
    :cond_26
    if-eq v0, v8, :cond_2d

    if-ne v0, v5, :cond_27

    goto/16 :goto_a

    .line 149
    :cond_27
    if-ne v0, v3, :cond_28

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pendingUse:I

    if-eqz v1, :cond_28

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->page:I

    if-ne v1, v2, :cond_28

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->party:Ljava/util/List;

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->selected:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    iget v3, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pendingUse:I

    iget v4, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveCursor:I

    const/4 v5, 0x0

    const-string v1, "use"

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    goto/16 :goto_f

    .line 150
    :cond_28
    if-ne v0, v13, :cond_2b

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->page:I

    if-ne v1, v2, :cond_2b

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveFrom:I

    if-gez v0, :cond_29

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveCursor:I

    iput v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveFrom:I

    goto/16 :goto_f

    :cond_29
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveFrom:I

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveCursor:I

    if-eq v0, v1, :cond_2a

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->party:Ljava/util/List;

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->selected:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    iget v4, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveFrom:I

    iget v5, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveCursor:I

    const-string v1, "move"

    const/4 v3, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    goto/16 :goto_f

    :cond_2a
    iput v9, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveFrom:I

    goto/16 :goto_f

    .line 151
    :cond_2b
    if-ne v0, v3, :cond_41

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->page:I

    if-ne v0, v2, :cond_41

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveFrom:I

    if-ltz v0, :cond_2c

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveFrom:I

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveCursor:I

    if-eq v0, v1, :cond_2c

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->party:Ljava/util/List;

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->selected:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    iget v4, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveFrom:I

    iget v5, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveCursor:I

    const-string v1, "move"

    const/4 v3, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    goto/16 :goto_f

    :cond_2c
    iget-boolean v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveDetail:Z

    xor-int/2addr v0, v3

    iput-boolean v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveDetail:Z

    iput v10, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveCursor:I

    goto/16 :goto_f

    .line 148
    :cond_2d
    :goto_a
    iget-boolean v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveDetail:Z

    if-nez v1, :cond_30

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pendingUse:I

    if-eqz v1, :cond_2e

    goto :goto_b

    :cond_2e
    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->party:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_41

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->selected:I

    if-ne v0, v8, :cond_2f

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->party:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v3, v0, -0x1

    :cond_2f
    add-int/2addr v1, v3

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->party:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    rem-int/2addr v1, v0

    iput v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->selected:I

    goto/16 :goto_f

    :cond_30
    :goto_b
    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveCursor:I

    if-ne v0, v8, :cond_31

    move v3, v9

    :cond_31
    add-int/2addr v1, v3

    invoke-static {v14, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v10, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveCursor:I

    goto/16 :goto_f

    .line 147
    :cond_32
    :goto_c
    iget-boolean v4, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveDetail:Z

    if-eqz v4, :cond_33

    iput-boolean v10, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveDetail:Z

    goto/16 :goto_f

    :cond_33
    iget v4, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->page:I

    if-eq v0, v7, :cond_35

    if-ne v0, v1, :cond_34

    goto :goto_d

    :cond_34
    move v3, v9

    :cond_35
    :goto_d
    add-int/2addr v4, v3

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v10, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->page:I

    goto/16 :goto_f

    .line 153
    :cond_36
    if-ne v0, v2, :cond_37

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pendingUse:I

    if-eqz v1, :cond_37

    iput v10, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pendingUse:I

    iput-object v12, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->mode:Ljava/lang/String;

    iput v9, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->selected:I

    iput v9, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->page:I

    goto/16 :goto_f

    .line 154
    :cond_37
    if-ne v0, v2, :cond_38

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->switchFrom:I

    if-ltz v1, :cond_38

    iput v9, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->switchFrom:I

    goto/16 :goto_f

    .line 155
    :cond_38
    if-eq v0, v7, :cond_3e

    if-eq v0, v4, :cond_3e

    if-eq v0, v8, :cond_3e

    if-ne v0, v5, :cond_39

    goto/16 :goto_e

    .line 156
    :cond_39
    if-ne v0, v3, :cond_41

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->party:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_41

    .line 157
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pendingUse:I

    if-lez v0, :cond_3b

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pendingUse:I

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveItem(I)Z

    move-result v0

    if-eqz v0, :cond_3a

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    iput v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->selected:I

    iput v2, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->page:I

    iput v10, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveCursor:I

    goto/16 :goto_f

    :cond_3a
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->party:Ljava/util/List;

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    iget v3, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pendingUse:I

    const/4 v4, 0x0

    const/4 v5, 0x0

    const-string v1, "use"

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    goto :goto_f

    .line 158
    :cond_3b
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pendingItem:I

    if-lez v0, :cond_3c

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->party:Ljava/util/List;

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    iget v3, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pendingItem:I

    const/4 v4, 0x0

    const/4 v5, 0x0

    const-string v1, "give"

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    goto :goto_f

    .line 159
    :cond_3c
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->switchFrom:I

    if-ltz v0, :cond_3d

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->switchFrom:I

    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->party:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_3d

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->party:Ljava/util/List;

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->switchFrom:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    const/4 v4, 0x0

    iget v5, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    const-string v1, "switch"

    const/4 v3, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    goto :goto_f

    .line 160
    :cond_3d
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    iput v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->selected:I

    iput v9, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->page:I

    iput v3, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->contextKind:I

    iput v10, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->contextRow:I

    iput-boolean v10, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveDetail:Z

    goto :goto_f

    .line 155
    :cond_3e
    :goto_e
    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->party:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    iget v2, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    if-eq v0, v7, :cond_3f

    if-ne v0, v8, :cond_40

    :cond_3f
    move v3, v9

    :cond_40
    add-int/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v10, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    .line 162
    :cond_41
    :goto_f
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->update()V

    .line 163
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 7

    .line 340
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->frame:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Bitmap;->eraseColor(I)V

    new-instance v0, Landroid/graphics/Canvas;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->frame:Landroid/graphics/Bitmap;

    invoke-direct {v0, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 341
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->mode:Ljava/lang/String;

    const-string v2, "Bag"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->bag(Landroid/graphics/Canvas;)V

    goto :goto_0

    :cond_0
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->selected:I

    if-ltz v1, :cond_1

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->page:I

    if-ltz v1, :cond_1

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->summary(Landroid/graphics/Canvas;)V

    goto :goto_0

    :cond_1
    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->party(Landroid/graphics/Canvas;)V

    .line 342
    :goto_0
    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->overlay(Landroid/graphics/Canvas;)V

    .line 343
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x43700000    # 240.0f

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x43200000    # 160.0f

    div-float/2addr v2, v3

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    mul-float/2addr v1, v0

    mul-float/2addr v0, v3

    .line 344
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->destination:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->getWidth()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v3, v1

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->getHeight()I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v5, v0

    div-float/2addr v5, v4

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->getWidth()I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v6, v1

    div-float/2addr v6, v4

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->getHeight()I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v1, v0

    div-float/2addr v1, v4

    invoke-virtual {v2, v3, v5, v6, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 345
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->frame:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->destination:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {p1, v0, v3, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 346
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 16

    .line 348
    move-object/from16 v6, p0

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v7, 0x1

    if-nez v0, :cond_0

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->downX:F

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->downY:F

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v0

    iput-wide v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->downAt:J

    return v7

    .line 349
    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-eq v0, v7, :cond_1

    return v7

    .line 350
    :cond_1
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->destination:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    sub-float/2addr v0, v1

    const/high16 v1, 0x43700000    # 240.0f

    mul-float/2addr v0, v1

    iget-object v2, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->destination:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    div-float/2addr v0, v2

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    iget-object v3, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->destination:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    sub-float/2addr v2, v3

    const/high16 v3, 0x43200000    # 160.0f

    mul-float/2addr v2, v3

    iget-object v3, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->destination:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    div-float/2addr v2, v3

    .line 351
    iget-object v3, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->message:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2

    invoke-virtual {v6, v7}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->button(I)V

    return v7

    .line 352
    :cond_2
    iget v3, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->tossStage:I

    const/high16 v4, 0x42a00000    # 80.0f

    const/high16 v5, 0x42f00000    # 120.0f

    const/4 v8, 0x2

    const/4 v9, 0x0

    if-eqz v3, :cond_9

    .line 353
    const/high16 v1, 0x43110000    # 145.0f

    cmpg-float v1, v0, v1

    if-ltz v1, :cond_8

    cmpg-float v1, v2, v4

    if-gez v1, :cond_3

    goto :goto_0

    .line 354
    :cond_3
    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->tossStage:I

    const/high16 v3, 0x42d00000    # 104.0f

    if-ne v1, v7, :cond_6

    cmpl-float v1, v2, v5

    if-ltz v1, :cond_4

    invoke-virtual {v6, v8}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->button(I)V

    return v7

    :cond_4
    cmpl-float v1, v2, v3

    if-ltz v1, :cond_5

    invoke-virtual {v6, v7}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->button(I)V

    return v7

    :cond_5
    const/high16 v1, 0x431f0000    # 159.0f

    sub-float/2addr v0, v1

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->tossMaximum:I

    sub-int/2addr v1, v7

    int-to-float v1, v1

    mul-float/2addr v0, v1

    const/high16 v1, 0x42900000    # 72.0f

    div-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    add-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->tossMaximum:I

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v7, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->tossQuantity:I

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->update()V

    return v7

    .line 355
    :cond_6
    cmpl-float v0, v2, v3

    if-ltz v0, :cond_7

    move v9, v7

    :cond_7
    iput v9, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->tossRow:I

    invoke-virtual {v6, v7}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->button(I)V

    return v7

    .line 353
    :cond_8
    :goto_0
    invoke-virtual {v6, v8}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->button(I)V

    return v7

    .line 357
    :cond_9
    iget v3, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->contextKind:I

    const/16 v10, 0x10

    if-eqz v3, :cond_10

    .line 358
    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->contextKind:I

    const/4 v3, 0x4

    if-ne v1, v3, :cond_a

    move v1, v7

    goto :goto_1

    :cond_a
    move v1, v9

    :goto_1
    if-eqz v1, :cond_b

    const/16 v3, 0x65

    goto :goto_2

    :cond_b
    const/16 v3, 0x55

    .line 359
    :goto_2
    if-eqz v1, :cond_c

    const/16 v4, 0xaa

    goto :goto_3

    :cond_c
    const/16 v4, 0x91

    :goto_3
    int-to-float v4, v4

    cmpl-float v0, v0, v4

    if-ltz v0, :cond_f

    if-eqz v1, :cond_d

    const/16 v0, 0x62

    goto :goto_4

    :cond_d
    const/16 v0, 0x50

    :goto_4
    int-to-float v0, v0

    cmpl-float v0, v2, v0

    if-ltz v0, :cond_f

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->contextOptions()[Ljava/lang/String;

    move-result-object v0

    array-length v0, v0

    sub-int/2addr v0, v7

    float-to-int v2, v2

    sub-int/2addr v2, v3

    if-eqz v1, :cond_e

    goto :goto_5

    :cond_e
    const/16 v10, 0xd

    :goto_5
    div-int/2addr v2, v10

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v9, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->contextRow:I

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->contextAction()V

    return v7

    .line 360
    :cond_f
    invoke-virtual {v6, v8}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->button(I)V

    return v7

    .line 362
    :cond_10
    iget-object v3, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->mode:Ljava/lang/String;

    const-string v11, "Bag"

    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/16 v12, 0x20

    const/high16 v13, 0x43020000    # 130.0f

    const/high16 v14, 0x43040000    # 132.0f

    const/4 v15, -0x1

    if-nez v3, :cond_1f

    iget v3, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->selected:I

    if-ltz v3, :cond_1f

    iget v3, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->page:I

    if-ltz v3, :cond_1f

    .line 363
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    iget v11, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->downX:F

    sub-float/2addr v3, v11

    mul-float/2addr v3, v1

    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->destination:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    div-float/2addr v3, v1

    .line 364
    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v11, 0x41c00000    # 24.0f

    cmpl-float v1, v1, v11

    if-lez v1, :cond_12

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->page:I

    const/4 v1, 0x0

    cmpg-float v1, v3, v1

    if-gez v1, :cond_11

    move v15, v7

    :cond_11
    add-int/2addr v0, v15

    invoke-static {v8, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v9, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->page:I

    iput-boolean v9, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveDetail:Z

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->update()V

    return v7

    .line 365
    :cond_12
    const/high16 v1, 0x41880000    # 17.0f

    cmpg-float v3, v2, v1

    const/4 v11, 0x3

    const/high16 v15, 0x42ce0000    # 103.0f

    if-gez v3, :cond_14

    .line 366
    const/high16 v3, 0x43450000    # 197.0f

    cmpl-float v3, v0, v3

    if-lez v3, :cond_13

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->page:I

    add-int/2addr v0, v7

    rem-int/2addr v0, v11

    iput v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->page:I

    iput-boolean v9, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveDetail:Z

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->update()V

    return v7

    .line 367
    :cond_13
    cmpl-float v3, v0, v15

    if-ltz v3, :cond_14

    const/high16 v3, 0x431c0000    # 156.0f

    cmpg-float v3, v0, v3

    if-gtz v3, :cond_14

    const/high16 v2, 0x42d80000    # 108.0f

    sub-float/2addr v0, v2

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v8, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v9, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->page:I

    iput-boolean v9, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveDetail:Z

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->update()V

    return v7

    .line 369
    :cond_14
    iget v3, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->page:I

    if-nez v3, :cond_15

    cmpl-float v3, v0, v5

    if-ltz v3, :cond_15

    cmpl-float v3, v2, v4

    if-ltz v3, :cond_15

    cmpg-float v3, v2, v15

    if-gez v3, :cond_15

    iput v8, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->contextKind:I

    iput v9, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->contextRow:I

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->update()V

    return v7

    .line 370
    :cond_15
    iget v3, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->page:I

    if-ne v3, v8, :cond_19

    cmpl-float v3, v0, v5

    if-lez v3, :cond_19

    const/high16 v3, 0x41a00000    # 20.0f

    cmpl-float v3, v2, v3

    if-ltz v3, :cond_19

    cmpg-float v3, v2, v14

    if-gez v3, :cond_19

    .line 371
    float-to-int v0, v2

    add-int/lit8 v0, v0, -0x14

    div-int/lit8 v0, v0, 0x1c

    invoke-static {v11, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v9, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveCursor:I

    .line 372
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pendingUse:I

    if-eqz v0, :cond_16

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->party:Ljava/util/List;

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->selected:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    iget v3, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pendingUse:I

    iget v4, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveCursor:I

    const/4 v5, 0x0

    const-string v1, "use"

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    return v7

    .line 373
    :cond_16
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v0

    iget-wide v2, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->downAt:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x1c2

    cmp-long v0, v0, v2

    if-ltz v0, :cond_17

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveCursor:I

    iput v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveFrom:I

    iput-boolean v9, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveDetail:Z

    goto :goto_6

    .line 374
    :cond_17
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveFrom:I

    if-ltz v0, :cond_18

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveFrom:I

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveCursor:I

    if-eq v0, v1, :cond_18

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->party:Ljava/util/List;

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->selected:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    iget v4, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveFrom:I

    iget v5, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveCursor:I

    const-string v1, "move"

    const/4 v3, 0x0

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    goto :goto_6

    .line 375
    :cond_18
    iput-boolean v7, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveDetail:Z

    :goto_6
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->update()V

    return v7

    .line 377
    :cond_19
    iget-boolean v3, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveDetail:Z

    if-eqz v3, :cond_1a

    iput-boolean v9, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveDetail:Z

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->update()V

    return v7

    .line 378
    :cond_1a
    cmpg-float v3, v0, v5

    if-gez v3, :cond_1b

    cmpl-float v1, v2, v1

    if-ltz v1, :cond_1b

    const/high16 v1, 0x42040000    # 33.0f

    cmpg-float v1, v2, v1

    if-gez v1, :cond_1b

    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->party:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1b

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->selected:I

    add-int/2addr v0, v7

    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->party:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    rem-int/2addr v0, v1

    iput v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->selected:I

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->update()V

    return v7

    .line 379
    :cond_1b
    cmpl-float v1, v2, v13

    if-ltz v1, :cond_1c

    invoke-virtual {v6, v8}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->button(I)V

    return v7

    .line 380
    :cond_1c
    cmpl-float v1, v0, v5

    if-ltz v1, :cond_1e

    const/high16 v1, 0x43340000    # 180.0f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_1d

    move v10, v12

    :cond_1d
    invoke-virtual {v6, v10}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->button(I)V

    return v7

    .line 381
    :cond_1e
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->performClick()Z

    return v7

    .line 383
    :cond_1f
    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->mode:Ljava/lang/String;

    invoke-virtual {v1, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_24

    .line 384
    const/high16 v1, 0x42200000    # 40.0f

    cmpg-float v1, v0, v1

    if-gez v1, :cond_20

    cmpl-float v1, v2, v5

    if-ltz v1, :cond_20

    invoke-virtual {v6, v8}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->button(I)V

    return v7

    .line 385
    :cond_20
    const/high16 v1, 0x42a60000    # 83.0f

    cmpg-float v1, v0, v1

    if-gez v1, :cond_23

    const/high16 v1, 0x420c0000    # 35.0f

    cmpg-float v3, v2, v1

    if-gez v3, :cond_21

    invoke-virtual {v6, v10}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->button(I)V

    return v7

    :cond_21
    cmpl-float v1, v2, v1

    if-ltz v1, :cond_23

    const/high16 v1, 0x42ec0000    # 118.0f

    cmpg-float v1, v2, v1

    if-gez v1, :cond_23

    const/high16 v1, 0x42280000    # 42.0f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_22

    move v10, v12

    :cond_22
    invoke-virtual {v6, v10}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->button(I)V

    return v7

    .line 386
    :cond_23
    const/high16 v1, 0x42ae0000    # 87.0f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_2d

    cmpg-float v0, v2, v14

    if-gez v0, :cond_2d

    const/high16 v0, 0x41800000    # 16.0f

    div-float/2addr v2, v0

    float-to-int v0, v2

    const/4 v1, 0x7

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v9, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->items()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    iget v2, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->scroll:I

    add-int/2addr v2, v0

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    invoke-virtual {v6, v7}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->button(I)V

    return v7

    .line 388
    :cond_24
    cmpl-float v1, v2, v14

    if-ltz v1, :cond_26

    const/high16 v1, 0x43370000    # 183.0f

    cmpl-float v1, v0, v1

    if-lez v1, :cond_26

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pendingUse:I

    if-eqz v0, :cond_25

    iput v9, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pendingUse:I

    iput-object v11, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->mode:Ljava/lang/String;

    :cond_25
    iput v15, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->selected:I

    iput v15, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->page:I

    iput v9, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pendingItem:I

    iput v15, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->switchFrom:I

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->update()V

    return v7

    .line 389
    :cond_26
    const/high16 v1, 0x42b40000    # 90.0f

    cmpg-float v1, v0, v1

    if-gez v1, :cond_27

    const/high16 v1, 0x41c80000    # 25.0f

    cmpl-float v1, v2, v1

    if-ltz v1, :cond_27

    const/high16 v1, 0x42a40000    # 82.0f

    cmpg-float v1, v2, v1

    if-gez v1, :cond_27

    move v5, v9

    goto :goto_7

    :cond_27
    const/high16 v1, 0x42c00000    # 96.0f

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_28

    const/high16 v0, 0x41200000    # 10.0f

    cmpl-float v1, v2, v0

    if-ltz v1, :cond_28

    cmpg-float v1, v2, v13

    if-gez v1, :cond_28

    sub-float/2addr v2, v0

    const/high16 v0, 0x41b80000    # 23.0f

    div-float/2addr v2, v0

    float-to-int v0, v2

    add-int/2addr v0, v7

    move v5, v0

    goto :goto_7

    :cond_28
    move v5, v15

    .line 390
    :goto_7
    if-ltz v5, :cond_2d

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->party:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v5, v0, :cond_2d

    .line 391
    iput v5, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pendingUse:I

    if-lez v0, :cond_2a

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pendingUse:I

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveItem(I)Z

    move-result v0

    if-eqz v0, :cond_29

    iput v5, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->selected:I

    iput v8, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->page:I

    iput v9, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveCursor:I

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->update()V

    goto :goto_8

    :cond_29
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->party:Ljava/util/List;

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    iget v3, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pendingUse:I

    const/4 v4, 0x0

    const/4 v5, 0x0

    const-string v1, "use"

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    goto :goto_8

    .line 392
    :cond_2a
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pendingItem:I

    if-lez v0, :cond_2b

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->party:Ljava/util/List;

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    iget v3, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pendingItem:I

    const/4 v4, 0x0

    const/4 v5, 0x0

    const-string v1, "give"

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    goto :goto_8

    .line 393
    :cond_2b
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->switchFrom:I

    if-ltz v0, :cond_2c

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->switchFrom:I

    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->party:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_2c

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->party:Ljava/util/List;

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->switchFrom:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const-string v1, "switch"

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    goto :goto_8

    .line 394
    :cond_2c
    iput v5, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->selected:I

    iput v15, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->page:I

    iput v7, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->contextKind:I

    iput v9, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->contextRow:I

    iput-boolean v9, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveDetail:Z

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->update()V

    .line 395
    :goto_8
    return v7

    .line 398
    :cond_2d
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->performClick()Z

    return v7
.end method

.method public operations(Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus$Operations;)V
    .locals 0

    .line 70
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->operations:Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus$Operations;

    return-void
.end method

.method public party(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;",
            ">;)V"
        }
    .end annotation

    .line 75
    if-nez p1, :cond_0

    return-void

    :cond_0
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->party:Ljava/util/List;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->partyReady:Z

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->selected:I

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->party:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_1

    const/4 p1, -0x1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->selected:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->page:I

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveDetail:Z

    :cond_1
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->update()V

    return-void
.end method

.method public performClick()Z
    .locals 1

    .line 400
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    const/4 v0, 0x1

    return v0
.end method

.method public registeredItem(I)V
    .locals 1

    .line 73
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->registeredItem:I

    if-eq v0, p1, :cond_0

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->registeredItem:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->update()V

    :cond_0
    return-void
.end method

.method public result(Ljava/lang/String;)V
    .locals 2

    .line 71
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->message:Ljava/lang/String;

    const/4 p1, 0x0

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->contextKind:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->tossStage:I

    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveFrom:I

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveDetail:Z

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pendingUse:I

    if-eqz v1, :cond_0

    const-string v1, "Bag"

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->mode:Ljava/lang/String;

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->selected:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->page:I

    :cond_0
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pendingUse:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pendingItem:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->targetSlot:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->switchFrom:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->update()V

    return-void
.end method

.method public show(Ljava/lang/String;I)V
    .locals 2

    .line 72
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->mode:Ljava/lang/String;

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->selected:I

    const/4 p1, -0x1

    const/4 v0, 0x0

    if-ltz p2, :cond_0

    move v1, v0

    goto :goto_0

    :cond_0
    move v1, p1

    :goto_0
    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->page:I

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveDetail:Z

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->contextKind:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->moveFrom:I

    const-string v1, ""

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->message:Ljava/lang/String;

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->targetSlot:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pendingUse:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->pendingItem:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->switchFrom:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->tossStage:I

    if-ltz p2, :cond_1

    goto :goto_1

    :cond_1
    move p2, v0

    :goto_1
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->cursor:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->scroll:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->update()V

    return-void
.end method

.method public waiting()V
    .locals 0

    .line 76
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverNativeMenus;->update()V

    return-void
.end method
