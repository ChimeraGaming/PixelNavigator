.class public final Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;
.super Landroid/view/View;
.source "CrownNativeParty.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty$Actions;
    }
.end annotation


# static fields
.field private static final BASE:Ljava/lang/String; = "crown_party/"

.field private static final CYAN:I = -0xdf3212

.field private static final GRAY:I = -0x9d9d9e

.field private static final SHADOW:I = -0x323233

.field private static final TYPES:[Ljava/lang/String;


# instance fields
.field private actions:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty$Actions;

.field private final characters:Lorg/json/JSONObject;

.field private final destination:Landroid/graphics/RectF;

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

.field private members:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;",
            ">;"
        }
    .end annotation
.end field

.field private menuOpen:Z

.field private menuRow:I

.field private message:Ljava/lang/String;

.field private final paint:Landroid/graphics/Paint;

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

.field private ready:Z

.field private selected:I

.field private final smallFont:[B

.field private final smallWidths:[B

.field private summaryOpen:Z

.field private final widths:[B


# direct methods
.method static constructor <clinit>()V
    .locals 19

    .line 215
    const-string v17, "Steel"

    const-string v18, "Fairy"

    const-string v0, ""

    const-string v1, "Normal"

    const-string v2, "Fire"

    const-string v3, "Fighting"

    const-string v4, "Water"

    const-string v5, "Flying"

    const-string v6, "Grass"

    const-string v7, "Poison"

    const-string v8, "Electric"

    const-string v9, "Ground"

    const-string v10, "Psychic"

    const-string v11, "Rock"

    const-string v12, "Ice"

    const-string v13, "Bug"

    const-string v14, "Dragon"

    const-string v15, "Ghost"

    const-string v16, "Dark"

    filled-new-array/range {v0 .. v18}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->TYPES:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 24
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 41
    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 26
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->paint:Landroid/graphics/Paint;

    .line 27
    const/16 v1, 0xa0

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v3, 0xf0

    invoke-static {v3, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->frame:Landroid/graphics/Bitmap;

    .line 28
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->destination:Landroid/graphics/RectF;

    .line 29
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->pictures:Ljava/util/Map;

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->glyphs:Ljava/util/Map;

    .line 32
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->members:Ljava/util/List;

    .line 37
    const-string v1, ""

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->message:Ljava/lang/String;

    .line 42
    const-string v22, "party_action_1.png"

    const-string v23, "party_action_2.png"

    const-string v2, "party_background.png"

    const-string v3, "party_selection_border.png"

    const-string v4, "party_selection_fill.png"

    const-string v5, "party_portrait_4.png"

    const-string v6, "party_icon_4.png"

    const-string v7, "party_hp_fill.png"

    const-string v8, "party_exp_fill.png"

    const-string v9, "party_slot_hp_fill.png"

    const-string v10, "party_level_label.png"

    const-string v11, "party_slot_level_label.png"

    const-string v12, "party_summary_background.png"

    const-string v13, "party_summary_sprites.png"

    const-string v14, "party_summary_overlay.png"

    const-string v15, "party_summary_sprites_97.png"

    const-string v16, "party_summary_sprites_99.png"

    const-string v17, "party_icon_97.png"

    const-string v18, "party_icon_99.png"

    const-string v19, "party_hp_fill_yellow.png"

    const-string v20, "party_slot_hp_fill_yellow.png"

    const-string v21, "party_action_0.png"

    filled-new-array/range {v2 .. v23}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/16 v4, 0x16

    if-ge v3, v4, :cond_0

    aget-object v4, v1, v3

    .line 49
    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->picture(Ljava/lang/String;)Landroid/graphics/Bitmap;

    .line 42
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 50
    :cond_0
    const-string v11, "b"

    const-string v12, "br"

    const-string v4, "tl"

    const-string v5, "t"

    const-string v6, "tr"

    const-string v7, "l"

    const-string v8, "c"

    const-string v9, "r"

    const-string v10, "bl"

    filled-new-array/range {v4 .. v12}, [Ljava/lang/String;

    move-result-object v1

    move v3, v2

    :goto_1
    const/16 v4, 0x9

    if-ge v3, v4, :cond_1

    aget-object v4, v1, v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "bag_menu_"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ".png"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->picture(Ljava/lang/String;)Landroid/graphics/Bitmap;

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 51
    :cond_1
    const-string v1, "font_normal.bin"

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->asset(Ljava/lang/String;)[B

    move-result-object v1

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->font:[B

    const-string v1, "width_normal.bin"

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->asset(Ljava/lang/String;)[B

    move-result-object v1

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->widths:[B

    .line 52
    const-string v1, "font_small.bin"

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->asset(Ljava/lang/String;)[B

    move-result-object v1

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->smallFont:[B

    const-string v1, "width_small.bin"

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->asset(Ljava/lang/String;)[B

    move-result-object v1

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->smallWidths:[B

    .line 53
    new-instance v1, Lorg/json/JSONObject;

    new-instance v3, Ljava/lang/String;

    const-string v4, "font_map.json"

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->asset(Ljava/lang/String;)[B

    move-result-object v4

    const-string v5, "UTF-8"

    invoke-direct {v3, v4, v5}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v1, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->characters:Lorg/json/JSONObject;

    .line 54
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->font:[B

    array-length v1, v1

    const v3, 0x8000

    if-ne v1, v3, :cond_2

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->widths:[B

    array-length v1, v1

    const/16 v3, 0x200

    if-ne v1, v3, :cond_2

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->smallFont:[B

    array-length v1, v1

    const/16 v4, 0x4000

    if-ne v1, v4, :cond_2

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->smallWidths:[B

    array-length v1, v1

    if-ne v1, v3, :cond_2

    .line 56
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 57
    const-string v1, "Crown Party"

    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 58
    return-void

    .line 55
    :cond_2
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Crown Party font is incomplete"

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

    .line 60
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "crown_party/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    .line 61
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x1000

    new-array v1, v1, [B

    .line 62
    :goto_0
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 63
    :cond_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 64
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 63
    :cond_1
    return-object v0

    .line 60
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

.method private choose()V
    .locals 4

    .line 127
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->menuOpen:Z

    .line 128
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->menuRow:I

    const/4 v1, 0x1

    if-nez v0, :cond_0

    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->summaryOpen:Z

    goto :goto_1

    .line 129
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->actions:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty$Actions;

    if-eqz v0, :cond_2

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->selected:I

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->members:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_2

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->actions:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty$Actions;

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->menuRow:I

    if-ne v2, v1, :cond_1

    const-string v1, "nickname"

    goto :goto_0

    :cond_1
    const-string v1, "give"

    :goto_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->members:Ljava/util/List;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->selected:I

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->slot:I

    invoke-interface {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty$Actions;->perform(Ljava/lang/String;I)V

    .line 130
    :cond_2
    :goto_1
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->invalidate()V

    .line 131
    return-void
.end method

.method private description(Landroid/graphics/Canvas;Ljava/lang/String;)V
    .locals 19

    .line 220
    move-object/from16 v0, p2

    if-eqz v0, :cond_8

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_3

    .line 221
    :cond_0
    const/16 v1, 0xa

    const/16 v2, 0x20

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 222
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 223
    array-length v4, v0

    const/4 v5, 0x0

    move v6, v5

    move v7, v6

    :goto_0
    const/4 v8, 0x3

    if-ge v6, v4, :cond_6

    aget-object v9, v0, v6

    .line 224
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_1

    goto :goto_2

    .line 225
    :cond_1
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v10

    if-nez v10, :cond_2

    move-object v10, v9

    goto :goto_1

    :cond_2
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 226
    :goto_1
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    const/16 v11, 0x1b

    if-le v10, v11, :cond_4

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v10

    if-lez v10, :cond_4

    .line 227
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    mul-int/lit8 v10, v7, 0xe

    add-int/lit8 v15, v10, 0x72

    const v17, -0x323233

    const/16 v18, 0x1

    const/16 v14, 0x55

    const v16, -0x9d9d9e

    move-object/from16 v11, p0

    move-object/from16 v12, p1

    invoke-direct/range {v11 .. v18}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIIZ)I

    .line 228
    add-int/lit8 v7, v7, 0x1

    if-lt v7, v8, :cond_3

    return-void

    .line 229
    :cond_3
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 231
    :cond_4
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v8

    if-lez v8, :cond_5

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 232
    :cond_5
    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 223
    :goto_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 234
    :cond_6
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_7

    if-ge v7, v8, :cond_7

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    mul-int/lit8 v7, v7, 0xe

    add-int/lit8 v13, v7, 0x72

    const v15, -0x323233

    const/16 v16, 0x1

    const/16 v12, 0x55

    const v14, -0x9d9d9e

    move-object/from16 v9, p0

    move-object/from16 v10, p1

    invoke-direct/range {v9 .. v16}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIIZ)I

    .line 235
    :cond_7
    return-void

    .line 220
    :cond_8
    :goto_3
    return-void
.end method

.method private draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V
    .locals 1

    .line 72
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->pictures:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/graphics/Bitmap;

    int-to-float p3, p3

    int-to-float p4, p4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method private fill(Landroid/graphics/Canvas;Ljava/lang/String;IIIII)V
    .locals 2

    .line 96
    if-lez p5, :cond_1

    if-gtz p6, :cond_0

    goto :goto_0

    .line 97
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->pictures:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/graphics/Bitmap;

    mul-int/2addr p5, p7

    int-to-double v0, p5

    int-to-double p5, p6

    div-double/2addr v0, p5

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide p5

    double-to-int p5, p5

    invoke-static {p7, p5}, Ljava/lang/Math;->min(II)I

    move-result p5

    const/4 p6, 0x1

    invoke-static {p6, p5}, Ljava/lang/Math;->max(II)I

    move-result p5

    .line 98
    new-instance p6, Landroid/graphics/Rect;

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p7

    const/4 v0, 0x0

    invoke-direct {p6, v0, v0, p5, p7}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance p7, Landroid/graphics/Rect;

    add-int/2addr p5, p3

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    add-int/2addr v0, p4

    invoke-direct {p7, p3, p4, p5, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p6, p7, p3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 99
    return-void

    .line 96
    :cond_1
    :goto_0
    return-void
.end method

.method private glyph(IIIZ)Landroid/graphics/Bitmap;
    .locals 17

    .line 74
    move-object/from16 v0, p0

    move/from16 v1, p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p4, :cond_0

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

    move/from16 v4, p2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move/from16 v3, p3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 75
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->glyphs:Ljava/util/Map;

    invoke-interface {v5, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/Bitmap;

    if-eqz v5, :cond_1

    return-object v5

    .line 76
    :cond_1
    if-eqz p4, :cond_2

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->smallFont:[B

    goto :goto_1

    :cond_2
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->font:[B

    :goto_1
    const/16 v6, 0x8

    const/16 v7, 0x10

    if-eqz p4, :cond_3

    move v8, v6

    goto :goto_2

    :cond_3
    move v8, v7

    :goto_2
    mul-int/lit8 v9, v8, 0x10

    new-array v9, v9, [I

    .line 77
    const/4 v11, 0x0

    :goto_3
    if-ge v11, v7, :cond_8

    const/4 v12, 0x0

    :goto_4
    if-ge v12, v8, :cond_7

    .line 78
    const/4 v13, 0x2

    if-eqz p4, :cond_4

    mul-int/lit8 v14, v1, 0x20

    div-int/lit8 v15, v11, 0x8

    goto :goto_5

    :cond_4
    mul-int/lit8 v14, v1, 0x40

    div-int/lit8 v15, v11, 0x8

    mul-int/2addr v15, v13

    div-int/lit8 v16, v12, 0x8

    add-int v15, v15, v16

    :goto_5
    mul-int/2addr v15, v7

    add-int/2addr v14, v15

    and-int/lit8 v15, v11, 0x7

    mul-int/2addr v15, v13

    add-int/2addr v14, v15

    .line 79
    aget-byte v15, v5, v14

    and-int/lit16 v15, v15, 0xff

    const/4 v10, 0x1

    add-int/2addr v14, v10

    aget-byte v14, v5, v14

    and-int/lit16 v14, v14, 0xff

    shl-int/2addr v14, v6

    or-int/2addr v14, v15

    and-int/lit8 v15, v12, 0x7

    rsub-int/lit8 v15, v15, 0x7

    mul-int/2addr v15, v13

    shr-int/2addr v14, v15

    and-int/lit8 v14, v14, 0x3

    .line 80
    mul-int v15, v11, v8

    add-int/2addr v15, v12

    if-ne v14, v10, :cond_5

    move v10, v4

    goto :goto_6

    :cond_5
    if-ne v14, v13, :cond_6

    move v10, v3

    goto :goto_6

    :cond_6
    const/4 v10, 0x0

    :goto_6
    aput v10, v9, v15

    .line 77
    add-int/lit8 v12, v12, 0x1

    goto :goto_4

    :cond_7
    add-int/lit8 v11, v11, 0x1

    goto :goto_3

    .line 82
    :cond_8
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v9, v8, v7, v1}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 83
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->glyphs:Ljava/util/Map;

    invoke-interface {v3, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v1
.end method

.method private menu(Landroid/graphics/Canvas;)V
    .locals 2

    .line 213
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "party_action_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->menuRow:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".png"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p0, p1, v0, v1, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 214
    return-void
.end method

.method private partyFrame(Landroid/graphics/Canvas;)V
    .locals 16

    .line 153
    move-object/from16 v8, p0

    move-object/from16 v9, p1

    iget-boolean v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->summaryOpen:Z

    if-eqz v0, :cond_0

    invoke-direct/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->summaryFrame(Landroid/graphics/Canvas;)V

    return-void

    .line 154
    :cond_0
    const-string v0, "party_background.png"

    const/4 v10, 0x0

    invoke-direct {v8, v9, v0, v10, v10}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 155
    iget-boolean v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->ready:Z

    if-nez v0, :cond_1

    const v6, -0x9d9d9e

    const/4 v7, 0x0

    const-string v2, "Waiting for Crown gameplay"

    const/4 v3, 0x3

    const/4 v4, 0x3

    const/4 v5, -0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIIZ)I

    return-void

    .line 156
    :cond_1
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->members:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    const v6, -0x9d9d9e

    const/4 v7, 0x0

    const-string v2, "Your party is empty"

    const/4 v3, 0x3

    const/4 v4, 0x3

    const/4 v5, -0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIIZ)I

    return-void

    .line 157
    :cond_2
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->members:Ljava/util/List;

    iget v1, v8, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->selected:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    .line 158
    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->selected:I

    rem-int/lit8 v0, v0, 0x3

    iget v1, v8, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->selected:I

    div-int/lit8 v1, v1, 0x3

    mul-int/lit8 v6, v0, 0x3c

    mul-int/lit8 v7, v1, 0x17

    .line 159
    move v0, v10

    :goto_0
    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->members:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_3

    .line 160
    rem-int/lit8 v1, v0, 0x3

    mul-int/lit8 v1, v1, 0x3c

    div-int/lit8 v2, v0, 0x3

    mul-int/lit8 v2, v2, 0x17

    .line 161
    add-int/lit8 v1, v1, -0x2

    add-int/lit8 v2, v2, 0x46

    const-string v3, "party_selection_fill.png"

    invoke-direct {v8, v9, v3, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 159
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 163
    :cond_3
    const/16 v4, 0xaf

    const/4 v5, 0x6

    const/4 v3, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v11

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->portrait(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;ZII)V

    .line 164
    move v12, v10

    :goto_1
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->members:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v12, v0, :cond_4

    .line 165
    rem-int/lit8 v0, v12, 0x3

    mul-int/lit8 v0, v0, 0x3c

    div-int/lit8 v1, v12, 0x3

    mul-int/lit8 v1, v1, 0x17

    .line 166
    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->members:Ljava/util/List;

    invoke-interface {v2, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    add-int/lit8 v4, v0, -0x2

    add-int/lit8 v5, v1, 0x42

    const/4 v3, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->portrait(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;ZII)V

    .line 164
    add-int/lit8 v12, v12, 0x1

    goto :goto_1

    .line 168
    :cond_4
    add-int/lit8 v6, v6, -0x2

    add-int/lit8 v7, v7, 0x45

    const-string v0, "party_selection_border.png"

    invoke-direct {v8, v9, v0, v6, v7}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 169
    iget v0, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    if-lez v0, :cond_5

    iget v0, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    mul-int/lit8 v0, v0, 0x2

    iget v1, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    if-gt v0, v1, :cond_5

    const-string v0, "party_hp_fill_yellow.png"

    goto :goto_2

    :cond_5
    const-string v0, "party_hp_fill.png"

    :goto_2
    move-object v2, v0

    .line 170
    iget v5, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    iget v6, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    const/16 v7, 0x32

    const/16 v3, 0x11

    const/16 v4, 0x12

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->fill(Landroid/graphics/Canvas;Ljava/lang/String;IIIII)V

    .line 171
    const/16 v0, 0x11

    const/16 v1, 0x25

    const-string v2, "party_exp_fill.png"

    invoke-direct {v8, v9, v2, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 172
    move v12, v10

    :goto_3
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->members:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v12, v0, :cond_7

    .line 173
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->members:Ljava/util/List;

    invoke-interface {v0, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    .line 174
    rem-int/lit8 v1, v12, 0x3

    mul-int/lit8 v1, v1, 0x3c

    div-int/lit8 v2, v12, 0x3

    mul-int/lit8 v2, v2, 0x17

    .line 175
    iget v3, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    if-lez v3, :cond_6

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    mul-int/lit8 v3, v3, 0x2

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    if-gt v3, v4, :cond_6

    const-string v3, "party_slot_hp_fill_yellow.png"

    goto :goto_4

    :cond_6
    const-string v3, "party_slot_hp_fill.png"

    .line 176
    :goto_4
    add-int/lit8 v4, v1, 0x16

    add-int/lit8 v5, v2, 0x57

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    iget v7, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    const/16 v13, 0x20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v3

    move v3, v4

    move v4, v5

    move v5, v6

    move v6, v7

    move v7, v13

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->fill(Landroid/graphics/Canvas;Ljava/lang/String;IIIII)V

    .line 172
    add-int/lit8 v12, v12, 0x1

    goto :goto_3

    .line 179
    :cond_7
    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->name:Ljava/lang/String;

    const v6, -0x9d9d9e

    const/4 v7, 0x0

    const/4 v3, 0x3

    const/4 v4, 0x3

    const/4 v5, -0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIIZ)I

    .line 180
    iget v0, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->gender:I

    const/16 v12, 0xfe

    if-nez v0, :cond_8

    const v6, -0x9d9d9e

    const/4 v7, 0x0

    const-string v2, "\u2642"

    const/16 v3, 0x35

    const/4 v4, 0x3

    const v5, -0xdf3212

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIIZ)I

    goto :goto_5

    .line 181
    :cond_8
    iget v0, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->gender:I

    if-ne v0, v12, :cond_9

    const v6, -0x9d9d9e

    const/4 v7, 0x0

    const-string v2, "\u2640"

    const/16 v3, 0x35

    const/4 v4, 0x3

    const v5, -0x11a597

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIIZ)I

    .line 182
    :cond_9
    :goto_5
    const-string v0, "party_level_label.png"

    const/16 v1, 0x41

    invoke-direct {v8, v9, v0, v1, v10}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 183
    iget v0, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    const v6, -0x9d9d9e

    const/4 v7, 0x0

    const/16 v3, 0x49

    const/4 v4, 0x3

    const/4 v5, -0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIIZ)I

    .line 184
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v7, 0x1

    const/16 v3, 0x28

    const/16 v4, 0x17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIIZ)I

    .line 185
    iget v0, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->attack:I

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    const v6, -0x323233

    const/4 v7, 0x0

    const/16 v3, 0x94

    const/16 v4, 0xe

    const v5, -0x9d9d9e

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIIZ)I

    .line 186
    iget v0, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->defense:I

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x1e

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIIZ)I

    .line 187
    iget v0, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->speed:I

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x2e

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIIZ)I

    .line 188
    nop

    :goto_6
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->members:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v10, v0, :cond_c

    .line 189
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->members:Ljava/util/List;

    invoke-interface {v0, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v13, v0

    check-cast v13, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    .line 190
    rem-int/lit8 v0, v10, 0x3

    mul-int/lit8 v14, v0, 0x3c

    div-int/lit8 v0, v10, 0x3

    mul-int/lit8 v0, v0, 0x17

    .line 191
    add-int/lit8 v1, v14, 0x16

    add-int/lit8 v15, v0, 0x4a

    const-string v0, "party_slot_level_label.png"

    invoke-direct {v8, v9, v0, v1, v15}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 192
    iget v0, v13, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v3, v14, 0x1e

    const v6, -0x9d9d9e

    const/4 v7, 0x1

    const/4 v5, -0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v4, v15

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIIZ)I

    .line 193
    iget v0, v13, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->gender:I

    if-nez v0, :cond_a

    add-int/lit8 v3, v14, 0x28

    const v6, -0x9d9d9e

    const/4 v7, 0x1

    const-string v2, "\u2642"

    const v5, -0xdf3212

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v4, v15

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIIZ)I

    goto :goto_7

    .line 194
    :cond_a
    iget v0, v13, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->gender:I

    if-ne v0, v12, :cond_b

    add-int/lit8 v3, v14, 0x28

    const v6, -0x9d9d9e

    const/4 v7, 0x1

    const-string v2, "\u2640"

    const v5, -0x11a597

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v4, v15

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIIZ)I

    .line 188
    :cond_b
    :goto_7
    add-int/lit8 v10, v10, 0x1

    goto :goto_6

    .line 196
    :cond_c
    iget-object v0, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->held:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_d

    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->held:Ljava/lang/String;

    const v6, -0x9d9d9e

    const/4 v7, 0x1

    const/16 v3, 0x12

    const/16 v4, 0x32

    const/4 v5, -0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIIZ)I

    .line 197
    :cond_d
    iget-boolean v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->menuOpen:Z

    if-eqz v0, :cond_e

    invoke-direct/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->menu(Landroid/graphics/Canvas;)V

    .line 198
    :cond_e
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->message:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_f

    .line 199
    const/high16 v0, -0x67000000

    invoke-virtual {v9, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 200
    const/16 v4, 0x1a

    const/4 v5, 0x6

    const/4 v2, 0x2

    const/4 v3, 0x7

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->window(Landroid/graphics/Canvas;IIII)V

    .line 201
    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->message:Ljava/lang/String;

    const v6, -0x323233

    const/4 v7, 0x0

    const/16 v3, 0x16

    const/16 v4, 0x45

    const v5, -0x9d9d9e

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIIZ)I

    .line 203
    :cond_f
    return-void
.end method

.method private picture(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 67
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->pictures:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    return-object v0

    .line 68
    :cond_0
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->asset(Ljava/lang/String;)[B

    move-result-object v0

    const/4 v1, 0x0

    array-length v2, v0

    invoke-static {v0, v1, v2}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 69
    if-eqz v0, :cond_1

    .line 70
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->pictures:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0

    .line 69
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Missing Crown Party artwork: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private portrait(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;ZII)V
    .locals 3

    .line 101
    iget v0, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_1

    if-eqz p3, :cond_0

    const-string p2, "party_icon_4.png"

    goto :goto_0

    :cond_0
    const-string p2, "party_portrait_4.png"

    :goto_0
    invoke-direct {p0, p1, p2, p4, p5}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    return-void

    .line 102
    :cond_1
    if-eqz p3, :cond_3

    iget v0, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    const/16 v1, 0x61

    if-eq v0, v1, :cond_2

    iget v0, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    const/16 v1, 0x63

    if-ne v0, v1, :cond_3

    :cond_2
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "party_icon_"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    iget p2, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, ".png"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2, p4, p5}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    return-void

    .line 103
    :cond_3
    iget-object v0, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->sprite:Landroid/graphics/Bitmap;

    if-nez v0, :cond_4

    return-void

    .line 104
    :cond_4
    const/4 v0, 0x0

    if-eqz p3, :cond_5

    .line 105
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    add-int/lit8 p3, p4, 0x20

    add-int/lit8 v1, p5, 0x1b

    invoke-virtual {p1, p4, p5, p3, v1}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    .line 106
    iget-object p2, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->sprite:Landroid/graphics/Bitmap;

    new-instance p3, Landroid/graphics/Rect;

    add-int/lit8 v1, p4, 0x7

    add-int/lit8 v2, p5, 0x8

    add-int/lit8 p4, p4, 0x17

    add-int/lit8 p5, p5, 0x18

    invoke-direct {p3, v1, v2, p4, p5}, Landroid/graphics/Rect;-><init>(IIII)V

    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v0, p3, p4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    goto :goto_1

    .line 107
    :cond_5
    iget-object p2, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->sprite:Landroid/graphics/Bitmap;

    new-instance p3, Landroid/graphics/Rect;

    add-int/lit8 v1, p4, 0x40

    add-int/lit8 v2, p5, 0x40

    invoke-direct {p3, p4, p5, v1, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v0, p3, p4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 108
    :goto_1
    return-void
.end method

.method private summaryFrame(Landroid/graphics/Canvas;)V
    .locals 9

    .line 237
    const-string v0, "party_summary_background.png"

    const/4 v1, 0x0

    invoke-direct {p0, p1, v0, v1, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 238
    const-string v0, "party_summary_overlay.png"

    invoke-direct {p0, p1, v0, v1, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 239
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->members:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 240
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->members:Ljava/util/List;

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->selected:I

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    .line 241
    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    const/4 v2, 0x4

    if-ne v0, v2, :cond_1

    const-string v0, "party_summary_sprites.png"

    invoke-direct {p0, p1, v0, v1, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    goto :goto_1

    .line 242
    :cond_1
    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    const/16 v2, 0x61

    if-eq v0, v2, :cond_3

    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    const/16 v2, 0x63

    if-ne v0, v2, :cond_2

    goto :goto_0

    .line 243
    :cond_2
    const/16 v4, 0x90

    const/16 v5, 0x20

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, v8

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->portrait(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;ZII)V

    goto :goto_1

    .line 242
    :cond_3
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "party_summary_sprites_"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ".png"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0, v1, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 244
    :goto_1
    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->name:Ljava/lang/String;

    const v6, -0x9d9d9e

    const/4 v7, 0x0

    const/4 v3, 0x3

    const/16 v4, 0x12

    const/4 v5, -0x1

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIIZ)I

    .line 245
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

    const/16 v3, 0x42

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIIZ)I

    .line 246
    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    if-lez v0, :cond_4

    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    goto :goto_2

    :cond_4
    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    :goto_2
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    const v6, -0x9d9d9e

    const/4 v7, 0x0

    const/16 v3, 0x18

    const/16 v4, 0x21

    const/4 v5, -0x1

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIIZ)I

    .line 247
    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->attack:I

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x31

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIIZ)I

    .line 248
    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->defense:I

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x41

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIIZ)I

    .line 249
    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->speed:I

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x51

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIIZ)I

    .line 251
    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->type1:I

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->type(I)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x43

    const/16 v4, 0x21

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIIZ)I

    .line 252
    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->type2:I

    if-lez v0, :cond_5

    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->type2:I

    iget v1, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->type1:I

    if-eq v0, v1, :cond_5

    iget v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->type2:I

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->type(I)Ljava/lang/String;

    move-result-object v2

    const v6, -0x9d9d9e

    const/4 v7, 0x0

    const/16 v3, 0x43

    const/16 v4, 0x31

    const/4 v5, -0x1

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIIZ)I

    .line 253
    :cond_5
    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->crownRole:Ljava/lang/String;

    const v6, -0x9d9d9e

    const/4 v7, 0x0

    const/16 v3, 0x9b

    const/16 v4, 0x12

    const/4 v5, -0x1

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIIZ)I

    .line 254
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->crownMove:Ljava/lang/String;

    if-eqz v0, :cond_6

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->crownMove:Ljava/lang/String;

    const v6, -0x9d9d9e

    const/4 v7, 0x0

    const/16 v3, 0x55

    const/16 v4, 0x63

    const/4 v5, -0x1

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIIZ)I

    .line 255
    :cond_6
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->crownMoveDescription:Ljava/lang/String;

    invoke-direct {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->description(Landroid/graphics/Canvas;Ljava/lang/String;)V

    .line 256
    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->crownRange:Ljava/lang/String;

    const v6, -0x323233

    const/4 v7, 0x1

    const/4 v3, 0x2

    const/16 v4, 0x72

    const v5, -0x9d9d9e

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIIZ)I

    .line 257
    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->crownEnergy:Ljava/lang/String;

    const/16 v4, 0x91

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIIZ)I

    .line 258
    return-void
.end method

.method private text(Landroid/graphics/Canvas;Ljava/lang/String;IIIIZ)I
    .locals 8

    .line 86
    if-eqz p7, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->smallWidths:[B

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->widths:[B

    .line 87
    :goto_0
    const/4 v1, 0x0

    :goto_1
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_4

    .line 88
    add-int/lit8 v2, v1, 0x1

    invoke-virtual {p2, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 89
    const-string v3, "\u25b6"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    const/16 v1, 0xef

    goto :goto_2

    :cond_1
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->characters:Lorg/json/JSONObject;

    const/4 v4, -0x1

    invoke-virtual {v3, v1, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    .line 90
    :goto_2
    if-ltz v1, :cond_3

    const/16 v3, 0xff

    if-le v1, v3, :cond_2

    goto :goto_3

    .line 91
    :cond_2
    invoke-direct {p0, v1, p5, p6, p7}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->glyph(IIIZ)Landroid/graphics/Bitmap;

    move-result-object v4

    int-to-float v5, p3

    int-to-float v6, p4

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v5, v6, v7}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    aget-byte v1, v0, v1

    and-int/2addr v1, v3

    add-int/2addr p3, v1

    .line 87
    :cond_3
    :goto_3
    move v1, v2

    goto :goto_1

    .line 93
    :cond_4
    return p3
.end method

.method private type(I)Ljava/lang/String;
    .locals 1

    .line 218
    if-lez p1, :cond_0

    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->TYPES:[Ljava/lang/String;

    array-length v0, v0

    if-ge p1, v0, :cond_0

    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->TYPES:[Ljava/lang/String;

    aget-object p1, v0, p1

    goto :goto_0

    :cond_0
    const-string p1, ""

    :goto_0
    return-object p1
.end method

.method private window(Landroid/graphics/Canvas;IIII)V
    .locals 6

    .line 205
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v1, p5, :cond_6

    move v2, v0

    :goto_1
    if-ge v2, p4, :cond_5

    .line 206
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

    .line 207
    :goto_2
    if-nez v2, :cond_2

    const-string v3, "l"

    goto :goto_3

    :cond_2
    add-int/lit8 v5, p4, -0x1

    if-ne v2, v5, :cond_3

    const-string v3, "r"

    .line 208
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

    .line 209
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

    invoke-direct {p0, p1, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->draw(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 205
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 211
    :cond_6
    return-void
.end method


# virtual methods
.method public actions(Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty$Actions;)V
    .locals 0

    .line 109
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->actions:Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty$Actions;

    return-void
.end method

.method public back()Z
    .locals 2

    .line 120
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->message:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, ""

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->message:Ljava/lang/String;

    goto :goto_0

    .line 121
    :cond_0
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->summaryOpen:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->summaryOpen:Z

    goto :goto_0

    .line 122
    :cond_1
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->menuOpen:Z

    if-eqz v0, :cond_2

    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->menuOpen:Z

    .line 124
    :goto_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->invalidate()V

    const/4 v0, 0x1

    return v0

    .line 123
    :cond_2
    return v1
.end method

.method public button(I)V
    .locals 6

    .line 133
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->members:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 134
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->message:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-nez v0, :cond_3

    if-eq p1, v2, :cond_1

    if-ne p1, v1, :cond_2

    :cond_1
    const-string p1, ""

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->message:Ljava/lang/String;

    :cond_2
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->invalidate()V

    return-void

    .line 135
    :cond_3
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->summaryOpen:Z

    const/4 v3, 0x0

    if-eqz v0, :cond_6

    if-eq p1, v2, :cond_4

    if-ne p1, v1, :cond_5

    :cond_4
    iput-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->summaryOpen:Z

    :cond_5
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->invalidate()V

    return-void

    .line 136
    :cond_6
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->menuOpen:Z

    const/16 v4, 0x80

    const/16 v5, 0x40

    if-eqz v0, :cond_b

    .line 137
    if-ne p1, v5, :cond_7

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->menuRow:I

    sub-int/2addr p1, v2

    invoke-static {v3, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->menuRow:I

    goto :goto_0

    .line 138
    :cond_7
    if-ne p1, v4, :cond_8

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->menuRow:I

    add-int/2addr p1, v2

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->menuRow:I

    goto :goto_0

    .line 139
    :cond_8
    if-ne p1, v2, :cond_9

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->choose()V

    goto :goto_0

    .line 140
    :cond_9
    if-ne p1, v1, :cond_a

    iput-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->menuOpen:Z

    .line 141
    :cond_a
    :goto_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->invalidate()V

    return-void

    .line 143
    :cond_b
    if-ne p1, v2, :cond_c

    iput v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->menuRow:I

    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->menuOpen:Z

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->invalidate()V

    return-void

    .line 144
    :cond_c
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->selected:I

    .line 145
    const/16 v2, 0x10

    const/4 v3, 0x3

    if-ne p1, v2, :cond_d

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->selected:I

    rem-int/2addr v2, v3

    if-ge v2, v1, :cond_d

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 146
    :cond_d
    const/16 v1, 0x20

    if-ne p1, v1, :cond_e

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->selected:I

    rem-int/2addr v1, v3

    if-lez v1, :cond_e

    add-int/lit8 v0, v0, -0x1

    goto :goto_1

    .line 147
    :cond_e
    if-ne p1, v5, :cond_f

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->selected:I

    if-lt v1, v3, :cond_f

    add-int/lit8 v0, v0, -0x3

    goto :goto_1

    .line 148
    :cond_f
    if-ne p1, v4, :cond_10

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->selected:I

    add-int/2addr p1, v3

    const/16 v1, 0x9

    if-ge p1, v1, :cond_10

    add-int/lit8 v0, v0, 0x3

    .line 149
    :cond_10
    :goto_1
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->members:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-ge v0, p1, :cond_11

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->selected:I

    .line 150
    :cond_11
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->invalidate()V

    .line 151
    return-void
.end method

.method public name(I)Ljava/lang/String;
    .locals 3

    .line 110
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->members:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->slot:I

    if-ne v2, p1, :cond_0

    iget-object p1, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->name:Ljava/lang/String;

    return-object p1

    :cond_1
    const-string p1, ""

    return-object p1
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 7

    .line 260
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->frame:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Bitmap;->eraseColor(I)V

    .line 261
    new-instance v0, Landroid/graphics/Canvas;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->frame:Landroid/graphics/Bitmap;

    invoke-direct {v0, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->partyFrame(Landroid/graphics/Canvas;)V

    .line 262
    const/4 v0, 0x7

    const/16 v1, 0x11

    const/4 v2, 0x2

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 263
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x43700000    # 240.0f

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x43200000    # 160.0f

    div-float/2addr v2, v3

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 264
    float-to-double v4, v0

    invoke-static {v4, v5}, Ljava/lang/Math;->floor(D)D

    move-result-wide v4

    double-to-int v2, v4

    const/4 v4, 0x1

    if-lt v2, v4, :cond_0

    int-to-float v0, v2

    .line 265
    :cond_0
    mul-float/2addr v1, v0

    mul-float/2addr v0, v3

    .line 266
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->destination:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->getWidth()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v3, v1

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->getHeight()I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v5, v0

    div-float/2addr v5, v4

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->getWidth()I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v6, v1

    div-float/2addr v6, v4

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->getHeight()I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v1, v0

    div-float/2addr v1, v4

    invoke-virtual {v2, v3, v5, v6, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 267
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->frame:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->destination:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {p1, v0, v3, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 268
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 8

    .line 270
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    return v1

    .line 271
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->destination:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    sub-float/2addr v0, v2

    const/high16 v2, 0x43700000    # 240.0f

    mul-float/2addr v0, v2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->destination:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    div-float/2addr v0, v2

    .line 272
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->destination:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    sub-float/2addr p1, v2

    const/high16 v2, 0x43200000    # 160.0f

    mul-float/2addr p1, v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->destination:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    div-float/2addr p1, v3

    .line 273
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->message:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    const-string p1, ""

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->invalidate()V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->performClick()Z

    return v1

    .line 274
    :cond_1
    iget-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->summaryOpen:Z

    const/4 v4, 0x0

    if-eqz v3, :cond_2

    iput-boolean v4, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->summaryOpen:Z

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->invalidate()V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->performClick()Z

    return v1

    .line 275
    :cond_2
    iget-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->menuOpen:Z

    const/4 v5, 0x3

    if-eqz v3, :cond_4

    .line 276
    const/high16 v3, 0x42be0000    # 95.0f

    sub-float v6, p1, v3

    const/high16 v7, 0x41600000    # 14.0f

    div-float/2addr v6, v7

    float-to-int v6, v6

    .line 277
    cmpl-float v0, v0, v2

    if-ltz v0, :cond_3

    cmpl-float p1, p1, v3

    if-ltz p1, :cond_3

    if-ltz v6, :cond_3

    if-ge v6, v5, :cond_3

    iput v6, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->menuRow:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->choose()V

    goto :goto_0

    .line 278
    :cond_3
    iput-boolean v4, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->menuOpen:Z

    .line 279
    :goto_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->invalidate()V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->performClick()Z

    return v1

    .line 281
    :cond_4
    const/4 v2, 0x0

    cmpl-float v2, v0, v2

    if-ltz v2, :cond_6

    const/high16 v2, 0x43340000    # 180.0f

    cmpg-float v2, v0, v2

    if-gez v2, :cond_6

    const/high16 v2, 0x42900000    # 72.0f

    cmpl-float v3, p1, v2

    if-ltz v3, :cond_6

    const/high16 v3, 0x430e0000    # 142.0f

    cmpg-float v3, p1, v3

    if-gez v3, :cond_6

    .line 282
    sub-float/2addr p1, v2

    const/high16 v2, 0x41b80000    # 23.0f

    div-float/2addr p1, v2

    float-to-int p1, p1

    const/4 v2, 0x2

    invoke-static {v2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    mul-int/2addr p1, v5

    const/high16 v3, 0x42700000    # 60.0f

    div-float/2addr v0, v3

    float-to-int v0, v0

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    add-int/2addr p1, v0

    .line 283
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->members:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_6

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->selected:I

    if-ne v0, p1, :cond_5

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->menuRow:I

    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->menuOpen:Z

    goto :goto_1

    :cond_5
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->selected:I

    :goto_1
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->invalidate()V

    .line 285
    :cond_6
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->performClick()Z

    return v1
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

    .line 113
    if-nez p1, :cond_0

    return-void

    :cond_0
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->members:Ljava/util/List;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->ready:Z

    .line 114
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->selected:I

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->members:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->members:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, p1

    const/4 p1, 0x0

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->selected:I

    .line 115
    :cond_1
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->invalidate()V

    .line 116
    return-void
.end method

.method public performClick()Z
    .locals 1

    .line 287
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    const/4 v0, 0x1

    return v0
.end method

.method public result(Ljava/lang/String;)V
    .locals 0

    .line 118
    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->message:Ljava/lang/String;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->menuOpen:Z

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->summaryOpen:Z

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->invalidate()V

    return-void
.end method

.method public show(I)V
    .locals 1

    .line 111
    const/16 v0, 0x8

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->selected:I

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->summaryOpen:Z

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->menuOpen:Z

    const-string p1, ""

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->invalidate()V

    return-void
.end method

.method public waiting()V
    .locals 1

    .line 117
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->ready:Z

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownNativeParty;->invalidate()V

    return-void
.end method
