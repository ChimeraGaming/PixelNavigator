.class public final Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;
.super Landroid/view/View;
.source "MonomythBagMenu.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu$Operations;
    }
.end annotation


# static fields
.field private static final INK:I = -0x1000000

.field private static final MENU_INK:I = -0x9d9e9e

.field private static final NORMAL_ACTIONS:[I

.field private static final SHADOW:I = -0x2a2d33


# instance fields
.field private armedItem:I

.field private armedPocket:I

.field private armedQuantity:I

.field private armedRow:I

.field private arrowOffset:I

.field private final assets:Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;

.field private bagSignature:J

.field private berry:I

.field private busy:Z

.field private final changed:Ljava/lang/Runnable;

.field private confirmRow:I

.field private context:I

.field private cursor:I

.field private final destination:Landroid/graphics/RectF;

.field private downAt:J

.field private downX:F

.field private downY:F

.field private final frame:Landroid/graphics/Bitmap;

.field private giveTarget:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

.field private final itemData:Lorg/json/JSONObject;

.field private message:Ljava/lang/String;

.field private messagePage:I

.field private moveFrom:I

.field private moveItem:I

.field private moveQuantity:I

.field private moveSignature:J

.field private onBack:Ljava/lang/Runnable;

.field private operations:Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu$Operations;

.field private final paint:Landroid/graphics/Paint;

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

.field private registered:[I

.field private scroll:I

.field private tossMaximum:I

.field private tossQuantity:I

.field private tossStage:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 21
    const/4 v0, 0x6

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->NORMAL_ACTIONS:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x2
        0x1
        0x3
        0xe
        0x4
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/Runnable;)V
    .locals 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 43
    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 24
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->paint:Landroid/graphics/Paint;

    .line 25
    const/16 v1, 0xa0

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v3, 0xf0

    invoke-static {v3, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->frame:Landroid/graphics/Bitmap;

    .line 26
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->destination:Landroid/graphics/RectF;

    .line 28
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->pockets:Ljava/util/List;

    .line 29
    const/4 v1, -0x1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->context:I

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->moveFrom:I

    const/4 v2, 0x1

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->tossQuantity:I

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->berry:I

    .line 30
    const/16 v1, 0x8

    new-array v3, v1, [I

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->registered:[I

    .line 34
    const-string v3, ""

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->message:Ljava/lang/String;

    .line 35
    const-wide/high16 v3, -0x8000000000000000L

    iput-wide v3, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->bagSignature:J

    .line 43
    move-object/from16 v3, p2

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->changed:Ljava/lang/Runnable;

    new-instance v3, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;

    move-object/from16 v4, p1

    invoke-direct {v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->assets:Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->assets:Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;

    const-string v4, "bag/items.json"

    invoke-virtual {v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->json(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->itemData:Lorg/json/JSONObject;

    .line 44
    const/4 v3, 0x0

    move v4, v3

    :goto_0
    const-string v5, ".png"

    const-string v6, "bag/"

    if-ge v4, v1, :cond_1

    const-string v7, "title-"

    const-string v8, "bag-"

    const-string v9, "background-"

    filled-new-array {v9, v7, v8}, [Ljava/lang/String;

    move-result-object v7

    move v8, v3

    :goto_1
    const/4 v9, 0x3

    if-ge v8, v9, :cond_0

    aget-object v9, v7, v8

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->assets:Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10, v9}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->picture(Ljava/lang/String;)Landroid/graphics/Bitmap;

    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 45
    :cond_1
    const-string v17, "quantity"

    const-string v18, "confirm"

    const-string v7, "arrow-left"

    const-string v8, "arrow-right"

    const-string v9, "return"

    const-string v10, "cursor"

    const-string v11, "cursor-inactive"

    const-string v12, "cursor-selected"

    const-string v13, "context-cursor"

    const-string v14, "context"

    const-string v15, "context-4"

    const-string v16, "registered"

    filled-new-array/range {v7 .. v18}, [Ljava/lang/String;

    move-result-object v1

    move v4, v3

    :goto_2
    const/16 v7, 0xc

    if-ge v4, v7, :cond_2

    aget-object v7, v1, v4

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->assets:Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->picture(Ljava/lang/String;)Landroid/graphics/Bitmap;

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 46
    :cond_2
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    invoke-virtual {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->setFocusable(Z)V

    const-string v1, "Monomyth Bag"

    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 47
    return-void
.end method

.method private act()V
    .locals 11

    .line 89
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->selected()Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    move-result-object v0

    if-eqz v0, :cond_b

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->sameArmed()Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_1

    .line 90
    :cond_0
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->options()[I

    move-result-object v1

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->context:I

    aget v1, v1, v2

    const/4 v2, -0x1

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->context:I

    .line 91
    const/4 v2, 0x4

    if-ne v1, v2, :cond_1

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->update()V

    return-void

    .line 92
    :cond_1
    const/16 v2, 0x9

    if-ne v1, v2, :cond_3

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    const/16 v2, 0x85

    if-lt v1, v2, :cond_2

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    const/16 v2, 0xc1

    if-gt v1, v2, :cond_2

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->berry:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->update()V

    :cond_2
    return-void

    .line 93
    :cond_3
    if-nez v1, :cond_4

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v2, "use"

    const/4 v3, 0x0

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    return-void

    .line 94
    :cond_4
    const/4 v2, 0x3

    if-ne v1, v2, :cond_5

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-string v4, "give"

    const/4 v5, 0x0

    move-object v3, p0

    invoke-direct/range {v3 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    return-void

    .line 95
    :cond_5
    const/4 v2, 0x2

    if-ne v1, v2, :cond_6

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-string v4, "register"

    const/4 v5, 0x0

    move-object v3, p0

    invoke-direct/range {v3 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    return-void

    .line 96
    :cond_6
    const/16 v2, 0xe

    if-ne v1, v2, :cond_8

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->pocket:I

    const/4 v2, 0x7

    if-ne v1, v2, :cond_7

    const-string v1, "move_back"

    goto :goto_0

    :cond_7
    const-string v1, "move_free"

    :goto_0
    move-object v3, v1

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v4, 0x0

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    return-void

    .line 97
    :cond_8
    const/4 v2, 0x1

    if-ne v1, v2, :cond_a

    .line 98
    iget v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->data(I)Lorg/json/JSONObject;

    move-result-object v1

    const-string v3, "canToss"

    const/4 v4, 0x0

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_9

    iget v8, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->cursor:I

    add-int/2addr v1, v2

    shl-int/lit8 v1, v1, 0x10

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->quantity:I

    const v2, 0xffff

    and-int/2addr v0, v2

    or-int v10, v1, v0

    const-string v6, "toss"

    const/4 v7, 0x0

    const/4 v9, 0x1

    move-object v5, p0

    invoke-direct/range {v5 .. v10}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    return-void

    .line 99
    :cond_9
    iput v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->tossStage:I

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->tossQuantity:I

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->quantity:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->tossMaximum:I

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->confirmRow:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->update()V

    .line 101
    :cond_a
    return-void

    .line 89
    :cond_b
    :goto_1
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->stale()V

    return-void
.end method

.method private actionLabel(Landroid/graphics/Canvas;Ljava/lang/String;II)V
    .locals 4

    .line 142
    :try_start_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->assets:Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "bag/options/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, ".png"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->picture(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p2

    new-instance v0, Landroid/graphics/Rect;

    const/16 v1, 0x10

    const/16 v2, 0x37

    const/4 v3, 0x0

    invoke-direct {v0, v3, v3, v2, v1}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v1, Landroid/graphics/Rect;

    add-int/lit8 v2, p3, 0x37

    add-int/lit8 v3, p4, 0x10

    invoke-direct {v1, p3, p4, v2, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v0, v1, p3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    :goto_0
    return-void
.end method

.method private amount(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;)Ljava/lang/String;
    .locals 4

    .line 157
    iget p1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->quantity:I

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->pocket:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_0

    const/4 v0, 0x3

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u00d7"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    :goto_1
    if-ge v2, v0, :cond_1

    const/16 v3, 0x20

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private arm(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;)V
    .locals 1

    .line 75
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->armedItem:I

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->quantity:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->armedQuantity:I

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->pocket:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->armedPocket:I

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->cursor:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->armedRow:I

    return-void
.end method

.method private back()V
    .locals 2

    .line 86
    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->context:I

    const/4 v1, 0x0

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->tossStage:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->moveFrom:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->berry:I

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->onBack:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->onBack:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->update()V

    :goto_0
    return-void
.end method

.method private clamp()V
    .locals 4

    .line 74
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->pocket:I

    const/4 v1, 0x7

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v2, 0x0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->pocket:I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->cursor:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->items()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->cursor:I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->scroll:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->items()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    sub-int/2addr v3, v1

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->scroll:I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->cursor:I

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->scroll:I

    if-ge v0, v2, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->cursor:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->scroll:I

    :cond_0
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->cursor:I

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->scroll:I

    add-int/2addr v2, v1

    if-le v0, v2, :cond_1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->cursor:I

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->scroll:I

    :cond_1
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->moveFrom:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->items()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_2

    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->moveFrom:I

    :cond_2
    return-void
.end method

.method private data(I)Lorg/json/JSONObject;
    .locals 1

    .line 71
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->itemData:Lorg/json/JSONObject;

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-nez p1, :cond_0

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    :cond_0
    return-object p1
.end method

.method private description(Landroid/graphics/Canvas;Ljava/lang/String;)V
    .locals 11

    .line 155
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    const/16 v1, 0x69

    const/16 v2, 0x9c

    const/4 v3, 0x0

    const/16 v4, 0x68

    invoke-virtual {p1, v3, v4, v1, v2}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    const/16 v9, 0x69

    const/4 v10, 0x1

    const/4 v8, 0x3

    move-object v5, p0

    move-object v6, p1

    move-object v7, p2

    invoke-direct/range {v5 .. v10}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->words(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    return-void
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

    .line 69
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->pocket:I

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->pockets:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->pockets:Ljava/util/List;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->pocket:I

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

.method private listItem(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;I)V
    .locals 12

    .line 159
    iget v0, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->data(I)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "canGive"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->pocket:I

    const/4 v1, 0x6

    if-eq v0, v1, :cond_0

    const/4 v2, 0x1

    .line 160
    :cond_0
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->pocket:I

    const/4 v1, 0x4

    const/16 v3, 0x78

    const-string v4, "list/"

    const/4 v5, 0x5

    if-ne v0, v1, :cond_1

    iget v0, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    const/16 v1, 0x14c

    if-lt v0, v1, :cond_1

    iget v0, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    const/16 v1, 0x186

    if-gt v0, v1, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    add-int/lit8 v1, p3, -0x1

    invoke-direct {p0, p1, v0, v3, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->picture(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    goto :goto_0

    .line 161
    :cond_1
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->pocket:I

    if-ne v0, v5, :cond_3

    iget v0, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    const/16 v1, 0x85

    if-lt v0, v1, :cond_3

    iget v0, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    const/16 v1, 0xc1

    if-gt v0, v1, :cond_3

    iget v0, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->registered(I)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-direct {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->name(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;)Ljava/lang/String;

    move-result-object v8

    const/16 v9, 0x90

    const/4 v11, 0x7

    move-object v6, p0

    move-object v7, p1

    move v10, p3

    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->words(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    goto :goto_0

    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    add-int/lit8 v1, p3, -0x1

    invoke-direct {p0, p1, v0, v3, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->picture(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    goto :goto_0

    .line 162
    :cond_3
    invoke-direct {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->nativeName(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;)Ljava/lang/String;

    move-result-object v8

    const/16 v9, 0x78

    const/4 v11, 0x7

    move-object v6, p0

    move-object v7, p1

    move v10, p3

    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->words(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 163
    :goto_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->assets:Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;

    invoke-direct {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->amount(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x7

    invoke-virtual {v0, v1, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->width(Ljava/lang/String;I)I

    move-result v0

    rsub-int v9, v0, 0xe7

    .line 164
    iget v0, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->registered(I)Z

    move-result v0

    if-eqz v0, :cond_6

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->pocket:I

    if-ne v0, v5, :cond_4

    const/16 v0, 0x77

    goto :goto_1

    :cond_4
    if-eqz v2, :cond_5

    add-int/lit8 v0, v9, -0x1a

    goto :goto_1

    :cond_5
    const/16 v0, 0xd0

    :goto_1
    add-int/lit8 v1, p3, -0x1

    const-string v3, "registered"

    invoke-direct {p0, p1, v3, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->picture(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 165
    :cond_6
    if-eqz v2, :cond_7

    invoke-direct {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->amount(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;)Ljava/lang/String;

    move-result-object v8

    const/4 v11, 0x7

    move-object v6, p0

    move-object v7, p1

    move v10, p3

    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->words(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 166
    :cond_7
    return-void
.end method

.method private messageLines()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 154
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->assets:Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->message:Ljava/lang/String;

    const/16 v2, 0x63

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->wrap(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const-string v2, "\\n"

    const/4 v3, -0x1

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    return-object v1
.end method

.method private name(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;)Ljava/lang/String;
    .locals 2

    .line 72
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->data(I)Lorg/json/JSONObject;

    move-result-object v0

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->name:Ljava/lang/String;

    if-nez v1, :cond_0

    const-string p1, ""

    goto :goto_0

    :cond_0
    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->name:Ljava/lang/String;

    :goto_0
    const-string v1, "name"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private nativeName(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;)Ljava/lang/String;
    .locals 2

    .line 73
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->data(I)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "nativeName"

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->name(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private option(I)Ljava/lang/String;
    .locals 0

    .line 80
    sparse-switch p1, :sswitch_data_0

    const-string p1, ""

    return-object p1

    :sswitch_0
    const-string p1, "Free Space"

    return-object p1

    :sswitch_1
    const-string p1, "Check Tag"

    return-object p1

    :sswitch_2
    const-string p1, "Cancel"

    return-object p1

    :sswitch_3
    const-string p1, "Give"

    return-object p1

    :sswitch_4
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->selected()Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->selected()Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    move-result-object p1

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->registered(I)Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "Deselect"

    goto :goto_0

    :cond_0
    const-string p1, "Register"

    :goto_0
    return-object p1

    :sswitch_5
    const-string p1, "Toss"

    return-object p1

    :sswitch_6
    const-string p1, "Use"

    return-object p1

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_6
        0x1 -> :sswitch_5
        0x2 -> :sswitch_4
        0x3 -> :sswitch_3
        0x4 -> :sswitch_2
        0x9 -> :sswitch_1
        0xe -> :sswitch_0
    .end sparse-switch
.end method

.method private optionArt(I)Ljava/lang/String;
    .locals 0

    .line 87
    sparse-switch p1, :sswitch_data_0

    const/4 p1, 0x0

    return-object p1

    :sswitch_0
    const-string p1, "free"

    return-object p1

    :sswitch_1
    const-string p1, "check"

    return-object p1

    :sswitch_2
    const-string p1, "cancel"

    return-object p1

    :sswitch_3
    const-string p1, "give"

    return-object p1

    :sswitch_4
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->selected()Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->selected()Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    move-result-object p1

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->registered(I)Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "deselect"

    goto :goto_0

    :cond_0
    const-string p1, "register"

    :goto_0
    return-object p1

    :sswitch_5
    const-string p1, "toss"

    return-object p1

    :sswitch_6
    const-string p1, "use"

    return-object p1

    nop

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_6
        0x1 -> :sswitch_5
        0x2 -> :sswitch_4
        0x3 -> :sswitch_3
        0x4 -> :sswitch_2
        0x9 -> :sswitch_1
        0xe -> :sswitch_0
    .end sparse-switch
.end method

.method private options()[I
    .locals 8

    .line 79
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->pocket:I

    const/4 v1, 0x1

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x4

    if-ne v0, v5, :cond_0

    new-array v0, v5, [I

    aput v4, v0, v4

    aput v3, v0, v1

    aput v2, v0, v3

    aput v5, v0, v2

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->pocket:I

    const/4 v6, 0x6

    const/4 v7, 0x5

    if-ne v0, v7, :cond_1

    new-array v0, v6, [I

    const/16 v6, 0x9

    aput v6, v0, v4

    aput v3, v0, v1

    aput v4, v0, v3

    aput v2, v0, v2

    aput v1, v0, v5

    aput v5, v0, v7

    goto :goto_0

    :cond_1
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->pocket:I

    if-ne v0, v6, :cond_2

    new-array v0, v5, [I

    aput v4, v0, v4

    aput v3, v0, v1

    const/16 v1, 0xf

    aput v1, v0, v3

    aput v5, v0, v2

    goto :goto_0

    :cond_2
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->NORMAL_ACTIONS:[I

    :goto_0
    return-object v0
.end method

.method private panel(Landroid/graphics/Canvas;I)V
    .locals 2

    .line 156
    const/4 v0, 0x6

    if-ne p2, v0, :cond_0

    const-string v0, "context"

    goto :goto_0

    :cond_0
    const-string v0, "context-4"

    :goto_0
    div-int/lit8 p2, p2, 0x2

    mul-int/lit8 p2, p2, 0x10

    add-int/lit8 p2, p2, 0x10

    rsub-int p2, p2, 0xa0

    const/16 v1, 0x70

    invoke-direct {p0, p1, v0, v1, p2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->picture(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    return-void
.end method

.method private perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V
    .locals 7

    .line 82
    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->context:I

    const/4 v1, 0x0

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->tossStage:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->moveFrom:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->busy:Z

    .line 83
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->operations:Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu$Operations;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->operations:Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu$Operations;

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    invoke-interface/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu$Operations;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    goto :goto_0

    :cond_0
    const-string p1, "This action is unavailable."

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->result(Ljava/lang/String;)V

    .line 84
    :goto_0
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->update()V

    .line 85
    return-void
.end method

.method private picture(Landroid/graphics/Canvas;Ljava/lang/String;II)V
    .locals 3

    .line 141
    :try_start_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->assets:Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "bag/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, ".png"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->picture(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p2

    int-to-float p3, p3

    int-to-float p4, p4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    :goto_0
    return-void
.end method

.method private registered(I)Z
    .locals 5

    .line 78
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->registered:[I

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget v4, v0, v3

    if-ne v4, p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method

.method private render(Landroid/graphics/Canvas;)V
    .locals 16

    .line 168
    move-object/from16 v6, p0

    move-object/from16 v15, p1

    const/high16 v0, -0x1000000

    invoke-virtual {v15, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 169
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->berry:I

    const/4 v7, 0x0

    if-ltz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "berries/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->berry:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v6, v15, v0, v7, v7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->picture(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    return-void

    .line 170
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "background-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->pocket:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v6, v15, v0, v7, v7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->picture(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "title-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->pocket:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x1c

    const/16 v8, 0x8

    invoke-direct {v6, v15, v0, v1, v8}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->picture(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "bag-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->pocket:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x24

    const/16 v2, 0x22

    invoke-direct {v6, v15, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->picture(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 171
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->context:I

    const/4 v9, 0x1

    if-gez v0, :cond_2

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->tossStage:I

    if-nez v0, :cond_2

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->message:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    move v10, v7

    goto :goto_1

    :cond_2
    :goto_0
    move v10, v9

    .line 172
    :goto_1
    if-nez v10, :cond_3

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->moveFrom:I

    if-gez v0, :cond_3

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->arrowOffset:I

    add-int/lit8 v0, v0, 0x15

    const-string v1, "arrow-left"

    invoke-direct {v6, v15, v1, v0, v8}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->picture(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->arrowOffset:I

    rsub-int/lit8 v0, v0, 0x5b

    const-string v1, "arrow-right"

    invoke-direct {v6, v15, v1, v0, v8}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->picture(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 173
    :cond_3
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->moveFrom:I

    if-ltz v0, :cond_4

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->moveFrom:I

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->items()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_4

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->items()Ljava/util/List;

    move-result-object v0

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->moveFrom:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    goto :goto_2

    :cond_4
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->selected()Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    move-result-object v0

    :goto_2
    move-object v11, v0

    .line 174
    if-nez v11, :cond_5

    const-string v0, "return"

    goto :goto_3

    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "icons/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_3
    const/16 v1, 0x48

    invoke-direct {v6, v15, v0, v8, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->picture(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 175
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v12

    const/16 v0, 0xe9

    const/16 v1, 0x97

    const/16 v2, 0x6f

    const/16 v13, 0x9

    invoke-virtual {v15, v2, v13, v0, v1}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    .line 176
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->scroll:I

    move v14, v0

    :goto_4
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->items()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-gt v14, v0, :cond_7

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->scroll:I

    add-int/2addr v0, v8

    if-ge v14, v0, :cond_7

    .line 177
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->scroll:I

    sub-int v0, v14, v0

    mul-int/lit8 v0, v0, 0x10

    add-int/lit8 v4, v0, 0x11

    .line 178
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->items()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ne v14, v0, :cond_6

    const/16 v3, 0x78

    const/4 v5, 0x7

    const-string v2, "Close Bag"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->words(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    goto :goto_5

    .line 180
    :cond_6
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->items()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    invoke-direct {v6, v15, v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->listItem(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;I)V

    .line 176
    :goto_5
    add-int/lit8 v14, v14, 0x1

    goto :goto_4

    .line 183
    :cond_7
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->moveFrom:I

    if-ltz v0, :cond_8

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->moveFrom:I

    goto :goto_6

    :cond_8
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->cursor:I

    .line 184
    :goto_6
    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->scroll:I

    const/16 v2, 0x70

    if-lt v0, v1, :cond_b

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->scroll:I

    add-int/2addr v1, v8

    if-ge v0, v1, :cond_b

    if-nez v10, :cond_a

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->moveFrom:I

    if-ltz v1, :cond_9

    goto :goto_7

    :cond_9
    const-string v1, "cursor"

    goto :goto_8

    :cond_a
    :goto_7
    const-string v1, "cursor-inactive"

    :goto_8
    iget v3, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->scroll:I

    sub-int/2addr v0, v3

    mul-int/lit8 v0, v0, 0x10

    add-int/lit8 v0, v0, 0x11

    invoke-direct {v6, v15, v1, v2, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->picture(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 185
    :cond_b
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->moveFrom:I

    if-ltz v0, :cond_c

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->cursor:I

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->scroll:I

    sub-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x10

    add-int/2addr v0, v13

    invoke-direct {v6, v15, v2, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->selectionLine(Landroid/graphics/Canvas;II)V

    .line 186
    :cond_c
    invoke-virtual {v15, v12}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 187
    iget-boolean v0, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->ready:Z

    const/4 v1, 0x2

    if-nez v0, :cond_d

    const-string v0, "Loading Bag..."

    invoke-direct {v6, v15, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->description(Landroid/graphics/Canvas;Ljava/lang/String;)V

    goto/16 :goto_b

    .line 188
    :cond_d
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->message:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_10

    .line 189
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->messageLines()Ljava/util/List;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget v4, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->messagePage:I

    mul-int/lit8 v4, v4, 0x3

    :goto_9
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    iget v8, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->messagePage:I

    mul-int/lit8 v8, v8, 0x3

    add-int/lit8 v8, v8, 0x3

    invoke-static {v5, v8}, Ljava/lang/Math;->min(II)I

    move-result v5

    if-ge v4, v5, :cond_f

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-lez v5, :cond_e

    const/16 v5, 0xa

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_e
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_9

    :cond_f
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v6, v15, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->description(Landroid/graphics/Canvas;Ljava/lang/String;)V

    .line 190
    goto/16 :goto_b

    :cond_10
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->moveFrom:I

    if-ltz v0, :cond_11

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->items()Ljava/util/List;

    move-result-object v0

    iget v3, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->moveFrom:I

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Move the\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-direct {v6, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->name(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\nwhere?"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v6, v15, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->description(Landroid/graphics/Canvas;Ljava/lang/String;)V

    goto/16 :goto_b

    .line 191
    :cond_11
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->context:I

    const/16 v3, 0x63

    if-ltz v0, :cond_13

    if-eqz v11, :cond_13

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->pocket:I

    const/4 v4, 0x4

    if-ne v0, v4, :cond_12

    iget v0, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    const/16 v4, 0x14c

    if-lt v0, v4, :cond_12

    iget v0, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    const/16 v4, 0x186

    if-gt v0, v4, :cond_12

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "tm-details/"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v3, 0x68

    invoke-direct {v6, v15, v0, v7, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->picture(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    goto/16 :goto_b

    :cond_12
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->assets:Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {v6, v11}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->name(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " is\nselected."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4, v3, v9}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->wrap(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v6, v15, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->description(Landroid/graphics/Canvas;Ljava/lang/String;)V

    goto/16 :goto_b

    .line 192
    :cond_13
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->tossStage:I

    const-string v4, "(s)?"

    if-ne v0, v9, :cond_14

    if-eqz v11, :cond_14

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Toss out how many\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-direct {v6, v11}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->name(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v6, v15, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->description(Landroid/graphics/Canvas;Ljava/lang/String;)V

    goto :goto_b

    .line 193
    :cond_14
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->tossStage:I

    if-ne v0, v1, :cond_15

    if-eqz v11, :cond_15

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->assets:Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Is it okay to\nthrow away "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v8, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->tossQuantity:I

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, "\n"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-direct {v6, v11}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->name(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4, v3, v9}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->wrap(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v6, v15, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->description(Landroid/graphics/Canvas;Ljava/lang/String;)V

    goto :goto_b

    .line 194
    :cond_15
    if-nez v11, :cond_16

    const-string v0, "Return to\nthe field."

    goto :goto_a

    :cond_16
    iget v0, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    invoke-direct {v6, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->data(I)Lorg/json/JSONObject;

    move-result-object v0

    const-string v3, "description"

    iget-object v4, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->description:Ljava/lang/String;

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_a
    invoke-direct {v6, v15, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->description(Landroid/graphics/Canvas;Ljava/lang/String;)V

    .line 195
    :goto_b
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->context:I

    const-string v3, "context-cursor"

    const/16 v4, 0x80

    if-ltz v0, :cond_19

    .line 196
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->options()[I

    move-result-object v0

    array-length v2, v0

    div-int/2addr v2, v1

    mul-int/lit8 v2, v2, 0x10

    add-int/lit8 v2, v2, 0x10

    rsub-int v2, v2, 0xa0

    array-length v5, v0

    invoke-direct {v6, v15, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->panel(Landroid/graphics/Canvas;I)V

    .line 197
    nop

    :goto_c
    array-length v5, v0

    if-ge v7, v5, :cond_18

    aget v5, v0, v7

    invoke-direct {v6, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->optionArt(I)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_17

    rem-int/lit8 v8, v7, 0x2

    mul-int/lit8 v8, v8, 0x38

    add-int/2addr v8, v4

    add-int/lit8 v9, v2, 0x9

    div-int/lit8 v10, v7, 0x2

    mul-int/lit8 v10, v10, 0x10

    add-int/2addr v9, v10

    invoke-direct {v6, v15, v5, v8, v9}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->actionLabel(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    :cond_17
    add-int/lit8 v7, v7, 0x1

    goto :goto_c

    .line 198
    :cond_18
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->context:I

    rem-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x38

    add-int/lit8 v0, v0, 0x78

    add-int/2addr v2, v13

    iget v4, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->context:I

    div-int/2addr v4, v1

    mul-int/lit8 v4, v4, 0x10

    add-int/2addr v2, v4

    invoke-direct {v6, v15, v3, v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->picture(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 199
    goto :goto_d

    :cond_19
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->tossStage:I

    const/16 v5, 0xb8

    if-ne v0, v9, :cond_1a

    const-string v0, "quantity"

    invoke-direct {v6, v15, v0, v5, v4}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->picture(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    iget-object v7, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->assets:Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u00d7"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget v2, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->tossQuantity:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "%02d"

    invoke-static {v1, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const v13, -0x9d9e9e

    const v14, -0x2a2d33

    const/16 v10, 0xc9

    const/16 v11, 0x8a

    const/4 v12, 0x1

    move-object/from16 v8, p1

    invoke-virtual/range {v7 .. v14}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIII)V

    goto :goto_d

    .line 200
    :cond_1a
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->tossStage:I

    if-ne v0, v1, :cond_1b

    const-string v0, "confirm"

    invoke-direct {v6, v15, v0, v5, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->picture(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    iget-object v7, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->assets:Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;

    const v13, -0x9d9e9e

    const v14, -0x2a2d33

    const-string v9, "Yes"

    const/16 v10, 0xc8

    const/16 v11, 0x78

    const/4 v12, 0x1

    move-object/from16 v8, p1

    invoke-virtual/range {v7 .. v14}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIII)V

    iget-object v7, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->assets:Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;

    const-string v9, "No"

    const/16 v11, 0x86

    invoke-virtual/range {v7 .. v14}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIII)V

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->confirmRow:I

    mul-int/lit8 v0, v0, 0xe

    add-int/lit8 v0, v0, 0x79

    const/16 v1, 0xc0

    invoke-direct {v6, v15, v3, v1, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->picture(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 201
    :cond_1b
    :goto_d
    return-void
.end method

.method private sameArmed()Z
    .locals 3

    .line 76
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->selected()Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    move-result-object v0

    if-eqz v0, :cond_0

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->armedItem:I

    if-ne v1, v2, :cond_0

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->quantity:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->armedQuantity:I

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->pocket:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->armedPocket:I

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->cursor:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->armedRow:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private selected()Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;
    .locals 2

    .line 70
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->cursor:I

    if-ltz v0, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->cursor:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->items()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->items()Ljava/util/List;

    move-result-object v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->cursor:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method private selectionLine(Landroid/graphics/Canvas;II)V
    .locals 12

    .line 144
    :try_start_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->assets:Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;

    const-string v1, "bag/cursor-selected.png"

    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->picture(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    int-to-float v1, p2

    int-to-float v2, p3

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 146
    new-instance v1, Landroid/graphics/Rect;

    const/4 v2, 0x5

    const/4 v3, 0x2

    const/4 v4, 0x4

    invoke-direct {v1, v3, v4, v2, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v2, Landroid/graphics/Rect;

    add-int/lit8 v5, p2, 0x2

    add-int/lit8 v6, p3, 0x8

    add-int/lit8 v7, p2, 0x5

    add-int/lit8 v8, p3, 0x9

    invoke-direct {v2, v5, v6, v7, v8}, Landroid/graphics/Rect;-><init>(IIII)V

    iget-object v9, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v9}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 147
    new-instance v1, Landroid/graphics/Rect;

    const/4 v2, 0x7

    const/4 v9, 0x6

    invoke-direct {v1, v9, v9, v2, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v10, Landroid/graphics/Rect;

    add-int/lit8 v11, p2, 0x6

    invoke-direct {v10, v7, v6, v11, v8}, Landroid/graphics/Rect;-><init>(IIII)V

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v10, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 148
    new-instance v1, Landroid/graphics/Rect;

    const/4 v6, 0x3

    invoke-direct {v1, v3, v6, v4, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v3, Landroid/graphics/Rect;

    add-int/2addr p2, v4

    add-int/lit8 v4, p3, 0xa

    invoke-direct {v3, v5, v8, p2, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v3, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 149
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1, v9, v9, v2, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3, p2, v8, v7, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v3, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 150
    new-instance v1, Landroid/graphics/Rect;

    const/16 v3, 0x8

    invoke-direct {v1, v9, v9, v3, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v2, Landroid/graphics/Rect;

    add-int/lit8 p3, p3, 0xb

    invoke-direct {v2, v5, v4, p2, p3}, Landroid/graphics/Rect;-><init>(IIII)V

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 151
    :catch_0
    move-exception p1

    :goto_0
    nop

    .line 152
    return-void
.end method

.method private stale()V
    .locals 1

    .line 77
    const-string v0, "The Bag changed.\nSelect the item\nagain."

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->result(Ljava/lang/String;)V

    return-void
.end method

.method private update()V
    .locals 1

    .line 68
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->invalidate()V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->changed:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->changed:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method

.method private words(Landroid/graphics/Canvas;Ljava/lang/String;III)V
    .locals 8

    .line 153
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->assets:Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;

    const/high16 v6, -0x1000000

    const v7, -0x2a2d33

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIII)V

    return-void
.end method


# virtual methods
.method public bag(Ljava/util/List;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;",
            ">;)V"
        }
    .end annotation

    .line 60
    if-nez p1, :cond_0

    return-void

    .line 61
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-wide v1, 0x14650fb0739d0383L

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const-wide v4, 0x100000001b3L

    if-eqz v3, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;

    iget-object v6, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;->items:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    int-to-long v6, v6

    xor-long/2addr v1, v6

    mul-long/2addr v1, v4

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;->items:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    iget v7, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    int-to-long v7, v7

    xor-long/2addr v1, v7

    mul-long/2addr v1, v4

    iget v6, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->quantity:I

    int-to-long v6, v6

    xor-long/2addr v1, v6

    mul-long/2addr v1, v4

    goto :goto_0

    .line 62
    :cond_2
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    int-to-long v6, v0

    xor-long v0, v1, v6

    mul-long/2addr v0, v4

    .line 63
    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->ready:Z

    if-eqz v2, :cond_3

    iget-wide v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->bagSignature:J

    cmp-long v2, v0, v2

    if-nez v2, :cond_3

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->pockets:Ljava/util/List;

    return-void

    .line 64
    :cond_3
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->pockets:Ljava/util/List;

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->bagSignature:J

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->ready:Z

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->clamp()V

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->context:I

    if-gez p1, :cond_4

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->tossStage:I

    if-eqz p1, :cond_5

    :cond_4
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->sameArmed()Z

    move-result p1

    if-eqz p1, :cond_7

    :cond_5
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->moveFrom:I

    if-ltz p1, :cond_6

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->moveSignature:J

    iget-wide v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->bagSignature:J

    cmp-long p1, v0, v2

    if-eqz p1, :cond_6

    goto :goto_1

    :cond_6
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->update()V

    .line 65
    return-void

    .line 64
    :cond_7
    :goto_1
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->stale()V

    return-void
.end method

.method public button(I)V
    .locals 11

    .line 103
    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->busy:Z

    if-eqz v1, :cond_0

    return-void

    .line 104
    :cond_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->message:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-nez v1, :cond_4

    .line 105
    const-string v1, ""

    if-ne p1, v3, :cond_2

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->messageLines()Ljava/util/List;

    move-result-object v0

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->messagePage:I

    add-int/2addr v2, v3

    mul-int/lit8 v2, v2, 0x3

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v2, v0, :cond_1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->messagePage:I

    add-int/2addr v0, v3

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->messagePage:I

    goto :goto_0

    :cond_1
    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->message:Ljava/lang/String;

    goto :goto_0

    .line 106
    :cond_2
    if-ne p1, v2, :cond_3

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->message:Ljava/lang/String;

    :cond_3
    :goto_0
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->update()V

    return-void

    .line 108
    :cond_4
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->berry:I

    const/16 v4, 0x80

    const/4 v5, 0x0

    const/16 v6, 0x40

    const/4 v7, -0x1

    if-ltz v1, :cond_d

    .line 109
    if-eq p1, v3, :cond_c

    if-ne p1, v2, :cond_5

    goto :goto_3

    .line 110
    :cond_5
    if-eq p1, v6, :cond_6

    if-ne p1, v4, :cond_b

    :cond_6
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->items()Ljava/util/List;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v5, v2, :cond_8

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->berry:I

    if-ne v2, v4, :cond_7

    goto :goto_2

    :cond_7
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_8
    move v5, v7

    :goto_2
    if-ne p1, v6, :cond_9

    move v3, v7

    :cond_9
    add-int/2addr v5, v3

    if-ltz v5, :cond_a

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    if-ge v5, v0, :cond_a

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    const/16 v2, 0x85

    if-lt v0, v2, :cond_9

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    const/16 v2, 0xc1

    if-gt v0, v2, :cond_9

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->berry:I

    iput v5, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->cursor:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->clamp()V

    :cond_a
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->update()V

    :cond_b
    return-void

    .line 109
    :cond_c
    :goto_3
    iput v7, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->berry:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->update()V

    return-void

    .line 112
    :cond_d
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->tossStage:I

    const v8, 0xffff

    const/16 v9, 0x20

    const/16 v10, 0x10

    if-eqz v1, :cond_19

    .line 113
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->sameArmed()Z

    move-result v1

    if-nez v1, :cond_e

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->stale()V

    return-void

    .line 114
    :cond_e
    if-ne p1, v2, :cond_f

    iput v5, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->tossStage:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->update()V

    return-void

    .line 115
    :cond_f
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->tossStage:I

    if-ne v1, v3, :cond_15

    .line 116
    if-eq p1, v6, :cond_11

    if-eq p1, v4, :cond_11

    if-eq p1, v10, :cond_11

    if-ne p1, v9, :cond_10

    goto :goto_4

    .line 117
    :cond_10
    if-ne p1, v3, :cond_18

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->tossStage:I

    iput v5, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->confirmRow:I

    goto :goto_7

    .line 116
    :cond_11
    :goto_4
    if-ne p1, v6, :cond_12

    move v7, v3

    goto :goto_5

    :cond_12
    if-ne p1, v4, :cond_13

    goto :goto_5

    :cond_13
    if-ne p1, v10, :cond_14

    const/16 v7, 0xa

    goto :goto_5

    :cond_14
    const/16 v7, -0xa

    :goto_5
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->tossMaximum:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->tossQuantity:I

    add-int/2addr v1, v7

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->tossQuantity:I

    goto :goto_7

    .line 118
    :cond_15
    if-eq p1, v6, :cond_17

    if-ne p1, v4, :cond_16

    goto :goto_6

    .line 119
    :cond_16
    if-ne p1, v3, :cond_18

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->selected()Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    move-result-object v0

    iput v5, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->tossStage:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->confirmRow:I

    if-nez v1, :cond_18

    if-eqz v0, :cond_18

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->tossQuantity:I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->armedRow:I

    add-int/2addr v0, v3

    shl-int/2addr v0, v10

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->tossMaximum:I

    and-int/2addr v1, v8

    or-int v6, v0, v1

    const-string v1, "toss"

    const/4 v2, 0x0

    move-object v0, p0

    move v3, v4

    move v4, v5

    move v5, v6

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    goto :goto_7

    .line 118
    :cond_17
    :goto_6
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->confirmRow:I

    sub-int/2addr v3, v0

    iput v3, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->confirmRow:I

    .line 120
    :cond_18
    :goto_7
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->update()V

    return-void

    .line 122
    :cond_19
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->context:I

    if-ltz v1, :cond_21

    .line 123
    if-ne p1, v2, :cond_1a

    iput v7, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->context:I

    goto :goto_9

    .line 124
    :cond_1a
    if-ne p1, v3, :cond_1b

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->act()V

    return-void

    .line 125
    :cond_1b
    if-eq p1, v6, :cond_1c

    if-eq p1, v4, :cond_1c

    if-eq p1, v10, :cond_1c

    if-ne p1, v9, :cond_20

    :cond_1c
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->context:I

    if-ne p1, v6, :cond_1d

    const/4 v2, -0x2

    goto :goto_8

    :cond_1d
    if-ne p1, v4, :cond_1e

    goto :goto_8

    :cond_1e
    if-ne p1, v10, :cond_1f

    move v2, v3

    goto :goto_8

    :cond_1f
    move v2, v7

    :goto_8
    add-int/2addr v1, v2

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->options()[I

    move-result-object v0

    if-ltz v1, :cond_20

    array-length v2, v0

    if-ge v1, v2, :cond_20

    aget v0, v0, v1

    const/16 v2, 0xf

    if-eq v0, v2, :cond_20

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->context:I

    .line 126
    :cond_20
    :goto_9
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->update()V

    return-void

    .line 128
    :cond_21
    if-ne p1, v2, :cond_23

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->moveFrom:I

    if-ltz v0, :cond_22

    iput v7, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->moveFrom:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->update()V

    goto :goto_a

    :cond_22
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->back()V

    :goto_a
    return-void

    .line 129
    :cond_23
    if-eq p1, v6, :cond_33

    if-ne p1, v4, :cond_24

    goto/16 :goto_f

    .line 130
    :cond_24
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->moveFrom:I

    const/4 v4, 0x4

    if-ltz v1, :cond_29

    .line 131
    if-eq p1, v3, :cond_25

    if-ne p1, v4, :cond_27

    :cond_25
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->moveSignature:J

    iget-wide v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->bagSignature:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_28

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->moveFrom:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->items()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_28

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->items()Ljava/util/List;

    move-result-object v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->moveFrom:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->moveItem:I

    if-ne v0, v1, :cond_28

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->items()Ljava/util/List;

    move-result-object v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->moveFrom:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->quantity:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->moveQuantity:I

    if-eq v0, v1, :cond_26

    goto :goto_b

    :cond_26
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->items()Ljava/util/List;

    move-result-object v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->moveFrom:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->moveFrom:I

    iput v7, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->moveFrom:I

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->moveQuantity:I

    and-int/2addr v0, v8

    shl-int/2addr v0, v10

    or-int v4, v0, v1

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->cursor:I

    const-string v1, "bag_move"

    const/4 v2, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    :cond_27
    return-void

    :cond_28
    :goto_b
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->stale()V

    return-void

    .line 133
    :cond_29
    const/16 v1, 0x200

    if-eq p1, v10, :cond_30

    if-eq p1, v9, :cond_30

    const/16 v6, 0x100

    if-eq p1, v6, :cond_30

    if-ne p1, v1, :cond_2a

    goto :goto_d

    .line 134
    :cond_2a
    if-ne p1, v4, :cond_2b

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->selected()Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    move-result-object v1

    if-eqz v1, :cond_2b

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->cursor:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->moveFrom:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->selected()Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    move-result-object v0

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->moveItem:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->selected()Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    move-result-object v0

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->quantity:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->moveQuantity:I

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->bagSignature:J

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->moveSignature:J

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->update()V

    return-void

    .line 135
    :cond_2b
    if-ne p1, v3, :cond_2f

    .line 136
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->selected()Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    move-result-object v0

    if-nez v0, :cond_2c

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->back()V

    return-void

    .line 137
    :cond_2c
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->giveTarget:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    if-eqz v1, :cond_2d

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->giveTarget:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    const/4 v4, 0x0

    const/4 v5, 0x0

    const-string v1, "give"

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    return-void

    .line 138
    :cond_2d
    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->arm(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;)V

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->pocket:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_2e

    goto :goto_c

    :cond_2e
    move v2, v5

    :goto_c
    iput v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->context:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->update()V

    .line 140
    :cond_2f
    return-void

    .line 133
    :cond_30
    :goto_d
    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->pocket:I

    if-eq p1, v10, :cond_32

    if-ne p1, v1, :cond_31

    goto :goto_e

    :cond_31
    const/4 v3, 0x7

    :cond_32
    :goto_e
    add-int/2addr v2, v3

    rem-int/lit8 v2, v2, 0x8

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->pocket:I

    iput v5, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->scroll:I

    iput v5, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->cursor:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->update()V

    return-void

    .line 129
    :cond_33
    :goto_f
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->items()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->cursor:I

    if-ne p1, v6, :cond_34

    move v3, v7

    :cond_34
    add-int/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->cursor:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->clamp()V

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->update()V

    return-void
.end method

.method public cancelGive()V
    .locals 2

    .line 53
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->giveTarget:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->context:I

    const/4 v1, 0x0

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->tossStage:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->moveFrom:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->update()V

    return-void
.end method

.method public giveTo(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)V
    .locals 0

    .line 51
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->giveTarget:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->show()V

    return-void
.end method

.method public isGiving()Z
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->giveTarget:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public onBack(Ljava/lang/Runnable;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->onBack:Ljava/lang/Runnable;

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 7

    .line 202
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    new-instance v0, Landroid/graphics/Canvas;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->frame:Landroid/graphics/Bitmap;

    invoke-direct {v0, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->render(Landroid/graphics/Canvas;)V

    const/high16 v0, -0x1000000

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x43700000    # 240.0f

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x43200000    # 160.0f

    div-float/2addr v2, v3

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    mul-float/2addr v1, v0

    mul-float/2addr v0, v3

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->destination:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->getWidth()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v3, v1

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->getHeight()I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v5, v0

    div-float/2addr v5, v4

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->getWidth()I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v6, v1

    div-float/2addr v6, v4

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->getHeight()I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v1, v0

    div-float/2addr v1, v4

    invoke-virtual {v2, v3, v5, v6, v1}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->frame:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->destination:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {p1, v0, v3, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 16

    .line 204
    move-object/from16 v0, p0

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_0

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->downX:F

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->downY:F

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v3

    iput-wide v3, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->downAt:J

    return v2

    .line 205
    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    if-eq v1, v2, :cond_1

    return v2

    .line 206
    :cond_1
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->destination:Landroid/graphics/RectF;

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    invoke-virtual {v1, v3, v4}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    .line 207
    :cond_2
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->destination:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    sub-float/2addr v1, v3

    const/high16 v3, 0x43700000    # 240.0f

    mul-float/2addr v1, v3

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->destination:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v4

    div-float/2addr v1, v4

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->destination:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->top:F

    sub-float/2addr v4, v5

    const/high16 v5, 0x43200000    # 160.0f

    mul-float/2addr v4, v5

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->destination:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v6

    div-float/2addr v4, v6

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v6

    iget v7, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->downX:F

    sub-float/2addr v6, v7

    mul-float/2addr v6, v3

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->destination:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    div-float/2addr v6, v3

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    iget v7, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->downY:F

    sub-float/2addr v3, v7

    mul-float/2addr v3, v5

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->destination:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    div-float/2addr v3, v5

    .line 208
    iget-boolean v5, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->busy:Z

    if-eqz v5, :cond_3

    return v2

    .line 209
    :cond_3
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->message:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    const/16 v7, 0x80

    const/16 v8, 0x40

    const/4 v9, 0x0

    if-eqz v5, :cond_19

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->berry:I

    if-ltz v5, :cond_4

    goto/16 :goto_8

    .line 210
    :cond_4
    iget v5, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->tossStage:I

    const/high16 v10, 0x43380000    # 184.0f

    if-ne v5, v2, :cond_7

    cmpl-float v1, v1, v10

    if-ltz v1, :cond_6

    const/high16 v1, 0x43000000    # 128.0f

    cmpl-float v1, v4, v1

    if-ltz v1, :cond_6

    const/high16 v1, 0x43100000    # 144.0f

    cmpg-float v1, v4, v1

    if-gez v1, :cond_5

    move v7, v8

    :cond_5
    invoke-virtual {v0, v7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->button(I)V

    goto :goto_0

    :cond_6
    invoke-virtual {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->button(I)V

    :goto_0
    return v2

    .line 211
    :cond_7
    iget v5, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->tossStage:I

    const/high16 v11, 0x42e00000    # 112.0f

    const/4 v12, 0x0

    const/4 v13, 0x2

    if-ne v5, v13, :cond_a

    cmpl-float v1, v1, v10

    if-ltz v1, :cond_9

    cmpl-float v1, v4, v11

    if-ltz v1, :cond_9

    const/high16 v1, 0x43070000    # 135.0f

    cmpg-float v1, v4, v1

    if-gez v1, :cond_8

    goto :goto_1

    :cond_8
    move v12, v2

    :goto_1
    iput v12, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->confirmRow:I

    invoke-virtual {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->button(I)V

    goto :goto_2

    :cond_9
    invoke-virtual {v0, v13}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->button(I)V

    :goto_2
    return v2

    .line 212
    :cond_a
    iget v5, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->context:I

    const/16 v10, 0x10

    if-ltz v5, :cond_e

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->options()[I

    move-result-object v3

    array-length v3, v3

    div-int/2addr v3, v13

    mul-int/2addr v3, v10

    add-int/2addr v3, v10

    rsub-int v3, v3, 0xa0

    cmpl-float v5, v1, v11

    if-ltz v5, :cond_c

    add-int/lit8 v5, v3, 0x8

    int-to-float v5, v5

    cmpl-float v5, v4, v5

    if-ltz v5, :cond_c

    const/high16 v5, 0x43300000    # 176.0f

    cmpl-float v1, v1, v5

    if-ltz v1, :cond_b

    move v1, v2

    goto :goto_3

    :cond_b
    move v1, v12

    :goto_3
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->options()[I

    move-result-object v5

    array-length v5, v5

    div-int/2addr v5, v13

    sub-int/2addr v5, v2

    int-to-float v3, v3

    sub-float/2addr v4, v3

    const/high16 v3, 0x41000000    # 8.0f

    sub-float/2addr v4, v3

    float-to-int v3, v4

    div-int/2addr v3, v10

    invoke-static {v5, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v12, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    mul-int/2addr v3, v13

    add-int/2addr v3, v1

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->options()[I

    move-result-object v1

    aget v1, v1, v3

    const/16 v4, 0xf

    if-eq v1, v4, :cond_d

    iput v3, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->context:I

    invoke-virtual {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->button(I)V

    goto :goto_4

    :cond_c
    invoke-virtual {v0, v13}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->button(I)V

    :cond_d
    :goto_4
    return v2

    .line 213
    :cond_e
    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v5

    const/high16 v11, 0x420c0000    # 35.0f

    cmpl-float v5, v5, v11

    const/16 v14, 0x20

    if-lez v5, :cond_10

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v5

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v15

    cmpl-float v5, v5, v15

    if-lez v5, :cond_10

    cmpg-float v1, v6, v9

    if-gez v1, :cond_f

    goto :goto_5

    :cond_f
    move v10, v14

    :goto_5
    invoke-virtual {v0, v10}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->button(I)V

    return v2

    .line 214
    :cond_10
    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v5

    const/high16 v6, 0x41900000    # 18.0f

    cmpl-float v5, v5, v6

    if-lez v5, :cond_12

    cmpg-float v1, v3, v9

    if-gez v1, :cond_11

    goto :goto_6

    :cond_11
    move v7, v8

    :goto_6
    invoke-virtual {v0, v7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->button(I)V

    return v2

    .line 215
    :cond_12
    cmpg-float v3, v4, v11

    const/high16 v5, 0x42d40000    # 106.0f

    if-gez v3, :cond_14

    cmpg-float v3, v1, v5

    if-gez v3, :cond_14

    const/high16 v3, 0x42800000    # 64.0f

    cmpg-float v1, v1, v3

    if-gez v1, :cond_13

    move v10, v14

    :cond_13
    invoke-virtual {v0, v10}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->button(I)V

    return v2

    .line 216
    :cond_14
    const/high16 v3, 0x42dc0000    # 110.0f

    cmpl-float v3, v1, v3

    if-ltz v3, :cond_17

    const/high16 v3, 0x41100000    # 9.0f

    cmpl-float v3, v4, v3

    if-ltz v3, :cond_17

    const/high16 v3, 0x43180000    # 152.0f

    cmpg-float v3, v4, v3

    if-gez v3, :cond_17

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->scroll:I

    float-to-int v3, v4

    add-int/lit8 v3, v3, -0x9

    div-int/2addr v3, v10

    const/4 v4, 0x7

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v12, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    add-int/2addr v1, v3

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->items()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-gt v1, v3, :cond_16

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->cursor:I

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->clamp()V

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v3

    iget-wide v5, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->downAt:J

    sub-long/2addr v3, v5

    const-wide/16 v5, 0x190

    cmp-long v1, v3, v5

    if-ltz v1, :cond_15

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->moveFrom:I

    if-gez v1, :cond_15

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->selected()Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    move-result-object v1

    if-eqz v1, :cond_15

    const/4 v1, 0x4

    goto :goto_7

    :cond_15
    move v1, v2

    :goto_7
    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->button(I)V

    :cond_16
    return v2

    .line 217
    :cond_17
    cmpg-float v1, v1, v5

    if-gez v1, :cond_18

    const/high16 v1, 0x42d00000    # 104.0f

    cmpl-float v1, v4, v1

    if-ltz v1, :cond_18

    invoke-virtual {v0, v13}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->button(I)V

    .line 218
    :cond_18
    return v2

    .line 209
    :cond_19
    :goto_8
    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v4, 0x41a00000    # 20.0f

    cmpl-float v1, v1, v4

    if-lez v1, :cond_1b

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->berry:I

    if-ltz v1, :cond_1b

    cmpg-float v1, v3, v9

    if-gez v1, :cond_1a

    goto :goto_9

    :cond_1a
    move v7, v8

    :goto_9
    invoke-virtual {v0, v7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->button(I)V

    goto :goto_a

    :cond_1b
    invoke-virtual {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->button(I)V

    :goto_a
    return v2
.end method

.method public operations(Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu$Operations;)V
    .locals 0

    .line 48
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->operations:Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu$Operations;

    return-void
.end method

.method public registeredItem(I)V
    .locals 2

    .line 54
    const/16 v0, 0x8

    new-array v0, v0, [I

    const/4 v1, 0x0

    aput p1, v0, v1

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->registeredItems([I)V

    return-void
.end method

.method public registeredItems([I)V
    .locals 3

    .line 56
    if-nez p1, :cond_0

    return-void

    :cond_0
    const/16 v0, 0x8

    new-array v1, v0, [I

    array-length v2, p1

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v2, 0x0

    invoke-static {p1, v2, v1, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 57
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->registered:[I

    invoke-static {v1, p1}, Ljava/util/Arrays;->equals([I[I)Z

    move-result p1

    if-eqz p1, :cond_1

    return-void

    :cond_1
    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->registered:[I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->update()V

    .line 58
    return-void
.end method

.method public result(Ljava/lang/String;)V
    .locals 2

    .line 67
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->busy:Z

    const/4 v1, -0x1

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->context:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->tossStage:I

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->moveFrom:I

    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->message:Ljava/lang/String;

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->messagePage:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->clamp()V

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->update()V

    return-void
.end method

.method public show()V
    .locals 2

    .line 50
    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->context:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->moveFrom:I

    const/4 v1, 0x0

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->tossStage:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->berry:I

    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->busy:Z

    const-string v0, ""

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->message:Ljava/lang/String;

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->messagePage:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->clamp()V

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->update()V

    return-void
.end method

.method public waiting()V
    .locals 1

    .line 66
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->ready:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythBagMenu;->invalidate()V

    :cond_0
    return-void
.end method
