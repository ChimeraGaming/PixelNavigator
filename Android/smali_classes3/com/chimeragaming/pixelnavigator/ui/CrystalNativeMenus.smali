.class public final Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;
.super Landroid/view/View;
.source "CrystalNativeMenus.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus$Actions;,
        Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus$Operations;
    }
.end annotation


# instance fields
.field private actions:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus$Actions;

.field private animationStarted:J

.field private final changed:Ljava/lang/Runnable;

.field private choosingItem:Z

.field private choosingTarget:Z

.field private cursor:I

.field private downTime:J

.field private downX:F

.field private downY:F

.field private final expBar:[B

.field private female:Z

.field private final femalePack:[B

.field private final font:[B

.field private final fontExtra:[B

.field private frameStyle:I

.field private final frames:[B

.field private final fronts:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private giveTarget:I

.field private final heldIcons:[B

.field private heldOptions:Z

.field private heldTarget:I

.field private final icons:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private final image:Landroid/graphics/Bitmap;

.field private lastFrame:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;

.field private live:Landroid/graphics/Bitmap;

.field private management:Z

.field private final measuredColors:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private message:Ljava/lang/String;

.field private final metadata:Lorg/json/JSONObject;

.field private mode:Ljava/lang/String;

.field private moveCursor:I

.field private moveFrom:I

.field private operations:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus$Operations;

.field private optionRow:I

.field private options:[Ljava/lang/String;

.field private final pack:[B

.field private final packLabels:[B

.field private final packMenu:[B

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

.field private ready:Z

.field private final screen:Landroid/graphics/RectF;

.field private selected:I

.field private statPage:I

.field private final statsTiles:[B

.field private switchFrom:I

.field private tossBackdrop:Landroid/graphics/Bitmap;

.field private tossComplete:Z

.field private tossMaximum:I

.field private tossName:Ljava/lang/String;

.field private tossPending:Z

.field private tossQuantity:I

.field private tossRow:I

.field private tossStage:I

.field private touching:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/Runnable;)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 48
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 13
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->paint:Landroid/graphics/Paint;

    .line 14
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->screen:Landroid/graphics/RectF;

    .line 17
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->icons:Ljava/util/Map;

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->fronts:Ljava/util/Map;

    .line 18
    const/16 p1, 0x90

    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v1, 0xa0

    invoke-static {v1, p1, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->image:Landroid/graphics/Bitmap;

    .line 19
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pockets:Ljava/util/List;

    .line 20
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->party:Ljava/util/List;

    .line 21
    const-string p1, "Bag"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->mode:Ljava/lang/String;

    .line 22
    const/4 p1, -0x1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->selected:I

    .line 35
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->moveFrom:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->switchFrom:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->giveTarget:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->heldTarget:I

    .line 37
    const-string p1, ""

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pendingAction:Ljava/lang/String;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->message:Ljava/lang/String;

    .line 40
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossName:Ljava/lang/String;

    .line 43
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->animationStarted:J

    .line 46
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->measuredColors:Ljava/util/Map;

    .line 48
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->changed:Ljava/lang/Runnable;

    const-string p1, "font.bin"

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->asset(Ljava/lang/String;)[B

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->font:[B

    const-string p1, "font_extra.bin"

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->asset(Ljava/lang/String;)[B

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->fontExtra:[B

    const-string p1, "exp_bar.bin"

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->asset(Ljava/lang/String;)[B

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->expBar:[B

    const-string p1, "pack.bin"

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->asset(Ljava/lang/String;)[B

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pack:[B

    const-string p1, "pack_f.bin"

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->asset(Ljava/lang/String;)[B

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->femalePack:[B

    const-string p1, "pack_menu.bin"

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->asset(Ljava/lang/String;)[B

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->packMenu:[B

    const-string p1, "pack_labels.bin"

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->asset(Ljava/lang/String;)[B

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->packLabels:[B

    const-string p1, "stats_tiles.bin"

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->asset(Ljava/lang/String;)[B

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->statsTiles:[B

    const-string p1, "frames.bin"

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->asset(Ljava/lang/String;)[B

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->frames:[B

    const-string p1, "held_icons.bin"

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->asset(Ljava/lang/String;)[B

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->heldIcons:[B

    new-instance p1, Lorg/json/JSONObject;

    new-instance p2, Ljava/lang/String;

    const-string v0, "native.json"

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->asset(Ljava/lang/String;)[B

    move-result-object v0

    const-string v1, "UTF-8"

    invoke-direct {p2, v0, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {p1, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->metadata:Lorg/json/JSONObject;

    const-string p1, "Independent game menu with live RAM values"

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 49
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->metadata:Lorg/json/JSONObject;

    const-string p2, "displayColorSpace"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "DISPLAY_P3"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    sget-object p1, Landroid/graphics/ColorSpace$Named;->DISPLAY_P3:Landroid/graphics/ColorSpace$Named;

    invoke-static {p1}, Landroid/graphics/ColorSpace;->get(Landroid/graphics/ColorSpace$Named;)Landroid/graphics/ColorSpace;

    move-result-object p1

    sget-object p2, Landroid/graphics/ColorSpace$Named;->SRGB:Landroid/graphics/ColorSpace$Named;

    invoke-static {p2}, Landroid/graphics/ColorSpace;->get(Landroid/graphics/ColorSpace$Named;)Landroid/graphics/ColorSpace;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/graphics/ColorSpace;->connect(Landroid/graphics/ColorSpace;Landroid/graphics/ColorSpace;)Landroid/graphics/ColorSpace$Connector;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 50
    :goto_0
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->metadata:Lorg/json/JSONObject;

    const-string v0, "displayColors"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p2

    if-eqz p2, :cond_2

    const/4 v0, 0x0

    move v1, v0

    :goto_1
    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_2

    invoke-virtual {p2, v1}, Lorg/json/JSONArray;->getJSONArray(I)Lorg/json/JSONArray;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->getInt(I)I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x437f0000    # 255.0f

    div-float/2addr v4, v5

    const/4 v6, 0x2

    invoke-virtual {v2, v6}, Lorg/json/JSONArray;->getInt(I)I

    move-result v7

    int-to-float v7, v7

    div-float/2addr v7, v5

    const/4 v8, 0x3

    invoke-virtual {v2, v8}, Lorg/json/JSONArray;->getInt(I)I

    move-result v9

    int-to-float v9, v9

    div-float/2addr v9, v5

    new-array v8, v8, [F

    aput v4, v8, v0

    aput v7, v8, v3

    aput v9, v8, v6

    if-eqz p1, :cond_1

    invoke-virtual {p1, v8}, Landroid/graphics/ColorSpace$Connector;->transform([F)[F

    :cond_1
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->measuredColors:Ljava/util/Map;

    invoke-virtual {v2, v0}, Lorg/json/JSONArray;->getInt(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aget v7, v8, v0

    mul-float/2addr v7, v5

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    aget v3, v8, v3

    mul-float/2addr v3, v5

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    aget v6, v8, v6

    mul-float/2addr v6, v5

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {v7, v3, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v4, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 51
    :cond_2
    return-void
.end method

.method private arrow(Landroid/graphics/Canvas;III)V
    .locals 6

    .line 113
    const/16 v2, 0xed

    move-object v0, p0

    move-object v1, p1

    move v3, p2

    move v4, p3

    move v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->glyph(Landroid/graphics/Canvas;IIII)V

    return-void
.end method

.method private asset(Ljava/lang/String;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 52
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "games/pokemon_crystal_awakening/menus/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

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

    :cond_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    :cond_1
    return-object v0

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

.method private bagOptions()Z
    .locals 2

    .line 164
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->mode:Ljava/lang/String;

    const-string v1, "Bag"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->choosingItem:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private box(Landroid/graphics/Canvas;IIII)V
    .locals 16

    .line 112
    move-object/from16 v6, p0

    move/from16 v7, p2

    move/from16 v8, p3

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->paint:Landroid/graphics/Paint;

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->white()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float v10, v7

    int-to-float v11, v8

    add-int v15, v7, p4

    int-to-float v12, v15

    add-int v5, v8, p5

    int-to-float v13, v5

    iget-object v14, v6, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->paint:Landroid/graphics/Paint;

    move-object/from16 v9, p1

    invoke-virtual/range {v9 .. v14}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    const/16 v2, 0xba

    const/high16 v9, -0x1000000

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move v10, v5

    move v5, v9

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->glyph(Landroid/graphics/Canvas;IIII)V

    add-int/lit8 v15, v15, -0x8

    const/high16 v5, -0x1000000

    const/16 v2, 0xbc

    move v3, v15

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->glyph(Landroid/graphics/Canvas;IIII)V

    add-int/lit8 v9, v10, -0x8

    const/16 v2, 0xbe

    move/from16 v3, p2

    move v4, v9

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->glyph(Landroid/graphics/Canvas;IIII)V

    const/16 v2, 0xbf

    move v3, v15

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->glyph(Landroid/graphics/Canvas;IIII)V

    add-int/lit8 v0, v7, 0x8

    move v10, v0

    :goto_0
    if-ge v10, v15, :cond_0

    const/16 v2, 0xbb

    const/high16 v5, -0x1000000

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v10

    move/from16 v4, p3

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->glyph(Landroid/graphics/Canvas;IIII)V

    move v4, v9

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->glyph(Landroid/graphics/Canvas;IIII)V

    add-int/lit8 v10, v10, 0x8

    goto :goto_0

    :cond_0
    add-int/lit8 v0, v8, 0x8

    move v8, v0

    :goto_1
    if-ge v8, v9, :cond_1

    const/16 v2, 0xbd

    const/high16 v5, -0x1000000

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v3, p2

    move v4, v8

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->glyph(Landroid/graphics/Canvas;IIII)V

    move v3, v15

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->glyph(Landroid/graphics/Canvas;IIII)V

    add-int/lit8 v8, v8, 0x8

    goto :goto_1

    :cond_1
    return-void
.end method

.method private colors()[I
    .locals 9

    .line 101
    :try_start_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->metadata:Lorg/json/JSONObject;

    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->female:Z

    if-eqz v1, :cond_0

    const-string v1, "femalePackColors"

    goto :goto_0

    :cond_0
    const-string v1, "packColors"

    :goto_0
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    new-array v2, v1, [I

    const/4 v3, 0x0

    move v4, v3

    :goto_1
    if-ge v4, v1, :cond_1

    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->getJSONArray(I)Lorg/json/JSONArray;

    move-result-object v5

    invoke-virtual {v5, v3}, Lorg/json/JSONArray;->getInt(I)I

    move-result v6

    const/4 v7, 0x1

    invoke-virtual {v5, v7}, Lorg/json/JSONArray;->getInt(I)I

    move-result v7

    const/4 v8, 0x2

    invoke-virtual {v5, v8}, Lorg/json/JSONArray;->getInt(I)I

    move-result v5

    invoke-static {v6, v7, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    invoke-direct {p0, v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->corrected(I)I

    move-result v5

    aput v5, v2, v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    return-object v2

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method private command(Ljava/lang/String;)V
    .locals 9

    .line 72
    const-string v0, "STATS"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->cursor:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->selected:I

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->statPage:I

    goto/16 :goto_5

    .line 73
    :cond_0
    const-string v0, "MOVE"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->selected:I

    if-ltz p1, :cond_1

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->selected:I

    goto :goto_0

    :cond_1
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->cursor:I

    :goto_0
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->selected:I

    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->management:Z

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->moveCursor:I

    const/4 p1, -0x1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->moveFrom:I

    goto/16 :goto_5

    .line 74
    :cond_2
    const-string v0, "SWITCH"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->cursor:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->switchFrom:I

    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->choosingTarget:Z

    const-string p1, "switch"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pendingAction:Ljava/lang/String;

    goto/16 :goto_5

    .line 75
    :cond_3
    const-string v0, "ITEM"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v3, "GIVE"

    const-string v4, "TAKE"

    if-eqz v0, :cond_5

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->selected:I

    if-ltz p1, :cond_4

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->selected:I

    goto :goto_1

    :cond_4
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->cursor:I

    :goto_1
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->heldTarget:I

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->popup([Ljava/lang/String;)V

    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->heldOptions:Z

    goto/16 :goto_5

    .line 76
    :cond_5
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->party:Ljava/util/List;

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->heldTarget:I

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    move-object v2, p1

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const-string v1, "take"

    const/4 v3, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    goto/16 :goto_5

    .line 77
    :cond_6
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->mode:Ljava/lang/String;

    const-string v0, "Party"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->choosingItem:Z

    if-nez p1, :cond_8

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->selected:I

    if-ltz p1, :cond_7

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->selected:I

    goto :goto_2

    :cond_7
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->cursor:I

    :goto_2
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->giveTarget:I

    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->choosingItem:Z

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pocket:I

    goto :goto_3

    :cond_8
    const-string p1, "give"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pendingAction:Ljava/lang/String;

    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->choosingTarget:Z

    :goto_3
    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->cursor:I

    goto/16 :goto_5

    .line 78
    :cond_9
    const-string v0, "USE"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pendingItem:I

    const/16 v0, 0x14

    if-eq p1, v0, :cond_b

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pendingItem:I

    const/16 v0, 0x2a

    if-eq p1, v0, :cond_b

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pendingItem:I

    const/16 v0, 0x2b

    if-ne p1, v0, :cond_a

    goto :goto_4

    :cond_a
    const-string p1, "use"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pendingAction:Ljava/lang/String;

    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->choosingTarget:Z

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->cursor:I

    goto/16 :goto_5

    :cond_b
    :goto_4
    iget v6, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pendingItem:I

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-string v4, "use"

    const/4 v5, 0x0

    move-object v3, p0

    invoke-direct/range {v3 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    goto/16 :goto_5

    .line 79
    :cond_c
    const-string v0, "TOSS"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pocket:I

    if-eqz p1, :cond_d

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pocket:I

    if-eq p1, v2, :cond_d

    const-string p1, "Cannot toss that item."

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->result(Ljava/lang/String;)V

    return-void

    :cond_d
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pockets:Ljava/util/List;

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pocket:I

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;->items:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_e
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pendingItem:I

    if-ne v3, v4, :cond_e

    iget p1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->quantity:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossMaximum:I

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossQuantity:I

    iget-object p1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->name:Ljava/lang/String;

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossName:Ljava/lang/String;

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossStage:I

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossRow:I

    goto :goto_5

    .line 80
    :cond_f
    const-string v0, "SEL"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    const-string p1, "Use the game to register items."

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->result(Ljava/lang/String;)V

    goto :goto_5

    .line 81
    :cond_10
    const-string v0, "CANCEL"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    const-string v0, "QUIT"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Use the game for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->result(Ljava/lang/String;)V

    .line 82
    :cond_11
    :goto_5
    return-void
.end method

.method private corrected(I)I
    .locals 3

    .line 96
    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    int-to-float v0, v0

    const/high16 v1, 0x437f0000    # 255.0f

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v2

    mul-int/lit8 v2, v2, 0x1f

    int-to-float v2, v2

    div-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    shl-int/lit8 v2, v2, 0x5

    or-int/2addr v0, v2

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    mul-int/lit8 p1, p1, 0x1f

    int-to-float p1, p1

    div-float/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    shl-int/lit8 p1, p1, 0xa

    or-int/2addr p1, v0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->measuredColors:Ljava/util/Map;

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuFrameRenderer;->color(ILjava/util/Map;)I

    move-result p1

    return p1
.end method

.method private corrected(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 10

    .line 100
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    mul-int/2addr v0, v1

    new-array v9, v0, [I

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, p1

    move-object v2, v9

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget v2, v9, v1

    invoke-static {v2}, Landroid/graphics/Color;->alpha(I)I

    move-result v2

    if-eqz v2, :cond_0

    aget v2, v9, v1

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->corrected(I)I

    move-result v2

    aput v2, v9, v1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v9, v0, p1, v1}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method private drawBag(Landroid/graphics/Canvas;)V
    .locals 25

    .line 114
    move-object/from16 v8, p0

    move-object/from16 v9, p1

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->colors()[I

    move-result-object v10

    const/4 v11, 0x0

    aget v0, v10, v11

    invoke-virtual {v9, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    const/16 v13, 0x8

    :goto_0
    const/16 v0, 0x60

    if-ge v13, v0, :cond_1

    move v14, v11

    :goto_1
    const/16 v0, 0x28

    if-ge v14, v0, :cond_0

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->packMenu:[B

    const/16 v3, 0x24

    const/4 v7, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v4, v14

    move v5, v13

    move-object v6, v10

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tile(Landroid/graphics/Canvas;[BIII[II)V

    add-int/lit8 v14, v14, 0x8

    goto :goto_1

    :cond_0
    add-int/lit8 v13, v13, 0x8

    goto :goto_0

    .line 115
    :cond_1
    move v13, v11

    :goto_2
    const/16 v0, 0x14

    const/4 v14, 0x2

    const/4 v15, 0x1

    if-ge v13, v0, :cond_3

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->packMenu:[B

    add-int/lit8 v3, v13, 0x28

    mul-int/lit8 v4, v13, 0x8

    const/16 v0, 0xa

    if-ge v13, v0, :cond_2

    move v7, v15

    goto :goto_3

    :cond_2
    move v7, v14

    :goto_3
    const/4 v5, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v6, v10

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tile(Landroid/graphics/Canvas;[BIII[II)V

    add-int/lit8 v13, v13, 0x1

    goto :goto_2

    .line 116
    :cond_3
    const/4 v13, 0x3

    filled-new-array {v15, v13, v11, v14}, [I

    move-result-object v0

    iget v1, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pocket:I

    aget v0, v0, v1

    const/16 v16, 0xf

    mul-int/lit8 v17, v0, 0xf

    iget-boolean v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->female:Z

    if-eqz v0, :cond_4

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->femalePack:[B

    goto :goto_4

    :cond_4
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pack:[B

    :goto_4
    move-object/from16 v18, v0

    .line 117
    move v7, v11

    :goto_5
    const/4 v6, 0x5

    if-ge v7, v13, :cond_6

    move v5, v11

    :goto_6
    if-ge v5, v6, :cond_5

    mul-int/lit8 v0, v7, 0x5

    add-int v0, v17, v0

    add-int v3, v0, v5

    mul-int/lit8 v4, v5, 0x8

    mul-int/lit8 v0, v7, 0x8

    add-int/lit8 v19, v0, 0x18

    const/16 v20, 0x5

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, v18

    move/from16 v21, v5

    move/from16 v5, v19

    move v12, v6

    move-object v6, v10

    move/from16 v22, v7

    move/from16 v7, v20

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tile(Landroid/graphics/Canvas;[BIII[II)V

    add-int/lit8 v5, v21, 0x1

    move v6, v12

    move/from16 v7, v22

    goto :goto_6

    :cond_5
    move/from16 v22, v7

    add-int/lit8 v7, v22, 0x1

    goto :goto_5

    .line 118
    :cond_6
    move v12, v6

    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pocket:I

    mul-int/lit8 v17, v0, 0xf

    .line 119
    move v7, v11

    :goto_7
    const/16 v6, 0x38

    if-ge v7, v13, :cond_8

    move v5, v11

    :goto_8
    if-ge v5, v12, :cond_7

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->packMenu:[B

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->packLabels:[B

    mul-int/lit8 v1, v7, 0x5

    add-int v1, v17, v1

    add-int/2addr v1, v5

    aget-byte v0, v0, v1

    and-int/lit16 v3, v0, 0xff

    mul-int/lit8 v4, v5, 0x8

    mul-int/lit8 v0, v7, 0x8

    add-int/lit8 v18, v0, 0x38

    const/16 v20, 0x4

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v21, v5

    move/from16 v5, v18

    move v14, v6

    move-object v6, v10

    move/from16 v22, v7

    move/from16 v7, v20

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tile(Landroid/graphics/Canvas;[BIII[II)V

    add-int/lit8 v5, v21, 0x1

    move v6, v14

    move/from16 v7, v22

    const/4 v14, 0x2

    goto :goto_8

    :cond_7
    move/from16 v22, v7

    add-int/lit8 v7, v22, 0x1

    const/4 v14, 0x2

    goto :goto_7

    .line 120
    :cond_8
    move v14, v6

    const/16 v4, 0xa0

    const/16 v5, 0x30

    const/4 v2, 0x0

    const/16 v3, 0x60

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->box(Landroid/graphics/Canvas;IIII)V

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pockets:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 121
    :cond_9
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pockets:Ljava/util/List;

    iget v1, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pocket:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;->items:Ljava/util/List;

    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->cursor:I

    add-int/lit8 v0, v0, -0x4

    invoke-static {v11, v0}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 122
    move v5, v11

    :goto_9
    if-ge v5, v12, :cond_14

    add-int v0, v7, v5

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v1

    if-le v0, v1, :cond_a

    goto/16 :goto_10

    :cond_a
    mul-int/lit8 v1, v5, 0x10

    add-int/lit8 v4, v1, 0x10

    iget v1, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->cursor:I

    if-ne v0, v1, :cond_b

    aget v1, v10, v16

    invoke-direct {v8, v9, v14, v4, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->arrow(Landroid/graphics/Canvas;III)V

    .line 123
    :cond_b
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v1

    if-ne v0, v1, :cond_c

    const/16 v3, 0x40

    const/high16 v17, -0x1000000

    const-string v2, "CANCEL"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v20, v5

    move/from16 v5, v17

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    const/16 v11, 0x8

    const/16 v17, 0x2

    goto/16 :goto_f

    :cond_c
    move/from16 v20, v5

    invoke-interface {v6, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    .line 124
    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pocket:I

    const/16 v3, 0x32

    if-ne v0, v13, :cond_10

    iget v0, v5, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    add-int/lit16 v0, v0, -0xbf

    iget v1, v5, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    const/16 v2, 0xc3

    if-le v1, v2, :cond_d

    move v1, v15

    goto :goto_a

    :cond_d
    move v1, v11

    :goto_a
    sub-int/2addr v0, v1

    iget v1, v5, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    const/16 v2, 0xdc

    if-le v1, v2, :cond_e

    move v1, v15

    goto :goto_b

    :cond_e
    move v1, v11

    :goto_b
    sub-int v2, v0, v1

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->metadata:Lorg/json/JSONObject;

    const-string v1, "tmMoves"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->optInt(I)I

    move-result v17

    if-ge v2, v3, :cond_f

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    add-int/lit8 v1, v2, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v3, "%02d"

    invoke-static {v0, v3, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_c

    :cond_f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "H"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    add-int/lit8 v1, v2, -0x31

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_c
    move-object v3, v0

    const/16 v22, 0x28

    const/high16 v23, -0x1000000

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v24, v2

    move-object v2, v3

    const/16 v11, 0x32

    move/from16 v3, v22

    move/from16 v21, v4

    move-object v12, v5

    move/from16 v5, v23

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->metadata:Lorg/json/JSONObject;

    const-string v1, "moveNames"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    add-int/lit8 v1, v17, -0x1

    const-string v2, "?"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x40

    const/high16 v5, -0x1000000

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    move/from16 v2, v24

    goto :goto_d

    .line 125
    :cond_10
    move v11, v3

    move/from16 v21, v4

    move-object v12, v5

    iget-object v0, v12, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->name:Ljava/lang/String;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x40

    const/high16 v5, -0x1000000

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    const/4 v2, -0x1

    .line 126
    :goto_d
    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pocket:I

    const/4 v5, 0x2

    if-eq v0, v5, :cond_13

    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pocket:I

    if-ne v0, v13, :cond_12

    if-ge v2, v11, :cond_11

    goto :goto_e

    :cond_11
    move/from16 v17, v5

    const/16 v11, 0x8

    goto :goto_f

    :cond_12
    :goto_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u00d7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v12, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->quantity:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v11, 0x8

    mul-int/2addr v0, v11

    rsub-int v3, v0, 0xa0

    add-int/lit8 v4, v21, 0x8

    const/high16 v12, -0x1000000

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v17, v5

    move v5, v12

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    goto :goto_f

    :cond_13
    move/from16 v17, v5

    const/16 v11, 0x8

    .line 122
    :goto_f
    add-int/lit8 v5, v20, 0x1

    const/4 v11, 0x0

    const/4 v12, 0x5

    goto/16 :goto_9

    .line 127
    :cond_14
    :goto_10
    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->cursor:I

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_15

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->metadata:Lorg/json/JSONObject;

    const-string v1, "descriptions"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    iget v1, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->cursor:I

    invoke-interface {v6, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x70

    const/high16 v5, -0x1000000

    const/16 v3, 0x8

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 128
    :cond_15
    return-void
.end method

.method private drawEgg(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)V
    .locals 15

    .line 159
    move-object v6, p0

    move-object/from16 v7, p2

    invoke-direct {p0, v7}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->front(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    move-object/from16 v14, p1

    invoke-virtual {v14, v0, v2, v2, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    goto :goto_0

    :cond_0
    move-object/from16 v14, p1

    :goto_0
    const/16 v4, 0x8

    const/high16 v5, -0x1000000

    const-string v2, "EGG"

    const/16 v3, 0x40

    move-object v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    const/16 v4, 0x18

    const-string v2, "<ID>\u2116.?????"

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    const/16 v4, 0x28

    const-string v2, "OT/?????"

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    const/4 v8, 0x0

    move v9, v8

    :goto_1
    const/16 v0, 0xa0

    if-ge v9, v0, :cond_1

    const/16 v4, 0x38

    const/high16 v5, -0x1000000

    const/16 v2, 0x62

    move-object v0, p0

    move-object/from16 v1, p1

    move v3, v9

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->glyph(Landroid/graphics/Canvas;IIII)V

    add-int/lit8 v9, v9, 0x8

    goto :goto_1

    :cond_1
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->paint:Landroid/graphics/Paint;

    invoke-direct {p0, v8}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pageColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v12, 0x43100000    # 144.0f

    iget-object v13, v6, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->paint:Landroid/graphics/Paint;

    const/4 v9, 0x0

    const/high16 v10, 0x42800000    # 64.0f

    const/high16 v11, 0x43200000    # 160.0f

    move-object/from16 v8, p1

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->friendship:I

    const/4 v1, 0x6

    if-ge v0, v1, :cond_2

    const-string v0, "It\'s making sounds\ninside. It\'s going\nto hatch soon!"

    :goto_2
    move-object v2, v0

    goto :goto_3

    :cond_2
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->friendship:I

    const/16 v1, 0xb

    if-ge v0, v1, :cond_3

    const-string v0, "It moves around\ninside sometimes.\nIt must be close\nto hatching."

    goto :goto_2

    :cond_3
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->friendship:I

    const/16 v1, 0x29

    if-ge v0, v1, :cond_4

    const-string v0, "Wonder what\'s\ninside? It needs\nmore time, though."

    goto :goto_2

    :cond_4
    const-string v0, "This EGG needs a\nlot more time to\nhatch."

    goto :goto_2

    :goto_3
    const/16 v4, 0x48

    const/high16 v5, -0x1000000

    const/16 v3, 0x8

    move-object v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    return-void
.end method

.method private drawMoves(Landroid/graphics/Canvas;)V
    .locals 12

    .line 160
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->white()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->selected:I

    if-ltz v0, :cond_8

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->selected:I

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->party:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    goto/16 :goto_4

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->party:Ljava/util/List;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->selected:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    const/16 v4, 0xa0

    const/16 v5, 0x58

    const/4 v2, 0x0

    const/16 v3, 0x8

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->box(Landroid/graphics/Canvas;IIII)V

    const/16 v5, 0x38

    const/16 v3, 0x58

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->box(Landroid/graphics/Canvas;IIII)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->paint:Landroid/graphics/Paint;

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->white()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v4, 0x41800000    # 16.0f

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x41800000    # 16.0f

    const/4 v2, 0x0

    const/high16 v3, 0x42200000    # 40.0f

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    invoke-direct {p0, v6}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->icon(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->paint:Landroid/graphics/Paint;

    const/high16 v3, 0x41c00000    # 24.0f

    invoke-virtual {p1, v0, v3, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    :cond_1
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->name:Ljava/lang/String;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v8, 0x1

    add-int/2addr v0, v8

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/2addr v0, v1

    const/16 v9, 0x8

    mul-int/2addr v0, v9

    add-int/lit8 v0, v0, 0x28

    const/16 v1, 0x98

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v3, v0

    const/high16 v4, 0x41800000    # 16.0f

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x42200000    # 40.0f

    const/high16 v2, 0x41000000    # 8.0f

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "<LV>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x8

    const/high16 v5, -0x1000000

    const/16 v3, 0x28

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 161
    const/4 v0, 0x0

    move v7, v0

    :goto_0
    const/4 v0, 0x4

    if-ge v7, v0, :cond_4

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    aget v10, v0, v7

    mul-int/lit8 v0, v7, 0x10

    add-int/lit8 v11, v0, 0x18

    if-nez v10, :cond_2

    const-string v0, "-"

    goto :goto_1

    :cond_2
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->metadata:Lorg/json/JSONObject;

    const-string v1, "moveNames"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    add-int/lit8 v1, v10, -0x1

    const-string v2, "?"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_1
    move-object v2, v0

    const/16 v3, 0x10

    const/high16 v5, -0x1000000

    move-object v0, p0

    move-object v1, p1

    move v4, v11

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    if-eqz v10, :cond_3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->metadata:Lorg/json/JSONObject;

    const-string v1, "movePP"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    add-int/lit8 v10, v10, -0x1

    invoke-virtual {v0, v10}, Lorg/json/JSONArray;->optInt(I)I

    move-result v0

    div-int/lit8 v1, v0, 0x5

    const/4 v2, 0x7

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    iget-object v2, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ppUps:[I

    aget v2, v2, v7

    mul-int/2addr v1, v2

    add-int/2addr v0, v1

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget-object v2, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->pp:[I

    aget v2, v2, v7

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v2, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v2, "PP %2d/%2d"

    invoke-static {v1, v2, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v4, v11, 0x8

    const/high16 v5, -0x1000000

    goto :goto_2

    :cond_3
    add-int/lit8 v4, v11, 0x8

    const/high16 v5, -0x1000000

    const-string v2, "--"

    :goto_2
    const/16 v3, 0x50

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 162
    :cond_4
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->moveCursor:I

    mul-int/lit8 v0, v0, 0x10

    add-int/lit8 v0, v0, 0x18

    const/high16 v1, -0x1000000

    invoke-direct {p0, p1, v9, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->arrow(Landroid/graphics/Canvas;III)V

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->moveCursor:I

    aget v6, v0, v1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->moveFrom:I

    if-ltz v0, :cond_5

    const/16 v4, 0x60

    const/high16 v5, -0x1000000

    const-string v2, "Move to where?"

    const/16 v3, 0x8

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    return-void

    :cond_5
    if-ge v6, v8, :cond_6

    return-void

    :cond_6
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->metadata:Lorg/json/JSONObject;

    const-string v1, "moveData"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    add-int/lit8 v1, v6, -0x1

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->paint:Landroid/graphics/Paint;

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->white()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v4, 0x42c00000    # 96.0f

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    const/high16 v2, 0x42a00000    # 80.0f

    const/high16 v3, 0x42600000    # 56.0f

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    const/16 v4, 0x50

    const/high16 v5, -0x1000000

    const-string v2, "\u250c\u2500\u2500\u2500\u2500\u2500\u2510"

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    const/16 v4, 0x58

    const-string v2, "\u2502TYPE/\u2514"

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    const-string v0, "type"

    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->typeName(I)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x60

    const/16 v3, 0x10

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    const-string v2, "ATK/"

    const/16 v3, 0x60

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    const-string v0, "power"

    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x2

    if-ge v1, v2, :cond_7

    const-string v0, "---"

    goto :goto_3

    :cond_7
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v2, "%3d"

    invoke-static {v1, v2, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :goto_3
    move-object v2, v0

    const/16 v4, 0x60

    const/high16 v5, -0x1000000

    const/16 v3, 0x80

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->metadata:Lorg/json/JSONObject;

    const-string v1, "moveDescriptions"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {v6}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x70

    const/16 v3, 0x8

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 163
    return-void

    .line 160
    :cond_8
    :goto_4
    return-void
.end method

.method private drawOverlay(Landroid/graphics/Canvas;)V
    .locals 15

    .line 168
    move-object v6, p0

    move-object/from16 v7, p1

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->options:[Ljava/lang/String;

    const/high16 v8, -0x1000000

    const/16 v9, 0x10

    if-eqz v0, :cond_2

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->optionWidth()I

    move-result v4

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->options:[Ljava/lang/String;

    array-length v0, v0

    mul-int/2addr v0, v9

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->bagOptions()Z

    move-result v1

    const/16 v10, 0x8

    if-eqz v1, :cond_0

    move v1, v10

    goto :goto_0

    :cond_0
    move v1, v9

    :goto_0
    add-int v5, v0, v1

    rsub-int v11, v4, 0xa0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->optionTop()I

    move-result v12

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->optionInset()I

    move-result v13

    move-object v0, p0

    move-object/from16 v1, p1

    move v2, v11

    move v3, v12

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->box(Landroid/graphics/Canvas;IIII)V

    const/4 v0, 0x0

    move v14, v0

    :goto_1
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->options:[Ljava/lang/String;

    array-length v0, v0

    if-ge v14, v0, :cond_1

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->options:[Ljava/lang/String;

    aget-object v2, v0, v14

    add-int/lit8 v3, v11, 0x10

    add-int v0, v12, v13

    mul-int/lit8 v1, v14, 0x10

    add-int v4, v0, v1

    const/high16 v5, -0x1000000

    move-object v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    add-int/lit8 v14, v14, 0x1

    goto :goto_1

    :cond_1
    add-int/2addr v11, v10

    add-int/2addr v12, v13

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->optionRow:I

    mul-int/2addr v0, v9

    add-int/2addr v12, v0

    invoke-direct {p0, v7, v11, v12, v8}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->arrow(Landroid/graphics/Canvas;III)V

    :cond_2
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossStage:I

    if-eqz v0, :cond_4

    const/16 v4, 0xa0

    const/16 v5, 0x30

    const/4 v2, 0x0

    const/16 v3, 0x60

    move-object v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->box(Landroid/graphics/Canvas;IIII)V

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossStage:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_3

    const/16 v4, 0x70

    const/high16 v5, -0x1000000

    const-string v2, "Throw away how\nmany?"

    const/16 v3, 0x8

    move-object v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    const/16 v4, 0x28

    const/16 v5, 0x18

    const/16 v2, 0x78

    const/16 v3, 0x48

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->box(Landroid/graphics/Canvas;IIII)V

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossQuantity:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "\u00d7%02d"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x50

    const/high16 v5, -0x1000000

    const/16 v3, 0x80

    move-object v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    goto :goto_2

    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Throw away "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossQuantity:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "(S)?"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x70

    const/high16 v5, -0x1000000

    const/16 v3, 0x8

    move-object v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    const/16 v4, 0x30

    const/16 v5, 0x28

    const/16 v2, 0x70

    const/16 v3, 0x38

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->box(Landroid/graphics/Canvas;IIII)V

    const/16 v4, 0x40

    const/high16 v5, -0x1000000

    const-string v2, "YES\nNO"

    const/16 v3, 0x80

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossRow:I

    mul-int/2addr v0, v9

    add-int/lit8 v0, v0, 0x40

    const/16 v1, 0x78

    invoke-direct {p0, v7, v1, v0, v8}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->arrow(Landroid/graphics/Canvas;III)V

    :cond_4
    :goto_2
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->message:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5

    const/16 v4, 0xa0

    const/16 v5, 0x30

    const/4 v2, 0x0

    const/16 v3, 0x60

    move-object v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->box(Landroid/graphics/Canvas;IIII)V

    iget-object v2, v6, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->message:Ljava/lang/String;

    const/16 v4, 0x70

    const/high16 v5, -0x1000000

    const/16 v3, 0x8

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    iget-boolean v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossComplete:Z

    if-eqz v0, :cond_5

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->paint:Landroid/graphics/Paint;

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->white()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v4, 0x43100000    # 144.0f

    iget-object v5, v6, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x43100000    # 144.0f

    const/high16 v2, 0x43080000    # 136.0f

    const/high16 v3, 0x43180000    # 152.0f

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    const/16 v4, 0x88

    const/high16 v5, -0x1000000

    const/16 v2, 0xee

    const/16 v3, 0x90

    move-object v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->glyph(Landroid/graphics/Canvas;IIII)V

    :cond_5
    return-void
.end method

.method private drawParty(Landroid/graphics/Canvas;)V
    .locals 11

    .line 135
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->white()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    const/4 v6, 0x0

    move v7, v6

    :goto_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->party:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v7, v0, :cond_3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->party:Ljava/util/List;

    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    mul-int/lit8 v0, v7, 0x10

    add-int/lit8 v9, v0, 0x8

    invoke-direct {p0, p1, v8, v7}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->partyIcon(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;I)V

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->name:Ljava/lang/String;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x18

    const/high16 v5, -0x1000000

    move-object v0, p0

    move-object v1, p1

    move v4, v9

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    iget-boolean v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    if-eqz v0, :cond_0

    goto/16 :goto_2

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    const/16 v2, 0x64

    if-ge v1, v2, :cond_1

    const-string v1, "<LV>"

    goto :goto_1

    :cond_1
    const-string v1, ""

    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v10, v9, 0x8

    const/high16 v5, -0x1000000

    const/16 v3, 0x40

    move-object v0, p0

    move-object v1, p1

    move v4, v10

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    invoke-static {v8}, Lcom/chimeragaming/pixelnavigator/ui/CrystalPartyRules;->status(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)Ljava/lang/String;

    move-result-object v2

    const-string v0, "OK"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const/16 v3, 0x28

    const/high16 v5, -0x1000000

    move-object v0, p0

    move-object v1, p1

    move v4, v10

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    :cond_2
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget v1, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%3d/%3d"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x68

    const/high16 v5, -0x1000000

    move-object v0, p0

    move-object v1, p1

    move v4, v9

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    const/16 v0, 0x58

    invoke-direct {p0, p1, v8, v0, v10}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->nativeHp(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;II)V

    :goto_2
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_0

    .line 136
    :cond_3
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->party:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0x10

    add-int/lit8 v4, v0, 0x8

    const/high16 v5, -0x1000000

    const-string v2, "CANCEL"

    const/16 v3, 0x8

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->cursor:I

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->party:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    mul-int/lit8 v0, v0, 0x10

    add-int/lit8 v0, v0, 0x8

    const/high16 v1, -0x1000000

    invoke-direct {p0, p1, v6, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->arrow(Landroid/graphics/Canvas;III)V

    const/16 v4, 0xa0

    const/16 v5, 0x20

    const/4 v2, 0x0

    const/16 v3, 0x70

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->box(Landroid/graphics/Canvas;IIII)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->options:[Ljava/lang/String;

    if-nez v0, :cond_4

    const/16 v4, 0x80

    const/high16 v5, -0x1000000

    const-string v2, "Choose a POK\u00e9MON."

    const/16 v3, 0x8

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    :cond_4
    return-void
.end method

.method private drawStats(Landroid/graphics/Canvas;)V
    .locals 24

    .line 149
    move-object/from16 v8, p0

    move-object/from16 v9, p1

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->white()I

    move-result v0

    invoke-virtual {v9, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->selected:I

    if-ltz v0, :cond_1b

    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->selected:I

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->party:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    goto/16 :goto_13

    :cond_0
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->party:Ljava/util/List;

    iget v1, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->selected:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    iget-boolean v0, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    if-eqz v0, :cond_1

    invoke-direct {v8, v9, v10}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->drawEgg(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)V

    return-void

    :cond_1
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->metadata:Lorg/json/JSONObject;

    const-string v1, "baseData"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    iget v1, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    const/4 v11, 0x1

    sub-int/2addr v1, v11

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v12

    invoke-direct {v8, v10}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->front(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v9, v0, v2, v2, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 150
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u2116."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget v2, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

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

    const/4 v4, 0x0

    const/high16 v5, -0x1000000

    const/16 v3, 0x40

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "<LV>"

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x70

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->name:Ljava/lang/String;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x10

    const/16 v3, 0x40

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->metadata:Lorg/json/JSONObject;

    const-string v2, "speciesNames"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    iget v2, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    sub-int/2addr v2, v11

    const-string v14, "?"

    invoke-virtual {v1, v2, v14}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x20

    const/16 v3, 0x48

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 151
    const-string v0, "gender"

    const/16 v1, 0xff

    invoke-virtual {v12, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v15, 0x4

    if-eq v0, v1, :cond_5

    const/16 v1, 0xfe

    if-eq v0, v1, :cond_4

    if-eqz v0, :cond_3

    iget v1, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->dvs:I

    shr-int/lit8 v1, v1, 0xc

    shr-int/2addr v0, v15

    if-gt v1, v0, :cond_3

    goto :goto_0

    :cond_3
    const-string v0, "\u2642"

    goto :goto_1

    :cond_4
    :goto_0
    const-string v0, "\u2640"

    :goto_1
    move-object v2, v0

    const/4 v4, 0x0

    const/high16 v5, -0x1000000

    const/16 v3, 0x90

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    :cond_5
    iget-boolean v0, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->shiny:Z

    if-eqz v0, :cond_6

    const/4 v4, 0x0

    const/high16 v5, -0x1000000

    const-string v2, "\u2042"

    const/16 v3, 0x98

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 152
    :cond_6
    const/4 v7, 0x0

    invoke-direct {v8, v7}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pageColor(I)I

    move-result v0

    invoke-direct {v8, v11}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pageColor(I)I

    move-result v1

    const/4 v6, 0x2

    invoke-direct {v8, v6}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pageColor(I)I

    move-result v2

    filled-new-array {v0, v1, v2}, [I

    move-result-object v16

    move v5, v7

    :goto_2
    const/4 v0, 0x3

    const/4 v4, 0x5

    const/high16 v3, -0x1000000

    if-ge v5, v0, :cond_a

    invoke-direct {v8, v5, v11}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tabColor(II)I

    move-result v0

    invoke-direct {v8, v5, v6}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tabColor(II)I

    move-result v1

    filled-new-array {v7, v0, v1, v3}, [I

    move-result-object v17

    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->statPage:I

    if-ne v5, v0, :cond_7

    const/16 v4, 0x9

    :cond_7
    move/from16 v18, v4

    move v4, v7

    :goto_3
    if-ge v4, v6, :cond_9

    move v3, v7

    :goto_4
    if-ge v3, v6, :cond_8

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->statsTiles:[B

    mul-int/lit8 v0, v4, 0x2

    add-int v0, v18, v0

    add-int v19, v0, v3

    mul-int/lit8 v0, v5, 0x10

    add-int/lit8 v0, v0, 0x68

    mul-int/lit8 v1, v3, 0x8

    add-int v20, v0, v1

    mul-int/lit8 v0, v4, 0x8

    add-int/lit8 v21, v0, 0x28

    const/16 v22, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v23, v3

    move/from16 v3, v19

    move/from16 v19, v4

    move/from16 v4, v20

    move/from16 v20, v5

    move/from16 v5, v21

    move/from16 v21, v6

    move-object/from16 v6, v17

    move v15, v7

    move/from16 v7, v22

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tile(Landroid/graphics/Canvas;[BIII[II)V

    add-int/lit8 v3, v23, 0x1

    move v7, v15

    move/from16 v4, v19

    move/from16 v5, v20

    move/from16 v6, v21

    const/4 v15, 0x4

    goto :goto_4

    :cond_8
    move/from16 v19, v4

    move/from16 v20, v5

    move/from16 v21, v6

    move v15, v7

    add-int/lit8 v4, v19, 0x1

    const/4 v15, 0x4

    goto :goto_3

    :cond_9
    move/from16 v20, v5

    move/from16 v21, v6

    move v15, v7

    add-int/lit8 v5, v20, 0x1

    const/4 v15, 0x4

    goto :goto_2

    .line 153
    :cond_a
    move v15, v7

    const/16 v5, 0x30

    const/high16 v6, -0x1000000

    const-string v2, "\u25c0"

    const/16 v7, 0x60

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v7

    move v7, v4

    move v4, v5

    move v5, v6

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    const/16 v4, 0x30

    const/high16 v5, -0x1000000

    const-string v2, "\u25b6"

    const/16 v3, 0x98

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    move v6, v15

    :goto_5
    const/16 v0, 0xa0

    if-ge v6, v0, :cond_b

    const/16 v4, 0x38

    const/high16 v5, -0x1000000

    const/16 v2, 0x62

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v6

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->glyph(Landroid/graphics/Canvas;IIII)V

    add-int/lit8 v6, v6, 0x8

    goto :goto_5

    :cond_b
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->paint:Landroid/graphics/Paint;

    iget v1, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->statPage:I

    aget v1, v16, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v4, 0x43100000    # 144.0f

    iget-object v5, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    const/high16 v2, 0x42800000    # 64.0f

    const/high16 v3, 0x43200000    # 160.0f

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 154
    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->statPage:I

    const/16 v6, 0x90

    const/16 v5, 0x48

    const/16 v16, 0x40

    if-nez v0, :cond_13

    invoke-direct {v8, v9, v10, v15, v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->nativeHp(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;II)V

    iget v2, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    const/16 v4, 0x8

    const/16 v5, 0x50

    const/4 v3, 0x3

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->number(Landroid/graphics/Canvas;IIII)V

    const/16 v4, 0x50

    const/high16 v5, -0x1000000

    const-string v2, "/"

    const/16 v3, 0x20

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    iget v2, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    const/16 v4, 0x28

    const/16 v5, 0x50

    const/4 v3, 0x3

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->number(Landroid/graphics/Canvas;IIII)V

    const/16 v4, 0x60

    const/high16 v5, -0x1000000

    const-string v2, "STATUS/"

    const/4 v3, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    const/16 v4, 0x70

    const-string v2, "TYPE/"

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    invoke-static {v10}, Lcom/chimeragaming/pixelnavigator/ui/CrystalPartyRules;->status(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x68

    const/16 v3, 0x30

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    const-string v0, "types"

    invoke-virtual {v12, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    invoke-virtual {v7, v15}, Lorg/json/JSONArray;->optInt(I)I

    move-result v0

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->typeName(I)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x78

    const/16 v3, 0x8

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    invoke-virtual {v7, v15}, Lorg/json/JSONArray;->optInt(I)I

    move-result v0

    invoke-virtual {v7, v11}, Lorg/json/JSONArray;->optInt(I)I

    move-result v1

    if-eq v0, v1, :cond_c

    invoke-virtual {v7, v11}, Lorg/json/JSONArray;->optInt(I)I

    move-result v0

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->typeName(I)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x88

    const/high16 v5, -0x1000000

    const/16 v3, 0x8

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 155
    :cond_c
    move/from16 v7, v16

    :goto_6
    if-ge v7, v6, :cond_d

    const/16 v3, 0x48

    const/high16 v5, -0x1000000

    const/16 v2, 0x31

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v4, v7

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->glyph(Landroid/graphics/Canvas;IIII)V

    add-int/lit8 v7, v7, 0x8

    goto :goto_6

    :cond_d
    const/16 v4, 0x48

    const/high16 v5, -0x1000000

    const-string v2, "EXP POINTS"

    const/16 v3, 0x50

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    iget v2, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experience:I

    const/16 v4, 0x68

    const/16 v5, 0x50

    const/4 v3, 0x7

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->number(Landroid/graphics/Canvas;IIII)V

    const/16 v4, 0x60

    const/high16 v5, -0x1000000

    const-string v2, "LEVEL UP"

    const/16 v3, 0x50

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    iget v0, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    const-string v1, "growth"

    invoke-virtual {v12, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->experienceAt(II)I

    move-result v6

    iget v0, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    add-int/2addr v0, v11

    const/16 v7, 0x64

    invoke-static {v7, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-virtual {v12, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->experienceAt(II)I

    move-result v12

    iget v0, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    if-ne v0, v7, :cond_e

    move v2, v15

    goto :goto_7

    :cond_e
    iget v0, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experience:I

    sub-int v0, v12, v0

    invoke-static {v15, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    move v2, v0

    :goto_7
    const/16 v4, 0x68

    const/16 v5, 0x68

    const/4 v3, 0x7

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->number(Landroid/graphics/Canvas;IIII)V

    const/16 v4, 0x70

    const/high16 v5, -0x1000000

    const-string v2, "TO"

    const/16 v3, 0x70

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    add-int/2addr v1, v11

    invoke-static {v7, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x88

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    iget v0, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    if-ne v0, v7, :cond_f

    move v10, v15

    goto :goto_8

    :cond_f
    iget v0, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experience:I

    invoke-static {v6, v12, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->experiencePixels(III)I

    move-result v7

    move v10, v7

    :goto_8
    const/16 v4, 0x80

    const/high16 v5, -0x1000000

    const/16 v2, 0x40

    const/16 v3, 0x50

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->glyph(Landroid/graphics/Canvas;IIII)V

    const/16 v2, 0x41

    const/16 v3, 0x98

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->glyph(Landroid/graphics/Canvas;IIII)V

    const/16 v0, 0x3f5e

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->measuredColors:Ljava/util/Map;

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuFrameRenderer;->color(ILjava/util/Map;)I

    move-result v0

    const/16 v1, 0x7e24

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->measuredColors:Ljava/util/Map;

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuFrameRenderer;->color(ILjava/util/Map;)I

    move-result v1

    const/high16 v12, -0x1000000

    filled-new-array {v15, v0, v1, v12}, [I

    move-result-object v11

    move v12, v15

    :goto_9
    const/16 v0, 0x8

    if-ge v12, v0, :cond_12

    rsub-int/lit8 v1, v12, 0x7

    mul-int/2addr v1, v0

    sub-int v1, v10, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v15, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    if-lez v1, :cond_10

    if-ge v1, v0, :cond_10

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->expBar:[B

    goto :goto_a

    :cond_10
    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->fontExtra:[B

    :goto_a
    if-lez v1, :cond_11

    if-ge v1, v0, :cond_11

    add-int/lit8 v1, v1, -0x1

    goto :goto_b

    :cond_11
    add-int/lit8 v1, v1, 0x2

    :goto_b
    move v3, v1

    mul-int/lit8 v0, v12, 0x8

    add-int/lit8 v4, v0, 0x58

    const/16 v5, 0x80

    const/4 v7, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v6, v11

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tile(Landroid/graphics/Canvas;[BIII[II)V

    add-int/lit8 v12, v12, 0x1

    goto :goto_9

    .line 156
    :cond_12
    goto/16 :goto_12

    :cond_13
    const/high16 v12, -0x1000000

    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->statPage:I

    if-ne v0, v11, :cond_17

    const/16 v4, 0x40

    const/high16 v5, -0x1000000

    const-string v2, "ITEM"

    const/4 v3, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->held:Ljava/lang/String;

    const-string v1, "None"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    const-string v0, "---"

    goto :goto_c

    :cond_14
    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->held:Ljava/lang/String;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    :goto_c
    move-object v2, v0

    const/16 v4, 0x40

    const/high16 v5, -0x1000000

    const/16 v3, 0x40

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    const/16 v4, 0x50

    const-string v2, "MOVE"

    const/4 v3, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->metadata:Lorg/json/JSONObject;

    const-string v1, "movePP"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v11

    move v13, v15

    :goto_d
    const/4 v7, 0x4

    if-ge v13, v7, :cond_1a

    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    aget v16, v0, v13

    if-nez v16, :cond_15

    const-string v0, "-"

    goto :goto_e

    :cond_15
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->metadata:Lorg/json/JSONObject;

    const-string v1, "moveNames"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    add-int/lit8 v1, v16, -0x1

    invoke-virtual {v0, v1, v14}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_e
    move-object v2, v0

    mul-int/lit8 v6, v13, 0x10

    add-int/lit8 v4, v6, 0x50

    const/high16 v5, -0x1000000

    const/16 v3, 0x40

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    if-lez v16, :cond_16

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->statsTiles:[B

    add-int/lit8 v17, v6, 0x58

    filled-new-array {v15, v12, v12, v12}, [I

    move-result-object v6

    const/16 v18, 0x0

    const/16 v3, 0xd

    const/16 v4, 0x60

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v5, v17

    move/from16 v19, v7

    move/from16 v7, v18

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tile(Landroid/graphics/Canvas;[BIII[II)V

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->statsTiles:[B

    filled-new-array {v15, v12, v12, v12}, [I

    move-result-object v6

    const/4 v7, 0x0

    const/16 v4, 0x68

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tile(Landroid/graphics/Canvas;[BIII[II)V

    add-int/lit8 v0, v16, -0x1

    invoke-virtual {v11, v0}, Lorg/json/JSONArray;->optInt(I)I

    move-result v0

    div-int/lit8 v1, v0, 0x5

    const/4 v2, 0x7

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    iget-object v2, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ppUps:[I

    aget v2, v2, v13

    mul-int/2addr v1, v2

    add-int/2addr v0, v1

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget-object v2, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->pp:[I

    aget v2, v2, v13

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v2, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v2, "%2d/%2d"

    invoke-static {v1, v2, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x78

    const/high16 v5, -0x1000000

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v4, v17

    goto :goto_f

    :cond_16
    move/from16 v19, v7

    add-int/lit8 v4, v6, 0x58

    const/high16 v5, -0x1000000

    const-string v2, "--"

    const/16 v3, 0x60

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    :goto_f
    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    add-int/lit8 v13, v13, 0x1

    goto/16 :goto_d

    .line 157
    :cond_17
    move/from16 v11, v16

    :goto_10
    if-ge v11, v6, :cond_18

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->statsTiles:[B

    filled-new-array {v15, v12, v12, v12}, [I

    move-result-object v13

    const/4 v14, 0x0

    const/4 v3, 0x0

    const/16 v4, 0x50

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v16, v5

    move v5, v11

    move/from16 v17, v6

    move-object v6, v13

    move v13, v7

    move v7, v14

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tile(Landroid/graphics/Canvas;[BIII[II)V

    add-int/lit8 v11, v11, 0x8

    move v7, v13

    move/from16 v5, v16

    move/from16 v6, v17

    goto :goto_10

    :cond_18
    move/from16 v16, v5

    move v13, v7

    const/16 v4, 0x48

    const/high16 v5, -0x1000000

    const-string v2, "<ID>\u2116."

    const/4 v3, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget v1, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->trainerId:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%05d"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x50

    const/16 v3, 0x10

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    const/16 v4, 0x60

    const-string v2, "OT/"

    const/4 v3, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ot:Ljava/lang/String;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x68

    const/16 v3, 0x10

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    iget v0, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->caughtGender:I

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->trainerGenderGlyph(I)I

    move-result v2

    if-ltz v2, :cond_19

    const/16 v4, 0x68

    const/high16 v5, -0x1000000

    const/16 v3, 0x48

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->glyph(Landroid/graphics/Canvas;IIII)V

    :cond_19
    const-string v0, "SPCL.DEF"

    const-string v1, "SPEED"

    const-string v2, "ATTACK"

    const-string v3, "DEFENSE"

    const-string v4, "SPCL.ATK"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v6

    iget v0, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->attack:I

    iget v1, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->defense:I

    iget v2, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->spAttack:I

    iget v3, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->spDefense:I

    iget v4, v10, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->speed:I

    filled-new-array {v0, v1, v2, v3, v4}, [I

    move-result-object v7

    :goto_11
    if-ge v15, v13, :cond_1a

    aget-object v2, v6, v15

    mul-int/lit8 v10, v15, 0x10

    add-int/lit8 v4, v10, 0x40

    const/high16 v5, -0x1000000

    const/16 v3, 0x58

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    aget v2, v7, v15

    const/16 v4, 0x88

    add-int/lit8 v5, v10, 0x48

    const/4 v3, 0x3

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->number(Landroid/graphics/Canvas;IIII)V

    add-int/lit8 v15, v15, 0x1

    goto :goto_11

    :cond_1a
    nop

    .line 158
    :goto_12
    return-void

    .line 149
    :cond_1b
    :goto_13
    return-void
.end method

.method private static experienceAt(II)I
    .locals 2

    .line 140
    const/4 v0, 0x1

    if-gt p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    mul-int v0, p0, p0

    mul-int v1, v0, p0

    packed-switch p1, :pswitch_data_0

    return v1

    :pswitch_0
    mul-int/lit8 v1, v1, 0x5

    div-int/lit8 v1, v1, 0x4

    return v1

    :pswitch_1
    mul-int/lit8 v1, v1, 0x4

    div-int/lit8 v1, v1, 0x5

    return v1

    :pswitch_2
    mul-int/lit8 v1, v1, 0x6

    div-int/lit8 v1, v1, 0x5

    mul-int/lit8 v0, v0, 0xf

    sub-int/2addr v1, v0

    mul-int/lit8 p0, p0, 0x64

    add-int/2addr v1, p0

    add-int/lit16 v1, v1, -0x8c

    return v1

    :pswitch_3
    mul-int/lit8 v1, v1, 0x3

    div-int/lit8 v1, v1, 0x4

    mul-int/lit8 v0, v0, 0x14

    add-int/2addr v1, v0

    add-int/lit8 v1, v1, -0x46

    return v1

    :pswitch_4
    mul-int/lit8 v1, v1, 0x3

    div-int/lit8 v1, v1, 0x4

    mul-int/lit8 v0, v0, 0xa

    add-int/2addr v1, v0

    add-int/lit8 v1, v1, -0x1e

    return v1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method static experiencePixels(III)I
    .locals 4

    .line 142
    sub-int v0, p1, p0

    const/4 v1, 0x0

    if-lez v0, :cond_3

    if-gt p2, p0, :cond_0

    goto :goto_1

    :cond_0
    const/16 p0, 0x40

    if-lt p2, p1, :cond_1

    return p0

    .line 143
    :cond_1
    sub-int/2addr p1, p2

    int-to-long p1, p1

    const-wide/16 v2, 0x40

    mul-long/2addr p1, v2

    .line 144
    :goto_0
    const/16 v2, 0xff

    if-le v0, v2, :cond_2

    shr-int/lit8 v0, v0, 0x1

    const/4 v2, 0x1

    shr-long/2addr p1, v2

    goto :goto_0

    .line 145
    :cond_2
    int-to-long v2, v0

    div-long/2addr p1, v2

    long-to-int p1, p1

    rsub-int/lit8 p1, p1, 0x40

    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0

    .line 142
    :cond_3
    :goto_1
    return v1
.end method

.method private front(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)Landroid/graphics/Bitmap;
    .locals 6

    .line 137
    iget-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/16 v0, 0xfd

    goto :goto_1

    :cond_0
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    iget-boolean v2, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->shiny:Z

    if-eqz v2, :cond_1

    const/16 v2, 0x100

    goto :goto_0

    :cond_1
    move v2, v1

    :goto_0
    add-int/2addr v0, v2

    :goto_1
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->fronts:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;

    if-nez v2, :cond_4

    :try_start_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "front/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-boolean v4, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    if-eqz v4, :cond_2

    const-string p1, "egg"

    goto :goto_3

    :cond_2
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-boolean v5, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->shiny:Z

    if-eqz v5, :cond_3

    const-string v5, "shiny/"

    goto :goto_2

    :cond_3
    const-string v5, ""

    :goto_2
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_3
    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, ".png"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->asset(Ljava/lang/String;)[B

    move-result-object p1

    array-length v3, p1

    invoke-static {p1, v1, v3}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->corrected(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v2

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->fronts:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    :catch_0
    move-exception p1

    :cond_4
    :goto_4
    return-object v2
.end method

.method private glyph(Landroid/graphics/Canvas;IIII)V
    .locals 17

    .line 104
    move-object/from16 v8, p0

    move/from16 v0, p2

    move/from16 v1, p5

    const/4 v2, 0x0

    const/16 v3, 0x31

    if-lt v0, v3, :cond_0

    const/16 v4, 0x41

    if-gt v0, v4, :cond_0

    iget-object v4, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->statsTiles:[B

    add-int/lit8 v3, v0, -0x31

    filled-new-array {v2, v1, v1, v1}, [I

    move-result-object v6

    const/4 v7, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v4

    move/from16 v4, p3

    move/from16 v5, p4

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tile(Landroid/graphics/Canvas;[BIII[II)V

    return-void

    .line 105
    :cond_0
    const/16 v3, 0x60

    if-lt v0, v3, :cond_1

    const/16 v4, 0x7f

    if-ge v0, v4, :cond_1

    iget-object v4, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->fontExtra:[B

    add-int/lit8 v3, v0, -0x60

    filled-new-array {v2, v1, v1, v1}, [I

    move-result-object v6

    const/4 v7, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v4

    move/from16 v4, p3

    move/from16 v5, p4

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tile(Landroid/graphics/Canvas;[BIII[II)V

    return-void

    .line 106
    :cond_1
    const/16 v3, 0x80

    if-lt v0, v3, :cond_8

    const/16 v4, 0xff

    if-le v0, v4, :cond_2

    goto :goto_4

    .line 107
    :cond_2
    const/16 v5, 0xba

    if-lt v0, v5, :cond_3

    const/16 v6, 0xbf

    if-gt v0, v6, :cond_3

    iget-object v6, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->frames:[B

    goto :goto_0

    :cond_3
    iget-object v6, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->font:[B

    .line 108
    :goto_0
    iget-object v7, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->frames:[B

    const/16 v9, 0x8

    if-ne v6, v7, :cond_4

    iget v7, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->frameStyle:I

    mul-int/lit8 v7, v7, 0x6

    add-int/2addr v7, v0

    sub-int/2addr v7, v5

    mul-int/2addr v7, v9

    goto :goto_1

    :cond_4
    sub-int/2addr v0, v3

    mul-int/lit8 v7, v0, 0x8

    .line 109
    :goto_1
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    move v0, v2

    :goto_2
    if-ge v0, v9, :cond_7

    add-int v1, v7, v0

    aget-byte v1, v6, v1

    and-int/2addr v1, v4

    move v5, v2

    :goto_3
    if-ge v5, v9, :cond_6

    shr-int v10, v3, v5

    and-int/2addr v10, v1

    if-eqz v10, :cond_5

    add-int v10, p3, v5

    int-to-float v12, v10

    add-int v11, p4, v0

    int-to-float v13, v11

    add-int/lit8 v10, v10, 0x1

    int-to-float v14, v10

    add-int/lit8 v11, v11, 0x1

    int-to-float v15, v11

    iget-object v10, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->paint:Landroid/graphics/Paint;

    move-object/from16 v11, p1

    move-object/from16 v16, v10

    invoke-virtual/range {v11 .. v16}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    :cond_5
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    :cond_6
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 110
    :cond_7
    return-void

    .line 106
    :cond_8
    :goto_4
    return-void
.end method

.method private hp(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V
    .locals 8

    .line 131
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->paint:Landroid/graphics/Paint;

    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float v3, p3

    int-to-float v4, p4

    add-int v0, p3, p5

    int-to-float v5, v0

    add-int/lit8 v1, p4, 0x5

    int-to-float v6, v1

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->paint:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->paint:Landroid/graphics/Paint;

    const/16 v2, 0x5f

    const/16 v3, 0x50

    const/16 v4, 0x5a

    invoke-static {v4, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    add-int/lit8 p3, p3, 0x1

    int-to-float p3, p3

    add-int/lit8 v1, p4, 0x1

    int-to-float v7, v1

    add-int/lit8 v0, v0, -0x1

    int-to-float v4, v0

    add-int/lit8 p4, p4, 0x4

    int-to-float p4, p4

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->paint:Landroid/graphics/Paint;

    move-object v1, p1

    move v2, p3

    move v3, v7

    move v5, p4

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->paint:Landroid/graphics/Paint;

    iget v1, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    mul-int/lit8 v1, v1, 0x4

    iget v2, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    const/16 v3, 0xde

    const/16 v4, 0x42

    if-ge v1, v2, :cond_0

    invoke-static {v3, v4, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    goto :goto_0

    :cond_0
    iget v1, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    mul-int/lit8 v1, v1, 0x2

    iget v2, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    if-ge v1, v2, :cond_1

    const/16 v1, 0xad

    const/16 v2, 0x31

    invoke-static {v3, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    goto :goto_0

    :cond_1
    const/16 v1, 0x6b

    const/16 v2, 0xa5

    invoke-static {v1, v2, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    :goto_0
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    add-int/lit8 p5, p5, -0x2

    iget v0, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    mul-int/2addr p5, v0

    int-to-float p5, p5

    iget p2, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    int-to-float p2, p2

    div-float/2addr p5, p2

    add-float v4, p3, p5

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->paint:Landroid/graphics/Paint;

    move-object v1, p1

    move v2, p3

    move v3, v7

    move v5, p4

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private static hpPalette(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)I
    .locals 1

    .line 133
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->hpPixels(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)I

    move-result p0

    const/16 v0, 0xa

    if-ge p0, v0, :cond_0

    const/4 p0, 0x2

    goto :goto_0

    :cond_0
    const/16 v0, 0x18

    if-ge p0, v0, :cond_1

    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static hpPixels(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)I
    .locals 1

    .line 132
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    if-gtz v0, :cond_0

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    mul-int/lit8 v0, v0, 0x30

    iget p0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    div-int/2addr v0, p0

    const/4 p0, 0x1

    invoke-static {p0, v0}, Ljava/lang/Math;->max(II)I

    move-result p0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x0

    :goto_1
    return p0
.end method

.method private icon(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)Landroid/graphics/Bitmap;
    .locals 1

    .line 129
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->icon(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;Z)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method private icon(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;Z)Landroid/graphics/Bitmap;
    .locals 6

    .line 130
    iget-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/16 v0, 0xfd

    goto :goto_1

    :cond_0
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    iget-boolean v2, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->shiny:Z

    if-eqz v2, :cond_1

    const/16 v2, 0x100

    goto :goto_0

    :cond_1
    move v2, v1

    :goto_0
    add-int/2addr v0, v2

    :goto_1
    if-eqz p2, :cond_2

    const/16 v2, 0x200

    goto :goto_2

    :cond_2
    move v2, v1

    :goto_2
    add-int/2addr v0, v2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->icons:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;

    if-nez v2, :cond_6

    :try_start_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "icons/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v4, ""

    if-eqz p2, :cond_3

    :try_start_1
    const-string p2, "frame2/"

    goto :goto_3

    :cond_3
    move-object p2, v4

    :goto_3
    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-boolean v3, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    if-eqz v3, :cond_4

    const-string p1, "egg"

    goto :goto_4

    :cond_4
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-boolean v5, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->shiny:Z

    if-eqz v5, :cond_5

    const-string v4, "shiny/"

    :cond_5
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_4
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ".png"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->asset(Ljava/lang/String;)[B

    move-result-object p1

    array-length p2, p1

    invoke-static {p1, v1, p2}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->corrected(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v2

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->icons:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_5

    :catch_0
    move-exception p1

    :cond_6
    :goto_5
    return-object v2
.end method

.method private nativeHp(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;II)V
    .locals 13

    .line 138
    move-object v8, p0

    const/16 v0, 0x2bf

    const/16 v1, 0x1f

    const/16 v2, 0x2e0

    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    invoke-static {p2}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->hpPalette(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)I

    move-result v1

    aget v0, v0, v1

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->measuredColors:Ljava/util/Map;

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuFrameRenderer;->color(ILjava/util/Map;)I

    move-result v0

    const/16 v1, 0x3f5e

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->measuredColors:Ljava/util/Map;

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuFrameRenderer;->color(ILjava/util/Map;)I

    move-result v1

    const/high16 v2, -0x1000000

    const/4 v9, 0x0

    filled-new-array {v9, v1, v0, v2}, [I

    move-result-object v10

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->fontExtra:[B

    const/4 v3, 0x0

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move/from16 v4, p3

    move/from16 v5, p4

    move-object v6, v10

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tile(Landroid/graphics/Canvas;[BIII[II)V

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->fontExtra:[B

    add-int/lit8 v4, p3, 0x8

    const/4 v3, 0x1

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tile(Landroid/graphics/Canvas;[BIII[II)V

    invoke-static {p2}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->hpPixels(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)I

    move-result v11

    move v12, v9

    :goto_0
    const/4 v0, 0x6

    if-ge v12, v0, :cond_0

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->fontExtra:[B

    mul-int/lit8 v0, v12, 0x8

    sub-int v1, v11, v0

    const/16 v3, 0x8

    invoke-static {v3, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v9, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    add-int/lit8 v3, v1, 0x2

    add-int/lit8 v1, p3, 0x10

    add-int v4, v1, v0

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move/from16 v5, p4

    move-object v6, v10

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tile(Landroid/graphics/Canvas;[BIII[II)V

    add-int/lit8 v12, v12, 0x1

    goto :goto_0

    :cond_0
    add-int/lit8 v3, p3, 0x40

    const/high16 v5, -0x1000000

    const/16 v2, 0x41

    move-object v0, p0

    move-object v1, p1

    move/from16 v4, p4

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->glyph(Landroid/graphics/Canvas;IIII)V

    return-void
.end method

.method private number(Landroid/graphics/Canvas;IIII)V
    .locals 7

    .line 139
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "%"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v1, "d"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {v0, p3, p2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const/high16 v6, -0x1000000

    move-object v1, p0

    move-object v2, p1

    move v4, p4

    move v5, p5

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    return-void
.end method

.method private optionInset()I
    .locals 1

    .line 167
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->bagOptions()Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x8

    goto :goto_0

    :cond_0
    const/16 v0, 0x10

    :goto_0
    return v0
.end method

.method private optionTop()I
    .locals 1

    .line 166
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->heldOptions:Z

    if-eqz v0, :cond_0

    const/16 v0, 0x60

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->bagOptions()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->options:[Ljava/lang/String;

    array-length v0, v0

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalBagRules;->bagTop(I)I

    move-result v0

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->options:[Ljava/lang/String;

    array-length v0, v0

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalBagRules;->partyTop(I)I

    move-result v0

    :goto_0
    return v0
.end method

.method private optionWidth()I
    .locals 5

    .line 165
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->heldOptions:Z

    if-eqz v0, :cond_0

    const/16 v0, 0x40

    return v0

    :cond_0
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->bagOptions()Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x38

    goto :goto_0

    :cond_1
    const/16 v0, 0x70

    :goto_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->options:[Ljava/lang/String;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->options:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    mul-int/lit8 v4, v4, 0x8

    add-int/lit8 v4, v4, 0x18

    invoke-static {v0, v4}, Ljava/lang/Math;->max(II)I

    move-result v0

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_2
    const/16 v1, 0xa0

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    return v0
.end method

.method private pageColor(I)I
    .locals 3

    .line 98
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->metadata:Lorg/json/JSONObject;

    const-string v1, "statsColors"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/json/JSONArray;->optJSONArray(I)Lorg/json/JSONArray;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->optInt(I)I

    move-result v0

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->optInt(I)I

    move-result v1

    const/4 v2, 0x2

    invoke-virtual {p1, v2}, Lorg/json/JSONArray;->optInt(I)I

    move-result p1

    invoke-static {v0, v1, p1}, Landroid/graphics/Color;->rgb(III)I

    move-result p1

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->corrected(I)I

    move-result p1

    return p1
.end method

.method private partyIcon(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;I)V
    .locals 18

    .line 134
    move-object/from16 v8, p0

    move-object/from16 v0, p2

    move/from16 v1, p3

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v4, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->animationStarted:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x0

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    const-wide/16 v6, 0x3c

    mul-long/2addr v2, v6

    const-wide/16 v6, 0x3e8

    div-long/2addr v2, v6

    iget-boolean v6, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    const/4 v7, 0x0

    if-eqz v6, :cond_0

    move v6, v7

    goto :goto_0

    :cond_0
    invoke-static/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->hpPalette(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)I

    move-result v6

    :goto_0
    iget v9, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->cursor:I

    if-ne v1, v9, :cond_1

    const/16 v9, 0x8

    goto :goto_1

    :cond_1
    move v9, v7

    :goto_1
    mul-int/lit8 v10, v1, 0x10

    const/4 v11, 0x4

    add-int/2addr v10, v11

    iget v12, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->cursor:I

    if-ne v1, v12, :cond_2

    const-wide/16 v12, 0x10

    and-long/2addr v12, v2

    cmp-long v1, v12, v4

    if-eqz v1, :cond_2

    rsub-int/lit8 v1, v6, 0x2

    sub-int/2addr v10, v1

    :cond_2
    mul-int/lit8 v6, v6, 0x40

    add-int/lit8 v6, v6, 0x9

    int-to-long v12, v6

    div-long/2addr v2, v12

    const-wide/16 v12, 0x1

    and-long v1, v2, v12

    cmp-long v1, v1, v4

    const/4 v2, 0x1

    if-eqz v1, :cond_3

    move v1, v2

    goto :goto_2

    :cond_3
    move v1, v7

    :goto_2
    invoke-direct {v8, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->icon(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;Z)Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_4

    int-to-float v3, v9

    int-to-float v4, v10

    iget-object v5, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->paint:Landroid/graphics/Paint;

    move-object/from16 v6, p1

    invoke-virtual {v6, v1, v3, v4, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    goto :goto_3

    :cond_4
    move-object/from16 v6, p1

    :goto_3
    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    if-nez v1, :cond_6

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->held:Ljava/lang/String;

    if-eqz v1, :cond_6

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->held:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_6

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->held:Ljava/lang/String;

    const-string v3, "None"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->paint:Landroid/graphics/Paint;

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->white()I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float v13, v9

    add-int/lit8 v5, v10, 0x8

    int-to-float v14, v5

    add-int/lit8 v1, v9, 0x8

    int-to-float v15, v1

    add-int/lit8 v10, v10, 0x10

    int-to-float v1, v10

    iget-object v3, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->paint:Landroid/graphics/Paint;

    move-object/from16 v12, p1

    move/from16 v16, v1

    move-object/from16 v17, v3

    invoke-virtual/range {v12 .. v17}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->metadata:Lorg/json/JSONObject;

    const-string v3, "partyObjectColors"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    new-array v10, v11, [I

    aput v7, v10, v7

    move v3, v2

    :goto_4
    if-ge v3, v11, :cond_5

    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->optJSONArray(I)Lorg/json/JSONArray;

    move-result-object v4

    invoke-virtual {v4, v7}, Lorg/json/JSONArray;->optInt(I)I

    move-result v12

    invoke-virtual {v4, v2}, Lorg/json/JSONArray;->optInt(I)I

    move-result v13

    const/4 v14, 0x2

    invoke-virtual {v4, v14}, Lorg/json/JSONArray;->optInt(I)I

    move-result v4

    invoke-static {v12, v13, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-direct {v8, v4}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->corrected(I)I

    move-result v4

    aput v4, v10, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    :cond_5
    iget-object v3, v8, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->heldIcons:[B

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->held:Ljava/lang/String;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "MAIL"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    xor-int/lit8 v4, v0, 0x1

    const/4 v7, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v3

    move v3, v4

    move v4, v9

    move-object v6, v10

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tile(Landroid/graphics/Canvas;[BIII[II)V

    :cond_6
    return-void
.end method

.method private perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V
    .locals 7

    .line 70
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->operations:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus$Operations;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->operations:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus$Operations;

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    invoke-interface/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus$Operations;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    goto :goto_0

    :cond_0
    const-string p1, "Action is unavailable."

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->result(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private popup([Ljava/lang/String;)V
    .locals 0

    .line 69
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->options:[Ljava/lang/String;

    const/4 p1, 0x0

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->optionRow:I

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->heldOptions:Z

    return-void
.end method

.method private tabColor(II)I
    .locals 2

    .line 99
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->metadata:Lorg/json/JSONObject;

    const-string v1, "pageColors"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    mul-int/lit8 p1, p1, 0x4

    add-int/2addr p1, p2

    invoke-virtual {v0, p1}, Lorg/json/JSONArray;->optJSONArray(I)Lorg/json/JSONArray;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lorg/json/JSONArray;->optInt(I)I

    move-result p2

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->optInt(I)I

    move-result v0

    const/4 v1, 0x2

    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->optInt(I)I

    move-result p1

    invoke-static {p2, v0, p1}, Landroid/graphics/Color;->rgb(III)I

    move-result p1

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->corrected(I)I

    move-result p1

    return p1
.end method

.method private text(Landroid/graphics/Canvas;Ljava/lang/String;III)V
    .locals 13

    .line 111
    move-object v0, p2

    move-object v7, p0

    :try_start_0
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->metadata:Lorg/json/JSONObject;

    const-string v2, "characters"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v8

    const/4 v9, 0x0

    move v1, v9

    move v10, v1

    move v11, v10

    :goto_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_2

    invoke-virtual {p2, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0xa

    if-ne v2, v3, :cond_0

    add-int/lit8 v10, v10, 0x10

    move v11, v9

    goto :goto_2

    :cond_0
    invoke-static {v2}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x3c

    if-ne v2, v4, :cond_1

    const/16 v2, 0x3e

    invoke-virtual {p2, v2, v1}, Ljava/lang/String;->indexOf(II)I

    move-result v2

    if-ltz v2, :cond_1

    add-int/lit8 v3, v2, 0x1

    invoke-virtual {p2, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    move v12, v2

    goto :goto_1

    :cond_1
    move v12, v1

    :goto_1
    const/16 v1, 0x7f

    invoke-virtual {v8, v3, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    mul-int/lit8 v1, v11, 0x8

    add-int v4, p3, v1

    add-int v5, p4, v10

    move-object v1, p0

    move-object v2, p1

    move/from16 v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->glyph(Landroid/graphics/Canvas;IIII)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v11, v11, 0x1

    move v1, v12

    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method private tile(Landroid/graphics/Canvas;[BIII[II)V
    .locals 11

    .line 102
    const/16 v0, 0x40

    new-array v2, v0, [I

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/16 v3, 0x8

    if-ge v1, v3, :cond_1

    mul-int/lit8 v4, p3, 0x10

    mul-int/lit8 v5, v1, 0x2

    add-int/2addr v4, v5

    aget-byte v5, p2, v4

    and-int/lit16 v5, v5, 0xff

    add-int/lit8 v4, v4, 0x1

    aget-byte v4, p2, v4

    and-int/lit16 v4, v4, 0xff

    move v6, v0

    :goto_1
    if-ge v6, v3, :cond_0

    mul-int/lit8 v7, v1, 0x8

    add-int/2addr v7, v6

    mul-int/lit8 v8, p7, 0x4

    rsub-int/lit8 v9, v6, 0x7

    shr-int v10, v5, v9

    and-int/lit8 v10, v10, 0x1

    add-int/2addr v8, v10

    shr-int v9, v4, v9

    and-int/lit8 v9, v9, 0x1

    shl-int/lit8 v9, v9, 0x1

    add-int/2addr v8, v9

    aget v8, p6, v8

    aput v8, v2, v7

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v9, 0x1

    move-object v0, p0

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    const/16 v4, 0x8

    const/16 v7, 0x8

    const/16 v8, 0x8

    move-object v1, p1

    move v5, p4

    move/from16 v6, p5

    invoke-virtual/range {v1 .. v10}, Landroid/graphics/Canvas;->drawBitmap([IIIIIIIZLandroid/graphics/Paint;)V

    return-void
.end method

.method private tossButton(I)V
    .locals 12

    .line 86
    const/4 v0, 0x0

    const/4 v1, 0x2

    if-ne p1, v1, :cond_0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossStage:I

    return-void

    .line 87
    :cond_0
    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossStage:I

    const/16 v3, 0x80

    const/16 v4, 0x40

    const/4 v5, 0x1

    if-ne v2, v5, :cond_7

    if-ne p1, v4, :cond_2

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossQuantity:I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossMaximum:I

    if-ne p1, v0, :cond_1

    goto :goto_0

    :cond_1
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossQuantity:I

    add-int/2addr v5, p1

    :goto_0
    iput v5, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossQuantity:I

    goto/16 :goto_3

    :cond_2
    if-ne p1, v3, :cond_4

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossQuantity:I

    if-ne p1, v5, :cond_3

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossMaximum:I

    goto :goto_1

    :cond_3
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossQuantity:I

    sub-int/2addr p1, v5

    goto :goto_1

    :cond_4
    const/16 v2, 0x20

    if-ne p1, v2, :cond_5

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossQuantity:I

    add-int/lit8 p1, p1, -0xa

    invoke-static {v5, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    :goto_1
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossQuantity:I

    goto :goto_3

    :cond_5
    const/16 v2, 0x10

    if-ne p1, v2, :cond_6

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossMaximum:I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossQuantity:I

    add-int/lit8 v0, v0, 0xa

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    goto :goto_1

    :cond_6
    if-ne p1, v5, :cond_a

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossStage:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossRow:I

    goto :goto_3

    .line 88
    :cond_7
    if-eq p1, v4, :cond_9

    if-ne p1, v3, :cond_8

    goto :goto_2

    .line 89
    :cond_8
    if-ne p1, v5, :cond_a

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossStage:I

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossRow:I

    if-nez p1, :cond_a

    const/16 p1, 0x90

    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v1, 0xa0

    invoke-static {v1, p1, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossBackdrop:Landroid/graphics/Bitmap;

    new-instance p1, Landroid/graphics/Canvas;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossBackdrop:Landroid/graphics/Bitmap;

    invoke-direct {p1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->drawBag(Landroid/graphics/Canvas;)V

    iput-boolean v5, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossPending:Z

    iget v9, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pendingItem:I

    iget v10, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossQuantity:I

    iget v11, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossMaximum:I

    const-string v7, "toss"

    const/4 v8, 0x0

    move-object v6, p0

    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    goto :goto_3

    .line 88
    :cond_9
    :goto_2
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossRow:I

    sub-int/2addr v5, p1

    iput v5, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossRow:I

    .line 90
    :cond_a
    :goto_3
    return-void
.end method

.method static trainerGenderGlyph(I)I
    .locals 1

    .line 147
    if-eqz p0, :cond_2

    const/16 v0, 0x7f

    if-ne p0, v0, :cond_0

    goto :goto_1

    :cond_0
    and-int/lit16 p0, p0, 0x80

    if-nez p0, :cond_1

    const/16 p0, 0xef

    goto :goto_0

    :cond_1
    const/16 p0, 0xf5

    :goto_0
    return p0

    :cond_2
    :goto_1
    const/4 p0, -0x1

    return p0
.end method

.method private static typeName(I)Ljava/lang/String;
    .locals 10

    .line 148
    const-string v8, "GHOST"

    const-string v9, "STEEL"

    const-string v0, "NORMAL"

    const-string v1, "FIGHTING"

    const-string v2, "FLYING"

    const-string v3, "POISON"

    const-string v4, "GROUND"

    const-string v5, "ROCK"

    const-string v6, "BIRD"

    const-string v7, "BUG"

    filled-new-array/range {v0 .. v9}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xa

    if-ge p0, v1, :cond_0

    aget-object p0, v0, p0

    return-object p0

    :cond_0
    const-string v6, "DRAGON"

    const-string v7, "DARK"

    const-string v0, "FIRE"

    const-string v1, "WATER"

    const-string v2, "GRASS"

    const-string v3, "ELECTRIC"

    const-string v4, "PSYCHIC"

    const-string v5, "ICE"

    filled-new-array/range {v0 .. v7}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x14

    if-lt p0, v1, :cond_1

    const/16 v2, 0x1c

    if-ge p0, v2, :cond_1

    sub-int/2addr p0, v1

    aget-object p0, v0, p0

    goto :goto_0

    :cond_1
    const-string p0, "?"

    :goto_0
    return-object p0
.end method

.method private white()I
    .locals 2

    .line 97
    const/16 v0, 0x7fff

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->measuredColors:Ljava/util/Map;

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuFrameRenderer;->color(ILjava/util/Map;)I

    move-result v0

    return v0
.end method

.method private static wrap(Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    .line 56
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " "

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v5, p0, v3

    if-lez v4, :cond_0

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    add-int/2addr v6, v4

    add-int/lit8 v6, v6, 0x1

    const/16 v7, 0x12

    if-le v6, v7, :cond_0

    const/16 v4, 0xa

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move v4, v2

    goto :goto_1

    :cond_0
    if-lez v4, :cond_1

    const/16 v6, 0x20

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    :cond_1
    :goto_1
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    add-int/2addr v4, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public actions(Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus$Actions;)V
    .locals 0

    .line 53
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->actions:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus$Actions;

    return-void
.end method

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

    .line 94
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pockets:Ljava/util/List;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->ready:Z

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pocket:I

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/4 v1, 0x0

    if-lt v0, p1, :cond_0

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pocket:I

    :cond_0
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->cursor:I

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pockets:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pockets:Ljava/util/List;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pocket:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    :goto_0
    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->cursor:I

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->invalidate()V

    return-void
.end method

.method public button(I)V
    .locals 13

    .line 57
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->actions:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus$Actions;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->actions:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus$Actions;

    invoke-interface {v1, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus$Actions;->swipe(I)V

    return-void

    :cond_0
    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->ready:Z

    if-nez v1, :cond_1

    return-void

    .line 58
    :cond_1
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->message:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v6, 0x0

    const/4 v4, 0x1

    if-nez v1, :cond_4

    if-eq p1, v4, :cond_2

    if-ne p1, v3, :cond_3

    :cond_2
    const-string v0, ""

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->message:Ljava/lang/String;

    iput-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossBackdrop:Landroid/graphics/Bitmap;

    iput-boolean v6, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossComplete:Z

    :cond_3
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->invalidate()V

    return-void

    .line 59
    :cond_4
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossStage:I

    if-eqz v1, :cond_5

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossButton(I)V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->invalidate()V

    return-void

    .line 60
    :cond_5
    const/4 v7, -0x1

    if-ne p1, v3, :cond_c

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->options:[Ljava/lang/String;

    if-eqz v0, :cond_6

    iput-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->options:[Ljava/lang/String;

    goto :goto_1

    :cond_6
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->moveFrom:I

    if-ltz v0, :cond_7

    iput v7, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->moveFrom:I

    goto :goto_1

    :cond_7
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->management:Z

    if-eqz v0, :cond_8

    iput-boolean v6, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->management:Z

    goto :goto_1

    :cond_8
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->choosingTarget:Z

    if-nez v0, :cond_a

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->choosingItem:Z

    if-eqz v0, :cond_9

    goto :goto_0

    :cond_9
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->selected:I

    if-ltz v0, :cond_b

    iput v7, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->selected:I

    goto :goto_1

    :cond_a
    :goto_0
    iput-boolean v6, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->choosingTarget:Z

    iput-boolean v6, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->choosingItem:Z

    iput v7, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->switchFrom:I

    iput v7, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->giveTarget:I

    :cond_b
    :goto_1
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->invalidate()V

    return-void

    .line 61
    :cond_c
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->options:[Ljava/lang/String;

    const/16 v5, 0x80

    const/16 v8, 0x40

    if-eqz v1, :cond_11

    if-eq p1, v8, :cond_e

    if-ne p1, v5, :cond_d

    goto :goto_2

    :cond_d
    if-ne p1, v4, :cond_10

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->options:[Ljava/lang/String;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->optionRow:I

    aget-object v0, v0, v1

    iput-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->options:[Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->command(Ljava/lang/String;)V

    goto :goto_3

    :cond_e
    :goto_2
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->optionRow:I

    if-ne p1, v8, :cond_f

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->options:[Ljava/lang/String;

    array-length v0, v0

    add-int/lit8 v4, v0, -0x1

    :cond_f
    add-int/2addr v1, v4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->options:[Ljava/lang/String;

    array-length v0, v0

    rem-int/2addr v1, v0

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->optionRow:I

    :cond_10
    :goto_3
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->invalidate()V

    return-void

    .line 62
    :cond_11
    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->management:Z

    const/4 v9, 0x4

    if-eqz v1, :cond_1a

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->party:Ljava/util/List;

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->selected:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    array-length v2, v1

    move v3, v6

    move v10, v3

    :goto_4
    if-ge v3, v2, :cond_13

    aget v11, v1, v3

    if-eqz v11, :cond_12

    add-int/lit8 v10, v10, 0x1

    :cond_12
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    :cond_13
    if-eq p1, v8, :cond_17

    if-ne p1, v5, :cond_14

    goto :goto_5

    :cond_14
    if-eq p1, v4, :cond_15

    if-ne p1, v9, :cond_19

    :cond_15
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->moveFrom:I

    if-gez v0, :cond_16

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->moveCursor:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->moveFrom:I

    goto :goto_6

    :cond_16
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->party:Ljava/util/List;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->selected:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->moveFrom:I

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->moveCursor:I

    const-string v1, "move"

    const/4 v3, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    iput v7, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->moveFrom:I

    goto :goto_6

    :cond_17
    :goto_5
    sub-int/2addr v10, v4

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->moveCursor:I

    if-ne p1, v8, :cond_18

    move v4, v7

    :cond_18
    add-int/2addr v1, v4

    invoke-static {v10, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v6, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->moveCursor:I

    :cond_19
    :goto_6
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->invalidate()V

    return-void

    .line 63
    :cond_1a
    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->choosingTarget:Z

    if-eqz v1, :cond_21

    if-eq p1, v8, :cond_1e

    if-ne p1, v5, :cond_1b

    goto :goto_8

    :cond_1b
    if-ne p1, v4, :cond_20

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->cursor:I

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->party:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1d

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->switchFrom:I

    if-ltz v0, :cond_1c

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->party:Ljava/util/List;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->cursor:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->party:Ljava/util/List;

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->switchFrom:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->trainerId:I

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->cursor:I

    const-string v1, "switch"

    goto :goto_7

    :cond_1c
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pendingAction:Ljava/lang/String;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->party:Ljava/util/List;

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->cursor:I

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pendingItem:I

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_7
    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    :cond_1d
    iput-boolean v6, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->choosingTarget:Z

    iput v7, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->switchFrom:I

    goto :goto_9

    :cond_1e
    :goto_8
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->party:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->cursor:I

    if-ne p1, v8, :cond_1f

    move v4, v7

    :cond_1f
    add-int/2addr v2, v4

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v6, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->cursor:I

    :cond_20
    :goto_9
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->invalidate()V

    return-void

    .line 64
    :cond_21
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->mode:Ljava/lang/String;

    const-string v10, "Bag"

    invoke-virtual {v1, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v10, 0x3

    const/16 v11, 0x20

    const/16 v12, 0x10

    if-nez v1, :cond_2c

    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->choosingItem:Z

    if-eqz v1, :cond_22

    goto/16 :goto_d

    .line 65
    :cond_22
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->selected:I

    if-ltz v1, :cond_28

    if-eq p1, v12, :cond_26

    if-eq p1, v11, :cond_26

    if-ne p1, v4, :cond_23

    goto :goto_a

    :cond_23
    if-eq p1, v8, :cond_24

    if-ne p1, v5, :cond_38

    :cond_24
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->party:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_38

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->selected:I

    if-ne p1, v8, :cond_25

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->party:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v4, v0, -0x1

    :cond_25
    add-int/2addr v1, v4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->party:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    rem-int/2addr v1, v0

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->selected:I

    goto/16 :goto_13

    :cond_26
    :goto_a
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->party:Ljava/util/List;

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->selected:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    iget-boolean v1, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    if-nez v1, :cond_38

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->statPage:I

    if-ne p1, v11, :cond_27

    goto :goto_b

    :cond_27
    move v3, v4

    :goto_b
    add-int/2addr v1, v3

    rem-int/2addr v1, v10

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->statPage:I

    goto/16 :goto_13

    .line 66
    :cond_28
    if-eq p1, v8, :cond_2a

    if-ne p1, v5, :cond_29

    goto :goto_c

    :cond_29
    if-ne p1, v4, :cond_38

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->cursor:I

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->party:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_38

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->party:Ljava/util/List;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->cursor:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->metadata:Lorg/json/JSONObject;

    const-string v2, "fieldMoves"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->metadata:Lorg/json/JSONObject;

    const-string v3, "moveNames"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrystalPartyRules;->options(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;Lorg/json/JSONArray;Lorg/json/JSONArray;)[Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->popup([Ljava/lang/String;)V

    goto/16 :goto_13

    :cond_2a
    :goto_c
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->party:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->cursor:I

    if-ne p1, v8, :cond_2b

    move v4, v7

    :cond_2b
    add-int/2addr v2, v4

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v6, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->cursor:I

    goto/16 :goto_13

    .line 64
    :cond_2c
    :goto_d
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pockets:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2d

    return-void

    :cond_2d
    if-eq p1, v12, :cond_36

    if-ne p1, v11, :cond_2e

    goto/16 :goto_11

    :cond_2e
    if-eq p1, v8, :cond_34

    if-ne p1, v5, :cond_2f

    goto/16 :goto_10

    :cond_2f
    if-ne p1, v4, :cond_38

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pockets:Ljava/util/List;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pocket:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;->items:Ljava/util/List;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->cursor:I

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    if-ge v1, v5, :cond_38

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->cursor:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pendingItem:I

    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->choosingItem:Z

    if-eqz v1, :cond_31

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pocket:I

    if-nez v1, :cond_30

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->name:Ljava/lang/String;

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "MAIL"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_30

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->party:Ljava/util/List;

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->giveTarget:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    const/4 v4, 0x0

    const/4 v5, 0x0

    const-string v1, "give"

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    iput-boolean v6, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->choosingItem:Z

    goto :goto_13

    :cond_30
    const-string v0, "Cannot give that item."

    :goto_e
    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->result(Ljava/lang/String;)V

    goto :goto_13

    :cond_31
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->metadata:Lorg/json/JSONObject;

    const-string v5, "itemAttributes"

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    if-nez v1, :cond_32

    goto :goto_f

    :cond_32
    iget v0, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    sub-int/2addr v0, v4

    invoke-virtual {v1, v0}, Lorg/json/JSONArray;->optJSONArray(I)Lorg/json/JSONArray;

    move-result-object v2

    :goto_f
    if-nez v2, :cond_33

    const-string v0, "Item menu unavailable."

    goto :goto_e

    :cond_33
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pocket:I

    invoke-virtual {v2, v6}, Lorg/json/JSONArray;->optInt(I)I

    move-result v1

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->optInt(I)I

    move-result v2

    invoke-static {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrystalBagRules;->options(III)[Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->popup([Ljava/lang/String;)V

    goto :goto_13

    :cond_34
    :goto_10
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pockets:Ljava/util/List;

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pocket:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;->items:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->cursor:I

    if-ne p1, v8, :cond_35

    move v4, v7

    :cond_35
    add-int/2addr v2, v4

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v6, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->cursor:I

    goto :goto_13

    :cond_36
    :goto_11
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pocket:I

    if-ne p1, v12, :cond_37

    goto :goto_12

    :cond_37
    move v4, v10

    :goto_12
    add-int/2addr v1, v4

    rem-int/2addr v1, v9

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pocket:I

    iput v6, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->cursor:I

    .line 67
    :cond_38
    :goto_13
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->invalidate()V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->changed:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 68
    return-void
.end method

.method public frame(Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;)V
    .locals 2

    .line 83
    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->lastFrame:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;

    if-eqz v0, :cond_1

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;->lcdc:I

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->lastFrame:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;->lcdc:I

    if-ne v0, v1, :cond_1

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;->tiles:[B

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->lastFrame:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;->tiles:[B

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;->attributes:[B

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->lastFrame:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;->attributes:[B

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;->palettes:[B

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->lastFrame:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;->palettes:[B

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;->vram:[B

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->lastFrame:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;->vram:[B

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;->vram1:[B

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->lastFrame:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;->vram1:[B

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;->objects:[B

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->lastFrame:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;->objects:[B

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->measuredColors:Ljava/util/Map;

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalMenuFrameRenderer;->render(Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;Ljava/util/Map;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->live:Landroid/graphics/Bitmap;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->lastFrame:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->ready:Z

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->invalidate()V

    return-void
.end method

.method public frameStyle(I)V
    .locals 1

    .line 93
    and-int/lit8 p1, p1, 0xf

    const/16 v0, 0x8

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->frameStyle:I

    return-void
.end method

.method public gender(Z)V
    .locals 0

    .line 92
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->female:Z

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 7

    .line 169
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    new-instance v6, Landroid/graphics/Canvas;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->image:Landroid/graphics/Bitmap;

    invoke-direct {v6, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->live:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    goto/16 :goto_2

    :cond_0
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->ready:Z

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->white()I

    move-result v0

    invoke-virtual {v6, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    const/16 v4, 0xa0

    const/16 v5, 0x28

    const/4 v2, 0x0

    const/16 v3, 0x38

    move-object v0, p0

    move-object v1, v6

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->box(Landroid/graphics/Canvas;IIII)V

    const/16 v4, 0x40

    const/high16 v5, -0x1000000

    const-string v2, "Waiting for\ngame RAM..."

    const/16 v3, 0x8

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    goto :goto_2

    :cond_1
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->management:Z

    if-eqz v0, :cond_2

    invoke-direct {p0, v6}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->drawMoves(Landroid/graphics/Canvas;)V

    goto :goto_1

    :cond_2
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->choosingTarget:Z

    if-eqz v0, :cond_4

    :cond_3
    invoke-direct {p0, v6}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->drawParty(Landroid/graphics/Canvas;)V

    goto :goto_1

    :cond_4
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->mode:Ljava/lang/String;

    const-string v1, "Bag"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->choosingItem:Z

    if-eqz v0, :cond_5

    goto :goto_0

    :cond_5
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->selected:I

    if-ltz v0, :cond_3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->options:[Ljava/lang/String;

    if-nez v0, :cond_3

    invoke-direct {p0, v6}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->drawStats(Landroid/graphics/Canvas;)V

    goto :goto_1

    :cond_6
    :goto_0
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossComplete:Z

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossBackdrop:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossBackdrop:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v6, v0, v2, v2, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    goto :goto_1

    :cond_7
    invoke-direct {p0, v6}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->drawBag(Landroid/graphics/Canvas;)V

    :goto_1
    invoke-direct {p0, v6}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->drawOverlay(Landroid/graphics/Canvas;)V

    :goto_2
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x43200000    # 160.0f

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x43100000    # 144.0f

    div-float/2addr v2, v3

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->screen:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->getWidth()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v1, v0

    sub-float/2addr v4, v1

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->getHeight()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v0, v3

    sub-float/2addr v6, v0

    div-float/2addr v6, v5

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->getWidth()I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v3, v1

    div-float/2addr v3, v5

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->getHeight()I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v1, v0

    div-float/2addr v1, v5

    invoke-virtual {v2, v4, v6, v3, v1}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->live:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->live:Landroid/graphics/Bitmap;

    goto :goto_3

    :cond_8
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->image:Landroid/graphics/Bitmap;

    :goto_3
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->screen:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {p1, v0, v3, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->live:Landroid/graphics/Bitmap;

    if-nez p1, :cond_a

    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->ready:Z

    if-eqz p1, :cond_a

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->party:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_a

    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->management:Z

    if-nez p1, :cond_a

    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->choosingItem:Z

    if-nez p1, :cond_a

    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->choosingTarget:Z

    if-nez p1, :cond_9

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->mode:Ljava/lang/String;

    const-string v0, "Party"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_a

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->selected:I

    if-ltz p1, :cond_9

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->options:[Ljava/lang/String;

    if-eqz p1, :cond_a

    :cond_9
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->postInvalidateOnAnimation()V

    :cond_a
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 24

    .line 171
    move-object/from16 v0, p0

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->downTime:J

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->downX:F

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->downY:F

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->screen:Landroid/graphics/RectF;

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->downX:F

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->downY:F

    invoke-virtual {v1, v2, v3}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v1

    iput-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->touching:Z

    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->touching:Z

    return v1

    .line 172
    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    const/4 v2, 0x3

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne v1, v2, :cond_1

    iput-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->touching:Z

    return v4

    .line 173
    :cond_1
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    if-eq v1, v4, :cond_2

    return v4

    .line 174
    :cond_2
    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->touching:Z

    if-nez v1, :cond_3

    return v3

    .line 175
    :cond_3
    iput-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->touching:Z

    .line 176
    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->ready:Z

    if-eqz v1, :cond_3b

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->screen:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4

    goto/16 :goto_18

    .line 177
    :cond_4
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->screen:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->left:F

    sub-float/2addr v1, v5

    const/high16 v5, 0x43200000    # 160.0f

    mul-float/2addr v1, v5

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->screen:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->width()F

    move-result v6

    div-float/2addr v1, v6

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v6

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->screen:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->top:F

    sub-float/2addr v6, v7

    const/high16 v7, 0x43100000    # 144.0f

    mul-float/2addr v6, v7

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->screen:Landroid/graphics/RectF;

    invoke-virtual {v8}, Landroid/graphics/RectF;->height()F

    move-result v8

    div-float/2addr v6, v8

    .line 178
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v8

    iget v9, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->downX:F

    sub-float/2addr v8, v9

    mul-float/2addr v8, v5

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->screen:Landroid/graphics/RectF;

    invoke-virtual {v9}, Landroid/graphics/RectF;->width()F

    move-result v9

    div-float/2addr v8, v9

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v9

    iget v10, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->downY:F

    sub-float/2addr v9, v10

    mul-float/2addr v9, v7

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->screen:Landroid/graphics/RectF;

    invoke-virtual {v10}, Landroid/graphics/RectF;->height()F

    move-result v10

    div-float/2addr v9, v10

    .line 179
    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v10

    const/high16 v11, 0x41800000    # 16.0f

    cmpl-float v10, v10, v11

    const/high16 v12, 0x3fa00000    # 1.25f

    if-lez v10, :cond_5

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v10

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v13

    mul-float/2addr v13, v12

    cmpl-float v10, v10, v13

    if-lez v10, :cond_5

    move v10, v4

    goto :goto_0

    :cond_5
    move v10, v3

    .line 180
    :goto_0
    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v13

    cmpl-float v13, v13, v11

    if-lez v13, :cond_6

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v13

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v14

    mul-float/2addr v14, v12

    cmpl-float v12, v13, v14

    if-lez v12, :cond_6

    move v12, v4

    goto :goto_1

    :cond_6
    move v12, v3

    .line 181
    :goto_1
    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->actions:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus$Actions;

    const-wide/16 v15, 0x1f4

    const/4 v14, 0x2

    const/16 v18, 0x80

    const/16 v19, 0x40

    const/16 v20, 0x10

    const/16 v21, 0x0

    if-eqz v13, :cond_d

    if-eqz v10, :cond_8

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->actions:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus$Actions;

    cmpg-float v2, v8, v21

    if-gez v2, :cond_7

    move/from16 v14, v20

    goto :goto_2

    :cond_7
    const/16 v14, 0x20

    :goto_2
    invoke-interface {v1, v14}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus$Actions;->swipe(I)V

    goto :goto_4

    :cond_8
    if-eqz v12, :cond_a

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->actions:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus$Actions;

    cmpg-float v2, v9, v21

    if-gez v2, :cond_9

    move/from16 v2, v18

    goto :goto_3

    :cond_9
    move/from16 v2, v19

    :goto_3
    invoke-interface {v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus$Actions;->swipe(I)V

    goto :goto_4

    :cond_a
    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpg-float v2, v2, v11

    if-gtz v2, :cond_c

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpg-float v2, v2, v11

    if-gtz v2, :cond_c

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v2

    iget-wide v7, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->downTime:J

    sub-long/2addr v2, v7

    cmp-long v2, v2, v15

    if-ltz v2, :cond_b

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->actions:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus$Actions;

    goto :goto_2

    :cond_b
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->actions:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus$Actions;

    float-to-int v1, v1

    float-to-int v3, v6

    invoke-interface {v2, v1, v3}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus$Actions;->tap(II)V

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->performClick()Z

    :cond_c
    :goto_4
    return v4

    .line 182
    :cond_d
    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v13

    cmpg-float v13, v13, v11

    if-gtz v13, :cond_e

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v13

    cmpg-float v13, v13, v11

    if-gtz v13, :cond_e

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v22

    iget-wide v2, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->downTime:J

    sub-long v22, v22, v2

    cmp-long v2, v22, v15

    if-ltz v2, :cond_e

    invoke-virtual {v0, v14}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->button(I)V

    return v4

    .line 183
    :cond_e
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->message:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_10

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpg-float v1, v1, v11

    if-gtz v1, :cond_f

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpg-float v1, v1, v11

    if-gtz v1, :cond_f

    invoke-virtual {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->button(I)V

    :cond_f
    return v4

    .line 184
    :cond_10
    iget v2, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossStage:I

    const/high16 v3, 0x42e00000    # 112.0f

    const/high16 v15, 0x42c00000    # 96.0f

    const/high16 v16, 0x42800000    # 64.0f

    if-eqz v2, :cond_17

    if-eqz v12, :cond_12

    cmpg-float v1, v9, v21

    if-gez v1, :cond_11

    move/from16 v1, v19

    goto :goto_5

    :cond_11
    move/from16 v1, v18

    :goto_5
    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->button(I)V

    goto :goto_8

    :cond_12
    if-eqz v10, :cond_14

    cmpg-float v1, v8, v21

    if-gez v1, :cond_13

    const/16 v14, 0x20

    goto :goto_6

    :cond_13
    move/from16 v14, v20

    :goto_6
    invoke-virtual {v0, v14}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->button(I)V

    goto :goto_8

    :cond_14
    iget v2, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossStage:I

    if-ne v2, v14, :cond_15

    cmpl-float v2, v1, v3

    if-ltz v2, :cond_15

    cmpl-float v2, v6, v16

    if-ltz v2, :cond_15

    cmpg-float v2, v6, v15

    if-gez v2, :cond_15

    sub-float v6, v6, v16

    float-to-int v1, v6

    div-int/lit8 v1, v1, 0x10

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossRow:I

    :goto_7
    invoke-virtual {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->button(I)V

    goto :goto_8

    :cond_15
    iget v2, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossStage:I

    if-ne v2, v4, :cond_16

    const/high16 v2, 0x42f00000    # 120.0f

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_16

    const/high16 v1, 0x42900000    # 72.0f

    cmpl-float v1, v6, v1

    if-ltz v1, :cond_16

    cmpg-float v1, v6, v15

    if-gez v1, :cond_16

    goto :goto_7

    :cond_16
    :goto_8
    return v4

    .line 185
    :cond_17
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->options:[Ljava/lang/String;

    if-eqz v2, :cond_1b

    if-eqz v12, :cond_19

    cmpg-float v1, v9, v21

    if-gez v1, :cond_18

    move/from16 v1, v18

    goto :goto_9

    :cond_18
    move/from16 v1, v19

    :goto_9
    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->button(I)V

    goto :goto_a

    :cond_19
    if-nez v10, :cond_1a

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->optionWidth()I

    move-result v2

    rsub-int v2, v2, 0xa0

    int-to-float v2, v2

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_1a

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->optionTop()I

    move-result v1

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->optionInset()I

    move-result v2

    add-int/2addr v1, v2

    int-to-float v1, v1

    cmpl-float v1, v6, v1

    if-ltz v1, :cond_1a

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->optionTop()I

    move-result v1

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->optionInset()I

    move-result v2

    add-int/2addr v1, v2

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->options:[Ljava/lang/String;

    array-length v2, v2

    mul-int/lit8 v2, v2, 0x10

    add-int/2addr v1, v2

    int-to-float v1, v1

    cmpg-float v1, v6, v1

    if-gez v1, :cond_1a

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->optionTop()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v6, v1

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->optionInset()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v6, v1

    float-to-int v1, v6

    div-int/lit8 v1, v1, 0x10

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->optionRow:I

    invoke-virtual {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->button(I)V

    :cond_1a
    :goto_a
    return v4

    .line 186
    :cond_1b
    iget-boolean v2, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->management:Z

    if-eqz v2, :cond_1f

    if-eqz v12, :cond_1d

    cmpg-float v1, v9, v21

    if-gez v1, :cond_1c

    move/from16 v1, v18

    goto :goto_b

    :cond_1c
    move/from16 v1, v19

    :goto_b
    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->button(I)V

    goto :goto_c

    :cond_1d
    if-nez v10, :cond_1e

    const/high16 v1, 0x41c00000    # 24.0f

    cmpl-float v2, v6, v1

    if-ltz v2, :cond_1e

    const/high16 v2, 0x42b00000    # 88.0f

    cmpg-float v2, v6, v2

    if-gez v2, :cond_1e

    sub-float/2addr v6, v1

    float-to-int v1, v6

    div-int/lit8 v1, v1, 0x10

    const/4 v2, 0x3

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->moveCursor:I

    invoke-virtual {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->button(I)V

    :cond_1e
    :goto_c
    return v4

    .line 187
    :cond_1f
    iget-boolean v2, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->choosingTarget:Z

    const/high16 v17, 0x41000000    # 8.0f

    if-eqz v2, :cond_23

    if-eqz v12, :cond_21

    cmpg-float v1, v9, v21

    if-gez v1, :cond_20

    move/from16 v1, v18

    goto :goto_d

    :cond_20
    move/from16 v1, v19

    :goto_d
    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->button(I)V

    goto :goto_e

    :cond_21
    if-nez v10, :cond_22

    cmpl-float v1, v6, v17

    if-ltz v1, :cond_22

    cmpg-float v1, v6, v3

    if-gez v1, :cond_22

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->party:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    sub-float v6, v6, v17

    float-to-int v2, v6

    div-int/lit8 v2, v2, 0x10

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->cursor:I

    invoke-virtual {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->button(I)V

    :cond_22
    :goto_e
    return v4

    .line 188
    :cond_23
    const-string v2, "Bag"

    const/4 v3, -0x1

    if-eqz v10, :cond_29

    .line 189
    cmpg-float v1, v8, v21

    if-gez v1, :cond_24

    move v3, v4

    .line 190
    :cond_24
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->mode:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_27

    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->choosingItem:Z

    if-eqz v1, :cond_25

    goto :goto_f

    .line 191
    :cond_25
    iget v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->selected:I

    if-ltz v1, :cond_26

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->party:Ljava/util/List;

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->selected:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    iget-boolean v1, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    if-nez v1, :cond_28

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->statPage:I

    add-int/2addr v1, v3

    const/4 v2, 0x3

    add-int/2addr v1, v2

    rem-int/2addr v1, v2

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->statPage:I

    goto :goto_10

    .line 192
    :cond_26
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->party:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_28

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->cursor:I

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->party:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v4

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->selected:I

    const/4 v1, 0x0

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->statPage:I

    goto :goto_10

    .line 190
    :cond_27
    :goto_f
    iget v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pocket:I

    add-int/2addr v1, v3

    add-int/lit8 v1, v1, 0x4

    rem-int/lit8 v1, v1, 0x4

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pocket:I

    const/4 v1, 0x0

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->cursor:I

    .line 193
    :cond_28
    :goto_10
    goto/16 :goto_17

    :cond_29
    if-eqz v12, :cond_2e

    .line 194
    cmpg-float v1, v9, v21

    if-gez v1, :cond_2a

    move v3, v4

    .line 195
    :cond_2a
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->mode:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2b

    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->choosingItem:Z

    if-eqz v1, :cond_2c

    :cond_2b
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pockets:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2c

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pockets:Ljava/util/List;

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pocket:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;->items:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->cursor:I

    mul-int/lit8 v3, v3, 0x4

    add-int/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->cursor:I

    goto/16 :goto_16

    .line 196
    :cond_2c
    iget v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->selected:I

    if-ltz v1, :cond_2d

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->party:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2d

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->selected:I

    add-int/2addr v1, v3

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->party:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/2addr v1, v2

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->party:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    rem-int/2addr v1, v2

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->selected:I

    goto/16 :goto_16

    .line 197
    :cond_2d
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->party:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->cursor:I

    add-int/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->cursor:I

    goto/16 :goto_16

    .line 198
    :cond_2e
    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v8

    cmpg-float v8, v8, v11

    if-gtz v8, :cond_3a

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v8

    cmpg-float v8, v8, v11

    if-gtz v8, :cond_3a

    cmpl-float v8, v1, v21

    if-ltz v8, :cond_3a

    cmpg-float v5, v1, v5

    if-gez v5, :cond_3a

    cmpl-float v5, v6, v21

    if-ltz v5, :cond_3a

    cmpg-float v5, v6, v7

    if-gez v5, :cond_3a

    .line 199
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->mode:Ljava/lang/String;

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_36

    iget-boolean v2, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->choosingItem:Z

    if-eqz v2, :cond_2f

    const/4 v2, 0x3

    goto/16 :goto_13

    .line 200
    :cond_2f
    iget v2, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->selected:I

    if-ltz v2, :cond_35

    const/high16 v2, 0x42600000    # 56.0f

    cmpg-float v2, v6, v2

    if-gez v2, :cond_30

    const/high16 v5, 0x42600000    # 56.0f

    cmpg-float v5, v1, v5

    if-gez v5, :cond_30

    iput v3, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->selected:I

    goto/16 :goto_15

    :cond_30
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->party:Ljava/util/List;

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->selected:I

    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    iget-boolean v3, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    if-eqz v3, :cond_31

    goto/16 :goto_15

    :cond_31
    iget v3, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->statPage:I

    if-ne v3, v4, :cond_32

    cmpl-float v3, v6, v16

    if-ltz v3, :cond_32

    const/high16 v3, 0x42900000    # 72.0f

    cmpg-float v3, v6, v3

    if-gez v3, :cond_32

    const-string v1, "ITEM"

    goto :goto_11

    :cond_32
    iget v3, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->statPage:I

    if-ne v3, v4, :cond_33

    const/high16 v3, 0x42a00000    # 80.0f

    cmpl-float v3, v6, v3

    if-ltz v3, :cond_33

    const-string v1, "MOVE"

    :goto_11
    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->command(Ljava/lang/String;)V

    goto/16 :goto_15

    :cond_33
    const/high16 v3, 0x42200000    # 40.0f

    cmpl-float v3, v6, v3

    if-ltz v3, :cond_34

    if-gez v2, :cond_34

    const/high16 v2, 0x42d00000    # 104.0f

    cmpl-float v2, v1, v2

    if-ltz v2, :cond_34

    const/high16 v2, 0x43180000    # 152.0f

    cmpg-float v2, v1, v2

    if-gez v2, :cond_34

    const/high16 v2, 0x42d00000    # 104.0f

    sub-float/2addr v1, v2

    float-to-int v1, v1

    div-int/lit8 v1, v1, 0x10

    invoke-static {v14, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    goto :goto_12

    :cond_34
    iget v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->statPage:I

    add-int/2addr v1, v4

    const/4 v2, 0x3

    rem-int/2addr v1, v2

    :goto_12
    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->statPage:I

    goto :goto_15

    .line 201
    :cond_35
    sub-float v6, v6, v17

    float-to-int v1, v6

    div-int/lit8 v1, v1, 0x10

    if-ltz v1, :cond_39

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->party:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_39

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->cursor:I

    invoke-virtual {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->button(I)V

    goto :goto_15

    .line 199
    :cond_36
    const/4 v2, 0x3

    :goto_13
    cmpg-float v3, v6, v17

    if-gez v3, :cond_38

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pocket:I

    const/high16 v5, 0x42a00000    # 80.0f

    cmpg-float v1, v1, v5

    if-gez v1, :cond_37

    goto :goto_14

    :cond_37
    move v2, v4

    :goto_14
    add-int/2addr v3, v2

    rem-int/lit8 v3, v3, 0x4

    iput v3, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pocket:I

    const/4 v1, 0x0

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->cursor:I

    goto :goto_15

    :cond_38
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pockets:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_39

    cmpl-float v1, v6, v11

    if-ltz v1, :cond_39

    cmpg-float v1, v6, v15

    if-gez v1, :cond_39

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pockets:Ljava/util/List;

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pocket:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;->items:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->cursor:I

    add-int/lit8 v2, v2, -0x4

    const/4 v3, 0x0

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    sub-float/2addr v6, v11

    div-float/2addr v6, v11

    float-to-int v3, v6

    add-int/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->cursor:I

    invoke-virtual {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->button(I)V

    .line 202
    :cond_39
    :goto_15
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->performClick()Z

    goto :goto_17

    .line 198
    :cond_3a
    :goto_16
    nop

    .line 204
    :goto_17
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->invalidate()V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->changed:Ljava/lang/Runnable;

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    return v4

    .line 176
    :cond_3b
    :goto_18
    return v4
.end method

.method public operations(Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus$Operations;)V
    .locals 0

    .line 54
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->operations:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus$Operations;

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

    .line 95
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->party:Ljava/util/List;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->ready:Z

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->selected:I

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->party:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    const/4 p1, -0x1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->selected:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->management:Z

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->moveFrom:I

    :cond_0
    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->choosingTarget:Z

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->mode:Ljava/lang/String;

    const-string v0, "Bag"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    :cond_1
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->cursor:I

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->party:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->cursor:I

    :cond_2
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->invalidate()V

    return-void
.end method

.method public performClick()Z
    .locals 1

    .line 206
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    move-result v0

    return v0
.end method

.method public result(Ljava/lang/String;)V
    .locals 2

    .line 55
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossPending:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const-string v0, "Tossed the items."

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossComplete:Z

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossComplete:Z

    if-eqz v0, :cond_1

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Threw away\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "(S)."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_1
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->wrap(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_1
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->message:Ljava/lang/String;

    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossPending:Z

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->invalidate()V

    return-void
.end method

.method public show(Ljava/lang/String;I)V
    .locals 1

    .line 84
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->mode:Ljava/lang/String;

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->selected:I

    const/4 p1, 0x0

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->statPage:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->cursor:I

    const/4 p2, 0x0

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->live:Landroid/graphics/Bitmap;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->lastFrame:Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeInput$Frame;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->pockets:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->party:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, p1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->ready:Z

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->options:[Ljava/lang/String;

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->management:Z

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->choosingTarget:Z

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->choosingItem:Z

    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->switchFrom:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->giveTarget:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->moveFrom:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossStage:I

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossPending:Z

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossComplete:Z

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->tossBackdrop:Landroid/graphics/Bitmap;

    const-string p1, ""

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->message:Ljava/lang/String;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->animationStarted:J

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->invalidate()V

    return-void
.end method

.method public waiting()V
    .locals 1

    .line 91
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->live:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->ready:Z

    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrystalNativeMenus;->invalidate()V

    return-void
.end method
