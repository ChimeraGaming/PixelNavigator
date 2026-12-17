.class public final Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;
.super Landroid/view/View;
.source "CrownNativeMenus.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus$Operations;
    }
.end annotation


# static fields
.field private static final BASE:Ljava/lang/String; = "games/pokemon_crown/hud/native/"

.field private static final CELL_H:I = 0x28

.field private static final CELL_W:I = 0x22

.field private static final CHOOSE:Ljava/lang/String; = "Choose a Pok\u00e9mon"

.field private static final COLUMNS:I = 0x3

.field private static final CURSOR:I = 0xef

.field private static final GRAY:I = -0x9d9d9e

.field private static final GRID_X:I = 0x86

.field private static final GRID_Y:I = 0x2a

.field private static final MENU_HEIGHT:[I

.field private static final NO:Ljava/lang/String; = "No, keep items"

.field private static final NO_HEALING:Ljava/lang/String; = "No one needs healing!"

.field private static final POCKET_X:[I

.field private static final ROWS:I = 0x3

.field private static final SHADOW:I = -0x323233

.field private static final WHITE:I = -0x1

.field private static final YES:Ljava/lang/String; = "Yes, toss items"


# instance fields
.field private bagReady:Z

.field private busy:Z

.field private final changed:Ljava/lang/Runnable;

.field private final characters:Lorg/json/JSONObject;

.field private chooseRow:I

.field private choosing:Ljava/lang/String;

.field private confirmRow:I

.field private cursor:I

.field private final destination:Landroid/graphics/RectF;

.field private downX:F

.field private downY:F

.field private final font:[B

.field private final frame:Landroid/graphics/Bitmap;

.field private giveTarget:I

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

.field private menuRow:I

.field private message:Ljava/lang/String;

.field private operations:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus$Operations;

.field private options:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final paint:Landroid/graphics/Paint;

.field private party:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Member;",
            ">;"
        }
    .end annotation
.end field

.field private partyMessage:Z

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

.field private final rules:Lorg/json/JSONObject;

.field private scroll:I

.field private final smallFont:[B

.field private final smallWidths:[B

.field private tossAmount:I

.field private final widths:[B


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 28
    const/16 v0, 0x92

    const/16 v1, 0xbb

    const/16 v2, 0x16

    const/16 v3, 0x3f

    const/16 v4, 0x68

    filled-new-array {v2, v3, v4, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->POCKET_X:[I

    .line 33
    const/4 v0, 0x6

    const/4 v1, 0x7

    const/4 v2, 0x2

    const/4 v3, 0x4

    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->MENU_HEIGHT:[I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/Runnable;)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 57
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 35
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->pictures:Ljava/util/Map;

    .line 36
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->glyphs:Ljava/util/Map;

    .line 37
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->paint:Landroid/graphics/Paint;

    .line 38
    const/16 p1, 0xa0

    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v1, 0xf0

    invoke-static {v1, p1, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->frame:Landroid/graphics/Bitmap;

    .line 39
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->destination:Landroid/graphics/RectF;

    .line 43
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->pockets:Ljava/util/List;

    .line 44
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->party:Ljava/util/List;

    .line 49
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->options:Ljava/util/List;

    .line 50
    const/4 p1, -0x1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->menuRow:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->chooseRow:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->confirmRow:I

    .line 51
    const-string v0, ""

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->choosing:Ljava/lang/String;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->message:Ljava/lang/String;

    .line 53
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->giveTarget:I

    .line 57
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->changed:Ljava/lang/Runnable;

    .line 58
    const-string p1, "bag_background.png"

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->picture(Ljava/lang/String;)Landroid/graphics/Bitmap;

    const-string p1, "bag_item_card.png"

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->picture(Ljava/lang/String;)Landroid/graphics/Bitmap;

    .line 59
    const/4 p1, 0x0

    move p2, p1

    :goto_0
    const/4 v0, 0x6

    const-string v1, ".png"

    if-ge p2, v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "bag_sprite_"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->picture(Ljava/lang/String;)Landroid/graphics/Bitmap;

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 60
    :cond_0
    move p2, p1

    :goto_1
    const/4 v2, 0x5

    if-ge p2, v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "bag_pocket_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->picture(Ljava/lang/String;)Landroid/graphics/Bitmap;

    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    .line 61
    :cond_1
    const-string v9, "b"

    const-string v10, "br"

    const-string v2, "tl"

    const-string v3, "t"

    const-string v4, "tr"

    const-string v5, "l"

    const-string v6, "c"

    const-string v7, "r"

    const-string v8, "bl"

    filled-new-array/range {v2 .. v10}, [Ljava/lang/String;

    move-result-object p2

    move v2, p1

    :goto_2
    const/16 v3, 0x9

    if-ge v2, v3, :cond_2

    aget-object v3, p2, v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "bag_menu_"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->picture(Ljava/lang/String;)Landroid/graphics/Bitmap;

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 62
    :cond_2
    const-string v7, "bag_confirm.png"

    const-string v8, "bag_select_button.png"

    const-string v3, "bag_message.png"

    const-string v4, "party_message.png"

    const-string v5, "bag_quantity.png"

    const-string v6, "bag_quantity_arrows.png"

    filled-new-array/range {v3 .. v8}, [Ljava/lang/String;

    move-result-object p2

    move v1, p1

    :goto_3
    if-ge v1, v0, :cond_3

    aget-object v2, p2, v1

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->picture(Ljava/lang/String;)Landroid/graphics/Bitmap;

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 63
    :cond_3
    const-string p2, "font_normal.bin"

    invoke-direct {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->asset(Ljava/lang/String;)[B

    move-result-object p2

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->font:[B

    const-string p2, "width_normal.bin"

    invoke-direct {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->asset(Ljava/lang/String;)[B

    move-result-object p2

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->widths:[B

    const-string p2, "font_small.bin"

    invoke-direct {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->asset(Ljava/lang/String;)[B

    move-result-object p2

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->smallFont:[B

    const-string p2, "width_small.bin"

    invoke-direct {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->asset(Ljava/lang/String;)[B

    move-result-object p2

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->smallWidths:[B

    .line 64
    new-instance p2, Lorg/json/JSONObject;

    new-instance v0, Ljava/lang/String;

    const-string v1, "font_map.json"

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->asset(Ljava/lang/String;)[B

    move-result-object v1

    const-string v2, "UTF-8"

    invoke-direct {v0, v1, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {p2, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->characters:Lorg/json/JSONObject;

    new-instance p2, Lorg/json/JSONObject;

    new-instance v0, Ljava/lang/String;

    const-string v1, "items.json"

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->asset(Ljava/lang/String;)[B

    move-result-object v1

    invoke-direct {v0, v1, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {p2, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->rules:Lorg/json/JSONObject;

    .line 65
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->font:[B

    array-length p2, p2

    const v0, 0x8000

    if-ne p2, v0, :cond_4

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->widths:[B

    array-length p2, p2

    const/16 v0, 0x200

    if-ne p2, v0, :cond_4

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->smallFont:[B

    array-length p2, p2

    const/16 v1, 0x4000

    if-ne p2, v1, :cond_4

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->smallWidths:[B

    array-length p2, p2

    if-ne p2, v0, :cond_4

    .line 66
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->paint:Landroid/graphics/Paint;

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->paint:Landroid/graphics/Paint;

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    const-string p1, "Crown Bag"

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 67
    return-void

    .line 65
    :cond_4
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Crown native font is incomplete"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private asset(Ljava/lang/String;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 69
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "games/pokemon_crown/hud/native/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonBundleInput;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    .line 70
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

    .line 71
    :cond_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 72
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 71
    :cond_1
    return-object v0

    .line 69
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
    .locals 15

    .line 191
    move-object v7, p0

    move-object/from16 v8, p1

    const-string v0, "bag_background.png"

    const/4 v9, 0x0

    invoke-direct {p0, v8, v0, v9, v9}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 192
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "bag_pocket_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v7, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->pocket:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v10, ".png"

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->POCKET_X:[I

    iget v2, v7, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->pocket:I

    const/4 v3, 0x4

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    aget v1, v1, v2

    const/16 v2, 0xd

    invoke-direct {p0, v8, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 193
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "bag_sprite_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v7, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->pocket:I

    invoke-static {v3, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x21

    const/16 v2, 0x27

    invoke-direct {p0, v8, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 194
    iget-boolean v0, v7, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->bagReady:Z

    if-nez v0, :cond_0

    const v5, -0x9d9d9e

    const/4 v6, 0x0

    const-string v2, "Waiting for"

    const/4 v3, 0x2

    const/16 v4, 0x77

    move-object v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)I

    const-string v2, "Crown gameplay"

    const/16 v4, 0x85

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)I

    return-void

    .line 195
    :cond_0
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->pocket:I

    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->pockets:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->pockets:Ljava/util/List;

    iget v1, v7, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->pocket:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;->name:Ljava/lang/String;

    const/4 v5, -0x1

    const/4 v6, 0x0

    const/4 v3, 0x4

    const/4 v4, 0x2

    move-object v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)I

    .line 196
    :cond_1
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->items()Ljava/util/List;

    move-result-object v11

    .line 197
    move v12, v9

    :goto_0
    const/16 v0, 0x9

    const/4 v13, 0x3

    if-ge v12, v0, :cond_4

    .line 198
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->scroll:I

    mul-int/2addr v0, v13

    add-int/2addr v0, v12

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_2

    goto :goto_1

    .line 199
    :cond_2
    invoke-interface {v11, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    rem-int/lit8 v2, v12, 0x3

    mul-int/lit8 v2, v2, 0x22

    add-int/lit16 v2, v2, 0x86

    div-int/lit8 v3, v12, 0x3

    mul-int/lit8 v3, v3, 0x28

    add-int/lit8 v3, v3, 0x2a

    .line 200
    iget v4, v7, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->cursor:I

    if-ne v0, v4, :cond_3

    const-string v0, "bag_item_card.png"

    invoke-direct {p0, v8, v0, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 201
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "icons/"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v8, v0, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 202
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "x"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->quantity:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    add-int/lit8 v5, v2, 0x6

    add-int/lit8 v6, v3, 0x1a

    const v13, -0x9d9d9e

    const/4 v14, 0x1

    move-object v0, p0

    move-object/from16 v1, p1

    move-object v2, v4

    move v3, v5

    move v4, v6

    move v5, v13

    move v6, v14

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)I

    .line 197
    add-int/lit8 v12, v12, 0x1

    goto :goto_0

    .line 204
    :cond_4
    :goto_1
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->selected()Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    move-result-object v10

    .line 205
    if-eqz v10, :cond_5

    .line 206
    iget-object v2, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->name:Ljava/lang/String;

    const/4 v5, -0x1

    const/4 v6, 0x0

    const/4 v3, 0x3

    const/16 v4, 0x68

    move-object v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)I

    .line 207
    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->description:Ljava/lang/String;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v10

    .line 208
    nop

    :goto_2
    array-length v0, v10

    invoke-static {v13, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    if-ge v9, v0, :cond_5

    aget-object v2, v10, v9

    mul-int/lit8 v0, v9, 0xe

    add-int/lit8 v4, v0, 0x77

    const v5, -0x9d9d9e

    const/4 v6, 0x0

    const/4 v3, 0x2

    move-object v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)I

    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    .line 210
    :cond_5
    return-void
.end method

.method private choose(Ljava/lang/String;)V
    .locals 6

    .line 112
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->selected()Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    move-result-object v0

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->options:Ljava/util/List;

    const/4 v1, -0x1

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->menuRow:I

    if-nez v0, :cond_0

    return-void

    .line 113
    :cond_0
    const-string v2, "Toss"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    iput v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->tossAmount:I

    return-void

    .line 114
    :cond_1
    const-string v2, "Register"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v4, 0x0

    if-eqz v2, :cond_2

    const-string p1, "register"

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    invoke-direct {p0, p1, v0, v4, v4}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->perform(Ljava/lang/String;III)V

    return-void

    .line 115
    :cond_2
    const-string v2, "Give"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->giveTarget:I

    const-string v2, "give"

    if-ltz p1, :cond_3

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->giveTarget:I

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->giveTarget:I

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    invoke-direct {p0, v2, v0, p1, v4}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->perform(Ljava/lang/String;III)V

    goto :goto_0

    :cond_3
    iput-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->choosing:Ljava/lang/String;

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->chooseRow:I

    :goto_0
    return-void

    .line 116
    :cond_4
    iget p1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->rule(I)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "use"

    const-string v1, "game"

    if-nez p1, :cond_5

    move-object p1, v1

    goto :goto_1

    :cond_5
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 117
    :goto_1
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    const-string p1, "Use this item in the game."

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->message:Ljava/lang/String;

    iput-boolean v4, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->partyMessage:Z

    return-void

    .line 119
    :cond_6
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->party:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    move v1, v4

    :cond_7
    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_8

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Member;

    iget v5, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Member;->hp:I

    if-eqz v5, :cond_7

    iget v5, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Member;->hp:I

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Member;->maxHp:I

    if-eq v5, v2, :cond_7

    move v1, v3

    goto :goto_2

    .line 120
    :cond_8
    if-nez v1, :cond_9

    const-string p1, "No one needs healing!"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->message:Ljava/lang/String;

    iput-boolean v4, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->partyMessage:Z

    return-void

    .line 121
    :cond_9
    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->choosing:Ljava/lang/String;

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->chooseRow:I

    .line 122
    return-void
.end method

.method private clamp()V
    .locals 3

    .line 95
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->items()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->cursor:I

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->cursor:I

    .line 96
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->cursor:I

    div-int/lit8 v0, v0, 0x3

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->scroll:I

    if-ge v0, v1, :cond_0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->scroll:I

    :cond_0
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->scroll:I

    add-int/lit8 v1, v1, 0x3

    if-lt v0, v1, :cond_1

    add-int/lit8 v0, v0, -0x3

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->scroll:I

    .line 97
    :cond_1
    return-void
.end method

.method private closePopups()V
    .locals 1

    .line 90
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->options:Ljava/util/List;

    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->confirmRow:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->chooseRow:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->menuRow:I

    const/4 v0, 0x0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->tossAmount:I

    const-string v0, ""

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->choosing:Ljava/lang/String;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->message:Ljava/lang/String;

    return-void
.end method

.method private code(Ljava/lang/String;)I
    .locals 2

    .line 171
    const-string v0, " "

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const-string v0, "\u25b6"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 p1, 0xef

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->characters:Lorg/json/JSONObject;

    const/4 v1, -0x1

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    :goto_0
    return p1
.end method

.method private draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V
    .locals 1

    .line 80
    :try_start_0
    invoke-direct {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->picture(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p2

    int-to-float p3, p3

    int-to-float p4, p4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    :goto_0
    return-void
.end method

.method private glyph([BIIIZ)Landroid/graphics/Bitmap;
    .locals 16

    .line 162
    move-object/from16 v0, p0

    move/from16 v1, p2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p5, :cond_0

    const-string v3, "s"

    goto :goto_0

    :cond_0
    const-string v3, "n"

    :goto_0
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move/from16 v4, p3

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move/from16 v3, p4

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->glyphs:Ljava/util/Map;

    invoke-interface {v5, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/Bitmap;

    if-eqz v5, :cond_1

    return-object v5

    .line 163
    :cond_1
    const/16 v5, 0x8

    const/16 v6, 0x10

    if-eqz p5, :cond_2

    move v7, v5

    goto :goto_1

    :cond_2
    move v7, v6

    :goto_1
    mul-int/lit8 v8, v7, 0x10

    new-array v8, v8, [I

    .line 164
    const/4 v9, 0x0

    move v10, v9

    :goto_2
    if-ge v10, v6, :cond_7

    move v11, v9

    :goto_3
    if-ge v11, v7, :cond_6

    .line 165
    const/4 v12, 0x2

    if-eqz p5, :cond_3

    mul-int/lit8 v13, v1, 0x20

    div-int/lit8 v14, v10, 0x8

    goto :goto_4

    :cond_3
    mul-int/lit8 v13, v1, 0x40

    div-int/lit8 v14, v10, 0x8

    mul-int/2addr v14, v12

    div-int/lit8 v15, v11, 0x8

    add-int/2addr v14, v15

    :goto_4
    mul-int/2addr v14, v6

    add-int/2addr v13, v14

    and-int/lit8 v14, v10, 0x7

    mul-int/2addr v14, v12

    add-int/2addr v13, v14

    .line 166
    aget-byte v14, p1, v13

    and-int/lit16 v14, v14, 0xff

    const/4 v15, 0x1

    add-int/2addr v13, v15

    aget-byte v13, p1, v13

    and-int/lit16 v13, v13, 0xff

    shl-int/2addr v13, v5

    or-int/2addr v13, v14

    and-int/lit8 v14, v11, 0x7

    rsub-int/lit8 v14, v14, 0x7

    mul-int/2addr v14, v12

    shr-int/2addr v13, v14

    and-int/lit8 v13, v13, 0x3

    .line 167
    mul-int v14, v10, v7

    add-int/2addr v14, v11

    if-ne v13, v15, :cond_4

    move v12, v4

    goto :goto_5

    :cond_4
    if-ne v13, v12, :cond_5

    move v12, v3

    goto :goto_5

    :cond_5
    move v12, v9

    :goto_5
    aput v12, v8, v14

    .line 164
    add-int/lit8 v11, v11, 0x1

    goto :goto_3

    :cond_6
    add-int/lit8 v10, v10, 0x1

    goto :goto_2

    .line 169
    :cond_7
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v8, v7, v6, v1}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->glyphs:Ljava/util/Map;

    invoke-interface {v3, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v1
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

    .line 91
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->pocket:I

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->pockets:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->pockets:Ljava/util/List;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->pocket:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;->items:Ljava/util/List;

    goto :goto_0

    :cond_0
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method private openMenu()V
    .locals 4

    .line 101
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->selected()Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget v0, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->rule(I)Lorg/json/JSONObject;

    move-result-object v0

    .line 102
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const-string v2, "Use"

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 103
    if-eqz v0, :cond_1

    const-string v2, "pocket"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x3

    if-eq v2, v3, :cond_2

    :cond_1
    const-string v2, "Give"

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "Toss"

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 104
    :cond_2
    if-eqz v0, :cond_3

    const-string v2, "register"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "Register"

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 105
    :cond_3
    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->options:Ljava/util/List;

    const/4 v0, 0x0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->menuRow:I

    .line 106
    return-void
.end method

.method private perform(Ljava/lang/String;III)V
    .locals 1

    .line 108
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->operations:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus$Operations;

    if-nez v0, :cond_0

    const-string p1, "This action is unavailable."

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->result(Ljava/lang/String;Z)V

    return-void

    .line 109
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->busy:Z

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->operations:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus$Operations;

    invoke-interface {v0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus$Operations;->perform(Ljava/lang/String;III)V

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->update()V

    .line 110
    return-void
.end method

.method private picture(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 75
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->pictures:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    return-object v0

    .line 76
    :cond_0
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->asset(Ljava/lang/String;)[B

    move-result-object v0

    const/4 v1, 0x0

    array-length v2, v0

    invoke-static {v0, v1, v2}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 77
    if-eqz v0, :cond_1

    .line 78
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->pictures:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0

    .line 77
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Crown menu asset unavailable: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private popups(Landroid/graphics/Canvas;)V
    .locals 19

    .line 212
    move-object/from16 v8, p0

    move-object/from16 v9, p1

    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->menuRow:I

    const/4 v10, 0x2

    const/16 v11, 0x8

    const/4 v12, 0x1

    const/4 v13, 0x0

    if-ltz v0, :cond_4

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->options:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    .line 214
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->options:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v1, v13

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-direct {v8, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->width(Ljava/lang/String;)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    goto :goto_0

    .line 215
    :cond_0
    add-int/lit8 v1, v1, 0x9

    const/4 v0, 0x3

    shr-int/2addr v1, v0

    add-int/2addr v1, v12

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->options:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v14

    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->MENU_HEIGHT:[I

    const/4 v3, 0x4

    invoke-static {v3, v14}, Ljava/lang/Math;->min(II)I

    move-result v3

    sub-int/2addr v3, v12

    aget v2, v2, v3

    if-le v14, v0, :cond_1

    move v3, v12

    goto :goto_1

    :cond_1
    move v3, v13

    :goto_1
    add-int/2addr v2, v3

    const/16 v15, 0xa

    if-le v14, v0, :cond_2

    move/from16 v16, v11

    goto :goto_2

    :cond_2
    move/from16 v16, v15

    .line 216
    :goto_2
    add-int/lit8 v4, v1, 0x2

    add-int/lit8 v5, v2, 0x2

    const/16 v2, 0x12

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v3, v16

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->window(Landroid/graphics/Canvas;IIII)V

    .line 217
    move v7, v13

    :goto_3
    if-ge v7, v14, :cond_3

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->options:Ljava/util/List;

    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Ljava/lang/String;

    mul-int/lit8 v0, v16, 0x8

    add-int/2addr v0, v15

    mul-int/lit8 v1, v7, 0xe

    add-int v4, v0, v1

    const v6, -0x323233

    const/16 v17, 0x0

    const/16 v3, 0xa0

    const v5, -0x9d9d9e

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v18, v7

    move/from16 v7, v17

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIIZ)I

    add-int/lit8 v7, v18, 0x1

    goto :goto_3

    .line 218
    :cond_3
    mul-int/lit8 v16, v16, 0x8

    add-int/lit8 v16, v16, 0xa

    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->menuRow:I

    mul-int/lit8 v0, v0, 0xe

    add-int v4, v16, v0

    const v6, -0x323233

    const/4 v7, 0x0

    const-string v2, "\u25b6"

    const/16 v3, 0x98

    const v5, -0x9d9d9e

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIIZ)I

    .line 220
    :cond_4
    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->chooseRow:I

    if-ltz v0, :cond_6

    .line 221
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->party:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {v12, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    mul-int/lit8 v0, v0, 0xe

    add-int/lit8 v0, v0, 0x15

    add-int/lit8 v0, v0, 0x7

    div-int/lit8 v5, v0, 0x8

    .line 222
    rsub-int/lit8 v0, v5, 0x14

    div-int/lit8 v6, v0, 0x2

    invoke-static {v13, v6}, Ljava/lang/Math;->max(II)I

    move-result v3

    const/16 v4, 0x1b

    const/4 v2, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->window(Landroid/graphics/Canvas;IIII)V

    invoke-static {v13, v6}, Ljava/lang/Math;->max(II)I

    move-result v0

    mul-int/2addr v11, v0

    .line 223
    add-int/lit8 v4, v11, 0x6

    const v6, -0x323233

    const/4 v7, 0x0

    const-string v2, "Choose a Pok\u00e9mon"

    const/16 v3, 0x10

    const v5, -0x9d9d9e

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIIZ)I

    .line 224
    move v14, v13

    :goto_4
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->party:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v14, v0, :cond_5

    .line 225
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->party:Ljava/util/List;

    invoke-interface {v0, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v15, v0

    check-cast v15, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Member;

    add-int/lit8 v0, v11, 0x14

    mul-int/lit8 v1, v14, 0xe

    add-int v16, v0, v1

    .line 226
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, v15, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Member;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "  Lv"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v15, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Member;->level:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const v6, -0x323233

    const/4 v7, 0x0

    const/16 v3, 0x18

    const v5, -0x9d9d9e

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v4, v16

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIIZ)I

    .line 227
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, v15, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Member;->hp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v15, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Member;->maxHp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v8, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->width(Ljava/lang/String;)I

    move-result v0

    rsub-int v3, v0, 0xd0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIIZ)I

    .line 224
    add-int/lit8 v14, v14, 0x1

    goto :goto_4

    .line 229
    :cond_5
    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->chooseRow:I

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->party:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_6

    add-int/lit8 v11, v11, 0x14

    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->chooseRow:I

    mul-int/lit8 v0, v0, 0xe

    add-int v4, v11, v0

    const v6, -0x323233

    const/4 v7, 0x0

    const-string v2, "\u25b6"

    const/16 v3, 0x10

    const v5, -0x9d9d9e

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIIZ)I

    .line 231
    :cond_6
    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->tossAmount:I

    if-lez v0, :cond_7

    .line 232
    const/16 v0, 0x48

    const/16 v1, 0x30

    const-string v2, "bag_quantity.png"

    invoke-direct {v8, v9, v2, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 233
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v8, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->tossAmount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const v5, -0x9d9d9e

    const/4 v6, 0x0

    const/16 v3, 0x52

    const/16 v4, 0x3a

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)I

    .line 234
    const/16 v0, 0x6e

    const/16 v1, 0x38

    const-string v2, "bag_quantity_arrows.png"

    invoke-direct {v8, v9, v2, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 236
    :cond_7
    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->confirmRow:I

    if-ltz v0, :cond_8

    .line 237
    const/16 v0, 0x10

    const/16 v1, 0x28

    const-string v2, "bag_confirm.png"

    invoke-direct {v8, v9, v2, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 238
    const v6, -0x323233

    const/4 v7, 0x0

    const-string v2, "Yes, toss items"

    const/16 v3, 0x20

    const/16 v4, 0x32

    const v5, -0x9d9d9e

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIIZ)I

    const-string v2, "No, keep items"

    const/16 v4, 0x40

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIIZ)I

    .line 239
    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->confirmRow:I

    mul-int/lit8 v0, v0, 0xe

    add-int/lit8 v4, v0, 0x32

    const-string v2, "\u25b6"

    const/16 v3, 0x18

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIIZ)I

    .line 241
    :cond_8
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->message:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_c

    .line 242
    iget-boolean v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->partyMessage:Z

    if-eqz v0, :cond_9

    const-string v0, "party_message.png"

    goto :goto_5

    :cond_9
    const-string v0, "bag_message.png"

    :goto_5
    const/16 v1, 0x60

    invoke-direct {v8, v9, v0, v13, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 243
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->message:Ljava/lang/String;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v11

    iget-boolean v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->partyMessage:Z

    if-eqz v0, :cond_a

    const v0, -0x323233

    move v14, v0

    goto :goto_6

    :cond_a
    move v14, v13

    .line 244
    :goto_6
    nop

    :goto_7
    array-length v0, v11

    invoke-static {v10, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    if-ge v13, v0, :cond_c

    .line 245
    aget-object v2, v11, v13

    mul-int/lit8 v0, v13, 0xe

    add-int/lit8 v15, v0, 0x6a

    const v5, -0x9d9d9e

    const/4 v7, 0x0

    const/16 v3, 0x8

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v4, v15

    move v6, v14

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIIZ)I

    move-result v0

    .line 247
    aget-object v1, v11, v13

    const-string v2, "registered to "

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_b

    add-int/2addr v0, v12

    add-int/lit8 v15, v15, 0x4

    const-string v1, "bag_select_button.png"

    invoke-direct {v8, v9, v1, v0, v15}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 244
    :cond_b
    add-int/lit8 v13, v13, 0x1

    goto :goto_7

    .line 250
    :cond_c
    return-void
.end method

.method private rule(I)Lorg/json/JSONObject;
    .locals 1

    .line 93
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->rules:Lorg/json/JSONObject;

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method private selectPocket(I)V
    .locals 2

    .line 98
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->pockets:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->pockets:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->pocket:I

    if-eq p1, v1, :cond_1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->pocket:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->scroll:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->cursor:I

    :cond_1
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->update()V

    return-void
.end method

.method private selected()Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;
    .locals 3

    .line 92
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->items()Ljava/util/List;

    move-result-object v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->cursor:I

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->cursor:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method private text(Landroid/graphics/Canvas;Ljava/lang/String;IIIIZ)I
    .locals 14

    .line 174
    move-object v6, p0

    if-eqz p7, :cond_0

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->smallFont:[B

    goto :goto_0

    :cond_0
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->font:[B

    :goto_0
    move-object v7, v0

    if-eqz p7, :cond_1

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->smallWidths:[B

    goto :goto_1

    :cond_1
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->widths:[B

    :goto_1
    move-object v8, v0

    .line 175
    const/4 v0, 0x0

    move/from16 v9, p3

    :goto_2
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_4

    .line 176
    add-int/lit8 v10, v0, 0x1

    move-object/from16 v11, p2

    invoke-virtual {v11, v0, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->code(Ljava/lang/String;)I

    move-result v12

    if-ltz v12, :cond_3

    const/16 v13, 0xff

    if-le v12, v13, :cond_2

    move-object v5, p1

    move/from16 v2, p4

    goto :goto_3

    .line 177
    :cond_2
    move-object v0, p0

    move-object v1, v7

    move v2, v12

    move/from16 v3, p5

    move/from16 v4, p6

    move/from16 v5, p7

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->glyph([BIIIZ)Landroid/graphics/Bitmap;

    move-result-object v0

    int-to-float v1, v9

    move/from16 v2, p4

    int-to-float v3, v2

    iget-object v4, v6, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->paint:Landroid/graphics/Paint;

    move-object v5, p1

    invoke-virtual {p1, v0, v1, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    aget-byte v0, v8, v12

    and-int/2addr v0, v13

    add-int/2addr v9, v0

    goto :goto_3

    .line 176
    :cond_3
    move-object v5, p1

    move/from16 v2, p4

    .line 175
    :goto_3
    move v0, v10

    goto :goto_2

    .line 179
    :cond_4
    return v9
.end method

.method private text(Landroid/graphics/Canvas;Ljava/lang/String;IIIZ)I
    .locals 8

    .line 181
    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v7, p6

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIIZ)I

    move-result p1

    return p1
.end method

.method private update()V
    .locals 1

    .line 89
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->invalidate()V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->changed:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->changed:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method

.method private width(Ljava/lang/String;)I
    .locals 4

    .line 182
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v0, v2, :cond_1

    add-int/lit8 v2, v0, 0x1

    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->code(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_0

    const/16 v3, 0x100

    if-ge v0, v3, :cond_0

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->widths:[B

    aget-byte v0, v3, v0

    and-int/lit16 v0, v0, 0xff

    add-int/2addr v1, v0

    :cond_0
    move v0, v2

    goto :goto_0

    :cond_1
    return v1
.end method

.method private window(Landroid/graphics/Canvas;IIII)V
    .locals 6

    .line 185
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v1, p5, :cond_6

    move v2, v0

    :goto_1
    if-ge v2, p4, :cond_5

    .line 186
    const-string v3, ""

    if-nez v1, :cond_0

    const-string v4, "t"

    goto :goto_2

    :cond_0
    add-int/lit8 v4, p5, -0x1

    if-ne v1, v4, :cond_1

    const-string v4, "b"

    goto :goto_2

    :cond_1
    move-object v4, v3

    :goto_2
    if-nez v2, :cond_2

    const-string v3, "l"

    goto :goto_3

    :cond_2
    add-int/lit8 v5, p4, -0x1

    if-ne v2, v5, :cond_3

    const-string v3, "r"

    .line 187
    :cond_3
    :goto_3
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "bag_menu_"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_4

    const-string v3, "c"

    :cond_4
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".png"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    add-int v4, p2, v2

    mul-int/lit8 v4, v4, 0x8

    add-int v5, p3, v1

    mul-int/lit8 v5, v5, 0x8

    invoke-direct {p0, p1, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 185
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 189
    :cond_6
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

    .line 84
    if-nez p1, :cond_0

    return-void

    :cond_0
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->pockets:Ljava/util/List;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->bagReady:Z

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->pocket:I

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->pockets:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_1

    const/4 p1, 0x0

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->pocket:I

    :cond_1
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->clamp()V

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->update()V

    return-void
.end method

.method public button(I)V
    .locals 8

    .line 125
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->busy:Z

    if-eqz v0, :cond_0

    return-void

    .line 126
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->message:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const-string v1, ""

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-nez v0, :cond_3

    if-eq p1, v3, :cond_1

    if-ne p1, v2, :cond_2

    :cond_1
    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->message:Ljava/lang/String;

    :cond_2
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->update()V

    return-void

    .line 127
    :cond_3
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->confirmRow:I

    const/4 v4, 0x0

    const/16 v5, 0x80

    const/16 v6, 0x40

    if-ltz v0, :cond_9

    .line 128
    if-eq p1, v6, :cond_7

    if-ne p1, v5, :cond_4

    goto :goto_1

    .line 129
    :cond_4
    if-ne p1, v2, :cond_5

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->closePopups()V

    goto :goto_2

    .line 130
    :cond_5
    if-ne p1, v3, :cond_8

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->selected()Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    move-result-object p1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->tossAmount:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->confirmRow:I

    if-nez v1, :cond_6

    goto :goto_0

    :cond_6
    move v3, v4

    :goto_0
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->closePopups()V

    if-eqz v3, :cond_8

    if-eqz p1, :cond_8

    const-string v1, "toss"

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    invoke-direct {p0, v1, p1, v4, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->perform(Ljava/lang/String;III)V

    goto :goto_2

    .line 128
    :cond_7
    :goto_1
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->confirmRow:I

    sub-int/2addr v3, p1

    iput v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->confirmRow:I

    .line 131
    :cond_8
    :goto_2
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->update()V

    return-void

    .line 133
    :cond_9
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->tossAmount:I

    if-lez v0, :cond_f

    .line 134
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->selected()Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    move-result-object v0

    if-nez v0, :cond_a

    move v0, v3

    goto :goto_3

    :cond_a
    iget v0, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->quantity:I

    .line 135
    :goto_3
    if-ne p1, v6, :cond_b

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->tossAmount:I

    add-int/2addr p1, v3

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    :goto_4
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->tossAmount:I

    goto :goto_5

    :cond_b
    if-ne p1, v5, :cond_c

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->tossAmount:I

    sub-int/2addr p1, v3

    invoke-static {v3, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    goto :goto_4

    .line 136
    :cond_c
    if-ne p1, v2, :cond_d

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->tossAmount:I

    goto :goto_5

    :cond_d
    if-ne p1, v3, :cond_e

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->confirmRow:I

    .line 137
    :cond_e
    :goto_5
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->update()V

    return-void

    .line 139
    :cond_f
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->chooseRow:I

    const/4 v7, -0x1

    if-ltz v0, :cond_15

    .line 140
    if-eq p1, v6, :cond_12

    if-ne p1, v5, :cond_10

    goto :goto_6

    .line 141
    :cond_10
    if-ne p1, v2, :cond_11

    iput v7, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->chooseRow:I

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->choosing:Ljava/lang/String;

    goto :goto_7

    .line 142
    :cond_11
    if-ne p1, v3, :cond_14

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->chooseRow:I

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->party:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_14

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->selected()Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    move-result-object p1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->choosing:Ljava/lang/String;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->party:Ljava/util/List;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->chooseRow:I

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Member;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Member;->slot:I

    iput v7, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->chooseRow:I

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->choosing:Ljava/lang/String;

    if-eqz p1, :cond_14

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    invoke-direct {p0, v0, p1, v2, v4}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->perform(Ljava/lang/String;III)V

    goto :goto_7

    .line 140
    :cond_12
    :goto_6
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->party:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_14

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->chooseRow:I

    if-ne p1, v6, :cond_13

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->party:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    add-int/lit8 v3, p1, -0x1

    :cond_13
    add-int/2addr v0, v3

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->party:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    rem-int/2addr v0, p1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->chooseRow:I

    .line 143
    :cond_14
    :goto_7
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->update()V

    return-void

    .line 145
    :cond_15
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->menuRow:I

    if-ltz v0, :cond_1a

    .line 146
    if-ne p1, v6, :cond_16

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->menuRow:I

    if-lez v0, :cond_16

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->menuRow:I

    sub-int/2addr p1, v3

    :goto_8
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->menuRow:I

    goto :goto_9

    :cond_16
    if-ne p1, v5, :cond_17

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->menuRow:I

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->options:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v1, v3

    if-ge v0, v1, :cond_17

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->menuRow:I

    add-int/2addr p1, v3

    goto :goto_8

    .line 147
    :cond_17
    if-ne p1, v2, :cond_18

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->options:Ljava/util/List;

    iput v7, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->menuRow:I

    goto :goto_9

    .line 148
    :cond_18
    if-ne p1, v3, :cond_19

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->options:Ljava/util/List;

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->menuRow:I

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->choose(Ljava/lang/String;)V

    .line 149
    :cond_19
    :goto_9
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->update()V

    return-void

    .line 151
    :cond_1a
    const/16 v0, 0x100

    const/16 v1, 0x200

    if-eq p1, v0, :cond_23

    if-ne p1, v1, :cond_1b

    goto :goto_b

    .line 152
    :cond_1b
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->items()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_1c

    return-void

    .line 153
    :cond_1c
    if-ne p1, v3, :cond_1d

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->openMenu()V

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->update()V

    return-void

    .line 154
    :cond_1d
    const/16 v1, 0x10

    if-ne p1, v1, :cond_1e

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->cursor:I

    add-int/2addr v1, v3

    if-ge v1, v0, :cond_1e

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->cursor:I

    add-int/2addr p1, v3

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->cursor:I

    goto :goto_a

    .line 155
    :cond_1e
    const/16 v1, 0x20

    if-ne p1, v1, :cond_1f

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->cursor:I

    if-lez v1, :cond_1f

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->cursor:I

    sub-int/2addr p1, v3

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->cursor:I

    goto :goto_a

    .line 156
    :cond_1f
    const/4 v1, 0x3

    if-ne p1, v6, :cond_20

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->cursor:I

    if-lt v2, v1, :cond_20

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->cursor:I

    sub-int/2addr p1, v1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->cursor:I

    goto :goto_a

    .line 157
    :cond_20
    if-ne p1, v5, :cond_21

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->cursor:I

    add-int/2addr v2, v1

    if-ge v2, v0, :cond_21

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->cursor:I

    add-int/2addr p1, v1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->cursor:I

    goto :goto_a

    .line 158
    :cond_21
    if-ne p1, v5, :cond_22

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->cursor:I

    div-int/2addr p1, v1

    sub-int/2addr v0, v3

    div-int/lit8 v1, v0, 0x3

    if-ge p1, v1, :cond_22

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->cursor:I

    .line 159
    :cond_22
    :goto_a
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->clamp()V

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->update()V

    .line 160
    return-void

    .line 151
    :cond_23
    :goto_b
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->pocket:I

    if-ne p1, v1, :cond_24

    goto :goto_c

    :cond_24
    move v3, v7

    :goto_c
    add-int/2addr v0, v3

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->selectPocket(I)V

    return-void
.end method

.method public giveTo(I)V
    .locals 0

    .line 83
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->giveTarget:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->update()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 7

    .line 252
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->frame:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Bitmap;->eraseColor(I)V

    new-instance v0, Landroid/graphics/Canvas;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->frame:Landroid/graphics/Bitmap;

    invoke-direct {v0, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->bag(Landroid/graphics/Canvas;)V

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->popups(Landroid/graphics/Canvas;)V

    .line 253
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x43700000    # 240.0f

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x43200000    # 160.0f

    div-float/2addr v2, v3

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    mul-float/2addr v1, v0

    mul-float/2addr v0, v3

    .line 254
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->destination:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->getWidth()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v3, v1

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->getHeight()I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v5, v0

    div-float/2addr v5, v4

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->getWidth()I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v6, v1

    div-float/2addr v6, v4

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->getHeight()I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v1, v0

    div-float/2addr v1, v4

    invoke-virtual {v2, v3, v5, v6, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 255
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->frame:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->destination:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {p1, v0, v3, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 256
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 12

    .line 258
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->downX:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->downY:F

    return v1

    .line 259
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-eq v0, v1, :cond_1

    return v1

    .line 260
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->destination:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    sub-float/2addr v0, v2

    const/high16 v2, 0x43700000    # 240.0f

    mul-float/2addr v0, v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->destination:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    div-float/2addr v0, v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->destination:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    sub-float/2addr v3, v4

    const/high16 v4, 0x43200000    # 160.0f

    mul-float/2addr v3, v4

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->destination:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    div-float/2addr v3, v5

    .line 261
    iget-boolean v5, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->busy:Z

    if-eqz v5, :cond_2

    return v1

    .line 262
    :cond_2
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->message:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_3

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->button(I)V

    return v1

    .line 263
    :cond_3
    iget v5, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->confirmRow:I

    const/high16 v6, 0x42a00000    # 80.0f

    const/high16 v7, 0x42400000    # 48.0f

    const/high16 v8, 0x43000000    # 128.0f

    const/4 v9, 0x2

    const/4 v10, 0x0

    if-ltz v5, :cond_6

    const/high16 p1, 0x41800000    # 16.0f

    cmpl-float p1, v0, p1

    const/high16 v2, 0x42780000    # 62.0f

    if-ltz p1, :cond_4

    cmpg-float v4, v0, v8

    if-gez v4, :cond_4

    cmpl-float v4, v3, v7

    if-ltz v4, :cond_4

    cmpg-float v4, v3, v2

    if-gez v4, :cond_4

    iput v10, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->confirmRow:I

    :goto_0
    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->button(I)V

    goto :goto_1

    :cond_4
    if-ltz p1, :cond_5

    cmpg-float p1, v0, v8

    if-gez p1, :cond_5

    cmpl-float p1, v3, v2

    if-ltz p1, :cond_5

    cmpg-float p1, v3, v6

    if-gez p1, :cond_5

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->confirmRow:I

    goto :goto_0

    :cond_5
    invoke-virtual {p0, v9}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->button(I)V

    :goto_1
    return v1

    .line 264
    :cond_6
    iget v5, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->tossAmount:I

    if-lez v5, :cond_a

    const/high16 p1, 0x42900000    # 72.0f

    cmpl-float p1, v0, p1

    if-ltz p1, :cond_9

    cmpg-float p1, v0, v8

    if-gez p1, :cond_9

    cmpl-float p1, v3, v7

    if-ltz p1, :cond_9

    cmpg-float p1, v3, v6

    if-gez p1, :cond_9

    const/high16 p1, 0x42d40000    # 106.0f

    cmpl-float p1, v0, p1

    if-ltz p1, :cond_8

    const/high16 p1, 0x42800000    # 64.0f

    cmpg-float p1, v3, p1

    if-gez p1, :cond_7

    const/16 p1, 0x40

    goto :goto_2

    :cond_7
    const/16 p1, 0x80

    :goto_2
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->button(I)V

    goto :goto_3

    :cond_8
    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->button(I)V

    goto :goto_3

    :cond_9
    invoke-virtual {p0, v9}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->button(I)V

    :goto_3
    return v1

    .line 265
    :cond_a
    iget v5, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->chooseRow:I

    const/high16 v6, 0x41600000    # 14.0f

    const/high16 v7, 0x41a00000    # 20.0f

    const/16 v8, 0x8

    if-ltz v5, :cond_c

    .line 266
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->party:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    mul-int/lit8 p1, p1, 0xe

    add-int/lit8 p1, p1, 0x15

    add-int/lit8 p1, p1, 0x7

    div-int/2addr p1, v8

    rsub-int/lit8 p1, p1, 0x14

    div-int/2addr p1, v9

    invoke-static {v10, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    mul-int/2addr p1, v8

    int-to-float v2, p1

    sub-float v2, v3, v2

    sub-float/2addr v2, v7

    div-float/2addr v2, v6

    float-to-int v2, v2

    .line 267
    const/high16 v4, 0x41000000    # 8.0f

    cmpl-float v4, v0, v4

    if-ltz v4, :cond_b

    const/high16 v4, 0x43600000    # 224.0f

    cmpg-float v0, v0, v4

    if-gez v0, :cond_b

    if-ltz v2, :cond_b

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->party:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v2, v0, :cond_b

    add-int/lit8 p1, p1, 0x14

    int-to-float p1, p1

    cmpl-float p1, v3, p1

    if-ltz p1, :cond_b

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->chooseRow:I

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->button(I)V

    goto :goto_4

    :cond_b
    invoke-virtual {p0, v9}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->button(I)V

    :goto_4
    return v1

    .line 269
    :cond_c
    iget v5, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->menuRow:I

    const/4 v11, 0x3

    if-ltz v5, :cond_f

    .line 270
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->options:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/16 v2, 0xa

    if-le p1, v11, :cond_d

    move v4, v8

    goto :goto_5

    :cond_d
    move v4, v2

    :goto_5
    mul-int/2addr v4, v8

    add-int/2addr v4, v2

    int-to-float v2, v4

    sub-float v4, v3, v2

    div-float/2addr v4, v6

    float-to-int v4, v4

    .line 271
    const/high16 v5, 0x43100000    # 144.0f

    cmpl-float v0, v0, v5

    if-ltz v0, :cond_e

    if-ltz v4, :cond_e

    if-ge v4, p1, :cond_e

    cmpl-float p1, v3, v2

    if-ltz p1, :cond_e

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->menuRow:I

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->button(I)V

    goto :goto_6

    :cond_e
    invoke-virtual {p0, v9}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->button(I)V

    :goto_6
    return v1

    .line 273
    :cond_f
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v5

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->downX:F

    sub-float/2addr v5, v6

    mul-float/2addr v5, v2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->destination:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    div-float/2addr v5, v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->downY:F

    sub-float/2addr p1, v2

    mul-float/2addr p1, v4

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->destination:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    div-float/2addr p1, v2

    .line 274
    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v4, 0x41c00000    # 24.0f

    cmpl-float v2, v2, v4

    const/4 v4, -0x1

    const/4 v6, 0x0

    if-lez v2, :cond_11

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v2

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v8

    cmpl-float v2, v2, v8

    if-lez v2, :cond_11

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->pocket:I

    cmpg-float v0, v5, v6

    if-gez v0, :cond_10

    move v4, v1

    :cond_10
    add-int/2addr p1, v4

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->selectPocket(I)V

    return v1

    .line 275
    :cond_11
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpl-float v2, v2, v7

    if-lez v2, :cond_15

    .line 276
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->items()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/2addr v0, v11

    sub-int/2addr v0, v1

    div-int/2addr v0, v11

    sub-int/2addr v0, v11

    invoke-static {v10, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->scroll:I

    cmpg-float p1, p1, v6

    if-gez p1, :cond_12

    move v4, v1

    :cond_12
    add-int/2addr v2, v4

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v10, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->scroll:I

    .line 277
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->scroll:I

    mul-int/2addr p1, v11

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->items()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v2, p1, 0x9

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    sub-int/2addr v0, v1

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->cursor:I

    if-lt v2, p1, :cond_13

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->cursor:I

    if-le v2, v0, :cond_14

    :cond_13
    invoke-static {v10, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->cursor:I

    :cond_14
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->update()V

    return v1

    .line 279
    :cond_15
    const/high16 p1, 0x41500000    # 13.0f

    cmpl-float p1, v3, p1

    if-ltz p1, :cond_17

    const/high16 p1, 0x421c0000    # 39.0f

    cmpg-float p1, v3, p1

    if-gez p1, :cond_17

    :goto_7
    sget-object p1, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->POCKET_X:[I

    array-length p1, p1

    if-ge v10, p1, :cond_17

    sget-object p1, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->POCKET_X:[I

    aget p1, p1, v10

    add-int/lit8 p1, p1, -0x4

    int-to-float p1, p1

    cmpl-float p1, v0, p1

    if-ltz p1, :cond_16

    sget-object p1, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->POCKET_X:[I

    aget p1, p1, v10

    add-int/lit8 p1, p1, 0x24

    int-to-float p1, p1

    cmpg-float p1, v0, p1

    if-gez p1, :cond_16

    invoke-direct {p0, v10}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->selectPocket(I)V

    return v1

    :cond_16
    add-int/lit8 v10, v10, 0x1

    goto :goto_7

    .line 280
    :cond_17
    const/high16 p1, 0x43060000    # 134.0f

    cmpl-float v2, v0, p1

    if-ltz v2, :cond_1a

    const/high16 v2, 0x42280000    # 42.0f

    cmpl-float v4, v3, v2

    if-ltz v4, :cond_1a

    const/high16 v4, 0x43220000    # 162.0f

    cmpg-float v4, v3, v4

    if-gez v4, :cond_1a

    .line 281
    sub-float/2addr v0, p1

    const/high16 p1, 0x42080000    # 34.0f

    div-float/2addr v0, p1

    float-to-int p1, v0

    invoke-static {v9, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    sub-float/2addr v3, v2

    const/high16 v0, 0x42200000    # 40.0f

    div-float/2addr v3, v0

    float-to-int v0, v3

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->scroll:I

    add-int/2addr v2, v0

    mul-int/2addr v2, v11

    add-int/2addr v2, p1

    .line 282
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->items()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-ge v2, p1, :cond_19

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->cursor:I

    if-ne v2, p1, :cond_18

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->openMenu()V

    goto :goto_8

    :cond_18
    iput v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->cursor:I

    :goto_8
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->update()V

    .line 283
    :cond_19
    return v1

    .line 285
    :cond_1a
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->performClick()Z

    return v1
.end method

.method public operations(Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus$Operations;)V
    .locals 0

    .line 81
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->operations:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus$Operations;

    return-void
.end method

.method public party(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Member;",
            ">;)V"
        }
    .end annotation

    .line 85
    if-eqz p1, :cond_0

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->party:Ljava/util/List;

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->update()V

    :cond_0
    return-void
.end method

.method public performClick()Z
    .locals 1

    .line 287
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    const/4 v0, 0x1

    return v0
.end method

.method public result(Ljava/lang/String;Z)V
    .locals 1

    .line 88
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->busy:Z

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->closePopups()V

    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->message:Ljava/lang/String;

    iput-boolean p2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->partyMessage:Z

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->update()V

    return-void
.end method

.method public show()V
    .locals 1

    .line 82
    const/4 v0, 0x0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->scroll:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->cursor:I

    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->giveTarget:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->closePopups()V

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->update()V

    return-void
.end method

.method public waiting()V
    .locals 0

    .line 86
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeMenus;->update()V

    return-void
.end method
