.class public final Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;
.super Landroid/view/View;
.source "TreJohtoNativeMenus.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus$Operations;,
        Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus$NativeButtons;,
        Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus$NativeTarget;
    }
.end annotation


# static fields
.field private static final BLUE:I = -0x6f2f15

.field private static final BORDER:I = -0x9d9f88

.field private static final GREEN:I = -0xbb427e

.field private static final INK:I = -0xa9aba6

.field private static final ORANGE:I = -0x57b6de

.field private static final STRIPE:I = -0xc06567

.field private static final TEAL:I = -0xdd98a1

.field private static final WHITE:I = -0x50708


# instance fields
.field private bagReady:Z

.field private final changed:Ljava/lang/Runnable;

.field private choices:[Ljava/lang/String;

.field private closeRequested:Ljava/lang/Runnable;

.field private context:I

.field private contextRow:I

.field private final destination:Landroid/graphics/RectF;

.field private downX:F

.field private downY:F

.field private final frame:Landroid/graphics/Bitmap;

.field private giveTo:I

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

.field private itemRow:I

.field private liveFrame:Landroid/graphics/Bitmap;

.field private liveFrameAt:J

.field private liveKind:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

.field private livePixels:[I

.field private message:Ljava/lang/String;

.field private mode:Ljava/lang/String;

.field private nativeButtons:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus$NativeButtons;

.field private final nativeCharacters:Lorg/json/JSONObject;

.field private final nativeFont:[B

.field private nativeHint:Ljava/lang/String;

.field private nativeTarget:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus$NativeTarget;

.field private final nativeWidths:[B

.field private operations:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus$Operations;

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

.field private final partySummary:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;

.field private pendingAction:Ljava/lang/String;

.field private pendingItem:I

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

.field private prompt:Ljava/lang/String;

.field private rootMode:Ljava/lang/String;

.field private scroll:I

.field private selected:I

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

.field private summary:I

.field private summaryPage:I

.field private target:I

.field private tossItem:I

.field private tossName:Ljava/lang/String;

.field private tossOwned:I

.field private tossQuantity:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/Runnable;)V
    .locals 5

    .line 63
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 34
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->paint:Landroid/graphics/Paint;

    .line 35
    const/16 v0, 0xa0

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v2, 0xf0

    invoke-static {v2, v0, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->frame:Landroid/graphics/Bitmap;

    .line 36
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->destination:Landroid/graphics/RectF;

    .line 37
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->sprites:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->glyphs:Ljava/util/Map;

    .line 43
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->OTHER:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->liveKind:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    .line 50
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->party:Ljava/util/List;

    .line 51
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->pockets:Ljava/util/List;

    .line 52
    const-string v0, "Bag"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->mode:Ljava/lang/String;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->rootMode:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->message:Ljava/lang/String;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->prompt:Ljava/lang/String;

    .line 53
    const-string v1, "Opening game menu..."

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->nativeHint:Ljava/lang/String;

    .line 54
    const/4 v1, -0x1

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->selected:I

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->summary:I

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->context:I

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->target:I

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->giveTo:I

    .line 56
    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->tossName:Ljava/lang/String;

    .line 57
    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->pendingAction:Ljava/lang/String;

    .line 63
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->changed:Ljava/lang/Runnable;

    .line 64
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->paint:Landroid/graphics/Paint;

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->paint:Landroid/graphics/Paint;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 65
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->paint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 66
    nop

    .line 68
    :try_start_0
    const-string p2, "hud/native/font_normal.bin"

    invoke-direct {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->asset(Ljava/lang/String;)[B

    move-result-object p2

    .line 69
    const-string v0, "hud/native/width_normal.bin"

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->asset(Ljava/lang/String;)[B

    move-result-object v0

    .line 70
    new-instance v1, Lorg/json/JSONObject;

    new-instance v2, Ljava/lang/String;

    const-string v3, "hud/native/font_map.json"

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->asset(Ljava/lang/String;)[B

    move-result-object v3

    const-string v4, "UTF-8"

    invoke-direct {v2, v3, v4}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 71
    array-length v2, p2

    const v3, 0x8000

    if-ne v2, v3, :cond_0

    array-length v2, v0

    const/16 v3, 0x200

    if-ne v2, v3, :cond_0

    .line 72
    goto :goto_0

    .line 71
    :cond_0
    new-instance p2, Ljava/lang/IllegalStateException;

    const-string v0, "Incomplete TRE font"

    invoke-direct {p2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 72
    :catch_0
    move-exception p2

    const/4 p2, 0x0

    move-object v0, p2

    move-object v1, v0

    .line 73
    :goto_0
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->nativeFont:[B

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->nativeWidths:[B

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->nativeCharacters:Lorg/json/JSONObject;

    .line 74
    new-instance p2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;

    invoke-direct {p2, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->partySummary:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;

    .line 75
    const-string p1, "Team Rocket Edition Party and Bag with live game data"

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 76
    return-void
.end method

.method static synthetic access$000(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;Landroid/graphics/Canvas;IIII)V
    .locals 0

    .line 24
    invoke-direct/range {p0 .. p5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->box(Landroid/graphics/Canvas;IIII)V

    return-void
.end method

.method static synthetic access$100(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;Landroid/graphics/Canvas;Ljava/lang/String;FFII)V
    .locals 0

    .line 24
    invoke-direct/range {p0 .. p6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    return-void
.end method

.method private action(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V
    .locals 7

    .line 111
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->operations:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus$Operations;

    if-nez v0, :cond_0

    const-string p1, "This action is unavailable."

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->result(Ljava/lang/String;)V

    return-void

    .line 112
    :cond_0
    const-string v0, "Updating game..."

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->message:Ljava/lang/String;

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->update()V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->operations:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus$Operations;

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    invoke-interface/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus$Operations;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    .line 113
    return-void
.end method

.method private asset(Ljava/lang/String;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 116
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "games/pokemon_team_rocket_edition_dragonsden/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonBundleInput;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    .line 118
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x1000

    new-array v1, v1, [B

    .line 119
    :goto_0
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 120
    :cond_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 121
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 120
    :cond_1
    return-object v0

    .line 116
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

.method private back()V
    .locals 3

    .line 467
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->summary:I

    const/4 v1, -0x1

    if-ltz v0, :cond_0

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->summary:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->update()V

    return-void

    .line 468
    :cond_0
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->pendingItem:I

    const-string v2, ""

    if-gtz v0, :cond_3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->target:I

    if-ltz v0, :cond_1

    goto :goto_0

    .line 469
    :cond_1
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->giveTo:I

    if-ltz v0, :cond_2

    const-string v0, "Party"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->mode:Ljava/lang/String;

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->giveTo:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->selected:I

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->giveTo:I

    iput-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->prompt:Ljava/lang/String;

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->update()V

    return-void

    .line 470
    :cond_2
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->close()V

    .line 471
    return-void

    .line 468
    :cond_3
    :goto_0
    const/4 v0, 0x0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->pendingItem:I

    iput-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->pendingAction:Ljava/lang/String;

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->target:I

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->rootMode:Ljava/lang/String;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->mode:Ljava/lang/String;

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->selected:I

    iput-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->prompt:Ljava/lang/String;

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->update()V

    return-void
.end method

.method private bag(Landroid/graphics/Canvas;)V
    .locals 15

    .line 275
    move-object v7, p0

    move-object/from16 v8, p1

    const-string v9, "hud/native/bag_background.png"

    invoke-direct {p0, v9}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->sprite(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    const/16 v10, 0xf0

    const/16 v11, 0xa0

    const/4 v12, 0x0

    const/4 v13, 0x1

    if-eqz v0, :cond_0

    .line 276
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0, v12, v12, v10, v11}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-direct {p0, v8, v9, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->sprite(Landroid/graphics/Canvas;Ljava/lang/String;Landroid/graphics/Rect;)V

    goto :goto_2

    .line 278
    :cond_0
    const/high16 v5, 0x43700000    # 240.0f

    const/high16 v6, 0x43200000    # 160.0f

    const v2, -0x77b924

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->fill(Landroid/graphics/Canvas;IFFFF)V

    .line 279
    move v14, v13

    :goto_0
    if-ge v14, v11, :cond_2

    rem-int/lit8 v0, v14, 0x8

    if-ne v0, v13, :cond_1

    const v0, -0xc85910

    goto :goto_1

    :cond_1
    const v0, -0x5aaf13

    :goto_1
    move v2, v0

    int-to-float v4, v14

    add-int/lit8 v0, v14, 0x2

    int-to-float v6, v0

    const/4 v3, 0x0

    const/high16 v5, 0x43700000    # 240.0f

    move-object v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->fill(Landroid/graphics/Canvas;IFFFF)V

    add-int/lit8 v14, v14, 0x4

    goto :goto_0

    .line 280
    :cond_2
    const/high16 v5, 0x436e0000    # 238.0f

    const/high16 v6, 0x431e0000    # 158.0f

    const v2, -0xc1b4aa

    const/high16 v3, 0x42d60000    # 107.0f

    const/high16 v4, 0x40000000    # 2.0f

    move-object v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->fill(Landroid/graphics/Canvas;IFFFF)V

    .line 281
    const/high16 v5, 0x436a0000    # 234.0f

    const/high16 v6, 0x431b0000    # 155.0f

    const/16 v2, -0x938

    const/high16 v3, 0x42e00000    # 112.0f

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->fill(Landroid/graphics/Canvas;IFFFF)V

    .line 283
    :goto_2
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0, v12, v12, v10, v11}, Landroid/graphics/Rect;-><init>(IIII)V

    const-string v1, "hud/native/bag_header_chevrons.png"

    invoke-direct {p0, v8, v1, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->sprite(Landroid/graphics/Canvas;Ljava/lang/String;Landroid/graphics/Rect;)V

    .line 284
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->pocket:I

    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->pockets:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_3

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->pockets:Ljava/util/List;

    iget v1, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->pocket:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;->name:Ljava/lang/String;

    goto :goto_3

    :cond_3
    const-string v0, "Items"

    .line 285
    :goto_3
    iget v1, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->pocket:I

    invoke-static {v1, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoBagLayer;->title(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x42

    invoke-direct {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->fitName(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    .line 286
    const v5, -0xe8ecec

    const/16 v6, 0xb

    const/high16 v3, 0x42000000    # 32.0f

    const/high16 v4, 0x41a80000    # 21.0f

    move-object v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 289
    const/high16 v5, 0x42c00000    # 96.0f

    const/high16 v6, 0x41e80000    # 29.0f

    const v2, -0x2a9501

    const/high16 v3, 0x42080000    # 34.0f

    const/high16 v4, 0x41d80000    # 27.0f

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->fill(Landroid/graphics/Canvas;IFFFF)V

    .line 290
    const/high16 v6, 0x41f80000    # 31.0f

    const v2, -0xb57c01

    const/high16 v4, 0x41e80000    # 29.0f

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->fill(Landroid/graphics/Canvas;IFFFF)V

    .line 291
    move v10, v12

    :goto_4
    const/16 v0, 0x8

    if-ge v10, v0, :cond_5

    .line 292
    mul-int/lit8 v0, v10, 0x8

    add-int/lit8 v0, v0, 0x22

    .line 293
    iget v1, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->pocket:I

    if-ne v10, v1, :cond_4

    int-to-float v3, v0

    add-int/lit8 v0, v0, 0x4

    int-to-float v5, v0

    const/high16 v6, 0x41f80000    # 31.0f

    const/high16 v2, -0x10000

    const/high16 v4, 0x41d80000    # 27.0f

    move-object v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->fill(Landroid/graphics/Canvas;IFFFF)V

    goto :goto_5

    .line 294
    :cond_4
    add-int/lit8 v1, v0, 0x1

    int-to-float v3, v1

    add-int/lit8 v0, v0, 0x3

    int-to-float v5, v0

    const/high16 v6, 0x41f00000    # 30.0f

    const/16 v2, -0x33

    const/high16 v4, 0x41e00000    # 28.0f

    move-object v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->fill(Landroid/graphics/Canvas;IFFFF)V

    .line 291
    :goto_5
    add-int/lit8 v10, v10, 0x1

    goto :goto_4

    .line 296
    :cond_5
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->items()Ljava/util/List;

    move-result-object v10

    .line 297
    iget v1, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->itemRow:I

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v2

    if-lt v1, v2, :cond_7

    .line 300
    invoke-direct {p0, v9}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->sprite(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 301
    if-eqz v1, :cond_6

    .line 302
    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->paint:Landroid/graphics/Paint;

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 303
    new-instance v2, Landroid/graphics/Rect;

    const/16 v3, 0x44

    const/16 v4, 0x24

    const/16 v5, 0x46

    const/16 v6, 0x62

    invoke-direct {v2, v4, v5, v3, v6}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v3, Landroid/graphics/Rect;

    const/4 v9, 0x4

    invoke-direct {v3, v9, v5, v4, v6}, Landroid/graphics/Rect;-><init>(IIII)V

    iget-object v4, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->paint:Landroid/graphics/Paint;

    invoke-virtual {v8, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 305
    :cond_6
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->paint:Landroid/graphics/Paint;

    const-string v2, "hud/native/bag_back_arrow.png"

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->sprite(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-static {v8, v1, v2, v13}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoBagLayer;->drawBackArrow(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Bitmap;Z)V

    .line 307
    :cond_7
    invoke-direct/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->drawBackpack(Landroid/graphics/Canvas;)V

    .line 308
    iget v1, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->itemRow:I

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_8

    .line 309
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "hud/native/items/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->itemRow:I

    invoke-interface {v10, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".png"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Landroid/graphics/Rect;

    const/16 v3, 0x20

    const/16 v4, 0x60

    const/16 v5, 0x48

    invoke-direct {v2, v0, v5, v3, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-direct {p0, v8, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->sprite(Landroid/graphics/Canvas;Ljava/lang/String;Landroid/graphics/Rect;)V

    .line 310
    :cond_8
    nop

    :goto_6
    const/4 v0, 0x7

    if-ge v12, v0, :cond_c

    .line 311
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->scroll:I

    add-int v9, v0, v12

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v0

    if-le v9, v0, :cond_9

    goto/16 :goto_8

    .line 312
    :cond_9
    mul-int/lit8 v0, v12, 0x10

    add-int/lit8 v11, v0, 0x1d

    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->itemRow:I

    if-ne v9, v0, :cond_a

    int-to-float v4, v11

    const v5, -0xe9eae8

    const/16 v6, 0xb

    const-string v2, ">"

    const/high16 v3, 0x42e40000    # 114.0f

    move-object v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 313
    :cond_a
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v0

    if-ne v9, v0, :cond_b

    int-to-float v4, v11

    const v5, -0xe8eae8

    const/16 v6, 0xc

    const-string v2, "CLOSE BAG"

    const/high16 v3, 0x42f20000    # 121.0f

    move-object v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    goto :goto_7

    .line 314
    :cond_b
    invoke-interface {v10, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    .line 315
    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->name:Ljava/lang/String;

    const/16 v1, 0x53

    invoke-direct {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->fitName(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    int-to-float v11, v11

    const v5, -0xe8eae8

    const/16 v6, 0xb

    const/high16 v3, 0x42f20000    # 121.0f

    move-object v0, p0

    move-object/from16 v1, p1

    move v4, v11

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 316
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->quantity:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v6, 0xa

    const/high16 v3, 0x43520000    # 210.0f

    move-object v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 310
    :goto_7
    add-int/lit8 v12, v12, 0x1

    goto :goto_6

    .line 318
    :cond_c
    :goto_8
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->itemRow:I

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_10

    .line 319
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->itemRow:I

    invoke-interface {v10, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    .line 320
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->choices:[Ljava/lang/String;

    if-eqz v1, :cond_d

    iget v1, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->context:I

    iget v2, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->itemRow:I

    if-ne v1, v2, :cond_d

    .line 321
    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->name:Ljava/lang/String;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoBagLayer;->selectedDescription(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_a

    .line 322
    :cond_d
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->description:Ljava/lang/String;

    if-eqz v1, :cond_f

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->description:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_e

    goto :goto_9

    :cond_e
    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->description:Ljava/lang/String;

    goto :goto_a

    :cond_f
    :goto_9
    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->name:Ljava/lang/String;

    .line 323
    :goto_a
    invoke-direct {p0, v8, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->bagDescription(Landroid/graphics/Canvas;Ljava/lang/String;)V

    .line 324
    goto :goto_b

    :cond_10
    const v5, -0xe8eae8

    const/16 v6, 0xb

    const-string v2, "Return to"

    const/high16 v3, 0x40400000    # 3.0f

    const/high16 v4, 0x42ea0000    # 117.0f

    move-object v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    const-string v2, "the field."

    const/high16 v4, 0x43050000    # 133.0f

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 325
    :goto_b
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->prompt:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_11

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->prompt:Ljava/lang/String;

    const/16 v1, 0x12

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->shortName(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    const v5, -0xe8eae8

    const/16 v6, 0x8

    const/high16 v3, 0x40800000    # 4.0f

    const/high16 v4, 0x43190000    # 153.0f

    move-object v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 326
    :cond_11
    return-void
.end method

.method private bagChoices(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;)[Ljava/lang/String;
    .locals 6

    .line 473
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->giveTo:I

    const/4 v1, 0x6

    const-string v2, "Give"

    const/4 v3, 0x2

    const-string v4, "Cancel"

    if-ltz v0, :cond_2

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->pocket:I

    const/4 v0, 0x0

    const/4 v5, 0x1

    if-eq p1, v3, :cond_1

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->pocket:I

    if-lt p1, v1, :cond_0

    goto :goto_0

    .line 474
    :cond_0
    new-array p1, v3, [Ljava/lang/String;

    aput-object v2, p1, v0

    aput-object v4, p1, v5

    goto :goto_1

    :cond_1
    :goto_0
    new-array p1, v5, [Ljava/lang/String;

    aput-object v4, p1, v0

    .line 473
    :goto_1
    return-object p1

    .line 475
    :cond_2
    iget p1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->canUseOnParty(I)Z

    move-result p1

    const-string v0, "Toss"

    if-eqz p1, :cond_3

    .line 476
    const-string p1, "Use"

    filled-new-array {p1, v2, v0, v4}, [Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 477
    :cond_3
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->pocket:I

    if-eq p1, v1, :cond_6

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->pocket:I

    const/4 v1, 0x7

    if-ne p1, v1, :cond_4

    goto :goto_2

    .line 478
    :cond_4
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->pocket:I

    if-ne p1, v3, :cond_5

    filled-new-array {v0, v4}, [Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 479
    :cond_5
    filled-new-array {v2, v0, v4}, [Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 477
    :cond_6
    :goto_2
    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private bagDescription(Landroid/graphics/Canvas;Ljava/lang/String;)V
    .locals 14

    .line 192
    move-object v7, p0

    const/16 v0, 0xa

    const/16 v8, 0x20

    move-object/from16 v1, p2

    invoke-virtual {v1, v0, v8}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xd

    invoke-virtual {v0, v1, v8}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\\s+"

    const-string v2, " "

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 193
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 194
    const/16 v1, 0x69

    const/16 v2, 0x9e

    const/4 v9, 0x3

    const/16 v3, 0x65

    move-object v10, p1

    invoke-virtual {p1, v9, v3, v1, v2}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    .line 195
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x41200000    # 10.0f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 196
    const/4 v11, 0x0

    move v12, v11

    :goto_0
    if-ge v12, v9, :cond_4

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    .line 197
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    .line 198
    :goto_1
    const/high16 v2, 0x42c60000    # 99.0f

    const/4 v3, 0x1

    if-le v1, v3, :cond_0

    invoke-virtual {v0, v11, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->labelWidth(Ljava/lang/String;)F

    move-result v4

    cmpl-float v4, v4, v2

    if-lez v4, :cond_0

    add-int/lit8 v1, v1, -0x1

    goto :goto_1

    .line 199
    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v1, v4, :cond_1

    .line 200
    invoke-virtual {v0, v8, v1}, Ljava/lang/String;->lastIndexOf(II)I

    move-result v4

    .line 201
    if-lez v4, :cond_1

    move v1, v4

    .line 203
    :cond_1
    invoke-virtual {v0, v11, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 204
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v13

    .line 205
    const/4 v0, 0x2

    if-ne v12, v0, :cond_3

    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    .line 206
    :goto_2
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const-string v1, "..."

    if-nez v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->labelWidth(Ljava/lang/String;)F

    move-result v0

    cmpl-float v0, v0, v2

    if-lez v0, :cond_2

    .line 207
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v3

    invoke-virtual {v4, v11, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    goto :goto_2

    .line 208
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v2, v0

    goto :goto_3

    .line 210
    :cond_3
    move-object v2, v4

    :goto_3
    mul-int/lit8 v0, v12, 0x10

    add-int/lit8 v0, v0, 0x75

    int-to-float v4, v0

    const v5, -0xe8eae8

    const/16 v6, 0xa

    const/high16 v3, 0x40400000    # 3.0f

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 196
    add-int/lit8 v12, v12, 0x1

    move-object v0, v13

    goto/16 :goto_0

    .line 212
    :cond_4
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 213
    return-void
.end method

.method private box(Landroid/graphics/Canvas;IIII)V
    .locals 8

    .line 167
    int-to-float v3, p2

    int-to-float v4, p3

    add-int/2addr p4, p2

    int-to-float v5, p4

    add-int/2addr p5, p3

    int-to-float v6, p5

    const v2, -0x9d9f88

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->fill(Landroid/graphics/Canvas;IFFFF)V

    .line 168
    add-int/lit8 v0, p2, 0x2

    int-to-float v4, v0

    add-int/lit8 v0, p3, 0x2

    int-to-float v5, v0

    add-int/lit8 v0, p4, -0x2

    int-to-float v6, v0

    add-int/lit8 v0, p5, -0x2

    int-to-float v7, v0

    const v3, -0x666c50

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->fill(Landroid/graphics/Canvas;IFFFF)V

    .line 169
    add-int/lit8 p2, p2, 0x4

    int-to-float v3, p2

    add-int/lit8 p3, p3, 0x4

    int-to-float v4, p3

    add-int/lit8 p4, p4, -0x4

    int-to-float v5, p4

    add-int/lit8 p5, p5, -0x4

    int-to-float v6, p5

    const v2, -0x50708

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->fill(Landroid/graphics/Canvas;IFFFF)V

    .line 170
    return-void
.end method

.method private cancelToss()V
    .locals 1

    .line 463
    const/4 v0, 0x0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->tossQuantity:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->tossOwned:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->tossItem:I

    const-string v0, ""

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->tossName:Ljava/lang/String;

    return-void
.end method

.method private changeTossQuantity(I)V
    .locals 2

    .line 462
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->tossOwned:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->tossQuantity:I

    add-int/2addr v1, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->tossQuantity:I

    return-void
.end method

.method private choose(Ljava/lang/String;)V
    .locals 13

    .line 398
    const-string v0, "Back"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, -0x1

    if-nez v0, :cond_11

    const-string v0, "Cancel"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto/16 :goto_7

    .line 399
    :cond_0
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->mode:Ljava/lang/String;

    const-string v4, "Party"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v5, 0x1

    const-string v6, "Give"

    if-eqz v3, :cond_9

    .line 400
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->context:I

    if-ltz v3, :cond_8

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->context:I

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->party:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-lt v3, v4, :cond_1

    goto/16 :goto_1

    .line 401
    :cond_1
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->party:Ljava/util/List;

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->context:I

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    move-object v9, v3

    check-cast v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    .line 402
    const-string v3, "Summary"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_2

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->context:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->summary:I

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->summaryPage:I

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->context:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->selected:I

    goto/16 :goto_5

    .line 403
    :cond_2
    const-string v3, "Item"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v7, "Take"

    if-eqz v3, :cond_4

    .line 404
    iget p1, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->heldItem:I

    const/4 v1, 0x2

    if-nez p1, :cond_3

    new-array p1, v1, [Ljava/lang/String;

    aput-object v6, p1, v4

    aput-object v0, p1, v5

    goto :goto_0

    :cond_3
    const/4 p1, 0x3

    new-array p1, p1, [Ljava/lang/String;

    aput-object v6, p1, v4

    aput-object v7, p1, v5

    aput-object v0, p1, v1

    :goto_0
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->choices:[Ljava/lang/String;

    .line 405
    iput v4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->contextRow:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->update()V

    return-void

    .line 407
    :cond_4
    const-string v0, "Switch"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->context:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->target:I

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->context:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->selected:I

    const-string p1, "Choose another Pok\u00e9mon."

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->prompt:Ljava/lang/String;

    goto/16 :goto_5

    .line 408
    :cond_5
    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->context:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->giveTo:I

    const-string p1, "Bag"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->mode:Ljava/lang/String;

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->scroll:I

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->itemRow:I

    const-string p1, "Choose item to give."

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->prompt:Ljava/lang/String;

    goto/16 :goto_5

    .line 409
    :cond_6
    invoke-virtual {p1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-string v8, "take"

    const/4 v10, 0x0

    move-object v7, p0

    invoke-direct/range {v7 .. v12}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->action(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    goto/16 :goto_5

    .line 411
    :cond_7
    invoke-static {v9, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoves;->moveId(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;Ljava/lang/String;)I

    move-result v11

    .line 412
    if-lez v11, :cond_f

    const/4 v10, 0x0

    const/4 v12, 0x0

    const-string v8, "fieldMove"

    move-object v7, p0

    invoke-direct/range {v7 .. v12}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->action(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    goto/16 :goto_5

    .line 400
    :cond_8
    :goto_1
    return-void

    .line 414
    :cond_9
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->context:I

    if-ltz v0, :cond_f

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->context:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->items()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v0, v3, :cond_f

    .line 415
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->items()Ljava/util/List;

    move-result-object v0

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->context:I

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    .line 416
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->giveTo:I

    if-ltz v3, :cond_a

    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->party:Ljava/util/List;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->giveTo:I

    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    move-object v7, p1

    check-cast v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    iget v8, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-string v6, "give"

    move-object v5, p0

    invoke-direct/range {v5 .. v10}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->action(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    iput-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->mode:Ljava/lang/String;

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->giveTo:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->selected:I

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->giveTo:I

    goto :goto_6

    .line 417
    :cond_a
    const-string v3, "Use"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_c

    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_b

    goto :goto_2

    .line 422
    :cond_b
    const-string v3, "Toss"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_10

    iget p1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->tossItem:I

    iget p1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->quantity:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->tossOwned:I

    iput v5, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->tossQuantity:I

    iget-object p1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->name:Ljava/lang/String;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->tossName:Ljava/lang/String;

    goto :goto_6

    .line 418
    :cond_c
    :goto_2
    iget v5, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    iput v5, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->pendingItem:I

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_d

    const-string v5, "use"

    goto :goto_3

    :cond_d
    const-string v5, "give"

    :goto_3
    iput-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->pendingAction:Ljava/lang/String;

    .line 419
    iput-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->mode:Ljava/lang/String;

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->selected:I

    .line 420
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_e

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Use "

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->name:Ljava/lang/String;

    const/16 v3, 0xc

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->shortName(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " on whom?"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_4

    :cond_e
    const-string p1, "Choose a Pok\u00e9mon."

    :goto_4
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->prompt:Ljava/lang/String;

    goto :goto_6

    .line 414
    :cond_f
    :goto_5
    nop

    .line 424
    :cond_10
    :goto_6
    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->choices:[Ljava/lang/String;

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->context:I

    .line 425
    return-void

    .line 398
    :cond_11
    :goto_7
    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->choices:[Ljava/lang/String;

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->context:I

    return-void
.end method

.method private close()V
    .locals 1

    .line 465
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->closeRequested:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->closeRequested:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method

.method private confirmToss()V
    .locals 6

    .line 464
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->tossItem:I

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->tossOwned:I

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->tossQuantity:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->cancelToss()V

    const-string v1, "toss"

    const/4 v2, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->action(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    return-void
.end method

.method private contextCursor(Landroid/graphics/Canvas;II)V
    .locals 9

    .line 364
    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x9

    if-ge v0, v1, :cond_0

    int-to-float v5, p2

    add-int v1, p3, v0

    int-to-float v6, v1

    add-int/lit8 v2, p2, 0x5

    rsub-int/lit8 v3, v0, 0x4

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    sub-int/2addr v2, v3

    int-to-float v7, v2

    add-int/lit8 v1, v1, 0x1

    int-to-float v8, v1

    const v4, -0xa9aba6

    move-object v2, p0

    move-object v3, p1

    invoke-direct/range {v2 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->fill(Landroid/graphics/Canvas;IFFFF)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 365
    :cond_0
    return-void
.end method

.method private drawBackpack(Landroid/graphics/Canvas;)V
    .locals 4

    .line 328
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->paint:Landroid/graphics/Paint;

    const-string v1, "hud/native/bag_sprite.png"

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->sprite(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 329
    const-string v2, "hud/native/bag_sprite_key_open.png"

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->sprite(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->pocket:I

    .line 328
    invoke-static {p1, v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoBagLayer;->drawBackpack(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;I)V

    .line 330
    return-void
.end method

.method private fill(Landroid/graphics/Canvas;IFFFF)V
    .locals 7

    .line 114
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->paint:Landroid/graphics/Paint;

    move-object v1, p1

    move v2, p3

    move v3, p4

    move v4, p5

    move v5, p6

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private fitName(Ljava/lang/String;I)Ljava/lang/String;
    .locals 3

    .line 186
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->labelWidth(Ljava/lang/String;)F

    move-result v0

    int-to-float p2, p2

    cmpg-float v0, v0, p2

    if-gtz v0, :cond_0

    return-object p1

    .line 187
    :cond_0
    nop

    .line 188
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const-string v1, "."

    const/4 v2, 0x1

    if-le v0, v2, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->labelWidth(Ljava/lang/String;)F

    move-result v0

    cmpl-float v0, v0, p2

    if-lez v0, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v2

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 189
    :cond_1
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private glyph(II)Landroid/graphics/Bitmap;
    .locals 12

    .line 124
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

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->glyphs:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    if-eqz v1, :cond_0

    return-object v1

    .line 125
    :cond_0
    const v1, -0x9d9d9e

    if-ne p2, v1, :cond_1

    const v1, -0x2a2a33

    goto :goto_0

    .line 126
    :cond_1
    const v1, -0xa9aba6

    if-eq p2, v1, :cond_2

    const v2, -0xe8eae8

    if-eq p2, v2, :cond_2

    const v2, -0xe8ecec

    if-ne p2, v2, :cond_3

    :cond_2
    const v1, -0x474748

    .line 127
    :cond_3
    :goto_0
    const/16 v2, 0x100

    new-array v2, v2, [I

    .line 128
    const/4 v3, 0x0

    move v4, v3

    :goto_1
    const/16 v5, 0x10

    if-ge v4, v5, :cond_7

    move v6, v3

    :goto_2
    if-ge v6, v5, :cond_6

    .line 129
    mul-int/lit8 v7, p1, 0x40

    div-int/lit8 v8, v4, 0x8

    const/4 v9, 0x2

    mul-int/2addr v8, v9

    div-int/lit8 v10, v6, 0x8

    add-int/2addr v8, v10

    mul-int/2addr v8, v5

    add-int/2addr v7, v8

    and-int/lit8 v8, v4, 0x7

    mul-int/2addr v8, v9

    add-int/2addr v7, v8

    .line 130
    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->nativeFont:[B

    aget-byte v8, v8, v7

    and-int/lit16 v8, v8, 0xff

    iget-object v10, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->nativeFont:[B

    const/4 v11, 0x1

    add-int/2addr v7, v11

    aget-byte v7, v10, v7

    and-int/lit16 v7, v7, 0xff

    shl-int/lit8 v7, v7, 0x8

    or-int/2addr v7, v8

    .line 131
    and-int/lit8 v8, v6, 0x7

    rsub-int/lit8 v8, v8, 0x7

    mul-int/2addr v8, v9

    shr-int/2addr v7, v8

    and-int/lit8 v7, v7, 0x3

    .line 132
    mul-int/lit8 v8, v4, 0x10

    add-int/2addr v8, v6

    if-ne v7, v11, :cond_4

    move v7, p2

    goto :goto_3

    :cond_4
    if-ne v7, v9, :cond_5

    move v7, v1

    goto :goto_3

    :cond_5
    move v7, v3

    :goto_3
    aput v7, v2, v8

    .line 128
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_6
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 134
    :cond_7
    sget-object p1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v2, v5, v5, p1}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 135
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->glyphs:Ljava/util/Map;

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

    .line 109
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->pockets:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->pockets:Ljava/util/List;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->pocket:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;->items:Ljava/util/List;

    :goto_0
    return-object v0
.end method

.method private labelWidth(Ljava/lang/String;)F
    .locals 2

    .line 182
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->nativeFont:[B

    if-eqz v0, :cond_0

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->nativeTextWidth(Ljava/lang/String;)F

    move-result p1

    return p1

    .line 183
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x41200000    # 10.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p1

    return p1
.end method

.method private liveShown()Z
    .locals 6

    .line 103
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->liveFrame:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->livePixels:[I

    if-eqz v0, :cond_4

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->liveFrameAt:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x15e

    cmp-long v0, v2, v4

    if-lez v0, :cond_0

    goto :goto_1

    .line 104
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->mode:Ljava/lang/String;

    const-string v2, "Bag"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->liveKind:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    sget-object v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->BAG:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    if-ne v0, v3, :cond_3

    move v1, v2

    goto :goto_0

    .line 105
    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->liveKind:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    sget-object v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->PARTY:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    if-eq v0, v3, :cond_2

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->liveKind:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    sget-object v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->SUMMARY:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    if-ne v0, v3, :cond_3

    :cond_2
    move v1, v2

    .line 104
    :cond_3
    :goto_0
    return v1

    .line 103
    :cond_4
    :goto_1
    return v1
.end method

.method private member(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;IZ)V
    .locals 19

    .line 216
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move-object/from16 v9, p2

    if-nez p3, :cond_0

    const/16 v0, 0x8

    goto :goto_0

    :cond_0
    const/16 v0, 0x61

    :goto_0
    move v10, v0

    if-nez p3, :cond_1

    const/16 v0, 0x1a

    goto :goto_1

    :cond_1
    add-int/lit8 v0, p3, -0x1

    mul-int/lit8 v0, v0, 0x19

    add-int/lit8 v0, v0, 0x9

    :goto_1
    move v11, v0

    if-nez p3, :cond_2

    const/16 v0, 0x4d

    goto :goto_2

    :cond_2
    const/16 v0, 0x8c

    :goto_2
    if-nez p3, :cond_3

    const/16 v1, 0x30

    goto :goto_3

    :cond_3
    const/16 v1, 0x17

    .line 217
    :goto_3
    add-int/lit8 v2, v10, -0x1

    int-to-float v3, v2

    add-int/lit8 v12, v11, -0x1

    int-to-float v4, v12

    add-int v13, v10, v0

    add-int/lit8 v0, v13, 0x2

    int-to-float v5, v0

    add-int v14, v11, v1

    add-int/lit8 v0, v14, 0x2

    int-to-float v6, v0

    const v2, -0xf4cbcb

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->fill(Landroid/graphics/Canvas;IFFFF)V

    .line 218
    if-eqz p4, :cond_4

    const v0, -0x1286bd

    goto :goto_4

    :cond_4
    const v0, -0xe7b2af

    :goto_4
    move v2, v0

    int-to-float v3, v10

    int-to-float v4, v11

    int-to-float v5, v13

    int-to-float v6, v14

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->fill(Landroid/graphics/Canvas;IFFFF)V

    .line 219
    if-eqz p4, :cond_5

    const v0, -0x6f2f15

    goto :goto_5

    :cond_5
    const v0, -0xb5575c

    :goto_5
    move v2, v0

    add-int/lit8 v0, v10, 0x2

    int-to-float v3, v0

    add-int/lit8 v0, v11, 0x2

    int-to-float v4, v0

    add-int/lit8 v13, v13, -0x2

    int-to-float v5, v13

    add-int/lit8 v14, v14, -0x2

    int-to-float v6, v14

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->fill(Landroid/graphics/Canvas;IFFFF)V

    .line 220
    const-string v13, "/"

    const/16 v6, 0x33

    const-string v4, "Lv"

    const-string v0, "-1.png"

    const-string v1, "-0.png"

    const/16 v2, 0x32

    const-string v3, "icons/"

    const-string v5, "hud/native/party_lead_ball.png"

    const/4 v14, 0x1

    const/4 v15, 0x0

    if-nez p3, :cond_d

    .line 221
    new-instance v10, Landroid/graphics/Rect;

    const/16 v11, 0x12

    const/16 v12, 0x20

    invoke-direct {v10, v15, v11, v12, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-direct {v7, v8, v5, v10}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->sprite(Landroid/graphics/Canvas;Ljava/lang/String;Landroid/graphics/Rect;)V

    .line 222
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v3, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->shiny:Z

    if-eqz v3, :cond_6

    goto :goto_6

    :cond_6
    move-object v0, v1

    :goto_6
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Landroid/graphics/Rect;

    const/16 v2, 0x35

    const/16 v3, 0x15

    invoke-direct {v1, v15, v3, v12, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-direct {v7, v8, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->sprite(Landroid/graphics/Canvas;Ljava/lang/String;Landroid/graphics/Rect;)V

    .line 223
    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->name:Ljava/lang/String;

    const/16 v1, 0x2e

    invoke-direct {v7, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->fitName(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    const v5, -0x50708

    const/16 v10, 0xa

    const/high16 v3, 0x41f80000    # 31.0f

    const/high16 v11, 0x421c0000    # 39.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v12, v4

    move v4, v11

    const/16 v11, 0xfe

    move v15, v6

    move v6, v10

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 224
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v6, 0x9

    const/high16 v3, 0x42180000    # 38.0f

    const/high16 v4, 0x42480000    # 50.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 225
    iget-boolean v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->shiny:Z

    if-eqz v0, :cond_7

    const/16 v5, -0x1684

    const/16 v6, 0xc

    const-string v2, "*"

    const/high16 v3, 0x42920000    # 73.0f

    const/high16 v4, 0x421c0000    # 39.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 226
    :cond_7
    iget v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->gender:I

    if-ne v0, v11, :cond_8

    const v5, -0x139b9a

    const/16 v6, 0xa

    const-string v2, "\u2640"

    const/high16 v3, 0x42920000    # 73.0f

    const/high16 v4, 0x42480000    # 50.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    goto :goto_7

    .line 227
    :cond_8
    iget v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->gender:I

    if-nez v0, :cond_9

    const v5, -0xa36125

    const/16 v6, 0xa

    const-string v2, "\u2642"

    const/high16 v3, 0x42920000    # 73.0f

    const/high16 v4, 0x42480000    # 50.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 228
    :cond_9
    :goto_7
    const/16 v5, -0x1e70

    const/16 v6, 0xa

    const-string v2, "HP"

    const/high16 v3, 0x41a00000    # 20.0f

    const/high16 v4, 0x42800000    # 64.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 229
    iget v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    if-ge v0, v14, :cond_a

    const/4 v15, 0x0

    goto :goto_8

    :cond_a
    iget v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    mul-int/2addr v0, v15

    iget v1, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    div-int/2addr v0, v1

    invoke-static {v15, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v15

    .line 230
    :goto_8
    const/high16 v5, 0x42a60000    # 83.0f

    const/high16 v6, 0x42780000    # 62.0f

    const v2, -0xa9aba6

    const/high16 v3, 0x42000000    # 32.0f

    const/high16 v4, 0x42600000    # 56.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->fill(Landroid/graphics/Canvas;IFFFF)V

    .line 231
    iget v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    mul-int/lit8 v0, v0, 0x4

    iget v1, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    if-gt v0, v1, :cond_b

    const v2, -0x2894a2

    goto :goto_9

    :cond_b
    iget v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    mul-int/lit8 v0, v0, 0x2

    iget v1, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    if-gt v0, v1, :cond_c

    const v2, -0x2645ba

    goto :goto_9

    :cond_c
    const v0, -0x67074d

    move v2, v0

    :goto_9
    const/16 v0, 0x20

    add-int/2addr v15, v0

    int-to-float v5, v15

    const/high16 v6, 0x42740000    # 61.0f

    const/high16 v3, 0x42000000    # 32.0f

    const/high16 v4, 0x42640000    # 57.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->fill(Landroid/graphics/Canvas;IFFFF)V

    .line 232
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const v5, -0x50708

    const/16 v6, 0x9

    const/high16 v3, 0x42480000    # 50.0f

    const/high16 v4, 0x42900000    # 72.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 233
    goto/16 :goto_e

    .line 234
    :cond_d
    move v15, v6

    const/16 v6, 0xfe

    move/from16 v18, v12

    move-object v12, v4

    move/from16 v4, v18

    new-instance v6, Landroid/graphics/Rect;

    add-int/lit8 v15, v10, -0xa

    add-int/lit8 v14, v10, 0x16

    add-int/lit8 v2, v11, 0x1f

    invoke-direct {v6, v15, v4, v14, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-direct {v7, v8, v5, v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->sprite(Landroid/graphics/Canvas;Ljava/lang/String;Landroid/graphics/Rect;)V

    .line 235
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v3, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->shiny:Z

    if-eqz v3, :cond_e

    goto :goto_a

    :cond_e
    move-object v0, v1

    :goto_a
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Landroid/graphics/Rect;

    add-int/lit8 v2, v11, -0x9

    add-int/lit8 v3, v11, 0x17

    invoke-direct {v1, v15, v2, v14, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-direct {v7, v8, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->sprite(Landroid/graphics/Canvas;Ljava/lang/String;Landroid/graphics/Rect;)V

    .line 237
    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->name:Ljava/lang/String;

    const/16 v1, 0x32

    invoke-direct {v7, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->fitName(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v0, v10, 0x15

    int-to-float v3, v0

    add-int/lit8 v0, v11, 0xc

    int-to-float v14, v0

    const v5, -0x50708

    const/16 v6, 0x9

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v4, v14

    const/16 v15, 0xfe

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 238
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v0, v10, 0x1e

    int-to-float v3, v0

    add-int/lit8 v0, v11, 0x16

    int-to-float v12, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v4, v12

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 239
    iget-boolean v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->shiny:Z

    if-eqz v0, :cond_f

    add-int/lit8 v0, v10, 0x40

    int-to-float v3, v0

    const/16 v5, -0x1684

    const/16 v6, 0xb

    const-string v2, "*"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v4, v14

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 240
    :cond_f
    iget v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->gender:I

    if-ne v0, v15, :cond_10

    add-int/lit8 v0, v10, 0x40

    int-to-float v3, v0

    const v5, -0x139b9a

    const/16 v6, 0x9

    const-string v2, "\u2640"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v4, v12

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    goto :goto_b

    .line 241
    :cond_10
    iget v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->gender:I

    if-nez v0, :cond_11

    add-int/lit8 v0, v10, 0x40

    int-to-float v3, v0

    const v5, -0xa36125

    const/16 v6, 0x9

    const-string v2, "\u2642"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v4, v12

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 242
    :cond_11
    :goto_b
    add-int/lit8 v0, v10, 0x48

    int-to-float v3, v0

    const/16 v5, -0x1e70

    const/16 v6, 0x9

    const-string v2, "HP"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v4, v14

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 243
    iget v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    const/4 v1, 0x1

    if-ge v0, v1, :cond_12

    const/4 v15, 0x0

    goto :goto_c

    :cond_12
    iget v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    const/16 v1, 0x33

    mul-int/2addr v0, v1

    iget v2, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    div-int/2addr v0, v2

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v15

    .line 244
    :goto_c
    add-int/lit8 v6, v10, 0x59

    int-to-float v5, v6

    add-int/lit8 v0, v11, 0x6

    int-to-float v4, v0

    add-int/lit16 v0, v10, 0x8c

    int-to-float v3, v0

    const v2, -0xa9aba6

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v16, v3

    move v3, v5

    move/from16 v17, v5

    move/from16 v5, v16

    move/from16 v16, v6

    move v6, v14

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->fill(Landroid/graphics/Canvas;IFFFF)V

    .line 245
    iget v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    mul-int/lit8 v0, v0, 0x4

    iget v1, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    if-gt v0, v1, :cond_13

    const v2, -0x2894a2

    goto :goto_d

    :cond_13
    iget v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    mul-int/lit8 v0, v0, 0x2

    iget v1, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    if-gt v0, v1, :cond_14

    const v2, -0x2645ba

    goto :goto_d

    :cond_14
    const v0, -0xbb427e

    move v2, v0

    :goto_d
    add-int/lit8 v0, v11, 0x7

    int-to-float v4, v0

    add-int v6, v16, v15

    int-to-float v5, v6

    add-int/lit8 v11, v11, 0xb

    int-to-float v6, v11

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v3, v17

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->fill(Landroid/graphics/Canvas;IFFFF)V

    .line 247
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v10, v10, 0x6b

    int-to-float v3, v10

    const v5, -0x50708

    const/16 v6, 0x9

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v4, v12

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 249
    :goto_e
    return-void
.end method

.method private nativeTextWidth(Ljava/lang/String;)F
    .locals 5

    .line 138
    if-eqz p1, :cond_3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->nativeCharacters:Lorg/json/JSONObject;

    if-nez v0, :cond_0

    goto :goto_1

    .line 139
    :cond_0
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v0, v2, :cond_2

    .line 140
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->nativeCharacters:Lorg/json/JSONObject;

    add-int/lit8 v3, v0, 0x1

    invoke-virtual {p1, v0, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const/4 v4, -0x1

    invoke-virtual {v2, v0, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    .line 141
    if-ltz v0, :cond_1

    const/16 v2, 0x100

    if-ge v0, v2, :cond_1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->nativeWidths:[B

    aget-byte v0, v2, v0

    and-int/lit16 v0, v0, 0xff

    add-int/2addr v1, v0

    .line 139
    :cond_1
    move v0, v3

    goto :goto_0

    .line 143
    :cond_2
    int-to-float p1, v1

    return p1

    .line 138
    :cond_3
    :goto_1
    const/4 p1, 0x0

    return p1
.end method

.method private overlay(Landroid/graphics/Canvas;)V
    .locals 9

    .line 332
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->choices:[Ljava/lang/String;

    if-eqz v0, :cond_2

    .line 333
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->mode:Ljava/lang/String;

    const-string v1, "Bag"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->choices:[Ljava/lang/String;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->contextRow:I

    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus$1;

    invoke-direct {v2, p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus$1;-><init>(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;)V

    invoke-static {p1, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoBagLayer;->drawContext(Landroid/graphics/Canvas;[Ljava/lang/String;ILcom/chimeragaming/pixelnavigator/ui/TreJohtoBagLayer$MenuPainter;)V

    goto :goto_1

    .line 339
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->choices:[Ljava/lang/String;

    array-length v0, v0

    mul-int/lit8 v0, v0, 0x12

    add-int/lit8 v5, v0, 0x8

    rsub-int v7, v5, 0x9f

    .line 340
    const/16 v2, 0x92

    const/16 v4, 0x5c

    move-object v0, p0

    move-object v1, p1

    move v3, v7

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->box(Landroid/graphics/Canvas;IIII)V

    .line 341
    const/4 v0, 0x0

    move v8, v0

    :goto_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->choices:[Ljava/lang/String;

    array-length v0, v0

    if-ge v8, v0, :cond_2

    .line 342
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->contextRow:I

    if-ne v0, v8, :cond_1

    add-int/lit8 v0, v7, 0x5

    mul-int/lit8 v1, v8, 0x12

    add-int/2addr v0, v1

    const/16 v1, 0x99

    invoke-direct {p0, p1, v1, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->contextCursor(Landroid/graphics/Canvas;II)V

    .line 343
    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->choices:[Ljava/lang/String;

    aget-object v0, v0, v8

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v0, v7, 0x10

    mul-int/lit8 v1, v8, 0x12

    add-int/2addr v0, v1

    int-to-float v4, v0

    const v5, -0xa9aba6

    const/16 v6, 0xa

    const/high16 v3, 0x43200000    # 160.0f

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 341
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 347
    :cond_2
    :goto_1
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->tossItem:I

    if-lez v0, :cond_3

    .line 348
    const/16 v4, 0xc0

    const/16 v5, 0x67

    const/16 v2, 0x2c

    const/16 v3, 0x37

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->box(Landroid/graphics/Canvas;IIII)V

    .line 349
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Toss "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->tossName:Ljava/lang/String;

    const/16 v2, 0xf

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->shortName(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "?"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const v5, -0xa9aba6

    const/16 v6, 0xa

    const/high16 v3, 0x424c0000    # 51.0f

    const/high16 v4, 0x428e0000    # 71.0f

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 350
    const-string v2, "How many?"

    const/high16 v4, 0x42ac0000    # 86.0f

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 351
    const v5, -0x57b6de

    const/16 v6, 0x12

    const-string v2, "-"

    const/high16 v3, 0x42640000    # 57.0f

    const/high16 v4, 0x42da0000    # 109.0f

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 352
    const/16 v6, 0x9

    const-string v2, "-10"

    const/high16 v3, 0x42980000    # 76.0f

    const/high16 v4, 0x42d60000    # 107.0f

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 353
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->tossQuantity:I

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    const v5, -0xa9aba6

    const/16 v6, 0x10

    const/high16 v3, 0x42de0000    # 111.0f

    const/high16 v4, 0x42da0000    # 109.0f

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 354
    const v5, -0x57b6de

    const/16 v6, 0x9

    const-string v2, "+10"

    const/high16 v3, 0x432a0000    # 170.0f

    const/high16 v4, 0x42d60000    # 107.0f

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 355
    const/16 v6, 0x12

    const-string v2, "+"

    const/high16 v3, 0x43530000    # 211.0f

    const/high16 v4, 0x42da0000    # 109.0f

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 356
    const/high16 v5, 0x430a0000    # 138.0f

    const/high16 v6, 0x43180000    # 152.0f

    const v2, -0xc1d09e

    const/high16 v3, 0x424c0000    # 51.0f

    const/high16 v4, 0x42f80000    # 124.0f

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->fill(Landroid/graphics/Canvas;IFFFF)V

    .line 357
    const v5, -0x50708

    const/16 v6, 0xb

    const-string v2, "TOSS"

    const/high16 v3, 0x429a0000    # 77.0f

    const/high16 v4, 0x430f0000    # 143.0f

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 358
    const/high16 v5, 0x43660000    # 230.0f

    const/high16 v6, 0x43180000    # 152.0f

    const v2, -0xc1d09e

    const/high16 v3, 0x430f0000    # 143.0f

    const/high16 v4, 0x42f80000    # 124.0f

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->fill(Landroid/graphics/Canvas;IFFFF)V

    .line 359
    const v5, -0x50708

    const/16 v6, 0xb

    const-string v2, "CANCEL"

    const/high16 v3, 0x43220000    # 162.0f

    const/high16 v4, 0x430f0000    # 143.0f

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 361
    :cond_3
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->message:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    const/16 v4, 0xeb

    const/16 v5, 0x29

    const/4 v2, 0x2

    const/16 v3, 0x75

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->box(Landroid/graphics/Canvas;IIII)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->message:Ljava/lang/String;

    const/16 v1, 0x24

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->shortName(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    const v5, -0xa9aba6

    const/16 v6, 0xa

    const/high16 v3, 0x41200000    # 10.0f

    const/high16 v4, 0x430c0000    # 140.0f

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    const/16 v6, 0x8

    const-string v2, "Tap to close"

    const/high16 v4, 0x43180000    # 152.0f

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 362
    :cond_4
    return-void
.end method

.method private party(Landroid/graphics/Canvas;)V
    .locals 14

    .line 251
    const-string v0, "hud/native/party_background.png"

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->sprite(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    const-string v2, "hud/native/party_empty_slots.png"

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    .line 252
    new-instance v1, Landroid/graphics/Rect;

    const/16 v4, 0xf0

    const/16 v5, 0xa0

    invoke-direct {v1, v3, v3, v4, v5}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-direct {p0, p1, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->sprite(Landroid/graphics/Canvas;Ljava/lang/String;Landroid/graphics/Rect;)V

    .line 253
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0, v3, v3, v4, v5}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-direct {p0, p1, v2, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->sprite(Landroid/graphics/Canvas;Ljava/lang/String;Landroid/graphics/Rect;)V

    goto :goto_0

    .line 254
    :cond_0
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->stripes(Landroid/graphics/Canvas;)V

    .line 255
    :goto_0
    move v0, v3

    :goto_1
    const/4 v1, 0x6

    if-ge v0, v1, :cond_9

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->party:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_3

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->party:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->selected:I

    if-eq v0, v4, :cond_2

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->selected:I

    if-gez v4, :cond_1

    if-nez v0, :cond_1

    goto :goto_2

    :cond_1
    move v4, v3

    goto :goto_3

    :cond_2
    :goto_2
    const/4 v4, 0x1

    :goto_3
    invoke-direct {p0, p1, v1, v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->member(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;IZ)V

    goto :goto_8

    .line 256
    :cond_3
    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->sprite(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    if-nez v1, :cond_8

    const/16 v1, 0x9

    if-nez v0, :cond_4

    move v4, v1

    goto :goto_4

    :cond_4
    const/16 v4, 0x61

    :goto_4
    const/16 v5, 0x19

    if-nez v0, :cond_5

    goto :goto_5

    :cond_5
    add-int/lit8 v6, v0, -0x1

    mul-int/2addr v6, v5

    add-int/lit8 v5, v6, 0x9

    :goto_5
    if-nez v0, :cond_6

    const/16 v1, 0x4d

    goto :goto_6

    :cond_6
    const/16 v1, 0x8c

    :goto_6
    if-nez v0, :cond_7

    const/16 v6, 0x34

    goto :goto_7

    :cond_7
    const/16 v6, 0x17

    .line 257
    :goto_7
    int-to-float v10, v4

    int-to-float v11, v5

    add-int/2addr v1, v4

    int-to-float v12, v1

    add-int/2addr v6, v5

    int-to-float v13, v6

    const v9, -0xf5cbc9

    move-object v7, p0

    move-object v8, p1

    invoke-direct/range {v7 .. v13}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->fill(Landroid/graphics/Canvas;IFFFF)V

    add-int/lit8 v4, v4, 0x2

    int-to-float v10, v4

    add-int/lit8 v5, v5, 0x2

    int-to-float v11, v5

    add-int/lit8 v1, v1, -0x2

    int-to-float v12, v1

    add-int/lit8 v6, v6, -0x2

    int-to-float v13, v6

    const v9, -0xdfa4a4

    invoke-direct/range {v7 .. v13}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->fill(Landroid/graphics/Canvas;IFFFF)V

    .line 255
    :cond_8
    :goto_8
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 258
    :cond_9
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->choices:[Ljava/lang/String;

    if-eqz v0, :cond_a

    .line 259
    const/16 v5, 0x8f

    const/16 v6, 0x1c

    const/4 v3, 0x1

    const/16 v4, 0x82

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->box(Landroid/graphics/Canvas;IIII)V

    .line 260
    const v12, -0xa9aba6

    const/16 v13, 0xa

    const-string v9, "Do what with this PkMn?"

    const/high16 v10, 0x40a00000    # 5.0f

    const/high16 v11, 0x43130000    # 147.0f

    move-object v7, p0

    move-object v8, p1

    invoke-direct/range {v7 .. v13}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    goto :goto_b

    .line 262
    :cond_a
    const/16 v4, 0xb5

    const/16 v5, 0x18

    const/4 v2, 0x1

    const/16 v3, 0x87

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->box(Landroid/graphics/Canvas;IIII)V

    .line 263
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->prompt:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->prompt:Ljava/lang/String;

    const/16 v1, 0x1b

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->shortName(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    :goto_9
    move-object v3, v0

    goto :goto_a

    :cond_b
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->party:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_c

    const-string v0, "No Pok\u00e9mon in Party."

    goto :goto_9

    :cond_c
    const-string v0, "Choose POK\u00c9MON or CANCEL."

    goto :goto_9

    :goto_a
    const v6, -0xa9aba6

    const/16 v7, 0xa

    const/high16 v4, 0x41000000    # 8.0f

    const/high16 v5, 0x43170000    # 151.0f

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 265
    :goto_b
    const-string v0, "hud/native/party_cancel_ball.png"

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->sprite(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_d

    .line 266
    new-instance v1, Landroid/graphics/Rect;

    const/16 v2, 0xcc

    const/16 v3, 0x9e

    const/16 v4, 0xb7

    const/16 v5, 0x89

    invoke-direct {v1, v4, v5, v2, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-direct {p0, p1, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->sprite(Landroid/graphics/Canvas;Ljava/lang/String;Landroid/graphics/Rect;)V

    goto :goto_c

    .line 267
    :cond_d
    const/high16 v11, 0x436f0000    # 239.0f

    const/high16 v12, 0x431e0000    # 158.0f

    const v8, -0xc1d09e

    const/high16 v9, 0x43390000    # 185.0f

    const/high16 v10, 0x43090000    # 137.0f

    move-object v6, p0

    move-object v7, p1

    invoke-direct/range {v6 .. v12}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->fill(Landroid/graphics/Canvas;IFFFF)V

    .line 268
    :goto_c
    const v5, -0x50708

    const/16 v6, 0xa

    const-string v2, "CANCEL"

    const/high16 v3, 0x434a0000    # 202.0f

    const/high16 v4, 0x43170000    # 151.0f

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 269
    return-void
.end method

.method private partyChoices(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)[Ljava/lang/String;
    .locals 1

    .line 482
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->party:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoves;->partyChoices(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;I)[Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private static shortName(Ljava/lang/String;I)Ljava/lang/String;
    .locals 2

    .line 180
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-gt v0, p1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 p1, p1, -0x1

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

.method private sprite(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 4

    .line 172
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->sprites:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->sprites:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;

    return-object p1

    .line 173
    :cond_0
    nop

    .line 174
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->getContext()Landroid/content/Context;

    move-result-object v1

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

    .line 175
    :try_start_1
    invoke-static {v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 176
    if-eqz v1, :cond_2

    :try_start_2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    .line 174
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

    .line 176
    :catch_0
    move-exception v1

    .line 177
    :cond_2
    :goto_1
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->sprites:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method private sprite(Landroid/graphics/Canvas;Ljava/lang/String;Landroid/graphics/Rect;)V
    .locals 2

    .line 179
    invoke-direct {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->sprite(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p2

    if-eqz p2, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->paint:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v0, 0x0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v0, p3, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    :cond_0
    return-void
.end method

.method private stripes(Landroid/graphics/Canvas;)V
    .locals 9

    .line 214
    const/high16 v5, 0x43700000    # 240.0f

    const/high16 v6, 0x43200000    # 160.0f

    const v2, -0xdd98a1

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->fill(Landroid/graphics/Canvas;IFFFF)V

    const/4 v0, 0x6

    :goto_0
    const/16 v1, 0x87

    if-ge v0, v1, :cond_0

    int-to-float v6, v0

    add-int/lit8 v1, v0, 0x1

    int-to-float v8, v1

    const v4, -0xc06567

    const/high16 v5, 0x41800000    # 16.0f

    const/high16 v7, 0x43700000    # 240.0f

    move-object v2, p0

    move-object v3, p1

    invoke-direct/range {v2 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->fill(Landroid/graphics/Canvas;IFFFF)V

    add-int/lit8 v0, v0, 0x3

    goto :goto_0

    :cond_0
    return-void
.end method

.method private summary(Landroid/graphics/Canvas;)V
    .locals 3

    .line 271
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->party:Ljava/util/List;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->summary:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    .line 272
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->partySummary:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->summaryPage:I

    invoke-virtual {v1, p1, v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->draw(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;I)V

    .line 273
    return-void
.end method

.method private text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V
    .locals 7

    .line 146
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->nativeFont:[B

    const-string v1, ""

    if-eqz v0, :cond_5

    const/16 v0, 0xc

    if-gt p6, v0, :cond_5

    .line 147
    if-nez p2, :cond_0

    move-object v0, v1

    goto :goto_0

    :cond_0
    move-object v0, p2

    .line 148
    :goto_0
    nop

    .line 149
    const/4 v2, 0x0

    move v3, v2

    :goto_1
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, -0x1

    if-ge v3, v4, :cond_3

    .line 150
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->nativeCharacters:Lorg/json/JSONObject;

    add-int/lit8 v6, v3, 0x1

    invoke-virtual {v0, v3, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    .line 151
    if-ltz v3, :cond_2

    const/16 v4, 0x100

    if-lt v3, v4, :cond_1

    goto :goto_2

    .line 149
    :cond_1
    move v3, v6

    goto :goto_1

    .line 151
    :cond_2
    :goto_2
    move v3, v2

    goto :goto_3

    .line 149
    :cond_3
    const/4 v3, 0x1

    .line 153
    :goto_3
    if-eqz v3, :cond_5

    .line 154
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->paint:Landroid/graphics/Paint;

    invoke-virtual {p2, v5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->paint:Landroid/graphics/Paint;

    invoke-virtual {p2, v2}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 155
    nop

    :goto_4
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p2

    if-ge v2, p2, :cond_4

    .line 156
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->nativeCharacters:Lorg/json/JSONObject;

    add-int/lit8 p6, v2, 0x1

    invoke-virtual {v0, v2, p6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p2

    .line 157
    invoke-direct {p0, p2, p5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->glyph(II)Landroid/graphics/Bitmap;

    move-result-object v1

    const/high16 v2, 0x41600000    # 14.0f

    sub-float v2, p4, v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, p3, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 158
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->nativeWidths:[B

    aget-byte p2, v1, p2

    and-int/lit16 p2, p2, 0xff

    int-to-float p2, p2

    add-float/2addr p3, p2

    .line 155
    move v2, p6

    goto :goto_4

    .line 160
    :cond_4
    return-void

    .line 163
    :cond_5
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->paint:Landroid/graphics/Paint;

    int-to-float p6, p6

    invoke-virtual {p5, p6}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->paint:Landroid/graphics/Paint;

    sget-object p6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p5, p6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 164
    if-nez p2, :cond_6

    move-object p2, v1

    :cond_6
    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, p5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 165
    return-void
.end method

.method private update()V
    .locals 1

    .line 108
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->invalidate()V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->changed:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->changed:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method


# virtual methods
.method public availability(ZZ)V
    .locals 0

    .line 87
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->partyReady:Z

    iput-boolean p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->bagReady:Z

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->update()V

    return-void
.end method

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

    .line 85
    if-nez p1, :cond_0

    return-void

    :cond_0
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->pockets:Ljava/util/List;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->bagReady:Z

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->pocket:I

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->pockets:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_1

    const/4 p1, 0x0

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->pocket:I

    :cond_1
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->itemRow:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->items()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->itemRow:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->update()V

    return-void
.end method

.method public button(I)V
    .locals 10

    .line 427
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->liveShown()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->nativeButtons:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus$NativeButtons;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->nativeButtons:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus$NativeButtons;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->liveKind:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    filled-new-array {p1}, [I

    move-result-object p1

    invoke-interface {v0, v1, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus$NativeButtons;->send(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;[I)V

    return-void

    .line 428
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->nativeButtons:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus$NativeButtons;

    const/4 v1, 0x2

    if-eqz v0, :cond_2

    if-ne p1, v1, :cond_1

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->close()V

    :cond_1
    return-void

    .line 429
    :cond_2
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->mode:Ljava/lang/String;

    const-string v2, "Bag"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->bagReady:Z

    if-eqz v0, :cond_4

    goto :goto_0

    :cond_3
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->partyReady:Z

    if-nez v0, :cond_5

    :cond_4
    return-void

    .line 430
    :cond_5
    :goto_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->message:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const-string v3, ""

    const/4 v4, 0x1

    if-nez v0, :cond_8

    if-eq p1, v4, :cond_6

    if-ne p1, v1, :cond_7

    :cond_6
    iput-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->message:Ljava/lang/String;

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->update()V

    :cond_7
    return-void

    .line 431
    :cond_8
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->tossItem:I

    const/16 v5, 0x20

    const/16 v6, 0x80

    const/16 v7, 0x10

    const/4 v8, -0x1

    const/16 v9, 0x40

    if-lez v0, :cond_11

    .line 432
    if-ne p1, v1, :cond_9

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->cancelToss()V

    goto :goto_5

    .line 433
    :cond_9
    if-eq p1, v9, :cond_e

    if-ne p1, v6, :cond_a

    goto :goto_3

    .line 434
    :cond_a
    if-eq p1, v7, :cond_c

    if-ne p1, v5, :cond_b

    goto :goto_1

    .line 435
    :cond_b
    if-ne p1, v4, :cond_10

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->confirmToss()V

    goto :goto_5

    .line 434
    :cond_c
    :goto_1
    if-ne p1, v7, :cond_d

    const/16 p1, 0xa

    goto :goto_2

    :cond_d
    const/16 p1, -0xa

    :goto_2
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->changeTossQuantity(I)V

    goto :goto_5

    .line 433
    :cond_e
    :goto_3
    if-ne p1, v9, :cond_f

    goto :goto_4

    :cond_f
    move v4, v8

    :goto_4
    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->changeTossQuantity(I)V

    .line 436
    :cond_10
    :goto_5
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->update()V

    return-void

    .line 438
    :cond_11
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->choices:[Ljava/lang/String;

    if-eqz v0, :cond_18

    if-ne p1, v1, :cond_12

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->choices:[Ljava/lang/String;

    iput v8, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->context:I

    goto :goto_8

    .line 439
    :cond_12
    if-eq p1, v9, :cond_14

    if-eq p1, v6, :cond_14

    if-eq p1, v7, :cond_14

    if-ne p1, v5, :cond_13

    goto :goto_6

    .line 442
    :cond_13
    if-ne p1, v4, :cond_17

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->choices:[Ljava/lang/String;

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->contextRow:I

    aget-object p1, p1, v0

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->choose(Ljava/lang/String;)V

    goto :goto_8

    .line 440
    :cond_14
    :goto_6
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->mode:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->contextRow:I

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->choices:[Ljava/lang/String;

    invoke-static {v0, p1, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoBagLayer;->nextContext(II[Ljava/lang/String;)I

    move-result p1

    goto :goto_7

    .line 441
    :cond_15
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->contextRow:I

    if-ne p1, v9, :cond_16

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->choices:[Ljava/lang/String;

    array-length p1, p1

    add-int/lit8 v4, p1, -0x1

    :cond_16
    add-int/2addr v0, v4

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->choices:[Ljava/lang/String;

    array-length p1, p1

    rem-int p1, v0, p1

    :goto_7
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->contextRow:I

    .line 442
    :cond_17
    :goto_8
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->update()V

    return-void

    .line 443
    :cond_18
    if-ne p1, v1, :cond_19

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->back()V

    return-void

    .line 444
    :cond_19
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->mode:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_21

    .line 445
    if-eq p1, v7, :cond_1f

    if-ne p1, v5, :cond_1a

    goto :goto_a

    .line 446
    :cond_1a
    if-eq p1, v9, :cond_1d

    if-ne p1, v6, :cond_1b

    goto :goto_9

    .line 447
    :cond_1b
    if-ne p1, v4, :cond_1c

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->itemRow:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->items()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1c

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->itemRow:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->context:I

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->contextRow:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->items()Ljava/util/List;

    move-result-object p1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->itemRow:I

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->bagChoices(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->choices:[Ljava/lang/String;

    goto/16 :goto_d

    .line 448
    :cond_1c
    if-ne p1, v4, :cond_2a

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->itemRow:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->items()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ne p1, v0, :cond_2a

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->close()V

    return-void

    .line 446
    :cond_1d
    :goto_9
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->items()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->itemRow:I

    if-ne p1, v9, :cond_1e

    move v4, v8

    :cond_1e
    add-int/2addr v1, v4

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->itemRow:I

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->itemRow:I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->itemRow:I

    add-int/lit8 v0, v0, -0x6

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->scroll:I

    goto/16 :goto_d

    .line 445
    :cond_1f
    :goto_a
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->pocket:I

    if-ne p1, v7, :cond_20

    goto :goto_b

    :cond_20
    const/4 v4, 0x7

    :goto_b
    add-int/2addr v0, v4

    rem-int/lit8 v0, v0, 0x8

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->pocket:I

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->scroll:I

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->itemRow:I

    goto/16 :goto_d

    .line 449
    :cond_21
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->summary:I

    if-ltz v0, :cond_24

    .line 450
    if-ne p1, v1, :cond_22

    iput v8, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->summary:I

    goto/16 :goto_d

    .line 451
    :cond_22
    if-ne p1, v7, :cond_23

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->summaryPage:I

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->previous(I)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->summaryPage:I

    goto/16 :goto_d

    .line 452
    :cond_23
    if-ne p1, v5, :cond_2a

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->summaryPage:I

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->next(I)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->summaryPage:I

    goto/16 :goto_d

    .line 454
    :cond_24
    if-eq p1, v9, :cond_28

    if-ne p1, v6, :cond_25

    goto :goto_c

    .line 455
    :cond_25
    if-ne p1, v4, :cond_2a

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->selected:I

    if-ltz p1, :cond_2a

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->selected:I

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->party:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_2a

    .line 456
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->target:I

    if-ltz p1, :cond_26

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->target:I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->selected:I

    if-eq p1, v0, :cond_26

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->party:Ljava/util/List;

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->target:I

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    move-object v2, p1

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->selected:I

    const/4 v5, 0x0

    const-string v1, "switch"

    const/4 v3, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->action(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    iput v8, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->target:I

    goto :goto_d

    .line 457
    :cond_26
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->pendingItem:I

    if-lez p1, :cond_27

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->pendingAction:Ljava/lang/String;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->party:Ljava/util/List;

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->selected:I

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    move-object v6, p1

    check-cast v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    iget v7, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->pendingItem:I

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v4, p0

    invoke-direct/range {v4 .. v9}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->action(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->pendingItem:I

    iput-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->pendingAction:Ljava/lang/String;

    goto :goto_d

    .line 458
    :cond_27
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->selected:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->context:I

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->contextRow:I

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->party:Ljava/util/List;

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->selected:I

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->partyChoices(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->choices:[Ljava/lang/String;

    goto :goto_d

    .line 454
    :cond_28
    :goto_c
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->party:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, v4

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->selected:I

    if-ne p1, v9, :cond_29

    move v4, v8

    :cond_29
    add-int/2addr v1, v4

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->selected:I

    .line 460
    :cond_2a
    :goto_d
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->update()V

    .line 461
    return-void
.end method

.method public live(Landroid/graphics/Bitmap;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;)V
    .locals 1

    .line 99
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->live(Landroid/graphics/Bitmap;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;[I)V

    return-void
.end method

.method public live(Landroid/graphics/Bitmap;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;[I)V
    .locals 1

    .line 89
    if-nez p2, :cond_0

    sget-object p2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->OTHER:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    .line 90
    :cond_0
    if-eqz p1, :cond_3

    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->OTHER:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    if-ne p2, v0, :cond_1

    goto :goto_0

    .line 96
    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->liveFrame:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->liveFrame:Landroid/graphics/Bitmap;

    if-eq v0, p1, :cond_2

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->liveFrame:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 97
    :cond_2
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->liveFrame:Landroid/graphics/Bitmap;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->livePixels:[I

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->liveKind:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->liveFrameAt:J

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->invalidate()V

    .line 98
    return-void

    .line 91
    :cond_3
    :goto_0
    if-eqz p1, :cond_4

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    .line 92
    :cond_4
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->liveFrame:Landroid/graphics/Bitmap;

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->liveFrame:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    .line 93
    :cond_5
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->liveFrame:Landroid/graphics/Bitmap;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->livePixels:[I

    sget-object p1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->OTHER:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->liveKind:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    const-wide/16 p1, 0x0

    iput-wide p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->liveFrameAt:J

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->invalidate()V

    .line 94
    return-void
.end method

.method public liveKind()Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;
    .locals 1

    .line 100
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->liveKind:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    return-object v0
.end method

.method public nativeButtons(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus$NativeButtons;)V
    .locals 0

    .line 79
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->nativeButtons:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus$NativeButtons;

    return-void
.end method

.method public nativeHint(Ljava/lang/String;)V
    .locals 0

    .line 83
    if-nez p1, :cond_0

    const-string p1, "Opening game menu..."

    :cond_0
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->nativeHint:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->invalidate()V

    return-void
.end method

.method public nativeTarget(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus$NativeTarget;)V
    .locals 0

    .line 80
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->nativeTarget:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus$NativeTarget;

    return-void
.end method

.method public onClose(Ljava/lang/Runnable;)V
    .locals 0

    .line 81
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->closeRequested:Ljava/lang/Runnable;

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 573
    const/4 v0, 0x0

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->OTHER:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    invoke-virtual {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->live(Landroid/graphics/Bitmap;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;)V

    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 13

    .line 367
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 368
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->liveShown()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, -0x1

    const/high16 v3, 0x43200000    # 160.0f

    const/high16 v4, 0x43700000    # 240.0f

    const/high16 v5, 0x40000000    # 2.0f

    if-eqz v0, :cond_0

    .line 369
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v4

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->getHeight()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v6, v3

    invoke-static {v0, v6}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 370
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->destination:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->getWidth()I

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v4, v0

    sub-float/2addr v7, v4

    div-float/2addr v7, v5

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->getHeight()I

    move-result v8

    int-to-float v8, v8

    mul-float/2addr v0, v3

    sub-float/2addr v8, v0

    div-float/2addr v8, v5

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->getWidth()I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v3, v4

    div-float/2addr v3, v5

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->getHeight()I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v4, v0

    div-float/2addr v4, v5

    invoke-virtual {v6, v7, v8, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 371
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->liveFrame:Landroid/graphics/Bitmap;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->destination:Landroid/graphics/RectF;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 372
    return-void

    .line 374
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->nativeButtons:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus$NativeButtons;

    if-eqz v0, :cond_1

    .line 375
    new-instance v0, Landroid/graphics/Canvas;

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->frame:Landroid/graphics/Bitmap;

    invoke-direct {v0, v6}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 376
    const/high16 v11, 0x43700000    # 240.0f

    const/high16 v12, 0x43200000    # 160.0f

    const v8, -0xfdf8ef

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v6, p0

    move-object v7, v0

    invoke-direct/range {v6 .. v12}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->fill(Landroid/graphics/Canvas;IFFFF)V

    .line 377
    const/16 v10, 0xd8

    const/16 v11, 0x30

    const/16 v8, 0xc

    const/16 v9, 0x38

    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->box(Landroid/graphics/Canvas;IIII)V

    .line 378
    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->nativeHint:Ljava/lang/String;

    const v11, -0xa9aba6

    const/16 v12, 0xb

    const/high16 v9, 0x41e00000    # 28.0f

    const/high16 v10, 0x42a80000    # 84.0f

    invoke-direct/range {v6 .. v12}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    .line 379
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v4

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->getHeight()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v6, v3

    invoke-static {v0, v6}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 380
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->destination:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->getWidth()I

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v4, v0

    sub-float/2addr v7, v4

    div-float/2addr v7, v5

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->getHeight()I

    move-result v8

    int-to-float v8, v8

    mul-float/2addr v0, v3

    sub-float/2addr v8, v0

    div-float/2addr v8, v5

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->getWidth()I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v3, v4

    div-float/2addr v3, v5

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->getHeight()I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v4, v0

    div-float/2addr v4, v5

    invoke-virtual {v6, v7, v8, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 381
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->frame:Landroid/graphics/Bitmap;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->destination:Landroid/graphics/RectF;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 382
    return-void

    .line 384
    :cond_1
    new-instance v0, Landroid/graphics/Canvas;

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->frame:Landroid/graphics/Bitmap;

    invoke-direct {v0, v6}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 385
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->mode:Ljava/lang/String;

    const-string v7, "Bag"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    iget-boolean v6, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->bagReady:Z

    if-eqz v6, :cond_3

    goto :goto_0

    :cond_2
    iget-boolean v6, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->partyReady:Z

    if-nez v6, :cond_4

    .line 386
    :cond_3
    const/high16 v11, 0x43700000    # 240.0f

    const/high16 v12, 0x43200000    # 160.0f

    const v8, -0xfdf8ef

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v6, p0

    move-object v7, v0

    invoke-direct/range {v6 .. v12}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->fill(Landroid/graphics/Canvas;IFFFF)V

    .line 387
    const/16 v10, 0xd8

    const/16 v11, 0x30

    const/16 v8, 0xc

    const/16 v9, 0x38

    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->box(Landroid/graphics/Canvas;IIII)V

    .line 388
    const v11, -0xa9aba6

    const/16 v12, 0xb

    const-string v8, "Waiting for game RAM..."

    const/high16 v9, 0x41a00000    # 20.0f

    const/high16 v10, 0x42a80000    # 84.0f

    invoke-direct/range {v6 .. v12}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFII)V

    goto :goto_1

    .line 389
    :cond_4
    :goto_0
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->mode:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->bag(Landroid/graphics/Canvas;)V

    goto :goto_1

    .line 390
    :cond_5
    iget v6, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->summary:I

    if-ltz v6, :cond_6

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->summary:I

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->party:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_6

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->summary(Landroid/graphics/Canvas;)V

    goto :goto_1

    .line 391
    :cond_6
    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->party(Landroid/graphics/Canvas;)V

    .line 392
    :goto_1
    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->overlay(Landroid/graphics/Canvas;)V

    .line 393
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v4

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->getHeight()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v6, v3

    invoke-static {v0, v6}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 394
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->destination:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->getWidth()I

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v4, v0

    sub-float/2addr v7, v4

    div-float/2addr v7, v5

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->getHeight()I

    move-result v8

    int-to-float v8, v8

    mul-float/2addr v0, v3

    sub-float/2addr v8, v0

    div-float/2addr v8, v5

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->getWidth()I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v3, v4

    div-float/2addr v3, v5

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->getHeight()I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v4, v0

    div-float/2addr v4, v5

    invoke-virtual {v6, v7, v8, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 395
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->frame:Landroid/graphics/Bitmap;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->destination:Landroid/graphics/RectF;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 396
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 12

    .line 485
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->downX:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->downY:F

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->destination:Landroid/graphics/RectF;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->downX:F

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->downY:F

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    return v0

    .line 486
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v6, 0x1

    if-eq v0, v6, :cond_1

    return v6

    .line 487
    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->destination:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-nez v0, :cond_2

    return v6

    .line 488
    :cond_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->downX:F

    sub-float/2addr v0, v1

    float-to-double v0, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->downY:F

    sub-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v0

    const-wide/high16 v2, 0x4044000000000000L    # 40.0

    cmpl-double v0, v0, v2

    const/high16 v1, 0x43000000    # 128.0f

    const/high16 v2, 0x43700000    # 240.0f

    const/high16 v3, 0x41800000    # 16.0f

    const/high16 v4, 0x42d80000    # 108.0f

    const/high16 v5, 0x43200000    # 160.0f

    const-string v7, "Bag"

    const/4 v8, -0x1

    const/4 v9, 0x0

    if-lez v0, :cond_8

    .line 489
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->liveShown()Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->nativeButtons:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus$NativeButtons;

    if-nez v0, :cond_4

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->summary:I

    if-ltz v0, :cond_4

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->partyReady:Z

    if-eqz v0, :cond_4

    .line 490
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v10, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->downX:F

    sub-float/2addr v0, v10

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v10

    iget v11, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->downY:F

    sub-float/2addr v10, v11

    invoke-static {v10}, Ljava/lang/Math;->abs(F)F

    move-result v10

    cmpl-float v0, v0, v10

    if-lez v0, :cond_4

    .line 491
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->downX:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->summaryPage:I

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->next(I)I

    move-result v0

    goto :goto_0

    .line 492
    :cond_3
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->summaryPage:I

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->previous(I)I

    move-result v0

    :goto_0
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->summaryPage:I

    .line 493
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->update()V

    .line 494
    return v6

    .line 496
    :cond_4
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->liveShown()Z

    move-result v0

    if-nez v0, :cond_7

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->nativeButtons:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus$NativeButtons;

    if-nez v0, :cond_7

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->mode:Ljava/lang/String;

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->bagReady:Z

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->choices:[Ljava/lang/String;

    if-nez v0, :cond_7

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->tossItem:I

    if-nez v0, :cond_7

    .line 497
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->downX:F

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->destination:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->left:F

    sub-float/2addr v0, v7

    mul-float/2addr v0, v2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->destination:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    div-float/2addr v0, v2

    .line 498
    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->downY:F

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->destination:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->top:F

    sub-float/2addr v2, v7

    mul-float/2addr v2, v5

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->destination:Landroid/graphics/RectF;

    invoke-virtual {v7}, Landroid/graphics/RectF;->height()F

    move-result v7

    div-float/2addr v2, v7

    .line 499
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v7

    iget-object v10, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->destination:Landroid/graphics/RectF;

    iget v10, v10, Landroid/graphics/RectF;->top:F

    sub-float/2addr v7, v10

    mul-float/2addr v7, v5

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->destination:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    div-float/2addr v7, v5

    .line 500
    cmpl-float v0, v0, v4

    if-ltz v0, :cond_7

    cmpl-float v0, v2, v3

    if-ltz v0, :cond_7

    cmpg-float v0, v2, v1

    if-gez v0, :cond_7

    .line 501
    sub-float v0, v2, v7

    div-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 502
    if-nez v0, :cond_6

    cmpl-float v0, v2, v7

    if-lez v0, :cond_5

    move v8, v6

    :cond_5
    move v0, v8

    .line 503
    :cond_6
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->items()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x6

    invoke-static {v9, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->scroll:I

    add-int/2addr v2, v0

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v9, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->scroll:I

    .line 504
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->scroll:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->scroll:I

    add-int/lit8 v1, v1, 0x6

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->itemRow:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->itemRow:I

    .line 505
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->update()V

    .line 508
    :cond_7
    return v6

    .line 510
    :cond_8
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget-object v10, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->destination:Landroid/graphics/RectF;

    iget v10, v10, Landroid/graphics/RectF;->left:F

    sub-float/2addr v0, v10

    mul-float/2addr v0, v2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->destination:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    div-float/2addr v0, v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    iget-object v10, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->destination:Landroid/graphics/RectF;

    iget v10, v10, Landroid/graphics/RectF;->top:F

    sub-float/2addr v2, v10

    mul-float/2addr v2, v5

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->destination:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    div-float/2addr v2, v5

    .line 511
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->liveShown()Z

    move-result v5

    if-eqz v5, :cond_d

    .line 512
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->nativeTarget:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus$NativeTarget;

    if-eqz v1, :cond_9

    .line 513
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->liveKind:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->livePixels:[I

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->party:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    invoke-static {v1, v3, v0, v2, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->popupTargetIndex(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;[IFFI)I

    move-result v1

    .line 514
    if-ltz v1, :cond_9

    .line 515
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->nativeTarget:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus$NativeTarget;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->liveKind:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->party:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->livePixels:[I

    invoke-interface {v0, v2, v1, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus$NativeTarget;->select(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;II[I)V

    .line 516
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->performClick()Z

    return v6

    .line 519
    :cond_9
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->liveKind:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    sget-object v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->SUMMARY:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    if-ne v1, v3, :cond_a

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->nativeTarget:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus$NativeTarget;

    if-eqz v1, :cond_a

    .line 520
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->livePixels:[I

    invoke-static {v1, v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->pageTargetIndex([IFF)I

    move-result v1

    .line 521
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->livePixels:[I

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->pageCurrentIndex([I)I

    move-result v3

    .line 522
    if-ltz v1, :cond_a

    if-ltz v3, :cond_a

    if-eq v1, v3, :cond_a

    .line 523
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->nativeTarget:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus$NativeTarget;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->liveKind:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->party:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->livePixels:[I

    invoke-interface {v0, v2, v1, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus$NativeTarget;->select(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;II[I)V

    .line 524
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->performClick()Z

    return v6

    .line 527
    :cond_a
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->nativeTarget:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus$NativeTarget;

    if-eqz v1, :cond_b

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->liveKind:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    sget-object v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->SUMMARY:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    if-eq v1, v3, :cond_b

    .line 528
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->liveKind:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->livePixels:[I

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->party:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    invoke-static {v1, v3, v0, v2, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->targetIndex(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;[IFFI)I

    move-result v1

    .line 529
    if-ltz v1, :cond_b

    .line 530
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->nativeTarget:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus$NativeTarget;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->liveKind:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->party:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->livePixels:[I

    invoke-interface {v0, v2, v1, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus$NativeTarget;->select(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;II[I)V

    .line 531
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->performClick()Z

    return v6

    .line 534
    :cond_b
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->liveKind:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->livePixels:[I

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->party:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    invoke-static {v1, v3, v0, v2, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->buttons(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;[IFFI)[I

    move-result-object v0

    .line 535
    array-length v1, v0

    if-lez v1, :cond_c

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->nativeButtons:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus$NativeButtons;

    if-eqz v1, :cond_c

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->nativeButtons:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus$NativeButtons;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->liveKind:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    invoke-interface {v1, v2, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus$NativeButtons;->send(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;[I)V

    .line 536
    :cond_c
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->performClick()Z

    return v6

    .line 538
    :cond_d
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->nativeButtons:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus$NativeButtons;

    if-eqz v5, :cond_e

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->performClick()Z

    return v6

    .line 539
    :cond_e
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->mode:Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_f

    iget-boolean v5, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->bagReady:Z

    if-eqz v5, :cond_10

    goto :goto_1

    :cond_f
    iget-boolean v5, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->partyReady:Z

    if-nez v5, :cond_11

    :cond_10
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->performClick()Z

    return v6

    .line 540
    :cond_11
    :goto_1
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->message:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    const-string v10, ""

    if-nez v5, :cond_12

    iput-object v10, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->message:Ljava/lang/String;

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->update()V

    return v6

    .line 541
    :cond_12
    iget v5, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->tossItem:I

    if-lez v5, :cond_19

    .line 542
    const/high16 v1, 0x42f80000    # 124.0f

    cmpl-float v1, v2, v1

    const/high16 v3, 0x43660000    # 230.0f

    const/high16 v4, 0x424c0000    # 51.0f

    if-ltz v1, :cond_14

    const/high16 v1, 0x43180000    # 152.0f

    cmpg-float v1, v2, v1

    if-gez v1, :cond_14

    cmpl-float v1, v0, v4

    if-ltz v1, :cond_13

    const/high16 v1, 0x430a0000    # 138.0f

    cmpg-float v1, v0, v1

    if-gez v1, :cond_13

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->confirmToss()V

    goto :goto_2

    :cond_13
    const/high16 v1, 0x430f0000    # 143.0f

    cmpl-float v1, v0, v1

    if-ltz v1, :cond_18

    cmpg-float v0, v0, v3

    if-gez v0, :cond_18

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->cancelToss()V

    goto :goto_2

    .line 543
    :cond_14
    const/high16 v1, 0x42b60000    # 91.0f

    cmpl-float v1, v2, v1

    if-ltz v1, :cond_18

    const/high16 v1, 0x42e80000    # 116.0f

    cmpg-float v1, v2, v1

    if-gez v1, :cond_18

    .line 544
    cmpl-float v1, v0, v4

    const/high16 v2, 0x42940000    # 74.0f

    if-ltz v1, :cond_15

    cmpg-float v1, v0, v2

    if-gez v1, :cond_15

    invoke-direct {p0, v8}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->changeTossQuantity(I)V

    goto :goto_2

    .line 545
    :cond_15
    cmpl-float v1, v0, v2

    if-ltz v1, :cond_16

    const/high16 v1, 0x42d40000    # 106.0f

    cmpg-float v1, v0, v1

    if-gez v1, :cond_16

    const/16 v0, -0xa

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->changeTossQuantity(I)V

    goto :goto_2

    .line 546
    :cond_16
    const/high16 v1, 0x43280000    # 168.0f

    cmpl-float v1, v0, v1

    const/high16 v2, 0x434a0000    # 202.0f

    if-ltz v1, :cond_17

    cmpg-float v1, v0, v2

    if-gez v1, :cond_17

    const/16 v0, 0xa

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->changeTossQuantity(I)V

    goto :goto_2

    .line 547
    :cond_17
    cmpl-float v1, v0, v2

    if-ltz v1, :cond_18

    cmpg-float v0, v0, v3

    if-gez v0, :cond_18

    invoke-direct {p0, v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->changeTossQuantity(I)V

    .line 549
    :cond_18
    :goto_2
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->update()V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->performClick()Z

    return v6

    .line 551
    :cond_19
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->choices:[Ljava/lang/String;

    if-eqz v5, :cond_1d

    .line 552
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->mode:Ljava/lang/String;

    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1a

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->choices:[Ljava/lang/String;

    invoke-static {v0, v2, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoBagLayer;->contextHit(FF[Ljava/lang/String;)I

    move-result v0

    goto :goto_3

    .line 553
    :cond_1a
    const/high16 v1, 0x43120000    # 146.0f

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_1b

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->choices:[Ljava/lang/String;

    array-length v0, v0

    mul-int/lit8 v0, v0, 0x12

    add-int/lit8 v0, v0, 0x8

    rsub-int v0, v0, 0x9f

    int-to-float v0, v0

    cmpl-float v0, v2, v0

    if-ltz v0, :cond_1b

    .line 554
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->choices:[Ljava/lang/String;

    array-length v0, v0

    sub-int/2addr v0, v6

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->choices:[Ljava/lang/String;

    array-length v1, v1

    mul-int/lit8 v1, v1, 0x12

    add-int/lit8 v1, v1, 0x8

    rsub-int v1, v1, 0x9f

    int-to-float v1, v1

    sub-float/2addr v2, v1

    const/high16 v1, 0x40800000    # 4.0f

    sub-float/2addr v2, v1

    float-to-int v1, v2

    div-int/lit8 v1, v1, 0x12

    invoke-static {v9, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    goto :goto_3

    :cond_1b
    move v0, v8

    .line 555
    :goto_3
    if-ltz v0, :cond_1c

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->contextRow:I

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->choices:[Ljava/lang/String;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->contextRow:I

    aget-object v0, v0, v1

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->choose(Ljava/lang/String;)V

    goto :goto_4

    .line 556
    :cond_1c
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->choices:[Ljava/lang/String;

    iput v8, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->context:I

    .line 557
    :goto_4
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->update()V

    return v6

    .line 559
    :cond_1d
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->mode:Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_23

    .line 560
    cmpg-float v5, v0, v4

    const/4 v7, 0x7

    if-gez v5, :cond_1f

    const/high16 v5, 0x41d80000    # 27.0f

    cmpg-float v5, v2, v5

    if-gez v5, :cond_1f

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->pocket:I

    const/high16 v2, 0x425c0000    # 55.0f

    cmpg-float v0, v0, v2

    if-gez v0, :cond_1e

    goto :goto_5

    :cond_1e
    move v7, v6

    :goto_5
    add-int/2addr v1, v7

    rem-int/lit8 v1, v1, 0x8

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->pocket:I

    iput v9, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->scroll:I

    iput v9, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->itemRow:I

    goto/16 :goto_8

    .line 561
    :cond_1f
    const/high16 v5, 0x420c0000    # 35.0f

    cmpl-float v8, v0, v5

    if-ltz v8, :cond_20

    const/high16 v8, 0x42a60000    # 83.0f

    cmpg-float v8, v0, v8

    if-gez v8, :cond_20

    const/high16 v8, 0x41e80000    # 29.0f

    cmpl-float v8, v2, v8

    if-ltz v8, :cond_20

    cmpg-float v5, v2, v5

    if-gez v5, :cond_20

    float-to-int v0, v0

    add-int/lit8 v0, v0, -0x23

    div-int/lit8 v0, v0, 0x6

    invoke-static {v9, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {v7, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->pocket:I

    iput v9, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->scroll:I

    iput v9, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->itemRow:I

    goto/16 :goto_8

    .line 562
    :cond_20
    cmpl-float v0, v0, v4

    if-ltz v0, :cond_2d

    cmpl-float v0, v2, v3

    if-ltz v0, :cond_2d

    cmpg-float v0, v2, v1

    if-gez v0, :cond_2d

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->scroll:I

    float-to-int v1, v2

    add-int/lit8 v1, v1, -0x10

    div-int/lit8 v1, v1, 0x10

    add-int/2addr v0, v1

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->items()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_22

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->itemRow:I

    if-ne v1, v0, :cond_21

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->context:I

    iput v9, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->contextRow:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->items()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->bagChoices(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->choices:[Ljava/lang/String;

    goto/16 :goto_8

    :cond_21
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->itemRow:I

    goto/16 :goto_8

    :cond_22
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->items()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ne v0, v1, :cond_2d

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->close()V

    return v6

    .line 563
    :cond_23
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->summary:I

    const/high16 v3, 0x43390000    # 185.0f

    if-ltz v1, :cond_26

    .line 564
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->summaryPage:I

    invoke-static {v0, v2, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;->pageFromTap(FFI)I

    move-result v1

    .line 565
    iget v4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->summaryPage:I

    if-eq v1, v4, :cond_24

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->summaryPage:I

    goto :goto_6

    .line 566
    :cond_24
    const/high16 v1, 0x42fa0000    # 125.0f

    cmpl-float v1, v2, v1

    if-lez v1, :cond_25

    cmpl-float v0, v0, v3

    if-lez v0, :cond_25

    iput v8, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->summary:I

    .line 567
    :cond_25
    :goto_6
    goto/16 :goto_8

    .line 568
    :cond_26
    const/high16 v1, 0x43070000    # 135.0f

    cmpl-float v1, v2, v1

    if-ltz v1, :cond_28

    cmpl-float v0, v0, v3

    if-ltz v0, :cond_27

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->back()V

    return v6

    :cond_27
    iput v8, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->selected:I

    goto/16 :goto_8

    .line 569
    :cond_28
    const/high16 v1, 0x42be0000    # 95.0f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_29

    move v4, v9

    goto :goto_7

    :cond_29
    float-to-int v0, v2

    add-int/lit8 v0, v0, -0x9

    div-int/lit8 v0, v0, 0x19

    invoke-static {v9, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    add-int/2addr v0, v6

    move v4, v0

    :goto_7
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->party:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v4, v0, :cond_2d

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->target:I

    if-ltz v0, :cond_2a

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->target:I

    if-eq v0, v4, :cond_2a

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->party:Ljava/util/List;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->target:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    const/4 v3, 0x0

    const/4 v5, 0x0

    const-string v1, "switch"

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->action(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    iput v8, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->target:I

    goto :goto_8

    :cond_2a
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->pendingItem:I

    if-lez v0, :cond_2b

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->pendingAction:Ljava/lang/String;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->party:Ljava/util/List;

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->pendingItem:I

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->action(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    iput v9, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->pendingItem:I

    iput-object v10, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->pendingAction:Ljava/lang/String;

    goto :goto_8

    :cond_2b
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->selected:I

    if-ne v0, v4, :cond_2c

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->context:I

    iput v9, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->contextRow:I

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->party:Ljava/util/List;

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->partyChoices(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->choices:[Ljava/lang/String;

    goto :goto_8

    :cond_2c
    iput v4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->selected:I

    .line 570
    :cond_2d
    :goto_8
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->update()V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->performClick()Z

    return v6
.end method

.method public operations(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus$Operations;)V
    .locals 0

    .line 78
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->operations:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus$Operations;

    return-void
.end method

.method public party(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;",
            ">;)V"
        }
    .end annotation

    .line 84
    if-nez p1, :cond_0

    return-void

    :cond_0
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->party:Ljava/util/List;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->partyReady:Z

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->selected:I

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->party:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, -0x1

    if-lt p1, v0, :cond_1

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->selected:I

    :cond_1
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->summary:I

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->party:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_2

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->summary:I

    :cond_2
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->update()V

    return-void
.end method

.method public partyCount()I
    .locals 1

    .line 101
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->party:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public performClick()Z
    .locals 1

    .line 572
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    move-result v0

    return v0
.end method

.method public result(Ljava/lang/String;)V
    .locals 1

    .line 107
    const-string v0, ""

    if-nez p1, :cond_0

    move-object p1, v0

    :cond_0
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->message:Ljava/lang/String;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->rootMode:Ljava/lang/String;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->mode:Ljava/lang/String;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->prompt:Ljava/lang/String;

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->choices:[Ljava/lang/String;

    const/4 p1, -0x1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->context:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->target:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->giveTo:I

    const/4 p1, 0x0

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->pendingItem:I

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->pendingAction:Ljava/lang/String;

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->tossQuantity:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->tossOwned:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->tossItem:I

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->tossName:Ljava/lang/String;

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->update()V

    return-void
.end method

.method public show(Ljava/lang/String;I)V
    .locals 1

    .line 82
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->rootMode:Ljava/lang/String;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->mode:Ljava/lang/String;

    const-string p1, "Opening game menu..."

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->nativeHint:Ljava/lang/String;

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->selected:I

    const/4 p1, -0x1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->summary:I

    const/4 p2, 0x0

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->summaryPage:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->context:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->target:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->giveTo:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->pendingItem:I

    const-string p1, ""

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->pendingAction:Ljava/lang/String;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->choices:[Ljava/lang/String;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->prompt:Ljava/lang/String;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->message:Ljava/lang/String;

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->tossQuantity:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->tossOwned:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->tossItem:I

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->tossName:Ljava/lang/String;

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->scroll:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->itemRow:I

    iput-boolean p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->bagReady:Z

    iput-boolean p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->partyReady:Z

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->update()V

    return-void
.end method

.method public waiting()V
    .locals 1

    .line 86
    const/4 v0, 0x0

    invoke-virtual {p0, v0, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenus;->availability(ZZ)V

    return-void
.end method
