.class public final Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;
.super Landroid/view/View;
.source "UnboundNativeMenus.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus$Operations;
    }
.end annotation


# static fields
.field private static final BASE:Ljava/lang/String; = "games/pokemon_unbound/hud/native/"


# instance fields
.field private final abilities:Lorg/json/JSONObject;

.field private bagAvailable:Z

.field private bagCursor:I

.field private bagDetail:I

.field private bagScroll:I

.field private final changed:Ljava/lang/Runnable;

.field private final characters:Lorg/json/JSONObject;

.field private choosingItem:Z

.field private choosingMove:I

.field private choosingTarget:Z

.field private cursor:I

.field private final data:Lorg/json/JSONObject;

.field private downTime:J

.field private downX:F

.field private downY:F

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

.field private final image:Landroid/graphics/Bitmap;

.field private final items:Lorg/json/JSONObject;

.field private final keypad:[B

.field private lastAction:Ljava/lang/String;

.field private message:Ljava/lang/String;

.field private mode:Ljava/lang/String;

.field private moveCursor:I

.field private moveFrom:I

.field private final moves:Lorg/json/JSONObject;

.field private moving:Z

.field private final normal:[B

.field private final normalWidths:[B

.field private operations:Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus$Operations;

.field private optionRow:I

.field private options:[Ljava/lang/String;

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

.field private partyAvailable:Z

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

.field private ready:Z

.field private resultParty:Z

.field private final screen:Landroid/graphics/RectF;

.field private scroll:I

.field private selected:I

.field private final small:[B

.field private final smallWidths:[B

.field private sortConfirm:Z

.field private sortMenu:Z

.field private sortOrder:I

.field private targetFrom:I

.field private tossMaximum:I

.field private tossName:Ljava/lang/String;

.field private tossQuantity:I

.field private tossRow:I

.field private tossStage:I

.field private touching:Z

.field private unavailable:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 51
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;-><init>(Landroid/content/Context;Ljava/lang/Runnable;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/Runnable;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 42
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 14
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->paint:Landroid/graphics/Paint;

    .line 15
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->screen:Landroid/graphics/RectF;

    .line 16
    const/16 p1, 0xa0

    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v1, 0xf0

    invoke-static {v1, p1, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->image:Landroid/graphics/Bitmap;

    .line 19
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->pictures:Ljava/util/Map;

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->glyphs:Ljava/util/Map;

    .line 21
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->pockets:Ljava/util/List;

    .line 22
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->party:Ljava/util/List;

    .line 23
    const-string p1, "Bag"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->mode:Ljava/lang/String;

    const-string p1, ""

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->message:Ljava/lang/String;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->unavailable:Ljava/lang/String;

    .line 24
    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->selected:I

    .line 26
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->pendingAction:Ljava/lang/String;

    .line 27
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->targetFrom:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moveFrom:I

    .line 31
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->tossName:Ljava/lang/String;

    .line 34
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->lastAction:Ljava/lang/String;

    .line 42
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->changed:Ljava/lang/Runnable;

    .line 43
    new-instance p1, Lorg/json/JSONObject;

    new-instance p2, Ljava/lang/String;

    const-string v0, "native.json"

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->asset(Ljava/lang/String;)[B

    move-result-object v0

    const-string v1, "UTF-8"

    invoke-direct {p2, v0, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {p1, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->data:Lorg/json/JSONObject;

    .line 44
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->data:Lorg/json/JSONObject;

    const-string p2, "characters"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->characters:Lorg/json/JSONObject;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->data:Lorg/json/JSONObject;

    const-string p2, "items"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->items:Lorg/json/JSONObject;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->data:Lorg/json/JSONObject;

    const-string p2, "moves"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moves:Lorg/json/JSONObject;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->data:Lorg/json/JSONObject;

    const-string p2, "abilities"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->abilities:Lorg/json/JSONObject;

    .line 45
    const-string p1, "font_normal.bin"

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->asset(Ljava/lang/String;)[B

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->normal:[B

    const-string p1, "font_small.bin"

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->asset(Ljava/lang/String;)[B

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->small:[B

    const-string p1, "width_normal.bin"

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->asset(Ljava/lang/String;)[B

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->normalWidths:[B

    const-string p1, "width_small.bin"

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->asset(Ljava/lang/String;)[B

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->smallWidths:[B

    const-string p1, "keypad_sheet.bin"

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->asset(Ljava/lang/String;)[B

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->keypad:[B

    .line 46
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->normal:[B

    array-length p1, p1

    const p2, 0x8000

    if-ne p1, p2, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->normalWidths:[B

    array-length p1, p1

    const/16 p2, 0x200

    if-ne p1, p2, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->small:[B

    array-length p1, p1

    const/16 v0, 0x4000

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->smallWidths:[B

    array-length p1, p1

    if-ne p1, p2, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->keypad:[B

    array-length p1, p1

    const/16 p2, 0x800

    if-ne p1, p2, :cond_0

    .line 47
    const-string p1, "bag_background.png"

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->picture(Ljava/lang/String;)Landroid/graphics/Bitmap;

    const-string p1, "window_frame.png"

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->picture(Ljava/lang/String;)Landroid/graphics/Bitmap;

    .line 48
    const-string p1, "Independent Unbound menu with live RAM values"

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 49
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->setFocusable(Z)V

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->paint:Landroid/graphics/Paint;

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->paint:Landroid/graphics/Paint;

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 50
    return-void

    .line 46
    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Original native menu font or button graphics are incomplete"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private adjustScroll()V
    .locals 4

    .line 84
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->bagDetail:I

    if-nez v0, :cond_0

    const/4 v0, 0x7

    goto :goto_0

    :cond_0
    const/4 v0, 0x6

    :goto_0
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->scroll:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->currentItems()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v0

    add-int/lit8 v2, v2, 0x1

    const/4 v3, 0x0

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->scroll:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->scroll:I

    if-ge v1, v2, :cond_1

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->scroll:I

    :cond_1
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->scroll:I

    add-int/2addr v2, v0

    if-lt v1, v2, :cond_2

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    sub-int/2addr v1, v0

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->scroll:I

    :cond_2
    return-void
.end method

.method private advance(IZ)I
    .locals 2

    .line 202
    const/16 v0, 0x200

    if-lt p1, v0, :cond_0

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->data:Lorg/json/JSONObject;

    const-string v1, "keypadIcons"

    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p2

    sub-int/2addr p1, v0

    invoke-virtual {p2, p1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p1

    const-string p2, "width"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    goto :goto_1

    :cond_0
    if-eqz p2, :cond_1

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->smallWidths:[B

    goto :goto_0

    :cond_1
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->normalWidths:[B

    :goto_0
    aget-byte p1, p2, p1

    and-int/lit16 p1, p1, 0xff

    :goto_1
    return p1
.end method

.method private asset(Ljava/lang/String;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 53
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "games/pokemon_unbound/hud/native/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonBundleInput;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    .line 54
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x2000

    new-array v1, v1, [B

    :goto_0
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 55
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 54
    :cond_1
    return-object v0

    .line 53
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
    .locals 20

    .line 221
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->bagDetail:I

    if-eqz v0, :cond_0

    invoke-direct/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->detailBag(Landroid/graphics/Canvas;)V

    return-void

    .line 222
    :cond_0
    const-string v0, "bag_background.png"

    const/4 v9, 0x0

    invoke-direct {v7, v8, v0, v9, v9}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "bag_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x2

    const/4 v10, 0x3

    const/4 v11, 0x1

    filled-new-array {v1, v10, v11}, [I

    move-result-object v2

    iget v3, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->pocket:I

    aget v2, v2, v3

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v12, ".png"

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0x24

    const/16 v13, 0x8

    invoke-direct {v7, v8, v0, v13, v2}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 223
    const-string v0, "Key Items"

    const-string v2, "Pok\u00e9 Balls"

    const-string v3, "Items"

    filled-new-array {v3, v0, v2}, [Ljava/lang/String;

    move-result-object v0

    iget v2, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->pocket:I

    aget-object v2, v0, v2

    invoke-direct {v7, v2, v9}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->width(Ljava/lang/String;Z)I

    move-result v0

    div-int/2addr v0, v1

    rsub-int/lit8 v3, v0, 0x2c

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/16 v4, 0x9

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    .line 224
    const/16 v0, 0x41

    const/16 v1, 0x40

    const-string v2, "bag_arrow.png"

    invoke-direct {v7, v8, v2, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 225
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->currentItems()Ljava/util/List;

    move-result-object v14

    .line 226
    move v15, v9

    :goto_0
    const/4 v0, 0x7

    if-ge v15, v0, :cond_8

    .line 227
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->scroll:I

    add-int v6, v0, v15

    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v0

    if-le v6, v0, :cond_1

    goto/16 :goto_5

    :cond_1
    mul-int/lit8 v0, v15, 0x10

    add-int/lit8 v5, v0, 0xa

    .line 228
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    if-ne v6, v0, :cond_2

    const/16 v16, 0x0

    const/16 v17, 0x0

    const-string v2, "\u25b6"

    const/16 v3, 0x59

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v4, v5

    move/from16 v18, v5

    move/from16 v5, v16

    move v9, v6

    move/from16 v6, v17

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    goto :goto_1

    :cond_2
    move/from16 v18, v5

    move v9, v6

    .line 229
    :goto_1
    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v0

    if-ne v9, v0, :cond_3

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v2, "Cancel"

    const/16 v3, 0x61

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v4, v18

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    goto/16 :goto_4

    .line 230
    :cond_3
    invoke-interface {v14, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->items:Lorg/json/JSONObject;

    iget v1, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_4

    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->name:Ljava/lang/String;

    goto :goto_2

    :cond_4
    const-string v1, "name"

    iget-object v2, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->name:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_2
    move-object v2, v0

    .line 231
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v6

    const/16 v0, 0xc6

    move/from16 v5, v18

    add-int/lit8 v1, v5, 0x10

    const/16 v3, 0x61

    invoke-virtual {v8, v3, v5, v0, v1}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->pocket:I

    if-ne v0, v11, :cond_6

    iget v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    const/16 v1, 0x16c

    if-eq v0, v1, :cond_5

    iget v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    const/16 v1, 0x16d

    if-ne v0, v1, :cond_6

    :cond_5
    move/from16 v17, v10

    goto :goto_3

    :cond_6
    const/16 v17, 0x0

    :goto_3
    const/16 v18, 0x0

    const/16 v3, 0x61

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v4, v5

    move/from16 v19, v5

    move/from16 v5, v17

    move v10, v6

    move/from16 v6, v18

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    invoke-virtual {v8, v10}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 232
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->pocket:I

    if-eq v0, v11, :cond_7

    const/4 v5, 0x0

    const/4 v6, 0x1

    const-string v2, "\u00d7"

    const/16 v3, 0xc6

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v4, v19

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    iget v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->quantity:I

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0xdd

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->right(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    .line 226
    :cond_7
    :goto_4
    add-int/lit8 v15, v15, 0x1

    const/4 v9, 0x0

    const/4 v10, 0x3

    goto/16 :goto_0

    .line 234
    :cond_8
    :goto_5
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_b

    .line 235
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    invoke-interface {v14, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->items:Lorg/json/JSONObject;

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 236
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "items/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0x7c

    invoke-direct {v7, v8, v0, v13, v2}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 237
    if-eqz v1, :cond_a

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->options:[Ljava/lang/String;

    if-nez v0, :cond_a

    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->tossStage:I

    if-nez v0, :cond_a

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->message:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v9

    const/16 v0, 0xe8

    const/16 v2, 0xa0

    const/16 v3, 0x28

    const/16 v4, 0x70

    invoke-virtual {v8, v3, v4, v0, v2}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    const-string v0, "description"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\n"

    const/4 v2, -0x1

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x0

    :goto_6
    array-length v0, v10

    if-ge v11, v0, :cond_9

    aget-object v2, v10, v11

    mul-int/lit8 v0, v11, 0xe

    add-int/lit8 v4, v0, 0x73

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v3, 0x28

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    add-int/lit8 v11, v11, 0x1

    goto :goto_6

    :cond_9
    invoke-virtual {v8, v9}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 238
    :cond_a
    goto :goto_7

    :cond_b
    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v2, "Close the Bag."

    const/16 v3, 0x28

    const/16 v4, 0x73

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    .line 239
    :goto_7
    return-void
.end method

.method private bagMessage(Landroid/graphics/Canvas;IIIILjava/lang/String;)V
    .locals 14

    .line 378
    move-object v7, p0

    move/from16 v0, p2

    move/from16 v1, p3

    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->paint:Landroid/graphics/Paint;

    const/16 v3, 0xd5

    const/16 v4, 0xcd

    invoke-static {v3, v3, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float v9, v0

    int-to-float v10, v1

    add-int v2, v0, p4

    int-to-float v11, v2

    add-int v3, v1, p5

    int-to-float v12, v3

    iget-object v13, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->paint:Landroid/graphics/Paint;

    move-object v8, p1

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    iget-object v4, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->paint:Landroid/graphics/Paint;

    const/16 v5, 0xff

    const/16 v6, 0xfb

    invoke-static {v5, v6, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    add-int/lit8 v4, v0, 0x1

    int-to-float v9, v4

    add-int/lit8 v4, v1, 0x1

    int-to-float v10, v4

    add-int/lit8 v2, v2, -0x1

    int-to-float v11, v2

    add-int/lit8 v3, v3, -0x1

    int-to-float v12, v3

    iget-object v13, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v3, v0, 0x4

    add-int/lit8 v4, v1, 0x8

    const/4 v5, 0x2

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object/from16 v2, p6

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    return-void
.end method

.method private code(Ljava/lang/String;)I
    .locals 2

    .line 201
    const-string v0, "<KEY"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, ">"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x4

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    if-ltz v0, :cond_0

    const/16 v1, 0xd

    if-ge v0, v1, :cond_0

    add-int/lit16 v0, v0, 0x200

    return v0

    :catch_0
    move-exception v0

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->characters:Lorg/json/JSONObject;

    const/16 v1, 0xac

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    const/16 v0, 0x1ff

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    return p1
.end method

.method private static color(Lorg/json/JSONArray;II)I
    .locals 2

    .line 179
    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1}, Lorg/json/JSONArray;->optJSONArray(I)Lorg/json/JSONArray;

    move-result-object p0

    :goto_0
    if-nez p0, :cond_1

    goto :goto_1

    :cond_1
    const/4 p1, 0x3

    const/16 p2, 0xff

    invoke-virtual {p0, p1, p2}, Lorg/json/JSONArray;->optInt(II)I

    move-result p1

    const/4 p2, 0x0

    invoke-virtual {p0, p2}, Lorg/json/JSONArray;->optInt(I)I

    move-result p2

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lorg/json/JSONArray;->optInt(I)I

    move-result v0

    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optInt(I)I

    move-result p0

    invoke-static {p1, p2, v0, p0}, Landroid/graphics/Color;->argb(IIII)I

    move-result p2

    :goto_1
    return p2
.end method

.method private command(Ljava/lang/String;)V
    .locals 9

    .line 157
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    .line 158
    const-string v0, "SUMMARY"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->selected:I

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->page:I

    return-void

    .line 159
    :cond_0
    const-string v0, "QUIT"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    const-string v0, "CANCEL"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_5

    .line 160
    :cond_1
    const-string v0, "SWITCH"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->targetFrom:I

    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->choosingTarget:Z

    return-void

    .line 161
    :cond_2
    const-string v0, "ITEM"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->targetFrom:I

    const-string p1, "Take"

    const-string v0, "Cancel"

    const-string v2, "Give"

    filled-new-array {v2, p1, v0}, [Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->options:[Ljava/lang/String;

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->optionRow:I

    return-void

    .line 162
    :cond_3
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->mode:Ljava/lang/String;

    const-string v3, "Bag"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v4, "GIVE"

    if-nez v0, :cond_6

    .line 163
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->choosingItem:Z

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->scroll:I

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->pocket:I

    goto :goto_0

    .line 164
    :cond_4
    const-string v0, "TAKE"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->party:Ljava/util/List;

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->targetFrom:I

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    move-object v2, p1

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const-string v1, "take"

    const/4 v3, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    .line 165
    :cond_5
    :goto_0
    return-void

    .line 167
    :cond_6
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->mode:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->currentItems()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v0, v3, :cond_e

    .line 168
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->currentItems()Ljava/util/List;

    move-result-object v0

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    .line 169
    const-string v3, "USE"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const/4 v6, 0x2

    if-eqz v5, :cond_9

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    const/16 v7, 0x16c

    const/16 v8, 0x16d

    if-eq v5, v7, :cond_7

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    if-ne v5, v8, :cond_9

    :cond_7
    iget p1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    if-ne p1, v8, :cond_8

    goto :goto_1

    :cond_8
    move v2, v6

    :goto_1
    iput v2, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->bagDetail:I

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->scroll:I

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    return-void

    .line 170
    :cond_9
    iget v5, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    iput v5, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->pendingItem:I

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->pendingAction:Ljava/lang/String;

    .line 171
    iget v5, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    iput v5, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->bagCursor:I

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->scroll:I

    iput v5, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->bagScroll:I

    .line 172
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_a

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->bagDetail:I

    if-ne v5, v6, :cond_a

    const-string p1, "teach"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->pendingAction:Ljava/lang/String;

    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->choosingTarget:Z

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    goto :goto_3

    .line 173
    :cond_a
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_d

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    const/16 v4, 0x53

    if-eq v3, v4, :cond_b

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    const/16 v4, 0x54

    if-eq v3, v4, :cond_b

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    const/16 v4, 0x56

    if-eq v3, v4, :cond_b

    goto :goto_2

    .line 174
    :cond_b
    const-string v1, "TOSS"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_c

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->tossStage:I

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->tossQuantity:I

    iget p1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->quantity:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->tossMaximum:I

    iget-object p1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->name:Ljava/lang/String;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->tossName:Ljava/lang/String;

    goto :goto_3

    .line 175
    :cond_c
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->pendingAction:Ljava/lang/String;

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    goto :goto_3

    .line 173
    :cond_d
    :goto_2
    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->choosingTarget:Z

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    .line 176
    :goto_3
    goto :goto_4

    :cond_e
    const-string p1, "This action is not available in the current game state."

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->result(Ljava/lang/String;)V

    .line 177
    :goto_4
    return-void

    .line 159
    :cond_f
    :goto_5
    return-void
.end method

.method private compatible(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;Lorg/json/JSONObject;)Z
    .locals 4

    .line 241
    iget-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    const/4 v1, 0x0

    if-nez v0, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "tmNumber"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p2

    const/4 v0, 0x1

    sub-int/2addr p2, v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->data:Lorg/json/JSONObject;

    const-string v3, "tmCompatibility"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    if-ltz p2, :cond_1

    const/16 v2, 0x80

    if-ge p2, v2, :cond_1

    if-eqz p1, :cond_1

    div-int/lit8 v2, p2, 0x8

    invoke-virtual {p1, v2}, Lorg/json/JSONArray;->optInt(I)I

    move-result p1

    rem-int/lit8 p2, p2, 0x8

    shl-int p2, v0, p2

    and-int/2addr p1, p2

    if-eqz p1, :cond_1

    move v1, v0

    :cond_1
    :goto_0
    return v1
.end method

.method private currentItems()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;",
            ">;"
        }
    .end annotation

    .line 83
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->currentPocket()Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;->items:Ljava/util/List;

    :goto_0
    return-object v0
.end method

.method private currentPocket()Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;
    .locals 4

    .line 79
    const-string v0, "Key Items"

    const-string v1, "Pok\u00e9 Balls"

    const-string v2, "Items"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->bagDetail:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    const-string v0, "Berries"

    goto :goto_0

    :cond_0
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->bagDetail:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    const-string v0, "TM / HM"

    goto :goto_0

    :cond_1
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->pocket:I

    aget-object v0, v0, v1

    .line 80
    :goto_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->pockets:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;->name:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    return-object v2

    .line 81
    :cond_3
    const/4 v0, 0x0

    return-object v0
.end method

.method private detailBag(Landroid/graphics/Canvas;)V
    .locals 21

    .line 244
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->bagDetail:I

    const/4 v9, 0x1

    const/4 v10, 0x0

    const/4 v11, 0x2

    if-ne v0, v11, :cond_0

    move v12, v9

    goto :goto_0

    :cond_0
    move v12, v10

    :goto_0
    if-eqz v12, :cond_1

    const-string v0, "tm_background.png"

    goto :goto_1

    :cond_1
    const-string v0, "berry_background.png"

    :goto_1
    invoke-direct {v7, v8, v0, v10, v10}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 245
    if-eqz v12, :cond_2

    const-string v0, "TM Case"

    goto :goto_2

    :cond_2
    const-string v0, "Berry Pouch"

    :goto_2
    move-object v2, v0

    const/16 v13, 0x2c

    if-eqz v12, :cond_3

    const/16 v0, 0x37

    goto :goto_3

    :cond_3
    move v0, v13

    :goto_3
    invoke-direct {v7, v2, v10}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->width(Ljava/lang/String;Z)I

    move-result v1

    div-int/2addr v1, v11

    sub-int v3, v0, v1

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/16 v4, 0x9

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    .line 246
    const/16 v14, 0x8

    if-eqz v12, :cond_4

    move v0, v10

    :goto_4
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->party:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_5

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "tm_icons/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->party:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "-0.png"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    rem-int/lit8 v2, v0, 0x3

    mul-int/lit8 v2, v2, 0x23

    add-int/2addr v2, v9

    div-int/lit8 v3, v0, 0x3

    mul-int/lit8 v3, v3, 0x24

    add-int/lit8 v3, v3, 0x1b

    invoke-direct {v7, v8, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    :cond_4
    const-string v0, "berry_pouch.png"

    invoke-direct {v7, v8, v0, v14, v13}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 247
    :cond_5
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->currentItems()Ljava/util/List;

    move-result-object v9

    if-eqz v12, :cond_6

    const/16 v0, 0x70

    goto :goto_5

    :cond_6
    const/16 v0, 0x59

    :goto_5
    move v13, v0

    if-eqz v12, :cond_7

    const/16 v0, 0x78

    move v6, v0

    goto :goto_6

    :cond_7
    const/16 v6, 0x61

    .line 248
    :goto_6
    move v5, v10

    :goto_7
    const/4 v0, 0x6

    const-string v4, "move"

    if-ge v5, v0, :cond_10

    .line 249
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->scroll:I

    add-int v3, v0, v5

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v0

    if-le v3, v0, :cond_8

    move-object v15, v4

    goto/16 :goto_e

    :cond_8
    mul-int/lit8 v0, v5, 0x10

    add-int/lit8 v2, v0, 0xa

    .line 250
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    if-ne v3, v0, :cond_9

    const/16 v16, 0x0

    const/16 v17, 0x0

    const-string v18, "\u25b6"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v19, v2

    move-object/from16 v2, v18

    move v10, v3

    move v3, v13

    move-object v15, v4

    move/from16 v4, v19

    move/from16 v20, v5

    move/from16 v5, v16

    move/from16 v16, v6

    move/from16 v6, v17

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    goto :goto_8

    :cond_9
    move/from16 v19, v2

    move v10, v3

    move-object v15, v4

    move/from16 v20, v5

    move/from16 v16, v6

    .line 251
    :goto_8
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v0

    if-ne v10, v0, :cond_a

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v2, "Close"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v3, v16

    move/from16 v4, v19

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    move/from16 v19, v16

    goto/16 :goto_d

    .line 252
    :cond_a
    invoke-interface {v9, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->items:Lorg/json/JSONObject;

    iget v1, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "name"

    if-nez v0, :cond_b

    iget-object v2, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->name:Ljava/lang/String;

    goto :goto_9

    :cond_b
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 253
    :goto_9
    if-eqz v12, :cond_d

    if-eqz v0, :cond_d

    iget-object v3, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moves:Lorg/json/JSONObject;

    invoke-virtual {v0, v15}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-nez v0, :cond_c

    const-string v0, "?"

    goto :goto_a

    :cond_c
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_a
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_b

    .line 254
    :cond_d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget v3, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    add-int/lit16 v3, v3, -0x84

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "%02d "

    invoke-static {v1, v4, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 255
    :goto_b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "<NO>"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 256
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v15

    if-eqz v12, :cond_e

    const/16 v0, 0xf0

    goto :goto_c

    :cond_e
    const/16 v0, 0xc6

    :goto_c
    move/from16 v6, v19

    add-int/lit8 v1, v6, 0x10

    move/from16 v5, v16

    invoke-virtual {v8, v5, v6, v0, v1}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    const/16 v16, 0x0

    const/16 v17, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v5

    move v4, v6

    move/from16 v19, v5

    move/from16 v5, v16

    move/from16 v16, v6

    move/from16 v6, v17

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    invoke-virtual {v8, v15}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 257
    if-nez v12, :cond_f

    const/4 v5, 0x0

    const/4 v6, 0x1

    const-string v2, "\u00d7"

    const/16 v3, 0xc6

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v4, v16

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    iget v0, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->quantity:I

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0xdd

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->right(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    .line 248
    :cond_f
    :goto_d
    add-int/lit8 v5, v20, 0x1

    move/from16 v6, v19

    const/4 v10, 0x0

    goto/16 :goto_7

    :cond_10
    move-object v15, v4

    .line 259
    :goto_e
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_16

    .line 260
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    invoke-interface {v9, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->items:Lorg/json/JSONObject;

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 261
    const/16 v2, 0x83

    const-string v3, ".png"

    if-nez v12, :cond_11

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "items/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v7, v8, v0, v14, v2}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 262
    :cond_11
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->options:[Ljava/lang/String;

    if-nez v0, :cond_16

    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->tossStage:I

    if-nez v0, :cond_16

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->message:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_16

    if-eqz v1, :cond_16

    .line 263
    const-string v0, "description"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 264
    if-eqz v12, :cond_15

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moves:Lorg/json/JSONObject;

    invoke-virtual {v1, v15}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v10

    if-eqz v10, :cond_14

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "types/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "type"

    invoke-virtual {v10, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xb

    const/16 v2, 0x68

    invoke-direct {v7, v8, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "category_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "category"

    invoke-virtual {v10, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x39

    invoke-direct {v7, v8, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    const-string v0, "power"

    invoke-virtual {v10, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    const-string v11, "---"

    if-nez v1, :cond_12

    move-object v2, v11

    goto :goto_f

    :cond_12
    invoke-virtual {v10, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    move-object v2, v0

    :goto_f
    const/4 v5, 0x2

    const/4 v6, 0x0

    const/16 v3, 0x51

    const/16 v4, 0x74

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->right(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    const-string v0, "accuracy"

    invoke-virtual {v10, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_13

    move-object v2, v11

    goto :goto_10

    :cond_13
    invoke-virtual {v10, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    move-object v2, v0

    :goto_10
    const/4 v5, 0x2

    const/4 v6, 0x0

    const/16 v3, 0x51

    const/16 v4, 0x80

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->right(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    const-string v0, "pp"

    invoke-virtual {v10, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x8c

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->right(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    :cond_14
    const/4 v5, 0x2

    const/4 v6, 0x1

    const-string v2, "POWER"

    const/16 v3, 0xe

    const/16 v4, 0x75

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    const-string v2, "ACCURACY"

    const/16 v3, 0x9

    const/16 v4, 0x81

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    const-string v2, "PP"

    const/16 v3, 0x19

    const/16 v4, 0x8d

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    const/16 v2, 0x66

    move v10, v2

    const/16 v15, 0x61

    goto :goto_11

    :cond_15
    const/16 v15, 0x28

    move v10, v2

    .line 265
    :goto_11
    const-string v0, "\n"

    const/4 v1, -0x1

    invoke-virtual {v9, v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v9

    const/4 v11, 0x0

    :goto_12
    array-length v0, v9

    if-ge v11, v0, :cond_16

    aget-object v2, v9, v11

    mul-int/lit8 v0, v11, 0xe

    add-int v4, v10, v0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v15

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    add-int/lit8 v11, v11, 0x1

    goto :goto_12

    .line 268
    :cond_16
    return-void
.end method

.method private draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V
    .locals 1

    .line 62
    invoke-direct {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->picture(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p2

    if-eqz p2, :cond_0

    int-to-float p3, p3

    int-to-float p4, p4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    :cond_0
    return-void
.end method

.method private frame(Landroid/graphics/Canvas;IIII)V
    .locals 7

    .line 214
    const-string v6, "window_frame.png"

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->frame(Landroid/graphics/Canvas;IIIILjava/lang/String;)V

    .line 215
    return-void
.end method

.method private frame(Landroid/graphics/Canvas;IIIILjava/lang/String;)V
    .locals 9

    .line 217
    invoke-direct {p0, p6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->picture(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p6

    if-nez p6, :cond_0

    return-void

    .line 218
    :cond_0
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v1, p5, :cond_6

    move v2, v0

    :goto_1
    if-ge v2, p4, :cond_5

    const/16 v3, 0x10

    const/16 v4, 0x8

    if-nez v2, :cond_1

    move v5, v0

    goto :goto_2

    :cond_1
    add-int/lit8 v5, v2, 0x8

    if-lt v5, p4, :cond_2

    move v5, v3

    goto :goto_2

    :cond_2
    move v5, v4

    :goto_2
    if-nez v1, :cond_3

    move v3, v0

    goto :goto_3

    :cond_3
    add-int/lit8 v6, v1, 0x8

    if-lt v6, p5, :cond_4

    goto :goto_3

    :cond_4
    move v3, v4

    :goto_3
    new-instance v4, Landroid/graphics/Rect;

    add-int/lit8 v6, v5, 0x8

    add-int/lit8 v7, v3, 0x8

    invoke-direct {v4, v5, v3, v6, v7}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v3, Landroid/graphics/Rect;

    add-int v5, p2, v2

    add-int v6, p3, v1

    add-int/lit8 v7, v5, 0x8

    add-int/lit8 v8, v6, 0x8

    invoke-direct {v3, v5, v6, v7, v8}, Landroid/graphics/Rect;-><init>(IIII)V

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p6, v4, v3, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    add-int/lit8 v2, v2, 0x8

    goto :goto_1

    :cond_5
    add-int/lit8 v1, v1, 0x8

    goto :goto_0

    .line 219
    :cond_6
    return-void
.end method

.method private glyph(IZI)Landroid/graphics/Bitmap;
    .locals 20

    .line 192
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ":"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->glyphs:Ljava/util/Map;

    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/Bitmap;

    if-eqz v5, :cond_0

    return-object v5

    .line 193
    :cond_0
    const/4 v5, 0x3

    const/16 v6, 0x20

    const/16 v7, 0x200

    const/4 v9, 0x2

    const/16 v10, 0x10

    if-lt v1, v7, :cond_5

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->data:Lorg/json/JSONObject;

    const-string v11, "keypadIcons"

    invoke-virtual {v2, v11}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    sub-int/2addr v1, v7

    invoke-virtual {v2, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "tile"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    const-string v7, "width"

    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v7

    const-string v11, "height"

    invoke-virtual {v1, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    mul-int v11, v7, v1

    new-array v11, v11, [I

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->style(I)[I

    move-result-object v3

    .line 194
    const/4 v12, 0x0

    :goto_0
    if-ge v12, v1, :cond_4

    const/4 v13, 0x0

    :goto_1
    if-ge v13, v7, :cond_3

    div-int/lit8 v14, v12, 0x8

    mul-int/2addr v14, v10

    add-int/2addr v14, v2

    div-int/lit8 v15, v13, 0x8

    add-int/2addr v14, v15

    mul-int/2addr v14, v6

    and-int/lit8 v15, v12, 0x7

    const/4 v6, 0x4

    mul-int/2addr v15, v6

    add-int/2addr v14, v15

    and-int/lit8 v15, v13, 0x7

    div-int/2addr v15, v9

    add-int/2addr v14, v15

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->keypad:[B

    aget-byte v14, v15, v14

    and-int/lit8 v15, v13, 0x1

    mul-int/2addr v15, v6

    shr-int/2addr v14, v15

    and-int/lit8 v14, v14, 0xf

    if-ge v14, v5, :cond_1

    mul-int v6, v12, v7

    add-int/2addr v6, v13

    aget v14, v3, v14

    aput v14, v11, v6

    goto :goto_2

    :cond_1
    if-ne v14, v6, :cond_2

    mul-int v6, v12, v7

    add-int/2addr v6, v13

    aget v14, v3, v9

    aput v14, v11, v6

    :cond_2
    :goto_2
    add-int/lit8 v13, v13, 0x1

    const/16 v6, 0x20

    goto :goto_1

    :cond_3
    add-int/lit8 v12, v12, 0x1

    const/16 v6, 0x20

    goto :goto_0

    .line 195
    :cond_4
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v11, v7, v1, v2}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->glyphs:Ljava/util/Map;

    invoke-interface {v2, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v1

    .line 197
    :cond_5
    if-eqz v2, :cond_6

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->small:[B

    goto :goto_3

    :cond_6
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->normal:[B

    :goto_3
    if-eqz v2, :cond_7

    const/16 v16, 0x20

    goto :goto_4

    :cond_7
    const/16 v7, 0x40

    move/from16 v16, v7

    :goto_4
    const/16 v7, 0x8

    if-eqz v2, :cond_8

    move v11, v7

    goto :goto_5

    :cond_8
    move v11, v10

    :goto_5
    if-eqz v2, :cond_9

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->smallWidths:[B

    goto :goto_6

    :cond_9
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->normalWidths:[B

    :goto_6
    aget-byte v12, v12, v1

    and-int/lit16 v12, v12, 0xff

    invoke-static {v11, v12}, Ljava/lang/Math;->min(II)I

    move-result v11

    if-eqz v2, :cond_a

    const/16 v12, 0xd

    goto :goto_7

    :cond_a
    const/16 v12, 0xe

    :goto_7
    const/16 v13, 0x100

    new-array v13, v13, [I

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->style(I)[I

    move-result-object v3

    .line 198
    const/4 v14, 0x0

    :goto_8
    if-ge v14, v12, :cond_d

    const/4 v15, 0x0

    :goto_9
    if-ge v15, v11, :cond_c

    div-int/lit8 v17, v14, 0x8

    const/16 v18, 0x1

    if-eqz v2, :cond_b

    move/from16 v19, v18

    goto :goto_a

    :cond_b
    move/from16 v19, v9

    :goto_a
    mul-int v17, v17, v19

    div-int/lit8 v19, v15, 0x8

    add-int v17, v17, v19

    mul-int v19, v1, v16

    mul-int/lit8 v17, v17, 0x10

    add-int v19, v19, v17

    and-int/lit8 v17, v14, 0x7

    mul-int/lit8 v17, v17, 0x2

    add-int v19, v19, v17

    aget-byte v8, v6, v19

    and-int/lit16 v8, v8, 0xff

    add-int/lit8 v19, v19, 0x1

    aget-byte v10, v6, v19

    and-int/lit16 v10, v10, 0xff

    shl-int/2addr v10, v7

    or-int/2addr v8, v10

    mul-int/lit8 v10, v14, 0x10

    add-int/2addr v10, v15

    and-int/lit8 v19, v15, 0x7

    rsub-int/lit8 v19, v19, 0x7

    mul-int/lit8 v19, v19, 0x2

    shr-int v8, v8, v19

    and-int/2addr v8, v5

    aget v8, v3, v8

    aput v8, v13, v10

    add-int/lit8 v15, v15, 0x1

    const/16 v10, 0x10

    goto :goto_9

    :cond_c
    add-int/lit8 v14, v14, 0x1

    const/16 v10, 0x10

    goto :goto_8

    .line 199
    :cond_d
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v2, 0x10

    invoke-static {v13, v2, v2, v1}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->glyphs:Ljava/util/Map;

    invoke-interface {v2, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v1
.end method

.method private hp(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;IIII)V
    .locals 19

    .line 285
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move/from16 v2, p3

    move/from16 v3, p4

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    if-gtz v4, :cond_0

    return-void

    :cond_0
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->data:Lorg/json/JSONObject;

    const-string v5, "healthColors"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    iget v5, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    mul-int/lit8 v5, v5, 0x5

    iget v6, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    const/4 v7, 0x2

    const/4 v8, 0x0

    const/4 v9, 0x1

    if-gt v5, v6, :cond_1

    goto :goto_0

    :cond_1
    iget v5, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    mul-int/2addr v5, v7

    iget v6, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    if-gt v5, v6, :cond_2

    move v7, v9

    goto :goto_0

    :cond_2
    move v7, v8

    :goto_0
    if-nez v4, :cond_3

    const/4 v4, 0x0

    goto :goto_1

    :cond_3
    invoke-virtual {v4, v7}, Lorg/json/JSONArray;->optJSONArray(I)Lorg/json/JSONArray;

    move-result-object v4

    :goto_1
    const/16 v5, 0xff

    const/16 v6, 0x62

    invoke-static {v6, v5, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    invoke-static {v4, v8, v5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->color(Lorg/json/JSONArray;II)I

    move-result v5

    const/16 v6, 0x18

    const/16 v7, 0xc5

    const/16 v10, 0x20

    invoke-static {v6, v7, v10}, Landroid/graphics/Color;->rgb(III)I

    move-result v6

    invoke-static {v4, v9, v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->color(Lorg/json/JSONArray;II)I

    move-result v4

    .line 286
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->paint:Landroid/graphics/Paint;

    const/16 v7, 0x73

    invoke-static {v7, v7, v7}, Landroid/graphics/Color;->rgb(III)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float v6, v2

    int-to-float v7, v3

    add-int v11, v2, p5

    int-to-float v15, v11

    add-int v11, v3, p6

    int-to-float v14, v11

    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->paint:Landroid/graphics/Paint;

    move-object/from16 v11, p1

    move v12, v6

    move-object/from16 v16, v13

    move v13, v7

    move/from16 v17, v14

    move v14, v15

    move/from16 v18, v15

    move/from16 v15, v17

    invoke-virtual/range {v11 .. v16}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->paint:Landroid/graphics/Paint;

    invoke-static {v10, v10, v10}, Landroid/graphics/Color;->rgb(III)I

    move-result v10

    invoke-virtual {v11, v10}, Landroid/graphics/Paint;->setColor(I)V

    add-int/2addr v3, v9

    int-to-float v3, v3

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->paint:Landroid/graphics/Paint;

    move-object/from16 v11, p1

    move/from16 v14, v18

    move v15, v3

    move-object/from16 v16, v10

    invoke-virtual/range {v11 .. v16}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    iget v10, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    if-gtz v10, :cond_4

    goto :goto_2

    :cond_4
    iget v8, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    mul-int v8, v8, p5

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    div-int/2addr v8, v1

    invoke-static {v9, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    :goto_2
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setColor(I)V

    add-int v1, v2, v8

    int-to-float v1, v1

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->paint:Landroid/graphics/Paint;

    move-object/from16 v11, p1

    move v12, v6

    move v13, v3

    move v14, v1

    move/from16 v15, v17

    move-object/from16 v16, v2

    invoke-virtual/range {v11 .. v16}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->paint:Landroid/graphics/Paint;

    move/from16 p2, v6

    move/from16 p3, v7

    move/from16 p4, v1

    move/from16 p5, v3

    move-object/from16 p6, v2

    invoke-virtual/range {p1 .. p6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 287
    return-void
.end method

.method private moveDetail(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)V
    .locals 19

    .line 322
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move-object/from16 v9, p2

    const-string v0, "summary_detail.png"

    const/4 v10, 0x0

    invoke-direct {v7, v8, v0, v10, v10}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    const/16 v5, 0x9

    const/4 v6, 0x0

    const-string v2, "Known Moves"

    const/4 v3, 0x4

    const/4 v4, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    .line 323
    const/4 v6, 0x1

    const-string v2, "<KEY8>Pick"

    const/16 v3, 0xa6

    const/4 v4, 0x0

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "<KEY0>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->choosingMove:I

    const/4 v11, 0x1

    if-ne v1, v11, :cond_0

    const-string v1, "Forget"

    goto :goto_0

    :cond_0
    iget v1, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->choosingMove:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    const-string v1, "Use"

    goto :goto_0

    :cond_1
    const-string v1, "Switch"

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v5, 0x9

    const/4 v6, 0x1

    const/16 v3, 0xc7

    const/4 v4, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    .line 324
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "icons/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "-1.png"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x84

    const/16 v2, 0x14

    invoke-direct {v7, v8, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    iget-object v2, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->name:Ljava/lang/String;

    const/16 v5, 0xa

    const/4 v6, 0x0

    const/16 v3, 0xa4

    const/16 v4, 0x12

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    .line 325
    iget v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->type1:I

    const/16 v1, 0x20

    const-string v12, "types/"

    const-string v13, ".png"

    if-ltz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->type1:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0xb0

    invoke-direct {v7, v8, v0, v2, v1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    :cond_2
    iget v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->type2:I

    iget v2, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->type1:I

    const/16 v14, 0xd0

    if-eq v0, v2, :cond_3

    iget v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->type2:I

    if-ltz v0, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->type2:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v7, v8, v0, v14, v1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 326
    :cond_3
    move v15, v10

    :goto_1
    const/4 v6, 0x4

    if-ge v15, v6, :cond_8

    .line 327
    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    aget v16, v0, v15

    mul-int/lit8 v0, v15, 0x1c

    add-int/lit8 v17, v0, 0x15

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moves:Lorg/json/JSONObject;

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    .line 328
    if-nez v16, :cond_4

    const-string v0, "-"

    :goto_2
    move-object v2, v0

    goto :goto_3

    :cond_4
    if-nez v6, :cond_5

    const-string v0, "?"

    goto :goto_2

    :cond_5
    const-string v0, "name"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :goto_3
    const/16 v5, 0x9

    const/16 v18, 0x0

    const/16 v3, 0x2b

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v4, v17

    move-object v11, v6

    move/from16 v6, v18

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    add-int/lit8 v18, v17, 0xb

    const/4 v6, 0x1

    const-string v2, "PP"

    const/16 v3, 0x42

    move/from16 v4, v18

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    .line 329
    if-nez v16, :cond_6

    const/16 v5, 0x9

    const/4 v6, 0x0

    const-string v2, "--"

    const/16 v3, 0x4d

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v4, v18

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    goto :goto_4

    :cond_6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->pp:[I

    aget v1, v1, v15

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxPp:[I

    aget v1, v1, v15

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v5, 0x9

    const/4 v6, 0x0

    const/16 v3, 0x6c

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v4, v18

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->right(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    if-eqz v11, :cond_7

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "type"

    invoke-virtual {v11, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    add-int/lit8 v1, v17, -0x2

    const/16 v2, 0x8

    invoke-direct {v7, v8, v0, v2, v1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 326
    :cond_7
    :goto_4
    add-int/lit8 v15, v15, 0x1

    const/4 v11, 0x1

    goto/16 :goto_1

    .line 331
    :cond_8
    const/16 v5, 0x9

    const/4 v11, 0x0

    const-string v2, "Cancel"

    const/16 v3, 0x2b

    const/16 v4, 0x89

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v12, v6

    move v6, v11

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    .line 332
    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    array-length v1, v0

    move v2, v10

    move v3, v2

    :goto_5
    if-ge v2, v1, :cond_a

    aget v4, v0, v2

    if-eqz v4, :cond_9

    add-int/lit8 v3, v3, 0x1

    :cond_9
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_a
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moveCursor:I

    if-ge v0, v3, :cond_b

    iget v6, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moveCursor:I

    goto :goto_6

    :cond_b
    move v6, v12

    .line 333
    :goto_6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "move_cursor_left_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moveFrom:I

    if-ltz v1, :cond_c

    const/4 v1, 0x1

    goto :goto_7

    :cond_c
    move v1, v10

    :goto_7
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    mul-int/lit8 v6, v6, 0x1c

    add-int/lit8 v6, v6, 0x12

    invoke-direct {v7, v8, v0, v10, v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "move_cursor_right_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moveFrom:I

    if-ltz v1, :cond_d

    const/4 v11, 0x1

    goto :goto_8

    :cond_d
    move v11, v10

    :goto_8
    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x40

    invoke-direct {v7, v8, v0, v1, v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 334
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moveFrom:I

    if-ltz v0, :cond_e

    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moveFrom:I

    iget v2, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moveCursor:I

    if-eq v0, v2, :cond_e

    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moveFrom:I

    mul-int/lit8 v0, v0, 0x1c

    add-int/lit8 v0, v0, 0x12

    const-string v2, "move_cursor_left_1.png"

    invoke-direct {v7, v8, v2, v10, v0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moveFrom:I

    mul-int/lit8 v0, v0, 0x1c

    add-int/lit8 v0, v0, 0x12

    const-string v2, "move_cursor_right_1.png"

    invoke-direct {v7, v8, v2, v1, v0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 335
    :cond_e
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moveCursor:I

    if-ge v0, v3, :cond_12

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moves:Lorg/json/JSONObject;

    iget-object v1, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    iget v2, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moveCursor:I

    aget v1, v1, v2

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v9

    if-eqz v9, :cond_12

    .line 336
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "category_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "category"

    invoke-virtual {v9, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x30

    invoke-direct {v7, v8, v0, v14, v1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 337
    const-string v0, "power"

    invoke-virtual {v9, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    const-string v11, "---"

    if-nez v1, :cond_f

    move-object v2, v11

    goto :goto_9

    :cond_f
    invoke-virtual {v9, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    move-object v2, v0

    :goto_9
    const/16 v5, 0xb

    const/4 v6, 0x0

    const/16 v3, 0xd4

    const/16 v4, 0x3d

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->right(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    .line 338
    const-string v0, "accuracy"

    invoke-virtual {v9, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_10

    move-object v2, v11

    goto :goto_a

    :cond_10
    invoke-virtual {v9, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    move-object v2, v0

    :goto_a
    const/16 v5, 0xb

    const/4 v6, 0x0

    const/16 v3, 0xd4

    const/16 v4, 0x4b

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->right(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    .line 339
    const-string v0, "description"

    invoke-virtual {v9, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\n"

    const/4 v2, -0x1

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v9

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v11

    const/16 v0, 0xf0

    const/16 v1, 0xa0

    const/16 v2, 0x78

    const/16 v12, 0x58

    invoke-virtual {v8, v2, v12, v0, v1}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    :goto_b
    array-length v0, v9

    if-ge v10, v0, :cond_11

    aget-object v2, v9, v10

    mul-int/lit8 v0, v10, 0xc

    add-int/lit8 v4, v0, 0x58

    const/16 v5, 0xb

    const/4 v6, 0x0

    const/16 v3, 0x7a

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    add-int/lit8 v10, v10, 0x1

    goto :goto_b

    :cond_11
    invoke-virtual {v8, v11}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 341
    :cond_12
    return-void
.end method

.method private static nativeBar(IIII)I
    .locals 9

    .line 352
    const/4 v0, 0x0

    if-lez p0, :cond_3

    if-gtz p1, :cond_0

    goto :goto_0

    :cond_0
    if-lt p0, p1, :cond_1

    mul-int/lit8 p2, p2, 0x8

    return p2

    .line 353
    :cond_1
    int-to-long v1, p1

    const-wide/16 v3, 0x4

    mul-long/2addr v1, v3

    int-to-long v5, p2

    div-long/2addr v1, v5

    const-wide/16 v5, 0x0

    cmp-long p1, v1, v5

    if-gtz p1, :cond_2

    return v0

    :cond_2
    int-to-long p0, p0

    mul-long/2addr p0, v3

    const-wide/16 v3, 0x1

    sub-long v3, p0, v3

    div-long/2addr v3, v1

    mul-long v5, v3, v1

    sub-long/2addr p0, v5

    .line 354
    mul-int/lit8 p2, p2, 0x8

    int-to-long v5, p2

    const-wide/16 v7, 0x8

    mul-long/2addr v3, v7

    int-to-long p2, p3

    mul-long/2addr p0, p2

    div-long/2addr p0, v1

    add-long/2addr v3, p0

    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p0

    long-to-int p0, p0

    return p0

    .line 352
    :cond_3
    :goto_0
    return v0
.end method

.method private overlays(Landroid/graphics/Canvas;)V
    .locals 16

    .line 357
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->choosingMove:I

    const/4 v1, 0x2

    const/4 v9, 0x0

    const-string v10, "name"

    const/16 v11, 0x58

    if-ne v0, v1, :cond_2

    const/16 v4, 0x68

    const/16 v5, 0x50

    const/16 v2, 0x88

    const/16 v3, 0x50

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->frame(Landroid/graphics/Canvas;IIII)V

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->party:Ljava/util/List;

    iget v1, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->selected:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    move v13, v9

    :goto_0
    const/4 v0, 0x4

    if-ge v13, v0, :cond_1

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moves:Lorg/json/JSONObject;

    iget-object v1, v12, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    aget v1, v1, v13

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, "-"

    goto :goto_1

    :cond_0
    invoke-virtual {v0, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_1
    move-object v2, v0

    mul-int/lit8 v0, v13, 0x10

    add-int/lit8 v4, v0, 0x58

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/16 v3, 0x98

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    add-int/lit8 v13, v13, 0x1

    goto :goto_0

    :cond_1
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moveCursor:I

    mul-int/lit8 v0, v0, 0x10

    add-int/lit8 v4, v0, 0x58

    const/4 v5, 0x2

    const/4 v6, 0x0

    const-string v2, "\u25b6"

    const/16 v3, 0x90

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    .line 358
    :cond_2
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->tossStage:I

    const/16 v12, 0x78

    const/16 v13, 0x88

    if-eqz v0, :cond_6

    .line 359
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->tossStage:I

    const/4 v14, 0x1

    if-ne v0, v14, :cond_3

    move v4, v13

    goto :goto_2

    :cond_3
    const/16 v0, 0x80

    move v4, v0

    .line 360
    :goto_2
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->tossStage:I

    if-ne v0, v14, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Toss out how many\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->tossName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "(s)?"

    goto :goto_3

    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Throw away "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->tossQuantity:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " of\nthis item?"

    :goto_3
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v6, v0

    const/16 v2, 0x2c

    const/16 v3, 0x70

    const/16 v5, 0x28

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->bagMessage(Landroid/graphics/Canvas;IIIILjava/lang/String;)V

    .line 361
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->tossStage:I

    if-ne v0, v14, :cond_5

    const/16 v4, 0x38

    const/16 v5, 0x28

    const/16 v2, 0xb8

    const/16 v3, 0x70

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->frame(Landroid/graphics/Canvas;IIII)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u00d7"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget v2, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->tossQuantity:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "%03d"

    invoke-static {v1, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/16 v3, 0xc4

    const/16 v4, 0x84

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    const-string v0, "quantity_up.png"

    const/16 v1, 0x70

    const/16 v2, 0xcc

    invoke-direct {v7, v8, v0, v2, v1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    const-string v0, "quantity_down.png"

    const/16 v1, 0x90

    invoke-direct {v7, v8, v0, v2, v1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    goto :goto_4

    .line 362
    :cond_5
    const/16 v4, 0x40

    const/16 v5, 0x28

    const/16 v2, 0xb0

    const/16 v3, 0x70

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->frame(Landroid/graphics/Canvas;IIII)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    const-string v2, "Yes"

    const/16 v3, 0xc0

    const/16 v4, 0x78

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    const-string v2, "No"

    const/16 v4, 0x88

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->tossRow:I

    mul-int/lit8 v0, v0, 0x10

    add-int/lit8 v4, v0, 0x78

    const-string v2, "\u25b6"

    const/16 v3, 0xb8

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    .line 364
    :cond_6
    :goto_4
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->options:[Ljava/lang/String;

    if-eqz v0, :cond_e

    .line 365
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->mode:Ljava/lang/String;

    const-string v14, "Bag"

    invoke-virtual {v0, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x48

    move v4, v0

    goto :goto_5

    :cond_7
    move v4, v11

    :goto_5
    rsub-int v11, v4, 0xf0

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->options:[Ljava/lang/String;

    array-length v0, v0

    mul-int/lit8 v0, v0, 0x10

    add-int/lit8 v5, v0, 0x10

    rsub-int v15, v5, 0xa0

    .line 366
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v11

    move v3, v15

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->frame(Landroid/graphics/Canvas;IIII)V

    .line 367
    nop

    :goto_6
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->options:[Ljava/lang/String;

    array-length v0, v0

    if-ge v9, v0, :cond_8

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->options:[Ljava/lang/String;

    aget-object v2, v0, v9

    add-int/lit8 v3, v11, 0x10

    add-int/lit8 v0, v15, 0x8

    mul-int/lit8 v1, v9, 0x10

    add-int v4, v0, v1

    const/4 v5, 0x2

    const/4 v6, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    add-int/lit8 v9, v9, 0x1

    goto :goto_6

    .line 368
    :cond_8
    add-int/lit8 v3, v11, 0x8

    add-int/lit8 v15, v15, 0x8

    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->optionRow:I

    mul-int/lit8 v0, v0, 0x10

    add-int v4, v15, v0

    const/4 v5, 0x2

    const/4 v6, 0x0

    const-string v2, "\u25b6"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    .line 369
    iget-boolean v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->sortMenu:Z

    if-nez v0, :cond_b

    iget-boolean v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->sortConfirm:Z

    if-eqz v0, :cond_9

    goto :goto_8

    .line 370
    :cond_9
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->mode:Ljava/lang/String;

    invoke-virtual {v0, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->currentItems()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_e

    .line 371
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->currentItems()Ljava/util/List;

    move-result-object v0

    iget v1, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->items:Lorg/json/JSONObject;

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 372
    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->name:Ljava/lang/String;

    if-nez v1, :cond_a

    goto :goto_7

    :cond_a
    invoke-virtual {v1, v10, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 373
    :goto_7
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " is\nselected."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/16 v2, 0x2c

    const/16 v3, 0x70

    const/16 v4, 0x78

    const/16 v5, 0x28

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->bagMessage(Landroid/graphics/Canvas;IIIILjava/lang/String;)V

    goto :goto_b

    .line 369
    :cond_b
    :goto_8
    const-string v0, "type"

    const-string v1, "amount"

    filled-new-array {v10, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    iget-boolean v1, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->sortConfirm:Z

    if-eqz v1, :cond_c

    move v4, v13

    goto :goto_9

    :cond_c
    move v4, v12

    :goto_9
    iget-boolean v1, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->sortConfirm:Z

    if-eqz v1, :cond_d

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Sort items by\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->sortOrder:I

    aget-object v0, v0, v2

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "?"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_a

    :cond_d
    const-string v0, "Sort this pocket\'s\nitems how?"

    :goto_a
    move-object v6, v0

    const/16 v2, 0x2c

    const/16 v3, 0x70

    const/16 v5, 0x28

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->bagMessage(Landroid/graphics/Canvas;IIIILjava/lang/String;)V

    .line 376
    :cond_e
    :goto_b
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->message:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_f

    const/16 v4, 0xf0

    const/16 v5, 0x30

    const/4 v2, 0x0

    const/16 v3, 0x70

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->frame(Landroid/graphics/Canvas;IIII)V

    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->message:Ljava/lang/String;

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/16 v3, 0x8

    const/16 v4, 0x78

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    .line 377
    :cond_f
    return-void
.end method

.method private party(Landroid/graphics/Canvas;)V
    .locals 23

    .line 270
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    const-string v0, "party_background.png"

    const/4 v9, 0x0

    invoke-direct {v7, v8, v0, v9, v9}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 271
    move v0, v9

    :goto_0
    const/4 v11, 0x6

    const/16 v12, 0x8

    if-ge v0, v11, :cond_2

    and-int/lit8 v1, v0, 0x1

    if-nez v1, :cond_0

    move v10, v12

    goto :goto_1

    :cond_0
    const/16 v10, 0x78

    :goto_1
    div-int/lit8 v2, v0, 0x2

    mul-int/lit8 v2, v2, 0x28

    if-nez v1, :cond_1

    move v12, v9

    :cond_1
    add-int/2addr v2, v12

    const-string v1, "party_empty.png"

    invoke-direct {v7, v8, v1, v10, v2}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 272
    :cond_2
    move v13, v9

    :goto_2
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->party:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const-string v14, "teach"

    const/16 v15, 0x84

    if-ge v13, v0, :cond_1c

    if-ge v13, v11, :cond_1c

    .line 273
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->party:Ljava/util/List;

    invoke-interface {v0, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    and-int/lit8 v0, v13, 0x1

    if-nez v0, :cond_3

    move v4, v12

    goto :goto_3

    :cond_3
    const/16 v4, 0x78

    :goto_3
    div-int/lit8 v1, v13, 0x2

    mul-int/lit8 v1, v1, 0x28

    if-nez v0, :cond_4

    move v2, v9

    goto :goto_4

    :cond_4
    move v2, v12

    :goto_4
    add-int v3, v1, v2

    .line 274
    iget v1, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    if-ne v13, v1, :cond_5

    const-string v1, "party_selected.png"

    goto :goto_5

    :cond_5
    const-string v1, "party_unselected.png"

    :goto_5
    invoke-direct {v7, v8, v1, v4, v3}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "party_ball_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    const/16 v16, 0x1

    if-ne v13, v2, :cond_6

    move/from16 v2, v16

    goto :goto_6

    :cond_6
    move v2, v9

    :goto_6
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".png"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v7, v8, v1, v4, v3}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 275
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "icons/"

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v6, v5, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    if-eqz v6, :cond_7

    const/16 v6, 0xfc

    goto :goto_7

    :cond_7
    iget v6, v5, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    :goto_7
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v6, "-1.png"

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    if-nez v0, :cond_8

    const/16 v6, 0xa

    goto :goto_8

    :cond_8
    move v6, v11

    :goto_8
    add-int/2addr v6, v4

    if-nez v0, :cond_9

    const/4 v0, 0x3

    goto :goto_9

    :cond_9
    const/4 v0, 0x4

    :goto_9
    sub-int v0, v3, v0

    invoke-direct {v7, v8, v1, v6, v0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    iget-boolean v0, v5, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    if-eqz v0, :cond_a

    const-string v0, "Egg"

    goto :goto_a

    :cond_a
    iget-object v0, v5, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->name:Ljava/lang/String;

    :goto_a
    move-object v6, v0

    add-int/lit8 v17, v4, 0x28

    add-int/lit8 v18, v3, 0x5

    const/16 v19, 0x5

    const/16 v20, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v9, v2

    move-object v2, v6

    move/from16 v21, v3

    move/from16 v3, v17

    move/from16 v22, v4

    move/from16 v4, v18

    move-object v6, v5

    move/from16 v5, v19

    move-object v10, v6

    const/16 v11, 0x88

    move/from16 v6, v20

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    .line 276
    iget v0, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->heldItem:I

    if-eqz v0, :cond_c

    iget v0, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->heldItem:I

    const/16 v1, 0x79

    if-lt v0, v1, :cond_b

    iget v0, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->heldItem:I

    if-gt v0, v15, :cond_b

    const-string v0, "held_mail.png"

    goto :goto_b

    :cond_b
    const-string v0, "held_item.png"

    :goto_b
    add-int/lit8 v4, v22, 0x16

    add-int/lit8 v3, v21, 0x14

    invoke-direct {v7, v8, v0, v4, v3}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 277
    :cond_c
    iget v0, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    if-nez v0, :cond_d

    const-string v0, "faint"

    goto :goto_c

    :cond_d
    iget v0, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->status:I

    and-int/lit8 v0, v0, 0x7

    if-eqz v0, :cond_e

    const-string v0, "sleep"

    goto :goto_c

    :cond_e
    iget v0, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->status:I

    and-int/2addr v0, v11

    if-eqz v0, :cond_f

    const-string v0, "poison"

    goto :goto_c

    :cond_f
    iget v0, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->status:I

    and-int/lit8 v0, v0, 0x10

    if-eqz v0, :cond_10

    const-string v0, "burn"

    goto :goto_c

    :cond_10
    iget v0, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->status:I

    and-int/lit8 v0, v0, 0x20

    if-eqz v0, :cond_11

    const-string v0, "freeze"

    goto :goto_c

    :cond_11
    iget v0, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->status:I

    and-int/lit8 v0, v0, 0x40

    if-eqz v0, :cond_12

    const-string v0, "paralysis"

    goto :goto_c

    :cond_12
    const-string v0, ""

    .line 278
    :goto_c
    iget-boolean v1, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    if-nez v1, :cond_15

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_13

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "<LV>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v3, v22, 0x5

    add-int/lit8 v4, v21, 0x19

    const/4 v5, 0x5

    const/4 v6, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    goto :goto_d

    :cond_13
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "status/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    add-int/lit8 v4, v22, 0x2

    add-int/lit8 v3, v21, 0x1d

    invoke-direct {v7, v8, v0, v4, v3}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 279
    :goto_d
    iget v0, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->gender:I

    if-nez v0, :cond_14

    add-int/lit8 v3, v22, 0x62

    const/4 v5, 0x7

    const/4 v6, 0x1

    const-string v2, "\u2642"

    :goto_e
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v4, v18

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    goto :goto_f

    :cond_14
    iget v0, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->gender:I

    const/16 v1, 0xfe

    if-ne v0, v1, :cond_15

    add-int/lit8 v3, v22, 0x62

    const/4 v5, 0x6

    const/4 v6, 0x1

    const-string v2, "\u2640"

    goto :goto_e

    .line 280
    :cond_15
    :goto_f
    iget-boolean v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->choosingTarget:Z

    if-eqz v0, :cond_1a

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->pendingAction:Ljava/lang/String;

    invoke-virtual {v0, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->items:Lorg/json/JSONObject;

    iget v1, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->pendingItem:I

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    iget-object v1, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    array-length v2, v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_10
    if-ge v3, v2, :cond_17

    aget v5, v1, v3

    const-string v6, "move"

    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v6

    if-ne v5, v6, :cond_16

    move/from16 v4, v16

    :cond_16
    add-int/lit8 v3, v3, 0x1

    goto :goto_10

    :cond_17
    if-eqz v4, :cond_18

    const-string v0, "LEARNED"

    :goto_11
    move-object v2, v0

    goto :goto_12

    :cond_18
    invoke-direct {v7, v10, v0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->compatible(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;Lorg/json/JSONObject;)Z

    move-result v0

    if-eqz v0, :cond_19

    const-string v0, "ABLE!"

    goto :goto_11

    :cond_19
    const-string v0, "NOT ABLE!"

    goto :goto_11

    :goto_12
    add-int/lit8 v4, v21, 0x19

    const/4 v5, 0x5

    const/4 v6, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v3, v17

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    goto :goto_13

    :cond_1a
    iget-boolean v0, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    if-nez v0, :cond_1b

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/ "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v3, v22, 0x5e

    add-int/lit8 v4, v21, 0x19

    const/4 v5, 0x5

    const/4 v6, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->right(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    add-int/lit8 v3, v22, 0x38

    add-int/lit8 v4, v21, 0x16

    const/16 v5, 0x30

    const/4 v6, 0x3

    move-object v2, v10

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->hp(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;IIII)V

    .line 272
    :cond_1b
    :goto_13
    add-int/lit8 v13, v13, 0x1

    const/4 v9, 0x0

    const/4 v11, 0x6

    goto/16 :goto_2

    :cond_1c
    const/16 v11, 0x88

    .line 282
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->choosingMove:I

    const/4 v9, 0x2

    if-ne v0, v9, :cond_1d

    move v4, v11

    goto :goto_14

    :cond_1d
    const/16 v0, 0xb8

    move v4, v0

    :goto_14
    const/16 v5, 0x20

    const-string v6, "plain_frame.png"

    const/4 v2, 0x0

    const/16 v3, 0x80

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->frame(Landroid/graphics/Canvas;IIIILjava/lang/String;)V

    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->choosingMove:I

    if-ne v0, v9, :cond_1e

    const-string v0, "Restore which move?"

    :goto_15
    move-object v2, v0

    goto :goto_16

    :cond_1e
    iget-boolean v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->choosingTarget:Z

    if-eqz v0, :cond_21

    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->targetFrom:I

    if-ltz v0, :cond_1f

    const-string v0, "Move to where?"

    goto :goto_15

    :cond_1f
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->pendingAction:Ljava/lang/String;

    invoke-virtual {v0, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    const-string v0, "Teach which Pok\u00e9mon?"

    goto :goto_15

    :cond_20
    const-string v0, "Use on which Pok\u00e9mon?"

    goto :goto_15

    :cond_21
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->options:[Ljava/lang/String;

    if-eqz v0, :cond_22

    const-string v0, "Do what with this <PK><MN>?"

    goto :goto_15

    :cond_22
    const-string v0, "Choose a Pok\u00e9mon."

    goto :goto_15

    :goto_16
    const/16 v5, 0x8

    const/4 v6, 0x0

    const/16 v3, 0x8

    const/16 v4, 0x8a

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    const-string v0, "party_ball_0.png"

    const/16 v1, 0xb6

    invoke-direct {v7, v8, v0, v1, v15}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    const/4 v5, 0x5

    const/4 v6, 0x1

    const-string v2, "Cancel"

    const/16 v3, 0xcc

    const/16 v4, 0x89

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    .line 283
    return-void
.end method

.method private perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V
    .locals 7

    .line 178
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->lastAction:Ljava/lang/String;

    if-eqz p2, :cond_0

    const-string v0, "move"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "switch"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->resultParty:Z

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->resultParty:Z

    if-eqz v0, :cond_1

    iget v0, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->slot:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->operations:Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus$Operations;

    if-eqz v0, :cond_2

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->operations:Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus$Operations;

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    invoke-interface/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus$Operations;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    goto :goto_1

    :cond_2
    const-string p1, "This action is not available in the current game state."

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->result(Ljava/lang/String;)V

    :goto_1
    return-void
.end method

.method private picture(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 3

    .line 58
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->pictures:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->pictures:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;

    return-object p1

    .line 59
    :cond_0
    :try_start_0
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->asset(Ljava/lang/String;)[B

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const/4 v0, 0x0

    .line 60
    :goto_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->pictures:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method private right(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V
    .locals 8

    .line 209
    invoke-direct {p0, p2, p6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->width(Ljava/lang/String;Z)I

    move-result v0

    sub-int v4, p3, v0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v5, p4

    move v6, p5

    move v7, p6

    invoke-direct/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    return-void
.end method

.method private style(I)[I
    .locals 12

    .line 181
    const/4 v0, 0x2

    const-string v1, "bagTextColors"

    const v2, -0x777778

    const/4 v3, -0x1

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->data:Lorg/json/JSONObject;

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    invoke-static {p1, v4, v3}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->color(Lorg/json/JSONArray;II)I

    move-result v1

    invoke-static {p1, v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->color(Lorg/json/JSONArray;II)I

    move-result p1

    filled-new-array {v5, v1, p1, v5}, [I

    move-result-object p1

    return-object p1

    .line 182
    :cond_0
    if-ne p1, v4, :cond_1

    const/16 p1, 0x62

    invoke-static {p1, p1, p1}, Landroid/graphics/Color;->rgb(III)I

    move-result p1

    filled-new-array {v5, v3, p1, v5}, [I

    move-result-object p1

    return-object p1

    .line 183
    :cond_1
    const/4 v6, 0x3

    const/16 v7, 0xc6

    if-ne p1, v6, :cond_2

    const/16 p1, 0xa4

    const/16 v0, 0xff

    const/16 v1, 0x52

    invoke-static {v1, p1, v0}, Landroid/graphics/Color;->rgb(III)I

    move-result p1

    invoke-static {v7, v7, v7}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    filled-new-array {v5, p1, v0, v5}, [I

    move-result-object p1

    return-object p1

    .line 184
    :cond_2
    const/4 v8, 0x4

    const v9, -0x333334

    if-ne p1, v8, :cond_3

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->data:Lorg/json/JSONObject;

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    invoke-static {p1, v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->color(Lorg/json/JSONArray;II)I

    move-result v0

    invoke-static {p1, v6, v9}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->color(Lorg/json/JSONArray;II)I

    move-result p1

    filled-new-array {v5, v0, p1, v5}, [I

    move-result-object p1

    return-object p1

    .line 185
    :cond_3
    const/4 v8, 0x5

    if-ne p1, v8, :cond_4

    const/16 p1, 0x73

    invoke-static {p1, p1, p1}, Landroid/graphics/Color;->rgb(III)I

    move-result p1

    filled-new-array {v5, v3, p1, v5}, [I

    move-result-object p1

    return-object p1

    .line 186
    :cond_4
    const/4 v8, 0x0

    const/4 v10, 0x6

    if-eq p1, v10, :cond_9

    const/4 v11, 0x7

    if-ne p1, v11, :cond_5

    goto :goto_1

    .line 187
    :cond_5
    const/16 v10, 0x8

    if-ne p1, v10, :cond_6

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->data:Lorg/json/JSONObject;

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    invoke-static {p1, v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->color(Lorg/json/JSONArray;II)I

    move-result v0

    invoke-static {p1, v6, v9}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->color(Lorg/json/JSONArray;II)I

    move-result p1

    filled-new-array {v5, v0, p1, v5}, [I

    move-result-object p1

    return-object p1

    .line 188
    :cond_6
    const/16 v0, 0x9

    if-lt p1, v0, :cond_8

    const/16 v1, 0xd

    if-gt p1, v1, :cond_8

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->data:Lorg/json/JSONObject;

    const-string v6, "summaryTextColors"

    invoke-virtual {v1, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    if-nez v1, :cond_7

    goto :goto_0

    :cond_7
    sub-int/2addr p1, v0

    invoke-virtual {v1, p1}, Lorg/json/JSONArray;->optJSONArray(I)Lorg/json/JSONArray;

    move-result-object v8

    :goto_0
    invoke-static {v8, v5, v3}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->color(Lorg/json/JSONArray;II)I

    move-result p1

    invoke-static {v8, v4, v2}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->color(Lorg/json/JSONArray;II)I

    move-result v0

    filled-new-array {v5, p1, v0, v5}, [I

    move-result-object p1

    return-object p1

    .line 189
    :cond_8
    const/16 p1, 0x31

    invoke-static {p1, p1, p1}, Landroid/graphics/Color;->rgb(III)I

    move-result p1

    invoke-static {v7, v7, v7}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    filled-new-array {v5, p1, v0, v5}, [I

    move-result-object p1

    return-object p1

    .line 186
    :cond_9
    :goto_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->data:Lorg/json/JSONObject;

    const-string v1, "genderColors"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-nez v0, :cond_a

    goto :goto_3

    :cond_a
    if-ne p1, v10, :cond_b

    move p1, v4

    goto :goto_2

    :cond_b
    move p1, v5

    :goto_2
    invoke-virtual {v0, p1}, Lorg/json/JSONArray;->optJSONArray(I)Lorg/json/JSONArray;

    move-result-object v8

    :goto_3
    invoke-static {v8, v5, v3}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->color(Lorg/json/JSONArray;II)I

    move-result p1

    invoke-static {v8, v4, v2}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->color(Lorg/json/JSONArray;II)I

    move-result v0

    filled-new-array {v5, p1, v0, v5}, [I

    move-result-object p1

    return-object p1
.end method

.method private summary(Landroid/graphics/Canvas;)V
    .locals 38

    .line 289
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->selected:I

    if-ltz v0, :cond_29

    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->selected:I

    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->party:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    goto/16 :goto_15

    :cond_0
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->party:Ljava/util/List;

    iget v1, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->selected:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->page:I

    const/4 v10, 0x1

    if-nez v0, :cond_1

    const-string v0, "info"

    goto :goto_0

    :cond_1
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->page:I

    if-ne v0, v10, :cond_2

    const-string v0, "skills"

    goto :goto_0

    :cond_2
    const-string v0, "moves"

    .line 290
    :goto_0
    iget-boolean v1, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moving:Z

    if-eqz v1, :cond_3

    invoke-direct {v7, v8, v9}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moveDetail(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)V

    return-void

    .line 291
    :cond_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "summary_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v11, ".png"

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v7, v1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->picture(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    const/4 v12, 0x0

    if-nez v1, :cond_4

    const-string v0, "summary_info.png"

    invoke-direct {v7, v8, v0, v12, v12}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    const/16 v4, 0xf0

    const/16 v5, 0x30

    const/4 v2, 0x0

    const/16 v3, 0x70

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->frame(Landroid/graphics/Canvas;IIII)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    const-string v2, "This original page is still\nbeing verified."

    const/16 v3, 0x8

    const/16 v4, 0x78

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    return-void

    .line 292
    :cond_4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v7, v8, v0, v12, v12}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->page:I

    if-nez v0, :cond_5

    const-string v0, "Pok\u00e9mon Info"

    :goto_1
    move-object v2, v0

    goto :goto_2

    :cond_5
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->page:I

    if-ne v0, v10, :cond_6

    const-string v0, "Pok\u00e9mon Skills"

    goto :goto_1

    :cond_6
    const-string v0, "Known Moves"

    goto :goto_1

    :goto_2
    const/16 v5, 0x9

    const/4 v6, 0x0

    const/4 v3, 0x4

    const/4 v4, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    .line 293
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->page:I

    if-nez v0, :cond_7

    const/16 v5, 0x9

    const/4 v6, 0x1

    const-string v2, "<KEY9>"

    const/16 v3, 0xa5

    const/4 v4, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    const-string v2, "Page"

    const/16 v3, 0xad

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    const-string v2, "<KEY0>Cancel"

    const/16 v3, 0xc6

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    goto :goto_3

    .line 294
    :cond_7
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->page:I

    if-ne v0, v10, :cond_8

    const/16 v5, 0x9

    const/4 v6, 0x1

    const-string v2, "<KEY11>"

    const/16 v3, 0xd0

    const/4 v4, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    const-string v2, "Page"

    const/16 v3, 0xd8

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    goto :goto_3

    .line 295
    :cond_8
    const/16 v5, 0x9

    const/4 v6, 0x1

    const-string v2, "<KEY8>"

    const/16 v3, 0xa6

    const/4 v4, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    const-string v2, "Page"

    const/16 v3, 0xae

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    const-string v2, "<KEY0>Detail"

    const/16 v3, 0xc7

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    .line 296
    :goto_3
    iget-object v2, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->name:Ljava/lang/String;

    const/16 v5, 0xa

    const/4 v6, 0x0

    const/16 v3, 0xa4

    const/16 v4, 0x12

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "<LV>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x1e

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-boolean v1, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->shiny:Z

    if-eqz v1, :cond_9

    const-string v1, "front_shiny/"

    goto :goto_4

    :cond_9
    const-string v1, "front/"

    :goto_4
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xac

    const/16 v2, 0x2c

    invoke-direct {v7, v8, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 297
    iget v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ball:I

    const/16 v13, 0x1c

    if-ltz v0, :cond_a

    iget v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ball:I

    if-ge v0, v13, :cond_a

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "balls/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ball:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "-0.png"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xe1

    const/16 v2, 0x1e

    invoke-direct {v7, v8, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 298
    :cond_a
    iget v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->friendship:I

    const/16 v1, 0x50

    const/4 v14, 0x3

    const/4 v15, 0x4

    const/4 v6, 0x2

    if-lt v0, v1, :cond_f

    iget v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->friendship:I

    const/16 v1, 0xff

    if-lt v0, v1, :cond_b

    move v0, v12

    goto :goto_5

    :cond_b
    iget v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->friendship:I

    const/16 v1, 0xdc

    if-lt v0, v1, :cond_c

    move v0, v10

    goto :goto_5

    :cond_c
    iget v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->friendship:I

    const/16 v1, 0xb4

    if-lt v0, v1, :cond_d

    move v0, v6

    goto :goto_5

    :cond_d
    iget v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->friendship:I

    const/16 v1, 0x82

    if-lt v0, v1, :cond_e

    move v0, v14

    goto :goto_5

    :cond_e
    move v0, v15

    :goto_5
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "friendship/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x97

    const/16 v2, 0x16

    invoke-direct {v7, v8, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 299
    :cond_f
    iget v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->gender:I

    if-nez v0, :cond_10

    const/4 v5, 0x3

    const/16 v16, 0x0

    const-string v2, "\u2642"

    const/16 v3, 0xd8

    const/16 v4, 0x1e

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v13, v6

    move/from16 v6, v16

    :goto_6
    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    goto :goto_7

    :cond_10
    move v13, v6

    iget v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->gender:I

    const/16 v1, 0xfe

    if-ne v0, v1, :cond_11

    const/4 v5, 0x2

    const/4 v6, 0x0

    const-string v2, "\u2640"

    const/16 v3, 0xd8

    const/16 v4, 0x1e

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    goto :goto_6

    .line 300
    :cond_11
    :goto_7
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->page:I

    const/16 v16, 0xd

    const/16 v6, 0x19

    const-string v5, "types/"

    const/16 v18, 0xc

    const-string v4, "name"

    if-nez v0, :cond_1c

    .line 303
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->data:Lorg/json/JSONObject;

    const-string v1, "nationalNumbers"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_12

    goto :goto_8

    :cond_12
    iget v1, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v12

    .line 304
    :goto_8
    if-lez v12, :cond_13

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%03d"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const/16 v10, 0xb

    const/4 v12, 0x0

    const/16 v3, 0x44

    const/16 v13, 0x18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v14, v4

    move v4, v13

    move-object v13, v5

    move v5, v10

    move v10, v6

    move v6, v12

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    goto :goto_9

    :cond_13
    move-object v14, v4

    move-object v13, v5

    move v10, v6

    .line 305
    :goto_9
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->data:Lorg/json/JSONObject;

    const-string v1, "speciesNames"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    iget v1, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    iget-object v2, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->name:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v5, 0xb

    const/4 v6, 0x0

    const/16 v3, 0x44

    const/16 v4, 0x24

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    .line 306
    iget v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->type1:I

    const/16 v1, 0x31

    if-ltz v0, :cond_14

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->type1:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0x43

    invoke-direct {v7, v8, v0, v2, v1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    :cond_14
    iget v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->type2:I

    iget v2, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->type1:I

    if-eq v0, v2, :cond_15

    iget v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->type2:I

    if-ltz v0, :cond_15

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->type2:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0x65

    invoke-direct {v7, v8, v0, v2, v1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 307
    :cond_15
    iget-object v2, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ot:Ljava/lang/String;

    iget v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->otGender:I

    if-nez v0, :cond_16

    move/from16 v5, v18

    goto :goto_a

    :cond_16
    move/from16 v5, v16

    :goto_a
    const/4 v6, 0x0

    const/16 v3, 0x44

    const/16 v4, 0x3c

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget v1, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->trainerId:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%05d"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const/16 v5, 0xb

    const/16 v4, 0x48

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->items:Lorg/json/JSONObject;

    iget v1, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->heldItem:I

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    iget v1, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->heldItem:I

    if-nez v1, :cond_17

    const-string v0, "None"

    :goto_b
    move-object v2, v0

    goto :goto_c

    :cond_17
    if-nez v0, :cond_18

    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->held:Ljava/lang/String;

    goto :goto_b

    :cond_18
    invoke-virtual {v0, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_b

    :goto_c
    const/16 v5, 0xb

    const/4 v6, 0x0

    const/16 v3, 0x44

    const/16 v4, 0x54

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    .line 308
    const-string v34, "Careful"

    const-string v35, "Quirky"

    const-string v11, "Hardy"

    const-string v12, "Lonely"

    const-string v13, "Brave"

    const-string v14, "Adamant"

    const-string v15, "Naughty"

    const-string v16, "Bold"

    const-string v17, "Docile"

    const-string v18, "Relaxed"

    const-string v19, "Impish"

    const-string v20, "Lax"

    const-string v21, "Timid"

    const-string v22, "Hasty"

    const-string v23, "Serious"

    const-string v24, "Jolly"

    const-string v25, "Naive"

    const-string v26, "Modest"

    const-string v27, "Mild"

    const-string v28, "Quiet"

    const-string v29, "Bashful"

    const-string v30, "Rash"

    const-string v31, "Calm"

    const-string v32, "Gentle"

    const-string v33, "Sassy"

    filled-new-array/range {v11 .. v35}, [Ljava/lang/String;

    move-result-object v0

    .line 309
    iget v1, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->nature:I

    if-ltz v1, :cond_19

    iget v1, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->nature:I

    if-ge v1, v10, :cond_19

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->nature:I

    aget-object v0, v0, v2

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " nature."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v5, 0xb

    const/4 v6, 0x0

    const/16 v3, 0x14

    const/16 v4, 0x6c

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    .line 310
    :cond_19
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->data:Lorg/json/JSONObject;

    const-string v1, "locations"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_1a

    const-string v0, ""

    goto :goto_d

    :cond_1a
    iget v1, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->metLocation:I

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_d
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1b

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Met in "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " at <LV> "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->metLevel:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v5, 0xb

    const/4 v6, 0x0

    const/16 v3, 0x14

    const/16 v4, 0x78

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    .line 311
    :cond_1b
    goto/16 :goto_14

    :cond_1c
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->page:I

    const-string v3, "/"

    if-ne v0, v10, :cond_22

    .line 312
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v5, 0xb

    const/4 v11, 0x0

    const/16 v3, 0x7b

    const/16 v17, 0x10

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v36, v4

    move/from16 v4, v17

    move v6, v11

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->right(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    invoke-direct {v7, v8, v9}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->summaryBars(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)V

    .line 313
    iget v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->attack:I

    iget v1, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->defense:I

    iget v2, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->spAttack:I

    iget v3, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->spDefense:I

    iget v4, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->speed:I

    filled-new-array {v0, v1, v2, v3, v4}, [I

    move-result-object v11

    filled-new-array {v12, v10, v14, v15, v13}, [I

    move-result-object v10

    move v13, v12

    :goto_e
    const/4 v0, 0x5

    if-ge v13, v0, :cond_20

    iget v1, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->nature:I

    if-ltz v1, :cond_1e

    iget v1, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->nature:I

    const/16 v14, 0x19

    if-ge v1, v14, :cond_1f

    iget v1, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->nature:I

    div-int/2addr v1, v0

    iget v2, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->nature:I

    rem-int/2addr v2, v0

    if-eq v1, v2, :cond_1f

    aget v1, v10, v13

    iget v2, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->nature:I

    div-int/2addr v2, v0

    if-ne v1, v2, :cond_1d

    move/from16 v5, v16

    goto :goto_f

    :cond_1d
    aget v1, v10, v13

    iget v2, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->nature:I

    rem-int/2addr v2, v0

    if-ne v1, v2, :cond_1f

    move/from16 v5, v18

    goto :goto_f

    :cond_1e
    const/16 v14, 0x19

    :cond_1f
    const/16 v0, 0xb

    move v5, v0

    :goto_f
    aget v0, v11, v13

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    mul-int/lit8 v0, v13, 0xc

    add-int/lit8 v4, v0, 0x24

    const/4 v6, 0x0

    const/16 v3, 0x6f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->right(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    add-int/lit8 v13, v13, 0x1

    goto :goto_e

    .line 314
    :cond_20
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v10

    const/16 v0, 0x90

    const/16 v1, 0x78

    const/16 v2, 0x40

    const/16 v3, 0x68

    invoke-virtual {v8, v2, v3, v0, v1}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    iget v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experience:I

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    const/16 v5, 0xb

    const/4 v6, 0x0

    const/16 v3, 0x41

    const/16 v4, 0x6c

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    iget v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experienceNextLevel:I

    iget v1, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experience:I

    sub-int/2addr v0, v1

    invoke-static {v12, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x91

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->right(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    invoke-virtual {v8, v10}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 315
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->abilities:Lorg/json/JSONObject;

    iget v1, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ability:I

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v9

    if-eqz v9, :cond_21

    move-object/from16 v10, v36

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v5, 0xb

    const/4 v6, 0x0

    const/16 v3, 0x1c

    const/16 v4, 0x7a

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    const-string v0, "description"

    invoke-virtual {v9, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x88

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    .line 316
    :cond_21
    goto/16 :goto_14

    .line 317
    :cond_22
    move-object v10, v4

    :goto_10
    if-ge v12, v15, :cond_27

    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    aget v13, v0, v12

    mul-int/lit8 v0, v12, 0x1c

    add-int/lit8 v14, v0, 0x15

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moves:Lorg/json/JSONObject;

    invoke-static {v13}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    if-nez v13, :cond_23

    const-string v0, "-"

    :goto_11
    move-object v2, v0

    goto :goto_12

    :cond_23
    if-nez v6, :cond_24

    const-string v0, "?"

    goto :goto_11

    :cond_24
    invoke-virtual {v6, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_11

    :goto_12
    const/16 v16, 0x9

    const/16 v18, 0x0

    const/16 v4, 0x2b

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v15, v3

    move v3, v4

    move v4, v14

    move-object/from16 v37, v5

    move/from16 v5, v16

    move-object/from16 v36, v10

    move-object v10, v6

    move/from16 v6, v18

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    add-int/lit8 v16, v14, 0xb

    const/16 v5, 0x9

    const/4 v6, 0x1

    const-string v2, "PP"

    const/16 v3, 0x42

    move/from16 v4, v16

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    if-nez v13, :cond_25

    const/16 v5, 0x9

    const/4 v6, 0x0

    const-string v2, "--"

    const/16 v3, 0x4d

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v4, v16

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    move-object/from16 v1, v37

    goto :goto_13

    :cond_25
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->pp:[I

    aget v1, v1, v12

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxPp:[I

    aget v1, v1, v12

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v5, 0x9

    const/4 v6, 0x0

    const/16 v3, 0x6c

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v4, v16

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->right(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    if-eqz v10, :cond_26

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v1, v37

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "type"

    invoke-virtual {v10, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    add-int/lit8 v14, v14, -0x2

    const/16 v2, 0x8

    invoke-direct {v7, v8, v0, v2, v14}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    goto :goto_13

    :cond_26
    move-object/from16 v1, v37

    :goto_13
    add-int/lit8 v12, v12, 0x1

    move-object v5, v1

    move-object v3, v15

    move-object/from16 v10, v36

    const/4 v15, 0x4

    goto/16 :goto_10

    .line 318
    :cond_27
    iget-boolean v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moving:Z

    if-eqz v0, :cond_28

    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moveCursor:I

    const/16 v1, 0x1c

    mul-int/2addr v0, v1

    add-int/lit8 v4, v0, 0x15

    const/16 v5, 0x9

    const/4 v6, 0x0

    const-string v2, "\u25b6"

    const/16 v3, 0x22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    .line 320
    :cond_28
    :goto_14
    return-void

    .line 289
    :cond_29
    :goto_15
    return-void
.end method

.method private summaryBars(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)V
    .locals 11

    .line 343
    iget v0, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    mul-int/lit8 v0, v0, 0x5

    iget v1, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-gt v0, v1, :cond_0

    goto :goto_0

    :cond_0
    iget v0, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    mul-int/2addr v0, v2

    iget v1, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    if-gt v0, v1, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    move v2, v3

    .line 344
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "summary_hp/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x9

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".png"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/16 v4, 0x42

    const/16 v5, 0x1d

    invoke-direct {p0, p1, v1, v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v4, 0xa

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/16 v4, 0x4a

    invoke-direct {p0, p1, v1, v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 345
    iget v1, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    iget v4, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    const/4 v6, 0x6

    invoke-static {v1, v4, v6, v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->nativeBar(IIII)I

    move-result v1

    .line 346
    move v4, v3

    :goto_1
    const/16 v7, 0x8

    if-ge v4, v6, :cond_2

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    mul-int/lit8 v9, v4, 0x8

    sub-int v10, v1, v9

    invoke-static {v7, v10}, Ljava/lang/Math;->min(II)I

    move-result v7

    invoke-static {v3, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    add-int/lit8 v9, v9, 0x52

    invoke-direct {p0, p1, v7, v9, v5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x82

    invoke-direct {p0, p1, v0, v1, v5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 347
    const-string v0, "summary_exp/9.png"

    const/16 v1, 0x87

    const/16 v4, 0x78

    invoke-direct {p0, p1, v0, v1, v4}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    const-string v0, "summary_exp/10.png"

    const/16 v1, 0x8f

    invoke-direct {p0, p1, v0, v1, v4}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 348
    iget v0, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experienceNextLevel:I

    iget v1, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experienceAtLevel:I

    sub-int/2addr v0, v1

    iget v1, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    const/16 v5, 0x63

    if-le v1, v5, :cond_3

    move p2, v3

    goto :goto_2

    :cond_3
    iget v1, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experience:I

    iget p2, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experienceAtLevel:I

    sub-int/2addr v1, p2

    invoke-static {v1, v0, v7, v7}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->nativeBar(IIII)I

    move-result p2

    .line 349
    :goto_2
    move v0, v3

    :goto_3
    if-ge v0, v7, :cond_4

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "summary_exp/"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    mul-int/lit8 v5, v0, 0x8

    sub-int v6, p2, v5

    invoke-static {v7, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-static {v3, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    add-int/lit16 v5, v5, 0x97

    invoke-direct {p0, p1, v1, v5, v4}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_4
    const-string p2, "summary_exp/11.png"

    const/16 v0, 0xd7

    invoke-direct {p0, p1, p2, v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 350
    return-void
.end method

.method private text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V
    .locals 9

    .line 207
    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    move v3, v2

    :goto_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v1, v4, :cond_2

    invoke-virtual {p2, v1}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0xa

    if-ne v4, v5, :cond_0

    add-int/lit8 v2, v2, 0x10

    move v3, v0

    goto :goto_1

    :cond_0
    add-int/lit8 v5, v1, 0x1

    invoke-virtual {p2, v1, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0x3c

    if-ne v4, v6, :cond_1

    const/16 v4, 0x3e

    invoke-virtual {p2, v4, v1}, Ljava/lang/String;->indexOf(II)I

    move-result v4

    if-ltz v4, :cond_1

    add-int/lit8 v5, v4, 0x1

    invoke-virtual {p2, v1, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    move v1, v4

    :cond_1
    invoke-direct {p0, v5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->code(Ljava/lang/String;)I

    move-result v4

    invoke-direct {p0, v4, p6, p5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->glyph(IZI)Landroid/graphics/Bitmap;

    move-result-object v5

    add-int v6, p3, v3

    int-to-float v6, v6

    add-int v7, p4, v2

    int-to-float v7, v7

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v5, v6, v7, v8}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    invoke-direct {p0, v4, p6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->advance(IZ)I

    move-result v4

    add-int/2addr v3, v4

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 208
    :cond_2
    return-void
.end method

.method private update()V
    .locals 1

    .line 77
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->invalidate()V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->changed:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->changed:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method

.method private width(Ljava/lang/String;Z)I
    .locals 5

    .line 204
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v0, v2, :cond_1

    add-int/lit8 v2, v0, 0x1

    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x3c

    if-ne v3, v4, :cond_0

    const/16 v3, 0x3e

    invoke-virtual {p1, v3, v0}, Ljava/lang/String;->indexOf(II)I

    move-result v3

    if-ltz v3, :cond_0

    add-int/lit8 v2, v3, 0x1

    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    move v0, v3

    :cond_0
    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->code(Ljava/lang/String;)I

    move-result v2

    invoke-direct {p0, v2, p2}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->advance(IZ)I

    move-result v2

    add-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method private wrap(Ljava/lang/String;I)Ljava/lang/String;
    .locals 10

    .line 211
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v1, 0x20

    const/16 v2, 0xa

    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    const-string v1, " "

    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v3, p1

    const-string v4, ""

    const/4 v5, 0x0

    move v6, v5

    :goto_0
    if-ge v6, v3, :cond_2

    aget-object v7, p1, v6

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_0

    move-object v8, v7

    goto :goto_1

    :cond_0
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    :goto_1
    invoke-direct {p0, v8, v5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->width(Ljava/lang/String;Z)I

    move-result v9

    if-le v9, p2, :cond_1

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_1

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-object v4, v7

    goto :goto_2

    :cond_1
    move-object v4, v8

    :goto_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_2
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public bag(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;",
            ">;)V"
        }
    .end annotation

    .line 68
    if-nez p1, :cond_0

    return-void

    :cond_0
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->pockets:Ljava/util/List;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->bagAvailable:Z

    const-string v0, ""

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->unavailable:Ljava/lang/String;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->mode:Ljava/lang/String;

    const-string v1, "Bag"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->ready:Z

    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->choosingTarget:Z

    if-nez p1, :cond_1

    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->resultParty:Z

    if-nez p1, :cond_1

    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moving:Z

    if-nez p1, :cond_1

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->currentItems()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->adjustScroll()V

    :cond_1
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->update()V

    .line 69
    return-void
.end method

.method public button(I)V
    .locals 16

    .line 86
    move-object/from16 v6, p0

    move/from16 v0, p1

    iget-boolean v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->ready:Z

    if-nez v1, :cond_0

    return-void

    .line 87
    :cond_0
    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->message:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const-string v2, "use"

    const-string v3, "Bag"

    const/4 v7, -0x1

    const/4 v4, 0x2

    const/4 v8, 0x0

    const/4 v5, 0x1

    if-nez v1, :cond_4

    if-eq v0, v5, :cond_1

    if-ne v0, v4, :cond_3

    :cond_1
    const-string v1, ""

    iput-object v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->message:Ljava/lang/String;

    iget-boolean v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->resultParty:Z

    if-eqz v1, :cond_3

    iput-boolean v8, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->resultParty:Z

    iput v7, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->selected:I

    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->mode:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->lastAction:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    if-ne v0, v5, :cond_2

    iput-boolean v5, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->choosingTarget:Z

    goto :goto_0

    :cond_2
    iput-boolean v8, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->choosingTarget:Z

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->bagCursor:I

    iput v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->bagScroll:I

    iput v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->scroll:I

    :cond_3
    :goto_0
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->update()V

    return-void

    .line 88
    :cond_4
    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->tossStage:I

    const/16 v9, 0x20

    const/16 v10, 0x10

    const/16 v11, 0x80

    const/16 v12, 0x40

    if-eqz v1, :cond_f

    .line 89
    if-ne v0, v4, :cond_5

    iput v8, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->tossStage:I

    goto :goto_4

    .line 90
    :cond_5
    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->tossStage:I

    if-ne v1, v5, :cond_b

    if-eq v0, v12, :cond_7

    if-eq v0, v11, :cond_7

    if-eq v0, v10, :cond_7

    if-ne v0, v9, :cond_6

    goto :goto_1

    :cond_6
    if-ne v0, v5, :cond_e

    iput v4, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->tossStage:I

    iput v8, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->tossRow:I

    goto :goto_4

    :cond_7
    :goto_1
    if-ne v0, v10, :cond_8

    const/16 v7, 0xa

    goto :goto_2

    :cond_8
    if-ne v0, v9, :cond_9

    const/16 v7, -0xa

    goto :goto_2

    :cond_9
    if-ne v0, v12, :cond_a

    move v7, v5

    :cond_a
    :goto_2
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->tossMaximum:I

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->tossQuantity:I

    add-int/2addr v1, v7

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->tossQuantity:I

    goto :goto_4

    .line 91
    :cond_b
    if-eq v0, v12, :cond_d

    if-ne v0, v11, :cond_c

    goto :goto_3

    .line 92
    :cond_c
    if-ne v0, v5, :cond_e

    iput v8, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->tossStage:I

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->tossRow:I

    if-nez v0, :cond_e

    iget v3, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->pendingItem:I

    iget v4, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->tossQuantity:I

    iget v5, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->tossMaximum:I

    const-string v1, "toss"

    const/4 v2, 0x0

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    goto :goto_4

    .line 91
    :cond_d
    :goto_3
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->tossRow:I

    sub-int/2addr v5, v0

    iput v5, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->tossRow:I

    .line 93
    :cond_e
    :goto_4
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->update()V

    return-void

    .line 95
    :cond_f
    iget-boolean v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->choosingTarget:Z

    const-string v13, "teach"

    const/4 v14, 0x4

    if-eqz v1, :cond_22

    .line 96
    if-ne v0, v4, :cond_10

    iput-boolean v8, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->choosingTarget:Z

    iput v7, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->targetFrom:I

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->mode:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->bagCursor:I

    iput v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->bagScroll:I

    iput v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->scroll:I

    goto/16 :goto_d

    .line 97
    :cond_10
    if-eq v0, v12, :cond_1f

    if-ne v0, v11, :cond_11

    goto/16 :goto_b

    .line 98
    :cond_11
    if-eq v0, v10, :cond_1d

    if-ne v0, v9, :cond_12

    goto/16 :goto_a

    .line 99
    :cond_12
    if-ne v0, v5, :cond_21

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->party:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_21

    .line 100
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->party:Ljava/util/List;

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    .line 101
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->targetFrom:I

    if-ltz v0, :cond_13

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->party:Ljava/util/List;

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->targetFrom:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    iget v4, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    iget-wide v0, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->personality:J

    long-to-int v5, v0

    iget v9, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    const-string v1, "switch"

    move-object/from16 v0, p0

    move v3, v4

    move v4, v5

    move v5, v9

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    goto/16 :goto_9

    .line 102
    :cond_13
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->pendingAction:Ljava/lang/String;

    invoke-virtual {v0, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 103
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->items:Lorg/json/JSONObject;

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->pendingItem:I

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "move"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    .line 104
    invoke-direct {v6, v3, v0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->compatible(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;Lorg/json/JSONObject;)Z

    move-result v0

    if-nez v0, :cond_14

    const-string v0, "It is not compatible."

    invoke-virtual {v6, v0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->result(Ljava/lang/String;)V

    return-void

    .line 105
    :cond_14
    iget-object v0, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    array-length v2, v0

    move v9, v8

    :goto_5
    if-ge v9, v2, :cond_16

    aget v10, v0, v9

    if-ne v10, v1, :cond_15

    const-string v0, "It already knows this move."

    invoke-virtual {v6, v0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->result(Ljava/lang/String;)V

    return-void

    :cond_15
    add-int/lit8 v9, v9, 0x1

    goto :goto_5

    .line 106
    :cond_16
    move v0, v8

    :goto_6
    if-ge v0, v14, :cond_18

    iget-object v1, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    aget v1, v1, v0

    if-nez v1, :cond_17

    move v9, v0

    goto :goto_7

    :cond_17
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    :cond_18
    move v9, v7

    .line 107
    :goto_7
    if-ltz v9, :cond_19

    iget v4, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->pendingItem:I

    const/4 v5, 0x0

    const-string v1, "teach"

    move-object/from16 v0, p0

    move-object v2, v3

    move v3, v4

    move v4, v9

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    goto :goto_8

    .line 108
    :cond_19
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    iput v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->selected:I

    iput v4, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->page:I

    iput-boolean v5, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moving:Z

    iput v5, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->choosingMove:I

    iput v8, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moveCursor:I

    .line 109
    :goto_8
    goto :goto_9

    .line 110
    :cond_1a
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->pendingAction:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->pendingItem:I

    const/16 v1, 0x22

    if-eq v0, v1, :cond_1b

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->pendingItem:I

    const/16 v1, 0x23

    if-eq v0, v1, :cond_1b

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->pendingItem:I

    const/16 v1, 0x8a

    if-eq v0, v1, :cond_1b

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->pendingItem:I

    const/16 v1, 0x45

    if-eq v0, v1, :cond_1b

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->pendingItem:I

    const/16 v1, 0x47

    if-ne v0, v1, :cond_1c

    :cond_1b
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    iput v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->selected:I

    iput v4, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->page:I

    iput-boolean v5, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moving:Z

    iput v4, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->choosingMove:I

    iput v8, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moveCursor:I

    goto :goto_9

    .line 111
    :cond_1c
    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->pendingAction:Ljava/lang/String;

    iget v4, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->pendingItem:I

    const/4 v5, 0x0

    const/4 v9, 0x0

    move-object/from16 v0, p0

    move-object v2, v3

    move v3, v4

    move v4, v5

    move v5, v9

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    .line 112
    :goto_9
    iput-boolean v8, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->choosingTarget:Z

    iput v7, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->targetFrom:I

    goto :goto_d

    .line 98
    :cond_1d
    :goto_a
    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->party:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    iget v2, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    if-ne v0, v10, :cond_1e

    move v7, v5

    :cond_1e
    add-int/2addr v2, v7

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v8, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    goto :goto_d

    .line 97
    :cond_1f
    :goto_b
    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->party:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    iget v2, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    if-ne v0, v12, :cond_20

    goto :goto_c

    :cond_20
    move v7, v5

    :goto_c
    add-int/2addr v2, v7

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v8, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    .line 113
    :cond_21
    :goto_d
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->update()V

    return-void

    .line 115
    :cond_22
    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->choosingMove:I

    const/4 v15, 0x3

    if-ne v1, v4, :cond_28

    .line 116
    if-ne v0, v4, :cond_23

    iput v8, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->choosingMove:I

    iput-boolean v5, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->choosingTarget:Z

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->selected:I

    iput v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    goto :goto_f

    .line 117
    :cond_23
    if-eq v0, v12, :cond_25

    if-ne v0, v11, :cond_24

    goto :goto_e

    .line 118
    :cond_24
    if-ne v0, v5, :cond_27

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->party:Ljava/util/List;

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->selected:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moveCursor:I

    aget v0, v0, v1

    if-eqz v0, :cond_27

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->party:Ljava/util/List;

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->selected:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    iget v3, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->pendingItem:I

    iget v4, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moveCursor:I

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->party:Ljava/util/List;

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->selected:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moveCursor:I

    aget v5, v0, v1

    const-string v1, "use"

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    goto :goto_f

    .line 117
    :cond_25
    :goto_e
    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moveCursor:I

    if-ne v0, v12, :cond_26

    move v5, v15

    :cond_26
    add-int/2addr v1, v5

    rem-int/2addr v1, v14

    iput v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moveCursor:I

    .line 119
    :cond_27
    :goto_f
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->update()V

    return-void

    .line 121
    :cond_28
    iget-boolean v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moving:Z

    if-eqz v1, :cond_37

    .line 122
    if-ne v0, v4, :cond_2a

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moveFrom:I

    if-ltz v0, :cond_29

    iput v7, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moveFrom:I

    goto/16 :goto_16

    :cond_29
    iput-boolean v8, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moving:Z

    iput v8, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->choosingMove:I

    goto/16 :goto_16

    .line 123
    :cond_2a
    if-eq v0, v12, :cond_32

    if-ne v0, v11, :cond_2b

    goto/16 :goto_13

    .line 124
    :cond_2b
    if-eq v0, v5, :cond_2c

    if-ne v0, v14, :cond_36

    :cond_2c
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moveCursor:I

    if-ge v0, v14, :cond_31

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->party:Ljava/util/List;

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->selected:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moveCursor:I

    aget v0, v0, v1

    if-nez v0, :cond_2d

    goto :goto_11

    :cond_2d
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->choosingMove:I

    if-eqz v0, :cond_2f

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->party:Ljava/util/List;

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->selected:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->choosingMove:I

    if-ne v0, v5, :cond_2e

    move-object v1, v13

    goto :goto_10

    :cond_2e
    move-object v1, v2

    :goto_10
    iget v4, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->pendingItem:I

    iget v5, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moveCursor:I

    iget-object v0, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    iget v2, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moveCursor:I

    aget v7, v0, v2

    move-object/from16 v0, p0

    move-object v2, v3

    move v3, v4

    move v4, v5

    move v5, v7

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    goto :goto_16

    :cond_2f
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moveFrom:I

    if-gez v0, :cond_30

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moveCursor:I

    iput v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moveFrom:I

    goto :goto_16

    :cond_30
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->party:Ljava/util/List;

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->selected:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    iget v4, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moveFrom:I

    iget v5, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moveCursor:I

    const-string v1, "move"

    const/4 v3, 0x0

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    goto :goto_12

    :cond_31
    :goto_11
    iput-boolean v8, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moving:Z

    iput v8, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->choosingMove:I

    :goto_12
    iput v7, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moveFrom:I

    goto :goto_16

    .line 123
    :cond_32
    :goto_13
    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->party:Ljava/util/List;

    iget v2, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->selected:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    array-length v2, v1

    move v3, v8

    move v4, v3

    :goto_14
    if-ge v3, v2, :cond_34

    aget v9, v1, v3

    if-eqz v9, :cond_33

    add-int/lit8 v4, v4, 0x1

    :cond_33
    add-int/lit8 v3, v3, 0x1

    goto :goto_14

    :cond_34
    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moveCursor:I

    if-ne v0, v12, :cond_35

    goto :goto_15

    :cond_35
    move v7, v5

    :goto_15
    add-int/2addr v1, v7

    invoke-static {v4, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v8, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moveCursor:I

    .line 125
    :cond_36
    :goto_16
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->update()V

    return-void

    .line 127
    :cond_37
    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->options:[Ljava/lang/String;

    const-string v2, "Cancel"

    if-eqz v1, :cond_3f

    .line 128
    const/4 v1, 0x0

    if-ne v0, v4, :cond_38

    iput-object v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->options:[Ljava/lang/String;

    goto :goto_18

    .line 129
    :cond_38
    if-eq v0, v12, :cond_3c

    if-ne v0, v11, :cond_39

    goto :goto_17

    .line 130
    :cond_39
    if-ne v0, v5, :cond_3e

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->options:[Ljava/lang/String;

    iget v3, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->optionRow:I

    aget-object v0, v0, v3

    iput-object v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->options:[Ljava/lang/String;

    iget-boolean v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->sortMenu:Z

    const-string v3, "Yes"

    if-eqz v1, :cond_3a

    iput-boolean v8, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->sortMenu:Z

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3e

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->optionRow:I

    iput v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->sortOrder:I

    iput-boolean v5, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->sortConfirm:Z

    const-string v0, "No"

    filled-new-array {v3, v0}, [Ljava/lang/String;

    move-result-object v0

    iput-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->options:[Ljava/lang/String;

    iput v8, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->optionRow:I

    goto :goto_18

    :cond_3a
    iget-boolean v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->sortConfirm:Z

    if-eqz v1, :cond_3b

    iput-boolean v8, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->sortConfirm:Z

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3e

    iput v8, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->scroll:I

    iput v8, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    iget v4, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->pocket:I

    iget v5, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->sortOrder:I

    const-string v1, "sort"

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    goto :goto_18

    :cond_3b
    invoke-direct {v6, v0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->command(Ljava/lang/String;)V

    goto :goto_18

    .line 129
    :cond_3c
    :goto_17
    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->optionRow:I

    if-ne v0, v12, :cond_3d

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->options:[Ljava/lang/String;

    array-length v0, v0

    add-int/lit8 v5, v0, -0x1

    :cond_3d
    add-int/2addr v1, v5

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->options:[Ljava/lang/String;

    array-length v0, v0

    rem-int/2addr v1, v0

    iput v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->optionRow:I

    .line 131
    :cond_3e
    :goto_18
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->update()V

    return-void

    .line 133
    :cond_3f
    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->mode:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/16 v3, 0x200

    const/16 v13, 0x100

    if-nez v1, :cond_51

    iget-boolean v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->choosingItem:Z

    if-eqz v1, :cond_40

    goto/16 :goto_1e

    .line 144
    :cond_40
    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->selected:I

    if-ltz v1, :cond_4a

    .line 145
    if-ne v0, v4, :cond_41

    iput v7, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->selected:I

    goto/16 :goto_22

    .line 146
    :cond_41
    if-eq v0, v10, :cond_47

    if-eq v0, v9, :cond_47

    if-eq v0, v13, :cond_47

    if-ne v0, v3, :cond_42

    goto :goto_19

    .line 147
    :cond_42
    if-ne v0, v5, :cond_44

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->page:I

    if-nez v0, :cond_43

    iput v7, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->selected:I

    goto/16 :goto_22

    :cond_43
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->page:I

    if-ne v0, v4, :cond_60

    iput-boolean v5, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moving:Z

    iput v8, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moveCursor:I

    iput v7, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moveFrom:I

    goto/16 :goto_22

    .line 148
    :cond_44
    if-eq v0, v12, :cond_45

    if-ne v0, v11, :cond_60

    :cond_45
    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->party:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_60

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->selected:I

    if-ne v0, v12, :cond_46

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->party:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v5, v0, -0x1

    :cond_46
    add-int/2addr v1, v5

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->party:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    rem-int/2addr v1, v0

    iput v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->selected:I

    goto/16 :goto_22

    .line 146
    :cond_47
    :goto_19
    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->page:I

    if-eq v0, v9, :cond_49

    if-ne v0, v13, :cond_48

    goto :goto_1a

    :cond_48
    move v7, v5

    :cond_49
    :goto_1a
    add-int/2addr v1, v7

    invoke-static {v4, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v8, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->page:I

    goto/16 :goto_22

    .line 150
    :cond_4a
    if-eq v0, v12, :cond_4f

    if-ne v0, v11, :cond_4b

    goto :goto_1c

    .line 151
    :cond_4b
    if-eq v0, v10, :cond_4d

    if-ne v0, v9, :cond_4c

    goto :goto_1b

    .line 152
    :cond_4c
    if-ne v0, v5, :cond_60

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->party:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_60

    const-string v0, "Switch"

    const-string v1, "Item"

    const-string v3, "Summary"

    filled-new-array {v3, v0, v1, v2}, [Ljava/lang/String;

    move-result-object v0

    iput-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->options:[Ljava/lang/String;

    iput v8, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->optionRow:I

    goto/16 :goto_22

    .line 151
    :cond_4d
    :goto_1b
    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    if-ne v0, v10, :cond_4e

    move v7, v5

    :cond_4e
    add-int/2addr v1, v7

    if-ltz v1, :cond_60

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->party:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_60

    iput v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    goto/16 :goto_22

    .line 150
    :cond_4f
    :goto_1c
    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->party:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    iget v2, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    if-ne v0, v12, :cond_50

    goto :goto_1d

    :cond_50
    move v7, v5

    :goto_1d
    add-int/2addr v2, v7

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v8, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    goto/16 :goto_22

    .line 134
    :cond_51
    :goto_1e
    const/16 v1, 0x8

    if-ne v0, v1, :cond_52

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->bagDetail:I

    if-nez v1, :cond_52

    iget-boolean v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->choosingItem:Z

    if-nez v1, :cond_52

    iput-boolean v5, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->sortMenu:Z

    const-string v0, "Type"

    const-string v1, "Amount"

    const-string v3, "Name"

    filled-new-array {v3, v0, v1, v2}, [Ljava/lang/String;

    move-result-object v0

    iput-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->options:[Ljava/lang/String;

    iput v8, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->optionRow:I

    goto/16 :goto_22

    .line 135
    :cond_52
    if-ne v0, v4, :cond_53

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->bagDetail:I

    if-eqz v1, :cond_53

    iput v8, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->bagDetail:I

    iput v8, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->scroll:I

    iput v8, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    goto/16 :goto_22

    .line 136
    :cond_53
    if-eq v0, v10, :cond_54

    if-eq v0, v9, :cond_54

    if-eq v0, v13, :cond_54

    if-ne v0, v3, :cond_57

    :cond_54
    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->bagDetail:I

    if-nez v1, :cond_57

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->pocket:I

    if-eq v0, v10, :cond_55

    if-ne v0, v3, :cond_56

    :cond_55
    move v4, v5

    :cond_56
    add-int/2addr v1, v4

    rem-int/2addr v1, v15

    iput v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->pocket:I

    iput v8, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->scroll:I

    iput v8, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    goto/16 :goto_22

    .line 137
    :cond_57
    if-eq v0, v12, :cond_5e

    if-ne v0, v11, :cond_58

    goto/16 :goto_20

    .line 138
    :cond_58
    if-ne v0, v4, :cond_59

    iget-boolean v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->choosingItem:Z

    if-eqz v1, :cond_59

    iput-boolean v8, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->choosingItem:Z

    goto/16 :goto_22

    .line 139
    :cond_59
    if-ne v0, v5, :cond_5a

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->currentItems()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ne v1, v3, :cond_5a

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->bagDetail:I

    if-eqz v1, :cond_5a

    iput v8, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->bagDetail:I

    iput v8, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->scroll:I

    iput v8, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    goto/16 :goto_22

    .line 140
    :cond_5a
    if-ne v0, v5, :cond_60

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->currentItems()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_60

    .line 141
    iget-boolean v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->choosingItem:Z

    if-eqz v0, :cond_5b

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->party:Ljava/util/List;

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->targetFrom:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->currentItems()Ljava/util/List;

    move-result-object v0

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    const/4 v4, 0x0

    const/4 v5, 0x0

    const-string v1, "give"

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    iput-boolean v8, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->choosingItem:Z

    iput v7, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->targetFrom:I

    goto :goto_22

    .line 142
    :cond_5b
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->bagDetail:I

    const-string v1, "Use"

    if-ne v0, v4, :cond_5c

    new-array v0, v4, [Ljava/lang/String;

    aput-object v1, v0, v8

    aput-object v2, v0, v5

    goto :goto_1f

    :cond_5c
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->pocket:I

    if-ne v0, v5, :cond_5d

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->bagDetail:I

    if-nez v0, :cond_5d

    new-array v0, v15, [Ljava/lang/String;

    aput-object v1, v0, v8

    const-string v1, "Register"

    aput-object v1, v0, v5

    aput-object v2, v0, v4

    goto :goto_1f

    :cond_5d
    new-array v0, v14, [Ljava/lang/String;

    aput-object v1, v0, v8

    const-string v1, "Give"

    aput-object v1, v0, v5

    const-string v1, "Toss"

    aput-object v1, v0, v4

    aput-object v2, v0, v15

    :goto_1f
    iput-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->options:[Ljava/lang/String;

    iput v8, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->optionRow:I

    goto :goto_22

    .line 137
    :cond_5e
    :goto_20
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->currentItems()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    iget v2, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    if-ne v0, v12, :cond_5f

    goto :goto_21

    :cond_5f
    move v7, v5

    :goto_21
    add-int/2addr v2, v7

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v8, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v6, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->adjustScroll()V

    .line 154
    :cond_60
    :goto_22
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->update()V

    .line 155
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 8

    .line 380
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    new-instance v7, Landroid/graphics/Canvas;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->image:Landroid/graphics/Bitmap;

    invoke-direct {v7, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/4 v0, 0x7

    const/16 v1, 0x11

    const/4 v2, 0x2

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {v7, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 381
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->ready:Z

    if-nez v0, :cond_1

    const/16 v4, 0xf0

    const/16 v5, 0x30

    const/4 v2, 0x0

    const/16 v3, 0x38

    move-object v0, p0

    move-object v1, v7

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->frame(Landroid/graphics/Canvas;IIII)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->unavailable:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "Waiting for game RAM..."

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->unavailable:Ljava/lang/String;

    :goto_0
    move-object v2, v0

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/16 v3, 0x8

    const/16 v4, 0x40

    move-object v0, p0

    move-object v1, v7

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)V

    goto :goto_4

    .line 382
    :cond_1
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->resultParty:Z

    if-nez v0, :cond_6

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->choosingTarget:Z

    if-nez v0, :cond_6

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->choosingMove:I

    if-ne v0, v2, :cond_2

    goto :goto_3

    :cond_2
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moving:Z

    if-eqz v0, :cond_3

    :goto_1
    invoke-direct {p0, v7}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->summary(Landroid/graphics/Canvas;)V

    goto :goto_4

    :cond_3
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->mode:Ljava/lang/String;

    const-string v1, "Bag"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->choosingItem:Z

    if-eqz v0, :cond_4

    goto :goto_2

    :cond_4
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->selected:I

    if-ltz v0, :cond_6

    goto :goto_1

    :cond_5
    :goto_2
    invoke-direct {p0, v7}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->bag(Landroid/graphics/Canvas;)V

    goto :goto_4

    :cond_6
    :goto_3
    invoke-direct {p0, v7}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->party(Landroid/graphics/Canvas;)V

    .line 383
    :goto_4
    invoke-direct {p0, v7}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->overlays(Landroid/graphics/Canvas;)V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x43700000    # 240.0f

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x43200000    # 160.0f

    div-float/2addr v2, v3

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->screen:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->getWidth()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v1, v0

    sub-float/2addr v4, v1

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->getHeight()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v0, v3

    sub-float/2addr v6, v0

    div-float/2addr v6, v5

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->getWidth()I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v3, v1

    div-float/2addr v3, v5

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->getHeight()I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v1, v0

    div-float/2addr v1, v5

    invoke-virtual {v2, v4, v6, v3, v1}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->image:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->screen:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {p1, v0, v3, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 384
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 18

    .line 386
    move-object/from16 v0, p0

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->downX:F

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->downY:F

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->downTime:J

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->screen:Landroid/graphics/RectF;

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->downX:F

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->downY:F

    invoke-virtual {v1, v2, v3}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v1

    iput-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->touching:Z

    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->touching:Z

    return v1

    .line 387
    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    const/4 v2, 0x3

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne v1, v2, :cond_1

    iput-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->touching:Z

    return v4

    .line 388
    :cond_1
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    if-eq v1, v4, :cond_2

    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->touching:Z

    return v1

    .line 389
    :cond_2
    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->touching:Z

    if-eqz v1, :cond_2f

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->screen:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3

    goto/16 :goto_12

    :cond_3
    iput-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->touching:Z

    .line 390
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->screen:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->left:F

    sub-float/2addr v1, v5

    const/high16 v5, 0x43700000    # 240.0f

    mul-float/2addr v1, v5

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->screen:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->width()F

    move-result v6

    div-float/2addr v1, v6

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v6

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->screen:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->top:F

    sub-float/2addr v6, v7

    const/high16 v7, 0x43200000    # 160.0f

    mul-float/2addr v6, v7

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->screen:Landroid/graphics/RectF;

    invoke-virtual {v8}, Landroid/graphics/RectF;->height()F

    move-result v8

    div-float/2addr v6, v8

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v8

    iget v9, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->downX:F

    sub-float/2addr v8, v9

    mul-float/2addr v8, v5

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->screen:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->width()F

    move-result v5

    div-float/2addr v8, v5

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    iget v9, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->downY:F

    sub-float/2addr v5, v9

    mul-float/2addr v5, v7

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->screen:Landroid/graphics/RectF;

    invoke-virtual {v9}, Landroid/graphics/RectF;->height()F

    move-result v9

    div-float/2addr v5, v9

    .line 391
    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v9

    const/high16 v10, 0x41800000    # 16.0f

    cmpl-float v9, v9, v10

    const/4 v11, 0x0

    const/high16 v12, 0x3fa00000    # 1.25f

    const/16 v14, 0x10

    if-lez v9, :cond_5

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v9

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v15

    mul-float/2addr v15, v12

    cmpl-float v9, v9, v15

    if-lez v9, :cond_5

    cmpg-float v1, v8, v11

    if-gez v1, :cond_4

    move v13, v14

    goto :goto_0

    :cond_4
    const/16 v13, 0x20

    :goto_0
    invoke-virtual {v0, v13}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->button(I)V

    return v4

    .line 392
    :cond_5
    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v9

    cmpl-float v9, v9, v10

    const/16 v15, 0x80

    const/16 v13, 0x40

    if-lez v9, :cond_7

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v9

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v8

    mul-float/2addr v8, v12

    cmpl-float v8, v9, v8

    if-lez v8, :cond_7

    cmpg-float v1, v5, v11

    if-gez v1, :cond_6

    goto :goto_1

    :cond_6
    move v15, v13

    :goto_1
    invoke-virtual {v0, v15}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->button(I)V

    return v4

    .line 393
    :cond_7
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v8

    iget-wide v11, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->downTime:J

    sub-long/2addr v8, v11

    const-wide/16 v11, 0x1f4

    cmp-long v5, v8, v11

    const/4 v8, 0x2

    if-ltz v5, :cond_8

    invoke-virtual {v0, v8}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->button(I)V

    return v4

    .line 394
    :cond_8
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->message:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_9

    invoke-virtual {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->button(I)V

    return v4

    .line 395
    :cond_9
    iget v5, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->choosingMove:I

    const/high16 v9, 0x42a00000    # 80.0f

    const/high16 v11, 0x43080000    # 136.0f

    if-ne v5, v8, :cond_b

    cmpl-float v1, v1, v11

    if-ltz v1, :cond_a

    cmpl-float v1, v6, v9

    if-ltz v1, :cond_a

    const/high16 v1, 0x42b00000    # 88.0f

    sub-float/2addr v6, v1

    float-to-int v1, v6

    div-int/2addr v1, v14

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moveCursor:I

    invoke-virtual {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->button(I)V

    goto :goto_2

    :cond_a
    invoke-virtual {v0, v8}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->button(I)V

    :goto_2
    return v4

    .line 396
    :cond_b
    iget v5, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->tossStage:I

    const/high16 v12, 0x43000000    # 128.0f

    if-eqz v5, :cond_11

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->tossStage:I

    if-ne v2, v4, :cond_e

    const/high16 v2, 0x43380000    # 184.0f

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_c

    cmpg-float v2, v6, v12

    if-gez v2, :cond_c

    invoke-virtual {v0, v13}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->button(I)V

    goto :goto_5

    :cond_c
    if-ltz v1, :cond_d

    const/high16 v1, 0x43100000    # 144.0f

    cmpl-float v1, v6, v1

    if-ltz v1, :cond_d

    invoke-virtual {v0, v15}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->button(I)V

    goto :goto_5

    :cond_d
    :goto_3
    invoke-virtual {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->button(I)V

    goto :goto_5

    :cond_e
    const/high16 v2, 0x43300000    # 176.0f

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_10

    const/high16 v1, 0x42e00000    # 112.0f

    cmpl-float v1, v6, v1

    if-ltz v1, :cond_10

    cmpg-float v1, v6, v11

    if-gez v1, :cond_f

    goto :goto_4

    :cond_f
    move v3, v4

    :goto_4
    iput v3, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->tossRow:I

    goto :goto_3

    :cond_10
    :goto_5
    return v4

    .line 397
    :cond_11
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->options:[Ljava/lang/String;

    const-string v11, "Bag"

    if-eqz v5, :cond_14

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->mode:Ljava/lang/String;

    invoke-virtual {v2, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_12

    const/16 v2, 0xa8

    goto :goto_6

    :cond_12
    const/16 v2, 0x98

    :goto_6
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->options:[Ljava/lang/String;

    array-length v5, v5

    mul-int/2addr v5, v14

    add-int/2addr v5, v14

    rsub-int v5, v5, 0xa0

    int-to-float v2, v2

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_13

    int-to-float v1, v5

    cmpl-float v2, v6, v1

    if-ltz v2, :cond_13

    cmpg-float v2, v6, v7

    if-gez v2, :cond_13

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->options:[Ljava/lang/String;

    array-length v2, v2

    sub-int/2addr v2, v4

    sub-float/2addr v6, v1

    const/high16 v1, 0x41000000    # 8.0f

    sub-float/2addr v6, v1

    float-to-int v1, v6

    div-int/2addr v1, v14

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->optionRow:I

    invoke-virtual {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->button(I)V

    :cond_13
    return v4

    .line 398
    :cond_14
    iget-boolean v5, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->choosingTarget:Z

    const/16 v7, 0x8

    const/high16 v13, 0x42f00000    # 120.0f

    if-eqz v5, :cond_19

    cmpg-float v2, v6, v12

    if-gez v2, :cond_17

    cmpg-float v1, v1, v13

    if-gez v1, :cond_15

    move v7, v3

    :cond_15
    int-to-float v2, v7

    sub-float/2addr v6, v2

    float-to-int v2, v6

    div-int/lit8 v2, v2, 0x28

    mul-int/2addr v2, v8

    if-gez v1, :cond_16

    goto :goto_7

    :cond_16
    move v3, v4

    :goto_7
    add-int/2addr v2, v3

    if-ltz v2, :cond_18

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->party:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v2, v1, :cond_18

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    invoke-virtual {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->button(I)V

    goto :goto_8

    :cond_17
    invoke-virtual {v0, v8}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->button(I)V

    :cond_18
    :goto_8
    return v4

    .line 399
    :cond_19
    iget-boolean v5, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moving:Z

    const/high16 v15, 0x43470000    # 199.0f

    const/high16 v16, 0x43020000    # 130.0f

    const/high16 v17, 0x41900000    # 18.0f

    if-eqz v5, :cond_1d

    cmpg-float v5, v6, v10

    if-gez v5, :cond_1a

    cmpl-float v5, v1, v15

    if-ltz v5, :cond_1a

    :goto_9
    invoke-virtual {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->button(I)V

    goto :goto_a

    :cond_1a
    cmpg-float v1, v1, v13

    if-gez v1, :cond_1b

    cmpl-float v5, v6, v17

    if-ltz v5, :cond_1b

    cmpg-float v5, v6, v16

    if-gez v5, :cond_1b

    sub-float v6, v6, v17

    float-to-int v1, v6

    div-int/lit8 v1, v1, 0x1c

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moveCursor:I

    goto :goto_9

    :cond_1b
    if-gez v1, :cond_1c

    cmpl-float v1, v6, v16

    if-ltz v1, :cond_1c

    invoke-virtual {v0, v8}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->button(I)V

    :cond_1c
    :goto_a
    return v4

    .line 400
    :cond_1d
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->mode:Ljava/lang/String;

    invoke-virtual {v2, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_29

    iget-boolean v2, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->choosingItem:Z

    if-eqz v2, :cond_1e

    const/16 v2, 0x20

    goto/16 :goto_e

    .line 404
    :cond_1e
    iget v2, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->selected:I

    if-ltz v2, :cond_26

    .line 405
    cmpg-float v2, v6, v10

    if-gez v2, :cond_25

    const/high16 v2, 0x42c80000    # 100.0f

    cmpl-float v2, v1, v2

    if-ltz v2, :cond_1f

    const/high16 v2, 0x43140000    # 148.0f

    cmpg-float v2, v1, v2

    if-gez v2, :cond_1f

    const/high16 v2, 0x42c80000    # 100.0f

    sub-float/2addr v1, v2

    float-to-int v1, v1

    div-int/2addr v1, v14

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->page:I

    goto/16 :goto_11

    :cond_1f
    iget v2, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->page:I

    if-nez v2, :cond_20

    const/high16 v2, 0x43460000    # 198.0f

    cmpl-float v2, v1, v2

    if-ltz v2, :cond_20

    :goto_b
    invoke-virtual {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->button(I)V

    goto/16 :goto_11

    :cond_20
    iget v2, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->page:I

    if-nez v2, :cond_21

    const/high16 v2, 0x43250000    # 165.0f

    cmpl-float v2, v1, v2

    if-ltz v2, :cond_21

    invoke-virtual {v0, v14}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->button(I)V

    goto/16 :goto_11

    :cond_21
    iget v2, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->page:I

    if-ne v2, v4, :cond_23

    const/high16 v2, 0x43500000    # 208.0f

    cmpl-float v2, v1, v2

    if-ltz v2, :cond_23

    const/high16 v2, 0x43540000    # 212.0f

    cmpg-float v1, v1, v2

    if-gez v1, :cond_22

    const/16 v13, 0x20

    goto :goto_c

    :cond_22
    move v13, v14

    :goto_c
    invoke-virtual {v0, v13}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->button(I)V

    goto/16 :goto_11

    :cond_23
    iget v2, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->page:I

    if-ne v2, v8, :cond_24

    cmpl-float v2, v1, v15

    if-ltz v2, :cond_24

    goto :goto_b

    :cond_24
    iget v2, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->page:I

    if-ne v2, v8, :cond_2e

    const/high16 v2, 0x43260000    # 166.0f

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_2e

    const/16 v2, 0x20

    invoke-virtual {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->button(I)V

    goto/16 :goto_11

    .line 406
    :cond_25
    iget v2, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->page:I

    if-ne v2, v8, :cond_2e

    cmpg-float v1, v1, v13

    if-gez v1, :cond_2e

    cmpl-float v1, v6, v17

    if-ltz v1, :cond_2e

    cmpg-float v1, v6, v16

    if-gez v1, :cond_2e

    invoke-virtual {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->button(I)V

    goto/16 :goto_11

    .line 408
    :cond_26
    cmpg-float v2, v6, v12

    if-gez v2, :cond_2e

    cmpg-float v1, v1, v13

    if-gez v1, :cond_27

    move v7, v3

    :cond_27
    int-to-float v2, v7

    sub-float/2addr v6, v2

    float-to-int v2, v6

    div-int/lit8 v2, v2, 0x28

    mul-int/2addr v2, v8

    if-gez v1, :cond_28

    goto :goto_d

    :cond_28
    move v3, v4

    :goto_d
    add-int/2addr v2, v3

    if-ltz v2, :cond_2e

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->party:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v2, v1, :cond_2e

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    invoke-virtual {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->button(I)V

    goto :goto_11

    .line 400
    :cond_29
    const/16 v2, 0x20

    .line 401
    :goto_e
    iget v3, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->bagDetail:I

    if-nez v3, :cond_2a

    const/high16 v3, 0x42580000    # 54.0f

    cmpg-float v3, v1, v3

    if-gez v3, :cond_2a

    const/high16 v3, 0x41c00000    # 24.0f

    cmpl-float v3, v6, v3

    if-ltz v3, :cond_2a

    const/high16 v3, 0x42100000    # 36.0f

    cmpg-float v3, v6, v3

    if-gez v3, :cond_2a

    invoke-virtual {v0, v7}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->button(I)V

    return v4

    .line 402
    :cond_2a
    cmpg-float v3, v1, v9

    if-gez v3, :cond_2c

    const/high16 v3, 0x42200000    # 40.0f

    cmpg-float v1, v1, v3

    if-gez v1, :cond_2b

    move v13, v2

    goto :goto_f

    :cond_2b
    move v13, v14

    :goto_f
    invoke-virtual {v0, v13}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->button(I)V

    return v4

    .line 403
    :cond_2c
    const/high16 v1, 0x41200000    # 10.0f

    cmpl-float v1, v6, v1

    if-ltz v1, :cond_2e

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->bagDetail:I

    if-nez v1, :cond_2d

    const/16 v1, 0x70

    goto :goto_10

    :cond_2d
    const/16 v1, 0x6a

    :goto_10
    int-to-float v1, v1

    cmpg-float v1, v6, v1

    if-gez v1, :cond_2e

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->currentItems()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->scroll:I

    const/high16 v3, 0x41200000    # 10.0f

    sub-float/2addr v6, v3

    float-to-int v3, v6

    div-int/2addr v3, v14

    add-int/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    invoke-virtual {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->button(I)V

    .line 409
    :cond_2e
    :goto_11
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->performClick()Z

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->update()V

    return v4

    .line 389
    :cond_2f
    :goto_12
    return v3
.end method

.method public operations(Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus$Operations;)V
    .locals 0

    .line 63
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->operations:Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus$Operations;

    return-void
.end method

.method public pad(I)V
    .locals 0

    .line 76
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->button(I)V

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

    .line 71
    if-nez p1, :cond_0

    return-void

    :cond_0
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->party:Ljava/util/List;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->partyAvailable:Z

    const-string v0, ""

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->unavailable:Ljava/lang/String;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->mode:Ljava/lang/String;

    const-string v1, "Bag"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->ready:Z

    :cond_1
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->selected:I

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->party:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_2

    const/4 p1, -0x1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->selected:I

    :cond_2
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->mode:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->party:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    :cond_3
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->update()V

    .line 72
    return-void
.end method

.method public partyReady()Z
    .locals 2

    .line 75
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->data:Lorg/json/JSONObject;

    const-string v1, "partyReady"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public performClick()Z
    .locals 1

    .line 411
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    move-result v0

    return v0
.end method

.method public result(Ljava/lang/String;)V
    .locals 1

    .line 64
    const/16 v0, 0xd8

    invoke-direct {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->wrap(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->message:Ljava/lang/String;

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->options:[Ljava/lang/String;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->sortConfirm:Z

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->sortMenu:Z

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moving:Z

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->choosingItem:Z

    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moveFrom:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->targetFrom:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->choosingMove:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->tossStage:I

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->resultParty:Z

    if-nez v0, :cond_0

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->choosingTarget:Z

    :cond_0
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->update()V

    return-void
.end method

.method public show(Ljava/lang/String;I)V
    .locals 1

    .line 73
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->mode:Ljava/lang/String;

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->selected:I

    const/4 p2, 0x0

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->page:I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->selected:I

    if-ltz v0, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->selected:I

    goto :goto_0

    :cond_0
    move v0, p2

    :goto_0
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->cursor:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->scroll:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->options:[Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->message:Ljava/lang/String;

    iput-boolean p2, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->resultParty:Z

    iput-boolean p2, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->sortConfirm:Z

    iput-boolean p2, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->sortMenu:Z

    iput-boolean p2, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moving:Z

    iput-boolean p2, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->choosingItem:Z

    iput-boolean p2, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->choosingTarget:Z

    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->moveFrom:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->targetFrom:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->choosingMove:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->bagDetail:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->tossStage:I

    const-string p2, "Bag"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->bagAvailable:Z

    goto :goto_1

    :cond_1
    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->partyAvailable:Z

    :goto_1
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->ready:Z

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->update()V

    return-void
.end method

.method public supports(Ljava/lang/String;)Z
    .locals 2

    .line 74
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->data:Lorg/json/JSONObject;

    const-string v1, "romMd5"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public unsupported()V
    .locals 1

    .line 66
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->partyAvailable:Z

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->bagAvailable:Z

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->ready:Z

    const-string v0, "This Unbound version\nis unsupported."

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->unavailable:Ljava/lang/String;

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->update()V

    return-void
.end method

.method public waiting()V
    .locals 2

    .line 65
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->mode:Ljava/lang/String;

    const-string v1, "Bag"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->bagAvailable:Z

    goto :goto_0

    :cond_0
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->partyAvailable:Z

    :goto_0
    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->ready:Z

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNativeMenus;->update()V

    return-void
.end method
