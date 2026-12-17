.class public final Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;
.super Landroid/view/View;
.source "MonomythPartyMenu.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu$Operations;
    }
.end annotation


# static fields
.field private static final ACTIONS:I = 0x1

.field private static final BAR_COLORS:[I

.field private static final BAR_TILES:[Ljava/lang/String;

.field private static final GRAY:I = -0x8c8e8d

.field private static final ICONS:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private static final INK:I = -0xc6cfbf

.field private static final ITEM:I = 0x2

.field private static final LIST:I = 0x0

.field private static final MESSAGE:I = 0x7

.field private static final MOVE_DETAIL:I = 0x4

.field private static final RIBBON_DETAIL:I = 0x9

.field private static final SHADOW:I = -0x3a252b

.field private static final SUMMARY:I = 0x3

.field private static final SWITCH:I = 0x5

.field private static final TARGET:I = 0x6

.field private static final TARGET_MOVE:I = 0x8

.field private static final WHITE:I = -0x501


# instance fields
.field private action:I

.field private final art:Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;

.field private back:Ljava/lang/Runnable;

.field private final barTiles:[[Landroid/graphics/Bitmap;

.field private final changed:Ljava/lang/Runnable;

.field private give:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;",
            ">;"
        }
    .end annotation
.end field

.field private left:F

.field private message:Ljava/lang/String;

.field private final metadata:Lorg/json/JSONObject;

.field private mode:I

.field private move:I

.field private operations:Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu$Operations;

.field private page:I

.field private final paint:Landroid/graphics/Paint;

.field private final party:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;",
            ">;"
        }
    .end annotation
.end field

.field private pendingSlot:I

.field private final portraits:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Landroid/graphics/Bitmap;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private ribbon:I

.field private scale:F

.field private selected:I

.field private swapMove:I

.field private switchFrom:I

.field private switchSource:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

.field private targetAction:Ljava/lang/String;

.field private targetItem:I

.field private top:F

.field private waiting:Z


# direct methods
.method static constructor <clinit>()V
    .locals 28

    .line 26
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu$1;

    const/high16 v1, 0x3f400000    # 0.75f

    const/4 v2, 0x1

    const/16 v3, 0x20

    invoke-direct {v0, v3, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu$1;-><init>(IFZ)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->ICONS:Ljava/util/LinkedHashMap;

    .line 33
    const-string v26, "44444444455545f4454545ff445545ff454544ff454544f44444444400000000"

    const-string v27, "440000004f040000ff040000ff040000ff0400004f0400004400000000000000"

    const-string v4, "444444444444444433333333ffffffffffffffff444444444444444400000000"

    const-string v5, "444444444444444432333333f1fffffff1ffffff444444444444444400000000"

    const-string v6, "44444444444444442233333311ffffff11ffffff444444444444444400000000"

    const-string v7, "44444444444444442232333311f1ffff11f1ffff444444444444444400000000"

    const-string v8, "4444444444444444222233331111ffff1111ffff444444444444444400000000"

    const-string v9, "4444444444444444222232331111f1ff1111f1ff444444444444444400000000"

    const-string v10, "444444444444444422222233111111ff111111ff444444444444444400000000"

    const-string v11, "444444444444444422222232111111f1111111f1444444444444444400000000"

    const-string v12, "4444444444444444222222221111111111111111444444444444444400000000"

    const-string v13, "0044444440544555405445554054555540544555405445550044444400000000"

    const-string v14, "4444444454555544544554445455554454454444544544444444444400000000"

    const-string v15, "0400000044000000440000004400000044000000440000000400000000000000"

    const-string v16, "44444444ffffffffddddddddcbcbcbcbcbcbcbcbffffffff4444444400000000"

    const-string v17, "44444444ffffffffd8ddddddc7cbcbcbc7cbcbcbffffffff4444444400000000"

    const-string v18, "44444444ffffffff88dddddd87cbcbcb87cbcbcbffffffff4444444400000000"

    const-string v19, "44444444ffffffff88d8dddd87c7cbcb87c7cbcbffffffff4444444400000000"

    const-string v20, "44444444ffffffff8888dddd8787cbcb8787cbcbffffffff4444444400000000"

    const-string v21, "44444444ffffffff8888d8dd8787c7cb8787c7cbffffffff4444444400000000"

    const-string v22, "44444444ffffffff888888dd878787cb878787cbffffffff4444444400000000"

    const-string v23, "44444444ffffffff888888d8878787c7878787c7ffffffff4444444400000000"

    const-string v24, "44444444ffffffff888888888787878787878787ffffffff4444444400000000"

    const-string v25, "4044444444554545444544454455455444454445445545454044444400000000"

    filled-new-array/range {v4 .. v27}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->BAR_TILES:[Ljava/lang/String;

    .line 58
    const/16 v0, 0x10

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->BAR_COLORS:[I

    return-void

    :array_0
    .array-data 4
        0x0
        -0xe72de0
        -0xff5f00
        -0x6b6654
        -0xbebfbf
        -0x2dae
        -0x4dbf
        -0x743501
        -0xad5e12
        -0x1000000
        -0x1000000
        -0x4b5575
        -0x636e8d
        -0x7c7664
        -0x9d9685
        -0x501
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/Runnable;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 73
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 29
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->paint:Landroid/graphics/Paint;

    .line 31
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu$2;

    const/16 v1, 0x8

    const/high16 v2, 0x3f400000    # 0.75f

    const/4 v3, 0x1

    invoke-direct {v0, p0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu$2;-><init>(Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;IFZ)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->portraits:Ljava/util/LinkedHashMap;

    .line 59
    const/4 v0, 0x2

    new-array v0, v0, [I

    const/16 v1, 0x18

    aput v1, v0, v3

    const/4 v1, 0x0

    const/4 v2, 0x3

    aput v2, v0, v1

    const-class v2, Landroid/graphics/Bitmap;

    invoke-static {v2, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[Landroid/graphics/Bitmap;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->barTiles:[[Landroid/graphics/Bitmap;

    .line 60
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->party:Ljava/util/List;

    .line 65
    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->swapMove:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->switchFrom:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->pendingSlot:I

    .line 66
    const-string v0, ""

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->message:Ljava/lang/String;

    .line 69
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->scale:F

    .line 73
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->changed:Ljava/lang/Runnable;

    new-instance p2, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;

    invoke-direct {p2, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->art:Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->art:Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;

    const-string p2, "party/metadata.json"

    invoke-virtual {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->json(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->metadata:Lorg/json/JSONObject;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    invoke-virtual {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->setFocusable(Z)V

    .line 74
    return-void
.end method

.method private actions()[Ljava/lang/String;
    .locals 8

    .line 128
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    const-string v1, "Cancel"

    const/4 v2, 0x2

    if-ne v0, v2, :cond_0

    const-string v0, "Give"

    const-string v2, "Take"

    filled-new-array {v0, v2, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->party:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const-string v3, "Item"

    const-string v4, "Summary"

    const/4 v5, 0x0

    const/4 v6, 0x3

    const/4 v7, 0x1

    if-le v0, v7, :cond_1

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    aput-object v4, v0, v5

    const-string v4, "Switch"

    aput-object v4, v0, v7

    aput-object v3, v0, v2

    aput-object v1, v0, v6

    goto :goto_0

    :cond_1
    new-array v0, v6, [Ljava/lang/String;

    aput-object v4, v0, v5

    aput-object v3, v0, v7

    aput-object v1, v0, v2

    :goto_0
    return-object v0
.end method

.method private activate()V
    .locals 11

    .line 189
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->waiting:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->current()Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    move-result-object v3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    const/4 v1, 0x7

    const/4 v2, 0x0

    const/4 v4, 0x0

    if-ne v0, v1, :cond_3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->targetAction:Ljava/lang/String;

    if-eqz v0, :cond_1

    iput-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->targetAction:Ljava/lang/String;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->back:Ljava/lang/Runnable;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->back:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    :cond_1
    iput v4, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    :cond_2
    :goto_0
    return-void

    :cond_3
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    const/16 v1, 0x8

    const/4 v5, 0x6

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-eqz v0, :cond_1c

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    if-ne v0, v5, :cond_4

    goto/16 :goto_7

    :cond_4
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    const/4 v8, 0x5

    if-ne v0, v8, :cond_6

    if-eqz v3, :cond_5

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->switchSource:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    if-eqz v0, :cond_5

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->switchFrom:I

    if-ltz v0, :cond_5

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->selected:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->switchFrom:I

    if-eq v0, v1, :cond_5

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->switchSource:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    iget v8, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    iget-wide v0, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->personality:J

    long-to-int v9, v0

    iget v10, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->slot:I

    const-string v6, "switch"

    move-object v5, p0

    invoke-direct/range {v5 .. v10}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    goto :goto_1

    :cond_5
    iput v4, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    iput-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->switchSource:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    :goto_1
    return-void

    :cond_6
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    const/4 v2, 0x3

    if-ne v0, v7, :cond_a

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->actions()[Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->action:I

    aget-object v0, v0, v1

    const-string v1, "Summary"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->page:I

    goto :goto_2

    :cond_7
    const-string v1, "Switch"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->selected:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->switchFrom:I

    iput-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->switchSource:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    iput v8, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    goto :goto_2

    :cond_8
    const-string v1, "Item"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    iput v6, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->action:I

    goto :goto_2

    :cond_9
    iput v4, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    :goto_2
    return-void

    :cond_a
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    if-ne v0, v6, :cond_f

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->action:I

    if-nez v0, :cond_b

    if-eqz v3, :cond_e

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->give:Ljava/util/function/Consumer;

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->give:Ljava/util/function/Consumer;

    invoke-interface {v0, v3}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    goto :goto_4

    :cond_b
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->action:I

    if-ne v0, v7, :cond_d

    if-nez v3, :cond_c

    goto :goto_3

    :cond_c
    iget v0, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->heldItem:I

    move v4, v0

    :goto_3
    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v2, "take"

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    goto :goto_4

    :cond_d
    iput v7, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->action:I

    :cond_e
    :goto_4
    return-void

    :cond_f
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    const/4 v8, -0x1

    const/4 v9, 0x4

    if-ne v0, v2, :cond_14

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->page:I

    if-ne v0, v9, :cond_10

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->ribbons(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_10

    const/16 v0, 0x9

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->ribbon:I

    goto :goto_5

    :cond_10
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->page:I

    if-nez v0, :cond_11

    iput v7, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->action:I

    goto :goto_5

    :cond_11
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->page:I

    if-eq v0, v6, :cond_12

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->page:I

    if-ne v0, v2, :cond_13

    :cond_12
    iget-boolean v0, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    if-nez v0, :cond_13

    iput v9, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->move:I

    iput v8, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->swapMove:I

    :cond_13
    :goto_5
    return-void

    :cond_14
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    if-ne v0, v1, :cond_17

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->move:I

    if-lt v0, v9, :cond_15

    iput v5, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    return-void

    :cond_15
    if-eqz v3, :cond_16

    iget-object v0, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    if-eqz v0, :cond_16

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->move:I

    iget-object v1, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    array-length v1, v1

    if-ge v0, v1, :cond_16

    iget-object v0, v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->move:I

    aget v0, v0, v1

    if-lez v0, :cond_16

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->targetItem:I

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->move:I

    const/4 v6, 0x0

    const-string v2, "use"

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    :cond_16
    return-void

    :cond_17
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    if-ne v0, v9, :cond_1b

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->move:I

    if-lt v0, v9, :cond_18

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    return-void

    :cond_18
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->swapMove:I

    if-gez v0, :cond_19

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->move:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->swapMove:I

    goto :goto_6

    :cond_19
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->swapMove:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->move:I

    if-eq v0, v1, :cond_1a

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->swapMove:I

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->move:I

    const-string v2, "move"

    const/4 v4, 0x0

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    :cond_1a
    iput v8, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->swapMove:I

    :cond_1b
    :goto_6
    return-void

    :cond_1c
    :goto_7
    if-nez v3, :cond_1e

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->back:Ljava/lang/Runnable;

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->back:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_1d
    return-void

    :cond_1e
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    if-ne v0, v5, :cond_20

    const-string v0, "use"

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->targetAction:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->targetItem:I

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->singleMoveItem(I)Z

    move-result v0

    if-eqz v0, :cond_1f

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    iput v6, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->page:I

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->move:I

    return-void

    :cond_1f
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->targetAction:Ljava/lang/String;

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->targetItem:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    return-void

    :cond_20
    iput v7, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->action:I

    return-void
.end method

.method private static barFrames(IIZI)[I
    .locals 10

    .line 156
    const/4 v0, 0x6

    const/16 v1, 0x8

    if-eqz p2, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    new-array v3, v2, [I

    if-lez p1, :cond_8

    if-nez p2, :cond_1

    const/16 v4, 0x64

    if-lt p3, v4, :cond_1

    goto :goto_4

    :cond_1
    invoke-static {p1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 p3, 0x0

    invoke-static {p3, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    if-eqz p2, :cond_2

    if-ne p0, p1, :cond_2

    invoke-static {v3, v1}, Ljava/util/Arrays;->fill([II)V

    return-object v3

    .line 157
    :cond_2
    int-to-long v4, p1

    const-wide/16 v6, 0x4

    mul-long/2addr v4, v6

    if-eqz p2, :cond_3

    move p1, v0

    goto :goto_1

    :cond_3
    move p1, v1

    :goto_1
    int-to-long v8, p1

    div-long/2addr v4, v8

    int-to-long p0, p0

    mul-long/2addr p0, v6

    const-wide/16 v6, 0x0

    cmp-long v6, v4, v6

    if-gtz v6, :cond_4

    return-object v3

    :cond_4
    :goto_2
    cmp-long v6, p0, v4

    if-lez v6, :cond_5

    if-ge p3, v2, :cond_5

    add-int/lit8 v6, p3, 0x1

    aput v1, v3, p3

    sub-long/2addr p0, v4

    move p3, v6

    goto :goto_2

    :cond_5
    if-ge p3, v2, :cond_7

    if-eqz p2, :cond_6

    goto :goto_3

    :cond_6
    move v0, v1

    :goto_3
    int-to-long v0, v0

    mul-long/2addr p0, v0

    div-long/2addr p0, v4

    const-wide/16 v0, 0x8

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p0

    long-to-int p0, p0

    aput p0, v3, p3

    :cond_7
    return-object v3

    .line 156
    :cond_8
    :goto_4
    return-object v3
.end method

.method private barTile(II)Landroid/graphics/Bitmap;
    .locals 9

    .line 160
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->barTiles:[[Landroid/graphics/Bitmap;

    aget-object v0, v0, p2

    aget-object v0, v0, p1

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->BAR_TILES:[Ljava/lang/String;

    aget-object v0, v0, p1

    const/16 v1, 0x40

    new-array v2, v1, [I

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v1, :cond_5

    div-int/lit8 v5, v4, 0x2

    const/4 v6, 0x2

    mul-int/2addr v5, v6

    add-int/lit8 v7, v5, 0x2

    invoke-virtual {v0, v5, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    const/16 v7, 0x10

    invoke-static {v5, v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v5

    and-int/lit8 v7, v4, 0x1

    mul-int/lit8 v7, v7, 0x4

    ushr-int/2addr v5, v7

    and-int/lit8 v5, v5, 0xf

    sget-object v7, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->BAR_COLORS:[I

    aget v7, v7, v5

    const/4 v8, 0x1

    if-eqz p2, :cond_2

    if-ne v5, v8, :cond_2

    if-ne p2, v8, :cond_1

    const/16 v5, -0x2600

    goto :goto_1

    :cond_1
    const v5, -0xa6d7

    :goto_1
    move v7, v5

    goto :goto_2

    :cond_2
    if-eqz p2, :cond_4

    if-ne v5, v6, :cond_4

    if-ne p2, v8, :cond_3

    const v5, -0x1155f8

    goto :goto_1

    :cond_3
    const v5, -0x53cfc7

    goto :goto_1

    :cond_4
    :goto_2
    aput v7, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_5
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v1, 0x8

    invoke-static {v2, v1, v1, v0}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/graphics/Bitmap;->setDensity(I)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->barTiles:[[Landroid/graphics/Bitmap;

    aget-object p2, v1, p2

    aput-object v0, p2, p1

    return-object v0
.end method

.method private cancel()V
    .locals 6

    .line 195
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    const/4 v2, 0x6

    if-ne v0, v2, :cond_0

    goto :goto_1

    :cond_0
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    const/16 v3, 0x9

    const/4 v4, 0x3

    if-ne v0, v3, :cond_1

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    goto :goto_3

    :cond_1
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    const/16 v3, 0x8

    if-ne v0, v3, :cond_2

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    goto :goto_3

    :cond_2
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    const/4 v2, 0x4

    const/4 v3, -0x1

    if-ne v0, v2, :cond_3

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    iput v3, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->swapMove:I

    goto :goto_3

    :cond_3
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    const/4 v2, 0x1

    const/4 v5, 0x0

    if-ne v0, v4, :cond_4

    :goto_0
    iput v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    iput v5, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->action:I

    goto :goto_3

    :cond_4
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    const/4 v4, 0x2

    if-ne v0, v4, :cond_5

    goto :goto_0

    :cond_5
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    const/4 v2, 0x7

    if-ne v0, v2, :cond_6

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->targetAction:Ljava/lang/String;

    if-eqz v0, :cond_6

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->targetAction:Ljava/lang/String;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->back:Ljava/lang/Runnable;

    if-eqz v0, :cond_8

    goto :goto_2

    :cond_6
    iput v5, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    iput v3, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->switchFrom:I

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->switchSource:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    const-string v0, ""

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->message:Ljava/lang/String;

    goto :goto_3

    :cond_7
    :goto_1
    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->targetAction:Ljava/lang/String;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->back:Ljava/lang/Runnable;

    if-eqz v0, :cond_8

    :goto_2
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->back:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_8
    :goto_3
    return-void
.end method

.method private clipped(Ljava/lang/String;II)Ljava/lang/String;
    .locals 2

    .line 98
    if-nez p1, :cond_0

    const-string p1, ""

    return-object p1

    :cond_0
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->art:Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;

    invoke-virtual {v0, p1, p3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->width(Ljava/lang/String;I)I

    move-result v0

    if-le v0, p2, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_1
    return-object p1
.end method

.method private current()Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;
    .locals 2

    .line 88
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->selected:I

    if-ltz v0, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->selected:I

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->party:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->party:Ljava/util/List;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->selected:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method private drawArrow(Landroid/graphics/Canvas;II)V
    .locals 5

    .line 127
    :try_start_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->art:Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;

    const v1, -0xc6cfbf

    const v2, -0x3a252b

    const/16 v3, 0xef

    const/4 v4, 0x7

    invoke-virtual {v0, v3, v4, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->glyph(IIII)Landroid/graphics/Bitmap;

    move-result-object v0

    int-to-float p2, p2

    add-int/lit8 p3, p3, -0x3

    int-to-float p3, p3

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, p2, p3, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    :goto_0
    return-void
.end method

.method private drawBar(Landroid/graphics/Canvas;IIZIII)V
    .locals 6

    .line 163
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p4, :cond_2

    if-lez p2, :cond_2

    if-gtz p3, :cond_0

    goto :goto_0

    :cond_0
    div-int/lit8 v2, p3, 0x5

    if-gt p2, v2, :cond_1

    const/4 v2, 0x2

    goto :goto_1

    :cond_1
    div-int/lit8 v2, p3, 0x2

    if-gt p2, v2, :cond_2

    move v2, v0

    goto :goto_1

    :cond_2
    :goto_0
    move v2, v1

    :goto_1
    if-eqz p4, :cond_3

    const/16 v3, 0x9

    goto :goto_2

    :cond_3
    const/16 v3, 0x15

    :goto_2
    if-eqz p4, :cond_4

    move v4, v1

    goto :goto_3

    :cond_4
    const/16 v4, 0xc

    :goto_3
    if-eqz p4, :cond_5

    const/16 v5, 0xb

    goto :goto_4

    :cond_5
    const/16 v5, 0x17

    :goto_4
    invoke-static {p2, p3, p4, p5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->barFrames(IIZI)[I

    move-result-object p2

    invoke-direct {p0, v3, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->barTile(II)Landroid/graphics/Bitmap;

    move-result-object p3

    int-to-float p4, p6

    int-to-float p5, p7

    iget-object p7, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p3, p4, p5, p7}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    add-int/2addr v3, v0

    invoke-direct {p0, v3, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->barTile(II)Landroid/graphics/Bitmap;

    move-result-object p3

    add-int/lit8 p4, p6, 0x8

    int-to-float p4, p4

    iget-object p7, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p3, p4, p5, p7}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    :goto_5
    array-length p3, p2

    if-ge v1, p3, :cond_6

    aget p3, p2, v1

    add-int/2addr p3, v4

    invoke-direct {p0, p3, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->barTile(II)Landroid/graphics/Bitmap;

    move-result-object p3

    add-int/lit8 p4, p6, 0x10

    mul-int/lit8 p7, v1, 0x8

    add-int/2addr p4, p7

    int-to-float p4, p4

    iget-object p7, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p3, p4, p5, p7}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_6
    invoke-direct {p0, v5, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->barTile(II)Landroid/graphics/Bitmap;

    move-result-object p3

    add-int/lit8 p6, p6, 0x10

    array-length p2, p2

    mul-int/lit8 p2, p2, 0x8

    add-int/2addr p6, p2

    int-to-float p2, p6

    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p3, p2, p5, p4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 164
    return-void
.end method

.method private drawEgg(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)V
    .locals 18

    .line 174
    move-object/from16 v6, p0

    move-object/from16 v15, p1

    move-object/from16 v5, p2

    const/16 v0, 0xaf

    const/16 v1, 0x2a

    const-string v2, "egg.png"

    invoke-direct {v6, v15, v2, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->picture(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ball-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x1f

    iget v2, v5, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ball:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v4, 0x1

    invoke-static {v4, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".png"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x84

    const/16 v2, 0x1e

    invoke-direct {v6, v15, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->picture(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    iget-object v7, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->art:Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;

    const/16 v13, -0x501

    const v14, -0xc6cfbf

    const-string v9, "Egg"

    const/16 v10, 0x3a

    const/16 v11, 0x30

    const/4 v12, 0x1

    move-object/from16 v8, p1

    invoke-virtual/range {v7 .. v14}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIII)V

    invoke-direct {v6, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->secure(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)[B

    move-result-object v7

    const/16 v8, 0xff

    if-nez v7, :cond_0

    move v0, v8

    goto :goto_0

    :cond_0
    const/16 v0, 0x9

    aget-byte v0, v7, v0

    and-int/2addr v0, v8

    :goto_0
    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->metadata:Lorg/json/JSONObject;

    const-string v2, "eggStates"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    iget-object v2, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->metadata:Lorg/json/JSONObject;

    const-string v3, "eggOrigins"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v9

    const/4 v12, 0x5

    const/4 v13, 0x0

    if-gt v0, v12, :cond_1

    const/4 v0, 0x3

    goto :goto_1

    :cond_1
    const/16 v2, 0xa

    if-gt v0, v2, :cond_2

    const/4 v0, 0x2

    goto :goto_1

    :cond_2
    const/16 v2, 0x28

    if-gt v0, v2, :cond_3

    move v0, v4

    goto :goto_1

    :cond_3
    move v0, v13

    :goto_1
    const-string v14, ""

    if-nez v1, :cond_4

    move-object v2, v14

    goto :goto_2

    :cond_4
    invoke-virtual {v1, v0}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v0

    move-object v2, v0

    :goto_2
    const/16 v16, 0x52

    const/16 v17, 0x1

    const/16 v3, 0xe

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v10, v4

    move/from16 v4, v16

    move-object v11, v5

    move/from16 v5, v17

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 175
    if-nez v7, :cond_5

    iget v0, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->metLocation:I

    goto :goto_3

    :cond_5
    const/16 v0, 0x25

    aget-byte v0, v7, v0

    and-int/2addr v0, v8

    :goto_3
    if-nez v7, :cond_6

    move v1, v13

    goto :goto_4

    :cond_6
    const/16 v1, 0x26

    aget-byte v1, v7, v1

    and-int/2addr v1, v8

    const/16 v2, 0x27

    aget-byte v2, v7, v2

    and-int/2addr v2, v8

    shl-int/lit8 v2, v2, 0x8

    or-int/2addr v1, v2

    ushr-int/lit8 v1, v1, 0x7

    and-int/lit8 v1, v1, 0xf

    :goto_4
    if-ne v0, v8, :cond_7

    move v4, v10

    goto :goto_6

    :cond_7
    iget-boolean v2, v11, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->nativeOwnTrainer:Z

    if-eqz v2, :cond_b

    if-lt v1, v10, :cond_b

    if-le v1, v12, :cond_8

    goto :goto_5

    :cond_8
    const/16 v1, 0x7f

    if-ne v0, v1, :cond_9

    const/4 v4, 0x3

    goto :goto_6

    :cond_9
    const/16 v1, 0x53

    if-ne v0, v1, :cond_a

    const/4 v4, 0x4

    goto :goto_6

    :cond_a
    move v4, v13

    goto :goto_6

    :cond_b
    :goto_5
    const/4 v4, 0x2

    .line 176
    :goto_6
    if-nez v9, :cond_c

    move-object v2, v14

    goto :goto_7

    :cond_c
    invoke-virtual {v9, v4}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v0

    move-object v2, v0

    :goto_7
    const/16 v4, 0x81

    const/4 v5, 0x1

    const/4 v3, 0x6

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 177
    return-void
.end method

.method private drawInfo(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)V
    .locals 16

    .line 137
    move-object/from16 v6, p0

    move-object/from16 v15, p1

    move-object/from16 v5, p2

    invoke-direct {v6, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->species(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)Lorg/json/JSONObject;

    move-result-object v0

    iget-object v7, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->art:Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v2, "number"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "%03d"

    invoke-static {v1, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    const/16 v13, -0x501

    const v14, -0xc6cfbf

    const/16 v10, 0x3a

    const/16 v11, 0x1d

    const/4 v12, 0x1

    move-object/from16 v8, p1

    invoke-virtual/range {v7 .. v14}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIII)V

    iget-object v7, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->art:Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;

    invoke-direct {v6, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->speciesName(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)Ljava/lang/String;

    move-result-object v9

    const/16 v11, 0x2e

    invoke-virtual/range {v7 .. v14}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIII)V

    iget v1, v5, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->type1:I

    if-ltz v1, :cond_0

    iget v1, v5, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->type1:I

    goto :goto_0

    :cond_0
    const-string v1, "type1"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    :goto_0
    iget v2, v5, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->type2:I

    if-ltz v2, :cond_1

    iget v0, v5, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->type2:I

    goto :goto_1

    :cond_1
    const-string v2, "type2"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    :goto_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "types/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ".png"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v7, 0x3a

    const/16 v8, 0x40

    invoke-direct {v6, v15, v2, v7, v8}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->picture(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    if-eq v0, v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x5e

    invoke-direct {v6, v15, v0, v1, v8}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->picture(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    :cond_2
    iget-object v7, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->art:Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;

    iget-object v0, v5, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ot:Ljava/lang/String;

    const-string v4, ""

    if-nez v0, :cond_3

    move-object v9, v4

    goto :goto_2

    :cond_3
    iget-object v0, v5, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ot:Ljava/lang/String;

    move-object v9, v0

    :goto_2
    const/16 v13, -0x501

    const v14, -0xc6cfbf

    const/16 v10, 0x3a

    const/16 v11, 0x51

    const/4 v12, 0x1

    move-object/from16 v8, p1

    invoke-virtual/range {v7 .. v14}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIII)V

    iget-object v7, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->art:Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget v1, v5, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->trainerId:I

    const v2, 0xffff

    and-int/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%05d"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    const/16 v11, 0x61

    invoke-virtual/range {v7 .. v14}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIII)V

    iget v0, v5, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->heldItem:I

    if-lez v0, :cond_4

    iget-object v0, v5, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->held:Ljava/lang/String;

    goto :goto_3

    :cond_4
    const-string v0, "None"

    :goto_3
    move-object v2, v0

    const/16 v7, 0x6f

    const/4 v8, 0x1

    const/16 v3, 0x8b

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v9, v4

    move v4, v7

    move-object v7, v5

    move v5, v8

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 138
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->metPlace:Ljava/lang/String;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_7

    :cond_5
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->metadata:Lorg/json/JSONObject;

    const-string v1, "regions"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_6

    iget v1, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->metLocation:I

    invoke-virtual {v0, v1, v9}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_4

    :cond_6
    move-object v4, v9

    :goto_4
    move-object v0, v4

    .line 139
    :cond_7
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {v6, v7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->nature(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " nature"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v6, v7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->secure(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)[B

    move-result-object v2

    const/16 v3, 0xff

    if-nez v2, :cond_8

    const/4 v2, 0x0

    goto :goto_5

    :cond_8
    const/16 v4, 0x26

    aget-byte v4, v2, v4

    and-int/2addr v4, v3

    const/16 v5, 0x27

    aget-byte v2, v2, v5

    and-int/2addr v2, v3

    shl-int/lit8 v2, v2, 0x8

    or-int/2addr v2, v4

    ushr-int/lit8 v2, v2, 0x7

    and-int/lit8 v2, v2, 0xf

    .line 140
    :goto_5
    iget-boolean v4, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->nativeOwnTrainer:Z

    const/4 v5, 0x1

    const/16 v8, 0xd4

    const-string v10, "."

    if-eqz v4, :cond_c

    iget v2, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->metLevel:I

    if-nez v2, :cond_a

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",\nhatched "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->metLocation:I

    if-le v1, v8, :cond_9

    const-string v4, "somewhere "

    goto :goto_6

    :cond_9
    move-object v4, v9

    :goto_6
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "at Lv5."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    goto :goto_8

    :cond_a
    iget v2, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->metLocation:I

    if-le v2, v8, :cond_b

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",\nmet somewhere at Lv"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->metLevel:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    goto :goto_7

    :cond_b
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", met at Lv"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->metLevel:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ",\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    :goto_7
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    :goto_8
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_a

    .line 141
    :cond_c
    iget v4, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->metLocation:I

    if-ne v4, v3, :cond_d

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", obtained in a fateful\nencounter at Lv"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->metLevel:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_a

    .line 142
    :cond_d
    iget v3, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->metLocation:I

    const/16 v4, 0xfe

    if-eq v3, v4, :cond_f

    if-lt v2, v5, :cond_f

    const/4 v3, 0x5

    if-gt v2, v3, :cond_f

    iget v2, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->metLocation:I

    if-le v2, v8, :cond_e

    goto :goto_9

    .line 143
    :cond_e
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ". Apparently met\nat Lv"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->metLevel:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_a

    .line 142
    :cond_f
    :goto_9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",\nobtained in a trade."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 144
    :goto_a
    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->art:Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;

    const/16 v2, 0xe4

    invoke-virtual {v1, v0, v2, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->wrap(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x81

    const/4 v5, 0x1

    const/4 v3, 0x6

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 145
    return-void
.end method

.method private drawMoveDetail(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)V
    .locals 16

    .line 169
    move-object/from16 v6, p0

    move-object/from16 v1, p1

    move-object/from16 v0, p2

    iget v2, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->move:I

    const/4 v3, 0x4

    if-lt v2, v3, :cond_0

    return-void

    :cond_0
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    iget v2, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->move:I

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    array-length v4, v4

    if-ge v2, v4, :cond_1

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    iget v2, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->move:I

    aget v0, v0, v2

    goto :goto_0

    :cond_1
    move v0, v3

    :goto_0
    invoke-direct {v6, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->move(I)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_9

    if-nez v0, :cond_2

    goto/16 :goto_6

    .line 170
    :cond_2
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->page:I

    const/4 v4, 0x2

    const/16 v5, 0xbf

    const/16 v15, 0xe4

    const/4 v14, 0x1

    if-ne v0, v4, :cond_5

    iget-object v7, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->art:Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;

    const-string v0, "power"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    const-string v4, "---"

    if-nez v3, :cond_3

    move-object v9, v4

    goto :goto_1

    :cond_3
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    move-object v9, v0

    :goto_1
    const/16 v13, -0x501

    const v0, -0xc6cfbf

    const/16 v10, 0xda

    const/16 v11, 0x44

    const/4 v12, 0x1

    move-object/from16 v8, p1

    move v3, v14

    move v14, v0

    invoke-virtual/range {v7 .. v14}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->right(Landroid/graphics/Canvas;Ljava/lang/String;IIIII)V

    iget-object v7, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->art:Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;

    const-string v0, "accuracy"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v8

    if-nez v8, :cond_4

    move-object v9, v4

    goto :goto_2

    :cond_4
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    move-object v9, v0

    :goto_2
    const/16 v13, -0x501

    const v14, -0xc6cfbf

    const/16 v10, 0xda

    const/16 v11, 0x5a

    const/4 v12, 0x1

    move-object/from16 v8, p1

    invoke-virtual/range {v7 .. v14}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->right(Landroid/graphics/Canvas;Ljava/lang/String;IIIII)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "category-"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "category"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ".png"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v4, 0x71

    invoke-direct {v6, v1, v0, v5, v4}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->picture(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->art:Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;

    const-string v4, "description"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, v15, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->wrap(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v2

    goto :goto_5

    :cond_5
    move v0, v14

    const-string v4, "appeal"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    const-string v7, "jam"

    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v7

    :goto_3
    const/4 v8, 0x5

    if-ge v3, v8, :cond_8

    const-string v8, "heart-empty.png"

    if-ge v3, v4, :cond_6

    const-string v9, "appeal-heart.png"

    goto :goto_4

    :cond_6
    move-object v9, v8

    :goto_4
    mul-int/lit8 v10, v3, 0x8

    add-int/2addr v10, v5

    const/16 v11, 0x50

    invoke-direct {v6, v1, v9, v10, v11}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->picture(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    if-ge v3, v7, :cond_7

    const-string v8, "jam-heart.png"

    :cond_7
    const/16 v9, 0x68

    invoke-direct {v6, v1, v8, v10, v9}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->picture(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_8
    iget-object v3, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->art:Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;

    const-string v4, "contestDescription"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2, v15, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->wrap(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v2

    :goto_5
    const/16 v4, 0x83

    const/4 v5, 0x1

    const/4 v3, 0x6

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 171
    return-void

    .line 169
    :cond_9
    :goto_6
    return-void
.end method

.method private drawMoves(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)V
    .locals 16

    .line 166
    move-object/from16 v6, p0

    move-object/from16 v15, p1

    move-object/from16 v14, p2

    const/4 v13, 0x0

    move v12, v13

    :goto_0
    const/4 v7, 0x4

    if-ge v12, v7, :cond_7

    iget-object v0, v14, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    if-eqz v0, :cond_0

    iget-object v0, v14, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    array-length v0, v0

    if-ge v12, v0, :cond_0

    iget-object v0, v14, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    aget v0, v0, v12

    move v7, v0

    goto :goto_1

    :cond_0
    move v7, v13

    :goto_1
    invoke-direct {v6, v7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->move(I)Lorg/json/JSONObject;

    move-result-object v8

    if-eqz v8, :cond_2

    if-nez v7, :cond_1

    goto :goto_2

    :cond_1
    const-string v0, "name"

    invoke-virtual {v8, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    :cond_2
    :goto_2
    const-string v0, "-"

    :goto_3
    move-object v2, v0

    mul-int/lit8 v9, v12, 0x14

    add-int/lit8 v10, v9, 0x14

    const/4 v5, 0x1

    const/16 v3, 0x8

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v4, v10

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    if-lez v7, :cond_6

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->page:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_3

    const-string v0, "contest"

    invoke-virtual {v8, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 v0, v0, 0x13

    goto :goto_4

    :cond_3
    const-string v0, "type"

    invoke-virtual {v8, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    :goto_4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "types/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".png"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x53

    invoke-direct {v6, v15, v0, v1, v10}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->picture(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    iget-object v0, v14, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->pp:[I

    if-eqz v0, :cond_4

    iget-object v0, v14, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->pp:[I

    array-length v0, v0

    if-ge v12, v0, :cond_4

    iget-object v0, v14, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->pp:[I

    aget v0, v0, v12

    goto :goto_5

    :cond_4
    move v0, v13

    :goto_5
    iget-object v1, v14, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxPp:[I

    if-eqz v1, :cond_5

    iget-object v1, v14, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxPp:[I

    array-length v1, v1

    if-ge v12, v1, :cond_5

    iget-object v1, v14, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxPp:[I

    aget v1, v1, v12

    goto :goto_6

    :cond_5
    const-string v1, "pp"

    invoke-virtual {v8, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    :goto_6
    const-string v2, "pp-label.png"

    const/16 v3, 0x7c

    invoke-direct {v6, v15, v2, v3, v10}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->picture(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    iget-object v7, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->art:Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    add-int/lit8 v11, v9, 0x15

    const/16 v1, -0x501

    const v2, -0xf75564

    const/16 v10, 0x88

    const/4 v3, 0x1

    move-object/from16 v8, p1

    move-object v9, v0

    move v0, v12

    move v12, v3

    move v5, v13

    move v13, v1

    move v14, v2

    invoke-virtual/range {v7 .. v14}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIII)V

    goto :goto_7

    :cond_6
    move v0, v12

    move v5, v13

    :goto_7
    add-int/lit8 v12, v0, 0x1

    move-object/from16 v14, p2

    move v13, v5

    goto/16 :goto_0

    .line 167
    :cond_7
    move v5, v13

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    const/16 v8, 0x8

    if-eq v0, v7, :cond_8

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    if-ne v0, v8, :cond_b

    :cond_8
    const/16 v4, 0x64

    const/4 v9, 0x1

    const-string v2, "Cancel"

    const/16 v3, 0x8

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v10, v5

    move v5, v9

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->move:I

    if-ge v0, v7, :cond_9

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->move:I

    mul-int/lit8 v0, v0, 0x14

    add-int/lit8 v0, v0, 0x14

    const-string v1, "move-cursor.png"

    invoke-direct {v6, v15, v1, v10, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->picture(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    :cond_9
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    if-ne v0, v8, :cond_a

    const/16 v4, 0x85

    const/4 v5, 0x1

    const-string v2, "Restore which move\'s PP?"

    const/4 v3, 0x6

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    goto :goto_8

    :cond_a
    invoke-direct/range {p0 .. p2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->drawMoveDetail(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)V

    .line 168
    :cond_b
    :goto_8
    return-void
.end method

.method private drawParty(Landroid/graphics/Canvas;)V
    .locals 19

    .line 103
    move-object/from16 v7, p0

    move-object/from16 v6, p1

    const-string v0, "list-background.png"

    const/4 v5, 0x0

    invoke-direct {v7, v6, v0, v5, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->picture(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 104
    move v4, v5

    :goto_0
    const-string v3, "ball-selected.png"

    const/4 v0, 0x6

    const/4 v1, 0x1

    if-ge v4, v0, :cond_15

    invoke-direct {v7, v4}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->slotX(I)I

    move-result v0

    invoke-direct {v7, v4}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->slotY(I)I

    move-result v15

    iget-object v8, v7, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->party:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    if-lt v4, v8, :cond_0

    const-string v1, "panel-empty.png"

    invoke-direct {v7, v6, v1, v0, v15}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->picture(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    move v15, v4

    move-object v11, v6

    goto/16 :goto_e

    :cond_0
    iget-object v8, v7, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->party:Ljava/util/List;

    invoke-interface {v8, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    move-object v14, v8

    check-cast v14, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    iget v8, v7, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->selected:I

    if-ne v4, v8, :cond_1

    move v8, v1

    goto :goto_1

    :cond_1
    move v8, v5

    .line 105
    :goto_1
    iget-boolean v9, v14, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    if-eqz v9, :cond_3

    if-eqz v8, :cond_2

    const-string v9, "panel-egg-selected.png"

    goto :goto_2

    :cond_2
    const-string v9, "panel-egg.png"

    goto :goto_2

    :cond_3
    iget v9, v14, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    if-nez v9, :cond_5

    if-eqz v8, :cond_4

    const-string v9, "panel-fainted-selected.png"

    goto :goto_2

    :cond_4
    const-string v9, "panel-fainted.png"

    goto :goto_2

    :cond_5
    if-eqz v8, :cond_6

    const-string v9, "panel-selected.png"

    goto :goto_2

    :cond_6
    const-string v9, "panel-idle.png"

    :goto_2
    invoke-direct {v7, v6, v9, v0, v15}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->picture(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 106
    if-eqz v8, :cond_7

    goto :goto_3

    :cond_7
    const-string v3, "ball-idle.png"

    :goto_3
    add-int/lit8 v12, v15, 0x2

    invoke-direct {v7, v6, v3, v0, v12}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->picture(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 107
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->getContext()Landroid/content/Context;

    move-result-object v3

    iget v9, v14, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    const-wide/16 v16, 0x118

    div-long v10, v10, v16

    long-to-int v10, v10

    and-int/2addr v10, v1

    iget-boolean v11, v14, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    invoke-static {v3, v9, v10, v11}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->icon(Landroid/content/Context;IIZ)Landroid/graphics/Bitmap;

    move-result-object v3

    if-eqz v3, :cond_a

    if-eqz v8, :cond_8

    move v9, v5

    goto :goto_4

    :cond_8
    const/4 v9, -0x4

    :goto_4
    add-int/2addr v9, v0

    int-to-float v9, v9

    if-eqz v8, :cond_9

    const/4 v8, -0x1

    goto :goto_5

    :cond_9
    const/4 v8, -0x2

    :goto_5
    add-int/2addr v8, v15

    int-to-float v8, v8

    iget-object v10, v7, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->paint:Landroid/graphics/Paint;

    invoke-virtual {v6, v3, v9, v8, v10}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 108
    :cond_a
    invoke-direct {v7, v14}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->name(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)Ljava/lang/String;

    move-result-object v3

    const/16 v8, 0x42

    invoke-direct {v7, v3, v8, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->clipped(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v3

    add-int/lit8 v8, v0, 0x21

    invoke-direct {v7, v6, v3, v8, v12}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->partyText(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 109
    iget-boolean v3, v14, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    if-nez v3, :cond_12

    iget v3, v14, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->gender:I

    if-nez v3, :cond_b

    const-string v3, "\u2642"

    :goto_6
    move-object v10, v3

    goto :goto_7

    :cond_b
    iget v3, v14, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->gender:I

    const/16 v8, 0xfe

    if-ne v3, v8, :cond_c

    const-string v3, "\u2640"

    goto :goto_6

    :cond_c
    const-string v3, ""

    goto :goto_6

    :goto_7
    iget-object v8, v7, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->art:Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;

    add-int/lit8 v11, v0, 0x64

    iget v3, v14, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->gender:I

    if-nez v3, :cond_d

    const v3, -0xe74d01

    goto :goto_8

    :cond_d
    const v3, -0x8ebf

    :goto_8
    const v16, -0x8c8e8d

    const/4 v13, 0x0

    move-object/from16 v9, p1

    move-object v2, v14

    move v14, v3

    move/from16 v18, v15

    move/from16 v15, v16

    invoke-virtual/range {v8 .. v15}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIII)V

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    add-int/lit8 v8, v0, 0xb

    add-int/lit8 v15, v18, 0x19

    invoke-direct {v7, v6, v3, v8, v15}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->partyText(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 110
    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget v8, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    iget v9, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array {v8, v9}, [Ljava/lang/Object;

    move-result-object v8

    const-string v9, "%3d/%3d"

    invoke-static {v3, v9, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    add-int/lit8 v8, v0, 0x32

    add-int/lit8 v15, v18, 0x17

    invoke-direct {v7, v6, v3, v8, v15}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->partyText(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 111
    iget v3, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    if-lez v3, :cond_f

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    if-lez v3, :cond_e

    goto :goto_9

    :cond_e
    move v1, v5

    :goto_9
    iget v3, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    const/16 v8, 0x38

    mul-int/2addr v3, v8

    iget v9, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    div-int/2addr v3, v9

    invoke-static {v8, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v1

    move v8, v1

    goto :goto_a

    :cond_f
    move v8, v5

    :goto_a
    iget v1, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    mul-int/lit8 v1, v1, 0x4

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    if-gt v1, v3, :cond_10

    const v1, -0x3ac800

    const v3, -0x8ecf

    :goto_b
    move v9, v3

    move v3, v1

    goto :goto_c

    :cond_10
    iget v1, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    const/4 v3, 0x2

    mul-int/2addr v1, v3

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    if-gt v1, v3, :cond_11

    const v1, -0x3255f8

    const/16 v3, -0x1dc7

    goto :goto_b

    :cond_11
    const v1, -0xa52d7d

    const v3, -0x8c0554

    goto :goto_b

    :goto_c
    add-int/lit8 v10, v0, 0x30

    add-int/lit8 v11, v18, 0x12

    const/4 v12, 0x1

    move v13, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v14, v2

    move v2, v3

    move v3, v10

    move v15, v4

    move v4, v11

    move v11, v5

    move v5, v8

    move-object v11, v6

    move v6, v12

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->fill(Landroid/graphics/Canvas;IIIII)V

    add-int/lit8 v4, v18, 0x13

    const/4 v6, 0x2

    move v2, v9

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->fill(Landroid/graphics/Canvas;IIIII)V

    .line 112
    invoke-direct {v7, v14}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->status(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_13

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "status-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".png"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    add-int/lit8 v1, v13, 0x50

    add-int/lit8 v2, v18, 0x1b

    invoke-direct {v7, v11, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->picture(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    goto :goto_d

    .line 109
    :cond_12
    move v13, v0

    move-object v11, v6

    move/from16 v18, v15

    move v15, v4

    .line 114
    :cond_13
    :goto_d
    iget v0, v14, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->heldItem:I

    if-lez v0, :cond_14

    add-int/lit8 v0, v13, 0x1a

    add-int/lit8 v1, v18, 0x1d

    const-string v2, "held.png"

    invoke-direct {v7, v11, v2, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->picture(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 104
    :cond_14
    :goto_e
    add-int/lit8 v4, v15, 0x1

    move-object v6, v11

    const/4 v5, 0x0

    goto/16 :goto_0

    .line 116
    :cond_15
    move-object v11, v6

    const-string v2, "cancel-ball.png"

    const/16 v4, 0xb6

    const/16 v5, 0x84

    invoke-direct {v7, v11, v2, v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->picture(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    iget-object v8, v7, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->art:Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;

    const/16 v14, -0x501

    const v15, -0x8c8e8d

    const-string v10, "Cancel"

    const/16 v2, 0xcb

    const/16 v12, 0x8b

    const/4 v13, 0x0

    move-object/from16 v9, p1

    const/4 v4, 0x0

    move v11, v2

    invoke-virtual/range {v8 .. v15}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIII)V

    .line 117
    iget v2, v7, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    if-eq v2, v1, :cond_17

    iget v2, v7, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    const/4 v8, 0x2

    if-ne v2, v8, :cond_16

    goto :goto_f

    :cond_16
    move v9, v4

    goto :goto_10

    :cond_17
    const/4 v8, 0x2

    :goto_f
    move v9, v1

    .line 118
    :goto_10
    if-eqz v9, :cond_18

    const-string v1, "action-prompt.png"

    goto :goto_11

    :cond_18
    const-string v1, "prompt.png"

    :goto_11
    const/16 v2, 0x82

    invoke-direct {v7, v6, v1, v4, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->picture(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 119
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->party:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/4 v10, 0x5

    const/4 v2, 0x7

    if-eqz v1, :cond_19

    const-string v0, "Waiting for party data..."

    goto :goto_13

    :cond_19
    iget-boolean v1, v7, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->waiting:Z

    if-eqz v1, :cond_1a

    :goto_12
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->message:Ljava/lang/String;

    goto :goto_13

    :cond_1a
    iget v1, v7, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    const-string v11, "Choose a Pok\u00e9mon."

    if-ne v1, v0, :cond_1c

    :cond_1b
    move-object v0, v11

    goto :goto_13

    :cond_1c
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    if-ne v0, v10, :cond_1d

    const-string v0, "Move to where?"

    goto :goto_13

    :cond_1d
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    if-ne v0, v2, :cond_1e

    goto :goto_12

    :cond_1e
    if-eqz v9, :cond_1b

    const-string v0, "Do what with this Pok\u00e9mon?"

    .line 120
    :goto_13
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->art:Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;

    if-eqz v9, :cond_1f

    goto :goto_14

    :cond_1f
    const/16 v5, 0xaa

    :goto_14
    invoke-direct {v7, v0, v5, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->clipped(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v2

    const/16 v5, 0x89

    const/4 v11, 0x7

    const/4 v12, 0x6

    move-object v0, v1

    move-object/from16 v1, p1

    move-object v13, v3

    move v3, v12

    move v12, v4

    move v4, v5

    move v5, v11

    invoke-virtual/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 121
    if-eqz v9, :cond_21

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->actions()[Ljava/lang/String;

    move-result-object v9

    array-length v0, v9

    mul-int/lit8 v0, v0, 0x10

    add-int/lit8 v5, v0, 0x10

    rsub-int v11, v5, 0xa0

    const/16 v2, 0x90

    const/16 v4, 0x60

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v11

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->drawWindow(Landroid/graphics/Canvas;IIII)V

    :goto_15
    array-length v0, v9

    if-ge v12, v0, :cond_20

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->art:Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;

    aget-object v2, v9, v12

    add-int/lit8 v1, v11, 0x7

    mul-int/lit8 v3, v12, 0x10

    add-int v4, v1, v3

    const/4 v5, 0x7

    const/16 v3, 0xa0

    move-object/from16 v1, p1

    invoke-virtual/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    add-int/lit8 v12, v12, 0x1

    goto :goto_15

    :cond_20
    add-int/lit8 v11, v11, 0x9

    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->action:I

    mul-int/lit8 v0, v0, 0x10

    add-int/2addr v11, v0

    const/16 v0, 0x97

    invoke-direct {v7, v6, v0, v11}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->drawArrow(Landroid/graphics/Canvas;II)V

    .line 122
    :cond_21
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    if-ne v0, v10, :cond_22

    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->switchFrom:I

    if-ltz v0, :cond_22

    iget v0, v7, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->switchFrom:I

    invoke-direct {v7, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->slotX(I)I

    move-result v0

    iget v1, v7, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->switchFrom:I

    invoke-direct {v7, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->slotY(I)I

    move-result v1

    add-int/2addr v1, v8

    invoke-direct {v7, v6, v13, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->picture(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 123
    :cond_22
    return-void
.end method

.method private drawRibbons(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)V
    .locals 10

    .line 183
    invoke-direct {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->ribbons(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->ribbon:I

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v2, 0x0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->ribbon:I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    const/16 v3, 0x9

    if-ne v0, v3, :cond_1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->ribbon:I

    div-int/lit8 v0, v0, 0x5

    add-int/lit8 v0, v0, -0x3

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    mul-int/lit8 v0, v0, 0x5

    goto :goto_0

    :cond_1
    move v0, v2

    .line 184
    :goto_0
    move v4, v0

    :goto_1
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v5

    add-int/lit8 v6, v0, 0x14

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    if-ge v4, v5, :cond_2

    sub-int v5, v4, v0

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "ribbons/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-interface {p2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ".png"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    rem-int/lit8 v7, v5, 0x5

    mul-int/lit8 v7, v7, 0x20

    add-int/lit8 v7, v7, 0x6

    div-int/lit8 v5, v5, 0x5

    mul-int/lit8 v5, v5, 0x20

    add-int/lit8 v5, v5, 0x12

    invoke-direct {p0, p1, v6, v7, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->picture(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 185
    :cond_2
    iget v4, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    if-ne v4, v3, :cond_4

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->ribbon:I

    sub-int/2addr v3, v0

    rem-int/lit8 v0, v3, 0x5

    mul-int/lit8 v0, v0, 0x20

    add-int/lit8 v0, v0, 0x6

    div-int/lit8 v3, v3, 0x5

    mul-int/lit8 v3, v3, 0x20

    add-int/lit8 v3, v3, 0x12

    const-string v4, "ribbon-cursor.png"

    invoke-direct {p0, p1, v4, v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->picture(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    const-string v0, "summary-ribbon-detail.png"

    invoke-direct {p0, p1, v0, v2, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->picture(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->metadata:Lorg/json/JSONObject;

    const-string v2, "ribbons"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-nez v0, :cond_3

    const/4 p2, 0x0

    goto :goto_2

    :cond_3
    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->ribbon:I

    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-virtual {v0, p2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p2

    :goto_2
    if-eqz p2, :cond_4

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->art:Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;

    const-string v0, "name"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v3, 0x96

    invoke-direct {p0, v0, v3, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->clipped(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v4

    const/16 v8, -0x501

    const v9, -0xc6cfbf

    const/16 v5, 0xe

    const/16 v6, 0x73

    const/4 v7, 0x1

    move-object v3, p1

    invoke-virtual/range {v2 .. v9}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIII)V

    const-string v0, "description"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v5, 0x81

    const/4 v6, 0x1

    const/4 v4, 0x6

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 186
    :cond_4
    return-void
.end method

.method private drawStats(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)V
    .locals 19

    .line 147
    move-object/from16 v8, p0

    move-object/from16 v9, p2

    iget v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->attack:I

    iget v1, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->defense:I

    iget v2, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->spAttack:I

    iget v3, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->spDefense:I

    iget v4, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->speed:I

    filled-new-array {v0, v1, v2, v3, v4}, [I

    move-result-object v0

    const/4 v10, 0x0

    move v1, v10

    :goto_0
    const/4 v2, 0x5

    if-ge v1, v2, :cond_0

    iget-object v11, v8, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->art:Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;

    aget v2, v0, v1

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v13

    mul-int/lit8 v2, v1, 0x11

    add-int/lit8 v15, v2, 0x1e

    const/16 v17, -0x501

    const v18, -0xc6cfbf

    const/16 v14, 0x52

    const/16 v16, 0x1

    move-object/from16 v12, p1

    invoke-virtual/range {v11 .. v18}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->right(Landroid/graphics/Canvas;Ljava/lang/String;IIIII)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 148
    :cond_0
    iget v2, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    iget v3, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    iget v5, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    const/16 v6, 0xac

    const/16 v7, 0x12

    const/4 v4, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->drawBar(Landroid/graphics/Canvas;IIZIII)V

    .line 149
    iget v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experience:I

    iget v1, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experienceAtLevel:I

    sub-int/2addr v0, v1

    invoke-static {v10, v0}, Ljava/lang/Math;->max(II)I

    move-result v2

    iget v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experienceNextLevel:I

    iget v1, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experienceAtLevel:I

    sub-int/2addr v0, v1

    invoke-static {v10, v0}, Ljava/lang/Math;->max(II)I

    move-result v3

    iget v5, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    const/16 v6, 0x9c

    const/16 v7, 0x6f

    const/4 v4, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->drawBar(Landroid/graphics/Canvas;IIZIII)V

    .line 150
    iget-object v11, v8, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->art:Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;

    iget v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v13

    const v17, -0xc6cfbf

    const v18, -0x3a252b

    const/16 v14, 0xbf

    const/16 v15, 0x17

    const/16 v16, 0x1

    move-object/from16 v12, p1

    invoke-virtual/range {v11 .. v18}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->right(Landroid/graphics/Canvas;Ljava/lang/String;IIIII)V

    const/16 v4, 0x17

    const/4 v5, 0x1

    const-string v2, "/"

    const/16 v3, 0xbf

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    iget v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0xc8

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 151
    const/16 v0, 0x60

    const/16 v1, 0x74

    const-string v2, "experience-labels.png"

    move-object/from16 v3, p1

    invoke-direct {v8, v3, v2, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->picture(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    iget-object v11, v8, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->art:Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;

    iget v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experience:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v13

    const/16 v14, 0xec

    const/16 v15, 0x76

    invoke-virtual/range {v11 .. v18}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->right(Landroid/graphics/Canvas;Ljava/lang/String;IIIII)V

    iget-object v11, v8, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->art:Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;

    iget v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experienceNextLevel:I

    iget v1, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experience:I

    sub-int/2addr v0, v1

    invoke-static {v10, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v13

    const/16 v15, 0x82

    invoke-virtual/range {v11 .. v18}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->right(Landroid/graphics/Canvas;Ljava/lang/String;IIIII)V

    .line 152
    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->abilityName:Ljava/lang/String;

    iget-object v1, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->abilityDescription:Ljava/lang/String;

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->metadata:Lorg/json/JSONObject;

    const-string v4, "abilities"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    if-eqz v2, :cond_1

    iget v4, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ability:I

    if-ltz v4, :cond_1

    iget v4, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ability:I

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_1

    iget v4, v9, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ability:I

    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_1

    const-string v4, "name"

    invoke-virtual {v2, v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v4, "description"

    invoke-virtual {v2, v4, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 153
    :cond_1
    iget-object v11, v8, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->art:Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;

    if-nez v0, :cond_2

    const-string v0, ""

    :cond_2
    move-object v13, v0

    const v17, -0xc6cfbf

    const v18, -0xce1d43

    const/16 v14, 0xf

    const/16 v15, 0x85

    const/16 v16, 0x1

    move-object/from16 v12, p1

    invoke-virtual/range {v11 .. v18}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIII)V

    const/16 v0, 0xe4

    const/4 v2, 0x1

    invoke-direct {v8, v1, v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->clipped(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x91

    const/4 v5, 0x1

    const/4 v6, 0x6

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v6

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    .line 154
    return-void
.end method

.method private drawSummary(Landroid/graphics/Canvas;)V
    .locals 10

    .line 131
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->current()Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    move-result-object v0

    const-string v1, "summary-pattern.png"

    const/4 v2, 0x0

    invoke-direct {p0, p1, v1, v2, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->picture(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    const/4 v3, 0x3

    const-string v4, ".png"

    const/4 v5, 0x4

    if-eqz v1, :cond_1

    const-string v1, "summary-egg.png"

    goto :goto_0

    :cond_1
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    const/16 v6, 0x9

    if-ne v1, v6, :cond_2

    const-string v1, "summary-ribbon-detail.png"

    goto :goto_0

    :cond_2
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    if-ne v1, v5, :cond_4

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->page:I

    if-ne v1, v3, :cond_3

    const-string v1, "detail-contest.png"

    goto :goto_0

    :cond_3
    const-string v1, "detail-battle.png"

    goto :goto_0

    :cond_4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "summary-"

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->page:I

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-direct {p0, p1, v1, v2, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->picture(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    invoke-direct {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->header(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)V

    .line 132
    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    if-eqz v1, :cond_5

    invoke-direct {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->drawEgg(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)V

    return-void

    .line 133
    :cond_5
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    if-eq v1, v5, :cond_7

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    const/16 v5, 0x8

    if-ne v1, v5, :cond_6

    goto :goto_1

    :cond_6
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->sprite:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_8

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->sprite:Landroid/graphics/Bitmap;

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->portrait(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v1

    new-instance v5, Landroid/graphics/Rect;

    const/16 v6, 0xef

    const/16 v7, 0x6a

    const/16 v8, 0xaf

    const/16 v9, 0x2a

    invoke-direct {v5, v8, v9, v6, v7}, Landroid/graphics/Rect;-><init>(IIII)V

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->paint:Landroid/graphics/Paint;

    const/4 v7, 0x0

    invoke-virtual {p1, v1, v7, v5, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    goto :goto_2

    :cond_7
    :goto_1
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->getContext()Landroid/content/Context;

    move-result-object v1

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    invoke-static {v1, v5, v2, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->icon(Landroid/content/Context;IIZ)Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_8

    const/high16 v5, 0x41c00000    # 24.0f

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->paint:Landroid/graphics/Paint;

    const/high16 v7, 0x43400000    # 192.0f

    invoke-virtual {p1, v1, v7, v5, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 134
    :cond_8
    :goto_2
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->page:I

    const/4 v5, 0x1

    if-gt v1, v5, :cond_9

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "ball-"

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v6, 0x1f

    iget v7, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ball:I

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-static {v2, v6}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x84

    const/16 v4, 0x1e

    invoke-direct {p0, p1, v1, v2, v4}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->picture(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 135
    :cond_9
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->page:I

    if-nez v1, :cond_a

    invoke-direct {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->drawInfo(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)V

    goto :goto_4

    :cond_a
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->page:I

    if-ne v1, v5, :cond_b

    invoke-direct {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->drawStats(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)V

    goto :goto_4

    :cond_b
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->page:I

    const/4 v2, 0x2

    if-eq v1, v2, :cond_d

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->page:I

    if-ne v1, v3, :cond_c

    goto :goto_3

    :cond_c
    invoke-direct {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->drawRibbons(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)V

    goto :goto_4

    :cond_d
    :goto_3
    invoke-direct {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->drawMoves(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)V

    .line 136
    :goto_4
    return-void
.end method

.method private drawWindow(Landroid/graphics/Canvas;IIII)V
    .locals 16

    .line 126
    move-object/from16 v1, p0

    move/from16 v0, p2

    move/from16 v2, p3

    :try_start_0
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->art:Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;

    const-string v4, "party/actions.png"

    invoke-virtual {v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->picture(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    add-int/lit8 v6, v4, -0x5

    const/4 v7, 0x0

    const/4 v8, 0x5

    filled-new-array {v7, v8, v6, v4}, [I

    move-result-object v4

    add-int/lit8 v6, v5, -0x5

    filled-new-array {v7, v8, v6, v5}, [I

    move-result-object v5

    add-int/lit8 v6, v0, 0x5

    add-int v8, v0, p4

    add-int/lit8 v9, v8, -0x5

    filled-new-array {v0, v6, v9, v8}, [I

    move-result-object v0

    add-int/lit8 v6, v2, 0x5

    add-int v8, v2, p5

    add-int/lit8 v9, v8, -0x5

    filled-new-array {v2, v6, v9, v8}, [I

    move-result-object v2

    move v6, v7

    :goto_0
    const/4 v8, 0x3

    if-ge v6, v8, :cond_1

    move v9, v7

    :goto_1
    if-ge v9, v8, :cond_0

    new-instance v10, Landroid/graphics/Rect;

    aget v11, v4, v9

    aget v12, v5, v6

    add-int/lit8 v13, v9, 0x1

    aget v14, v4, v13

    add-int/lit8 v15, v6, 0x1

    aget v7, v5, v15

    invoke-direct {v10, v11, v12, v14, v7}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v7, Landroid/graphics/Rect;

    aget v9, v0, v9

    aget v11, v2, v6

    aget v12, v0, v13

    aget v14, v2, v15

    invoke-direct {v7, v9, v11, v12, v14}, Landroid/graphics/Rect;-><init>(IIII)V

    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->paint:Landroid/graphics/Paint;

    move-object/from16 v11, p1

    invoke-virtual {v11, v3, v10, v7, v9}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move v9, v13

    const/4 v7, 0x0

    goto :goto_1

    :cond_0
    move-object/from16 v11, p1

    add-int/lit8 v6, v6, 0x1

    const/4 v7, 0x0

    goto :goto_0

    :catch_0
    move-exception v0

    :cond_1
    return-void
.end method

.method private fill(Landroid/graphics/Canvas;IIIII)V
    .locals 2

    .line 97
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float p2, p3

    int-to-float v0, p4

    add-int/2addr p3, p5

    int-to-float p5, p3

    add-int/2addr p4, p6

    int-to-float p6, p4

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->paint:Landroid/graphics/Paint;

    move p3, v0

    move p4, p5

    move p5, p6

    move-object p6, v1

    invoke-virtual/range {p1 .. p6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private header(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)V
    .locals 10

    .line 129
    iget-boolean v0, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Lv"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v4, 0x4

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    invoke-direct {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->name(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x3e

    const/4 v2, 0x1

    invoke-direct {p0, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->clipped(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v5

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/16 v6, 0x28

    move-object v3, p0

    move-object v4, p1

    invoke-direct/range {v3 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->text(Landroid/graphics/Canvas;Ljava/lang/String;III)V

    iget v0, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->gender:I

    if-eqz v0, :cond_1

    iget v0, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->gender:I

    const/16 v1, 0xfe

    if-ne v0, v1, :cond_4

    :cond_1
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->art:Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;

    iget v0, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->gender:I

    if-nez v0, :cond_2

    const-string v0, "\u2642"

    goto :goto_0

    :cond_2
    const-string v0, "\u2640"

    :goto_0
    move-object v4, v0

    iget p2, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->gender:I

    if-nez p2, :cond_3

    const p2, -0xe79e33

    goto :goto_1

    :cond_3
    const p2, -0xec7bf

    :goto_1
    move v8, p2

    const v9, -0x3a252b

    const/16 v5, 0x68

    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object v3, p1

    invoke-virtual/range {v2 .. v9}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIII)V

    :cond_4
    return-void
.end method

.method public static icon(Landroid/content/Context;IIZ)Landroid/graphics/Bitmap;
    .locals 2

    .line 77
    const/16 v0, 0x195

    if-eqz p3, :cond_0

    move p1, v0

    :cond_0
    const/4 p3, 0x0

    if-ltz p1, :cond_6

    if-le p1, v0, :cond_1

    goto :goto_1

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "-"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    and-int/lit8 p2, p2, 0x1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 78
    sget-object p2, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->ICONS:Ljava/util/LinkedHashMap;

    monitor-enter p2

    :try_start_0
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->ICONS:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    if-eqz v0, :cond_2

    monitor-exit p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    return-object v0

    :cond_2
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "games/pokemon_monomyth/hud/native/party/icons/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".png"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetOpener;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    :try_start_2
    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_3

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Bitmap;->setDensity(I)V

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->ICONS:Ljava/util/LinkedHashMap;

    invoke-virtual {v1, p1, v0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_3
    if-eqz p0, :cond_4

    :try_start_3
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :cond_4
    :try_start_4
    monitor-exit p2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    return-object v0

    :catchall_0
    move-exception p1

    if-eqz p0, :cond_5

    :try_start_5
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    :try_start_6
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5
    :goto_0
    throw p1
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catch_0
    move-exception p0

    :try_start_7
    monitor-exit p2

    return-object p3

    :catchall_2
    move-exception p0

    monitor-exit p2
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    throw p0

    .line 77
    :cond_6
    :goto_1
    return-object p3
.end method

.method private move(I)Lorg/json/JSONObject;
    .locals 2

    .line 90
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->metadata:Lorg/json/JSONObject;

    const-string v1, "moves"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_0

    if-ltz p1, :cond_0

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge p1, v1, :cond_0

    invoke-virtual {v0, p1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method private name(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)Ljava/lang/String;
    .locals 1

    .line 92
    iget-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    if-eqz v0, :cond_0

    const-string p1, "Egg"

    goto :goto_1

    :cond_0
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->name:Ljava/lang/String;

    if-eqz v0, :cond_2

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->name:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->name:Ljava/lang/String;

    goto :goto_1

    :cond_2
    :goto_0
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->speciesName(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)Ljava/lang/String;

    move-result-object p1

    :goto_1
    return-object p1
.end method

.method private nature(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)Ljava/lang/String;
    .locals 3

    .line 93
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->metadata:Lorg/json/JSONObject;

    const-string v1, "natures"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_0

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->nature:I

    if-ltz v1, :cond_0

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->nature:I

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_0

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->nature:I

    invoke-virtual {v0, p1}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, ""

    :goto_0
    return-object p1
.end method

.method private partyText(Landroid/graphics/Canvas;Ljava/lang/String;II)V
    .locals 8

    .line 96
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->art:Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;

    const/16 v6, -0x501

    const v7, -0x8c8e8d

    const/4 v5, 0x0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    invoke-virtual/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIII)V

    return-void
.end method

.method private perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V
    .locals 7

    .line 188
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->waiting:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->operations:Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu$Operations;

    if-eqz v0, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->waiting:Z

    const-string v0, "Working..."

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->message:Ljava/lang/String;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->operations:Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu$Operations;

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    invoke-interface/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu$Operations;->perform(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->invalidate()V

    :cond_1
    :goto_0
    return-void
.end method

.method private picture(Landroid/graphics/Canvas;Ljava/lang/String;II)V
    .locals 3

    .line 94
    :try_start_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->art:Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "party/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->picture(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p2

    int-to-float p3, p3

    int-to-float p4, p4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    :goto_0
    return-void
.end method

.method private portrait(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 12

    .line 124
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->portraits:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    mul-int v10, v0, v9

    new-array v11, v10, [I

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    move-object v1, p1

    move-object v2, v11

    move v4, v0

    move v7, v0

    move v8, v9

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v10, :cond_1

    aget v3, v11, v2

    invoke-static {v3}, Landroid/graphics/Color;->green(I)I

    move-result v4

    mul-int/lit8 v4, v4, 0x1f

    add-int/lit8 v4, v4, 0x7f

    div-int/lit16 v4, v4, 0xff

    mul-int/lit8 v4, v4, 0x2

    mul-int/lit16 v4, v4, 0xff

    div-int/lit8 v4, v4, 0x3f

    const v5, -0xff01

    and-int/2addr v3, v5

    shl-int/lit8 v4, v4, 0x8

    or-int/2addr v3, v4

    aput v3, v11, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v11, v0, v9, v2}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/graphics/Bitmap;->setDensity(I)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->portraits:Ljava/util/LinkedHashMap;

    invoke-virtual {v1, p1, v0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method private ribbons(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 179
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->secure(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)[B

    move-result-object p1

    if-nez p1, :cond_0

    return-object v0

    :cond_0
    const/16 v1, 0x2c

    aget-byte v1, p1, v1

    int-to-long v1, v1

    const-wide/16 v3, 0xff

    and-long/2addr v1, v3

    const/16 v5, 0x2d

    aget-byte v5, p1, v5

    int-to-long v5, v5

    and-long/2addr v5, v3

    const/16 v7, 0x8

    shl-long/2addr v5, v7

    or-long/2addr v1, v5

    const/16 v5, 0x2e

    aget-byte v5, p1, v5

    int-to-long v5, v5

    and-long/2addr v5, v3

    const/16 v7, 0x10

    shl-long/2addr v5, v7

    or-long/2addr v1, v5

    const/16 v5, 0x2f

    aget-byte v5, p1, v5

    int-to-long v5, v5

    and-long/2addr v3, v5

    const/16 v5, 0x18

    shl-long/2addr v3, v5

    or-long/2addr v1, v3

    const/16 v3, 0x2b

    aget-byte p1, p1, v3

    and-int/lit16 p1, p1, 0x80

    ushr-int/lit8 p1, p1, 0x7

    int-to-long v3, p1

    const/4 p1, 0x1

    shl-long/2addr v1, p1

    or-long/2addr v1, v3

    .line 180
    const/4 p1, 0x0

    move v3, p1

    :goto_0
    const/4 v4, 0x5

    if-ge v3, v4, :cond_2

    mul-int/lit8 v4, v3, 0x3

    ushr-long v4, v1, v4

    const-wide/16 v6, 0x7

    and-long/2addr v4, v6

    long-to-int v4, v4

    const/4 v5, 0x4

    invoke-static {v5, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    move v5, p1

    :goto_1
    if-ge v5, v4, :cond_1

    mul-int/lit8 v6, v3, 0x4

    add-int/2addr v6, v5

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    :goto_2
    const/16 v3, 0xc

    if-ge p1, v3, :cond_4

    add-int/lit8 v3, p1, 0xf

    const-wide/16 v4, 0x1

    shl-long v3, v4, v3

    and-long/2addr v3, v1

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-eqz v3, :cond_3

    add-int/lit8 v3, p1, 0x14

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    add-int/lit8 p1, p1, 0x1

    goto :goto_2

    :cond_4
    return-object v0
.end method

.method private secure(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)[B
    .locals 2

    .line 172
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->nativeRecord:[B

    if-nez v1, :cond_0

    :goto_0
    goto :goto_1

    :cond_0
    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->nativeRecord:[B

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->decode([B)Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;

    move-result-object p1

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->secure:[B
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :goto_1
    return-object v0

    :catch_0
    move-exception p1

    return-object v0
.end method

.method private singleMoveItem(I)Z
    .locals 5

    .line 187
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->metadata:Lorg/json/JSONObject;

    const-string v1, "singleMoveItems"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    move v3, v1

    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_1

    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->optInt(I)I

    move-result v4

    if-ne v4, p1, :cond_0

    return v2

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    const/16 v0, 0x35

    if-eq p1, v0, :cond_2

    const/16 v0, 0x36

    if-ne p1, v0, :cond_3

    :cond_2
    move v1, v2

    :cond_3
    return v1
.end method

.method private slotX(I)I
    .locals 0

    .line 99
    and-int/lit8 p1, p1, 0x1

    if-nez p1, :cond_0

    const/16 p1, 0x8

    goto :goto_0

    :cond_0
    const/16 p1, 0x78

    :goto_0
    return p1
.end method

.method private slotY(I)I
    .locals 1

    .line 100
    div-int/lit8 v0, p1, 0x2

    mul-int/lit8 v0, v0, 0x28

    and-int/lit8 p1, p1, 0x1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    add-int/2addr v0, p1

    return v0
.end method

.method private species(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)Lorg/json/JSONObject;
    .locals 2

    .line 89
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->metadata:Lorg/json/JSONObject;

    const-string v1, "species"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    iget p1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    :goto_1
    if-nez p1, :cond_2

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    :cond_2
    return-object p1
.end method

.method private speciesName(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)Ljava/lang/String;
    .locals 2

    .line 91
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->species(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez p1, :cond_0

    const-string p1, ""

    goto :goto_0

    :cond_0
    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->name:Ljava/lang/String;

    :goto_0
    const-string v1, "name"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private status(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)Ljava/lang/String;
    .locals 1

    .line 125
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    if-nez v0, :cond_0

    const-string p1, "fainted"

    return-object p1

    :cond_0
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->status:I

    and-int/lit8 v0, v0, 0x7

    if-eqz v0, :cond_1

    const-string p1, "sleep"

    return-object p1

    :cond_1
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->status:I

    and-int/lit16 v0, v0, 0x88

    if-eqz v0, :cond_2

    const-string p1, "poison"

    return-object p1

    :cond_2
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->status:I

    and-int/lit8 v0, v0, 0x10

    if-eqz v0, :cond_3

    const-string p1, "burn"

    return-object p1

    :cond_3
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->status:I

    and-int/lit8 v0, v0, 0x20

    if-eqz v0, :cond_4

    const-string p1, "freeze"

    return-object p1

    :cond_4
    iget p1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->status:I

    and-int/lit8 p1, p1, 0x40

    if-eqz p1, :cond_5

    const-string p1, "paralysis"

    return-object p1

    :cond_5
    const-string p1, ""

    return-object p1
.end method

.method private text(Landroid/graphics/Canvas;Ljava/lang/String;III)V
    .locals 8

    .line 95
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->art:Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;

    const v6, -0xc6cfbf

    const v7, -0x3a252b

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythMenuAssets;->text(Landroid/graphics/Canvas;Ljava/lang/String;IIIII)V

    return-void
.end method


# virtual methods
.method public button(I)V
    .locals 11

    .line 190
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->waiting:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    and-int/lit8 v0, p1, 0x2

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->cancel()V

    :goto_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->invalidate()V

    return-void

    :cond_1
    and-int/lit8 v0, p1, 0x1

    if-eqz v0, :cond_2

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->activate()V

    goto :goto_0

    :cond_2
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    const/4 v1, 0x7

    if-ne v0, v1, :cond_3

    return-void

    .line 191
    :cond_3
    and-int/lit8 v0, p1, 0x40

    const/4 v1, -0x1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_4

    move v4, v1

    goto :goto_1

    :cond_4
    and-int/lit16 v4, p1, 0x80

    if-eqz v4, :cond_5

    move v4, v3

    goto :goto_1

    :cond_5
    move v4, v2

    :goto_1
    iget v5, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    const/16 v6, 0x9

    const/4 v7, 0x5

    if-ne v5, v6, :cond_b

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->current()Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->ribbons(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)Ljava/util/List;

    move-result-object v4

    if-eqz v0, :cond_6

    const/4 v1, -0x5

    goto :goto_2

    :cond_6
    and-int/lit16 v0, p1, 0x80

    if-eqz v0, :cond_7

    move v1, v7

    goto :goto_2

    :cond_7
    and-int/lit8 v0, p1, 0x10

    if-eqz v0, :cond_8

    move v1, v3

    goto :goto_2

    :cond_8
    and-int/lit8 p1, p1, 0x20

    if-eqz p1, :cond_9

    goto :goto_2

    :cond_9
    move v1, v2

    :goto_2
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result p1

    sub-int/2addr p1, v3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->ribbon:I

    add-int/2addr v0, v1

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->ribbon:I

    :cond_a
    :goto_3
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->invalidate()V

    return-void

    :cond_b
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    const/16 v5, 0x8

    if-ne v0, v5, :cond_c

    if-eqz v4, :cond_a

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->move:I

    add-int/2addr p1, v4

    invoke-static {p1, v7}, Ljava/lang/Math;->floorMod(II)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->move:I

    goto :goto_3

    .line 192
    :cond_c
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    if-eq v0, v3, :cond_20

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    const/4 v8, 0x2

    if-ne v0, v8, :cond_d

    goto/16 :goto_c

    :cond_d
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    const/4 v9, 0x4

    const/4 v10, 0x3

    if-eq v0, v10, :cond_18

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    if-eq v0, v9, :cond_18

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    if-eq v0, v5, :cond_18

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    if-ne v0, v6, :cond_e

    goto :goto_7

    :cond_e
    if-nez v4, :cond_f

    and-int/lit8 v0, p1, 0x30

    if-eqz v0, :cond_21

    :cond_f
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->selected:I

    const/4 v1, 0x6

    if-lt v0, v1, :cond_11

    if-gez v4, :cond_10

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->party:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    sub-int/2addr p1, v3

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result v2

    :cond_10
    iput v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->selected:I

    goto/16 :goto_d

    :cond_11
    and-int/lit8 v0, p1, 0x10

    if-eqz v0, :cond_14

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->selected:I

    and-int/2addr p1, v3

    if-nez p1, :cond_13

    :cond_12
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->selected:I

    add-int/2addr p1, v3

    goto :goto_5

    :cond_13
    :goto_4
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->selected:I

    sub-int/2addr p1, v3

    goto :goto_5

    :cond_14
    and-int/lit8 p1, p1, 0x20

    if-eqz p1, :cond_15

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->selected:I

    and-int/2addr p1, v3

    if-eqz p1, :cond_12

    goto :goto_4

    :cond_15
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->selected:I

    mul-int/2addr v4, v8

    add-int/2addr p1, v4

    :goto_5
    if-gez p1, :cond_16

    move p1, v1

    :cond_16
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->party:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_17

    goto :goto_6

    :cond_17
    move v1, p1

    :goto_6
    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->selected:I

    goto/16 :goto_d

    :cond_18
    :goto_7
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->current()Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    move-result-object v0

    and-int/lit8 v6, p1, 0x10

    if-nez v6, :cond_1e

    and-int/lit16 v6, p1, 0x200

    if-eqz v6, :cond_19

    goto :goto_a

    :cond_19
    and-int/lit8 v0, p1, 0x20

    if-nez v0, :cond_1d

    and-int/lit16 p1, p1, 0x100

    if-eqz p1, :cond_1a

    goto :goto_9

    :cond_1a
    if-eqz v4, :cond_21

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    if-eq p1, v9, :cond_1c

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    if-ne p1, v5, :cond_1b

    goto :goto_8

    :cond_1b
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->party:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_21

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->selected:I

    add-int/2addr p1, v4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->party:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->floorMod(II)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->selected:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->current()Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    move-result-object p1

    iget-boolean p1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    if-eqz p1, :cond_21

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->page:I

    goto :goto_d

    :cond_1c
    :goto_8
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->move:I

    add-int/2addr p1, v4

    invoke-static {p1, v7}, Ljava/lang/Math;->floorMod(II)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->move:I

    goto :goto_d

    :cond_1d
    :goto_9
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->page:I

    sub-int/2addr p1, v3

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->page:I

    goto :goto_b

    :cond_1e
    :goto_a
    if-eqz v0, :cond_1f

    iget-boolean p1, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    if-nez p1, :cond_1f

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->page:I

    add-int/2addr p1, v3

    invoke-static {v9, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->page:I

    :cond_1f
    :goto_b
    iput v10, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->swapMove:I

    goto :goto_d

    :cond_20
    :goto_c
    if-eqz v4, :cond_21

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->action:I

    add-int/2addr p1, v4

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->actions()[Ljava/lang/String;

    move-result-object v0

    array-length v0, v0

    invoke-static {p1, v0}, Ljava/lang/Math;->floorMod(II)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->action:I

    .line 193
    :cond_21
    :goto_d
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->invalidate()V

    .line 194
    return-void
.end method

.method public chooseTarget(Ljava/lang/String;I)V
    .locals 1

    .line 85
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->targetAction:Ljava/lang/String;

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->targetItem:I

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->selected:I

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->party:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    add-int/lit8 p2, p2, -0x1

    const/4 v0, 0x0

    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->selected:I

    const/4 p1, 0x6

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    const-string p1, ""

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->message:Ljava/lang/String;

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->waiting:Z

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->invalidate()V

    return-void
.end method

.method public onBack(Ljava/lang/Runnable;)V
    .locals 0

    .line 82
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->back:Ljava/lang/Runnable;

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 4

    .line 101
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    const/high16 v0, -0x1000000

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x43700000    # 240.0f

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x43200000    # 160.0f

    div-float/2addr v2, v3

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->scale:F

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->scale:F

    const/4 v2, 0x0

    cmpg-float v0, v0, v2

    if-gtz v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->scale:F

    mul-float/2addr v2, v1

    sub-float/2addr v0, v2

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->left:F

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->getHeight()I

    move-result v0

    int-to-float v0, v0

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->scale:F

    mul-float/2addr v2, v3

    sub-float/2addr v0, v2

    div-float/2addr v0, v1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->top:F

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->left:F

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->top:F

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->scale:F

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->scale:F

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->scale(FF)V

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_2

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    const/4 v1, 0x4

    if-eq v0, v1, :cond_2

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    const/16 v1, 0x8

    if-eq v0, v1, :cond_2

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    const/16 v1, 0x9

    if-ne v0, v1, :cond_1

    goto :goto_0

    :cond_1
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->drawParty(Landroid/graphics/Canvas;)V

    goto :goto_1

    :cond_2
    :goto_0
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->drawSummary(Landroid/graphics/Canvas;)V

    :goto_1
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method public onGive(Ljava/util/function/Consumer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;",
            ">;)V"
        }
    .end annotation

    .line 83
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->give:Ljava/util/function/Consumer;

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 11

    .line 196
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    return v1

    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->left:F

    sub-float/2addr v0, v2

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->scale:F

    div-float/2addr v0, v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->top:F

    sub-float/2addr p1, v2

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->scale:F

    div-float/2addr p1, v2

    const/4 v2, 0x0

    cmpg-float v3, v0, v2

    if-ltz v3, :cond_19

    cmpg-float v2, p1, v2

    if-ltz v2, :cond_19

    const/high16 v2, 0x43700000    # 240.0f

    cmpl-float v2, v0, v2

    if-gez v2, :cond_19

    const/high16 v2, 0x43200000    # 160.0f

    cmpl-float v2, p1, v2

    if-ltz v2, :cond_1

    goto/16 :goto_9

    :cond_1
    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    const/high16 v3, 0x42f00000    # 120.0f

    const/16 v4, 0x10

    const/16 v5, 0x9

    const/4 v6, 0x4

    const/4 v7, 0x0

    const/4 v8, 0x2

    const/4 v9, 0x3

    if-eq v2, v9, :cond_c

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    if-eq v2, v6, :cond_c

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    const/16 v10, 0x8

    if-eq v2, v10, :cond_c

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    if-ne v2, v5, :cond_2

    goto/16 :goto_4

    :cond_2
    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    if-eq v2, v1, :cond_a

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    if-ne v2, v8, :cond_3

    goto :goto_2

    :cond_3
    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    const/4 v4, 0x7

    if-ne v2, v4, :cond_4

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->button(I)V

    return v1

    :cond_4
    const/high16 v2, 0x43020000    # 130.0f

    cmpl-float v2, p1, v2

    if-ltz v2, :cond_6

    const/high16 p1, 0x43360000    # 182.0f

    cmpl-float p1, v0, p1

    if-ltz p1, :cond_5

    invoke-virtual {p0, v8}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->button(I)V

    goto :goto_0

    :cond_5
    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->button(I)V

    :goto_0
    return v1

    :cond_6
    cmpl-float v0, v0, v3

    if-ltz v0, :cond_7

    move v0, v1

    goto :goto_1

    :cond_7
    move v0, v7

    :goto_1
    if-ne v0, v1, :cond_8

    move v7, v10

    :cond_8
    int-to-float v2, v7

    sub-float/2addr p1, v2

    const/high16 v2, 0x42200000    # 40.0f

    div-float/2addr p1, v2

    float-to-int p1, p1

    if-ltz p1, :cond_9

    if-ge p1, v9, :cond_9

    mul-int/2addr p1, v8

    add-int/2addr p1, v0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->party:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_9

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->selected:I

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->button(I)V

    :cond_9
    return v1

    :cond_a
    :goto_2
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->actions()[Ljava/lang/String;

    move-result-object v2

    array-length v2, v2

    mul-int/2addr v2, v4

    add-int/2addr v2, v4

    rsub-int v2, v2, 0xa0

    const/high16 v3, 0x43100000    # 144.0f

    cmpl-float v0, v0, v3

    if-ltz v0, :cond_b

    int-to-float v0, v2

    cmpl-float v2, p1, v0

    if-ltz v2, :cond_b

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->actions()[Ljava/lang/String;

    move-result-object v2

    array-length v2, v2

    sub-int/2addr v2, v1

    sub-float/2addr p1, v0

    const/high16 v0, 0x40e00000    # 7.0f

    sub-float/2addr p1, v0

    const/high16 v0, 0x41800000    # 16.0f

    div-float/2addr p1, v0

    float-to-int p1, p1

    invoke-static {v2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v7, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->action:I

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->button(I)V

    goto :goto_3

    :cond_b
    invoke-virtual {p0, v8}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->button(I)V

    :goto_3
    return v1

    :cond_c
    :goto_4
    const/high16 v2, 0x41a00000    # 20.0f

    cmpg-float v10, p1, v2

    if-gez v10, :cond_10

    cmpg-float p1, v0, v3

    if-gez p1, :cond_e

    const/high16 p1, 0x42700000    # 60.0f

    cmpg-float p1, v0, p1

    if-gez p1, :cond_d

    const/16 v4, 0x20

    :cond_d
    invoke-virtual {p0, v4}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->button(I)V

    goto/16 :goto_9

    :cond_e
    const/high16 p1, 0x43390000    # 185.0f

    cmpg-float p1, v0, p1

    if-gez p1, :cond_f

    const/16 p1, 0x40

    goto :goto_5

    :cond_f
    const/16 p1, 0x80

    :goto_5
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->button(I)V

    goto/16 :goto_9

    :cond_10
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->page:I

    if-ne v3, v6, :cond_13

    const/high16 v3, 0x40c00000    # 6.0f

    cmpl-float v4, v0, v3

    if-ltz v4, :cond_13

    const/high16 v4, 0x43260000    # 166.0f

    cmpg-float v4, v0, v4

    if-gez v4, :cond_13

    const/high16 v4, 0x41900000    # 18.0f

    cmpl-float v10, p1, v4

    if-ltz v10, :cond_13

    iget v10, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    if-ne v10, v5, :cond_11

    const/16 v10, 0x74

    goto :goto_6

    :cond_11
    const/16 v10, 0x92

    :goto_6
    int-to-float v10, v10

    cmpg-float v10, p1, v10

    if-gez v10, :cond_13

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->current()Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->ribbons(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)Ljava/util/List;

    move-result-object v2

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    if-ne v6, v5, :cond_12

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->ribbon:I

    div-int/lit8 v6, v6, 0x5

    sub-int/2addr v6, v9

    invoke-static {v7, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    mul-int/lit8 v7, v6, 0x5

    :cond_12
    sub-float/2addr p1, v4

    const/high16 v4, 0x42000000    # 32.0f

    div-float/2addr p1, v4

    float-to-int p1, p1

    mul-int/lit8 p1, p1, 0x5

    add-int/2addr v7, p1

    sub-float/2addr v0, v3

    div-float/2addr v0, v4

    float-to-int p1, v0

    add-int/2addr v7, p1

    if-ltz v7, :cond_19

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result p1

    if-ge v7, p1, :cond_19

    iput v7, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->ribbon:I

    iput v5, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->invalidate()V

    goto :goto_9

    :cond_13
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->page:I

    if-eq v0, v8, :cond_14

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->page:I

    if-ne v0, v9, :cond_18

    :cond_14
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    if-ne v0, v9, :cond_15

    const/16 v0, 0x64

    goto :goto_7

    :cond_15
    const/16 v0, 0x78

    :goto_7
    int-to-float v0, v0

    cmpg-float v0, p1, v0

    if-gez v0, :cond_18

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    if-ne v0, v9, :cond_16

    move v0, v9

    goto :goto_8

    :cond_16
    move v0, v6

    :goto_8
    sub-float/2addr p1, v2

    div-float/2addr p1, v2

    float-to-int p1, p1

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v7, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->move:I

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    if-ne p1, v9, :cond_17

    iput v6, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->invalidate()V

    goto :goto_9

    :cond_17
    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->button(I)V

    goto :goto_9

    :cond_18
    const/high16 v0, 0x43000000    # 128.0f

    cmpl-float p1, p1, v0

    if-ltz p1, :cond_19

    invoke-virtual {p0, v8}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->button(I)V

    :cond_19
    :goto_9
    return v1
.end method

.method public operations(Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu$Operations;)V
    .locals 0

    .line 81
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->operations:Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu$Operations;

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

    .line 80
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->party:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x6

    if-eqz p1, :cond_1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    if-eqz v1, :cond_0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->party:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v2, v0, :cond_0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->party:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->pendingSlot:I

    const/4 v1, 0x0

    if-ltz p1, :cond_2

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->party:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->pendingSlot:I

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->party:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->selected:I

    const/4 p1, -0x1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->pendingSlot:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->current()Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    move-result-object p1

    iget-boolean p1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    if-eqz p1, :cond_3

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->page:I

    goto :goto_1

    :cond_2
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->selected:I

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->party:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-lt p1, v2, :cond_3

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->selected:I

    if-ge p1, v0, :cond_3

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->party:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->selected:I

    :cond_3
    :goto_1
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->invalidate()V

    return-void
.end method

.method public result(Ljava/lang/String;)V
    .locals 1

    .line 87
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->waiting:Z

    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->message:Ljava/lang/String;

    const/4 p1, 0x7

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    const/4 p1, -0x1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->swapMove:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->switchFrom:I

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->switchSource:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->invalidate()V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->changed:Ljava/lang/Runnable;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->changed:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_1
    return-void
.end method

.method public show(I)V
    .locals 3

    .line 84
    const/4 v0, -0x1

    if-ltz p1, :cond_0

    const/4 v1, 0x5

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result v1

    goto :goto_0

    :cond_0
    move v1, v0

    :goto_0
    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->pendingSlot:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->pendingSlot:I

    const/4 v2, 0x0

    if-ltz v1, :cond_1

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->pendingSlot:I

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->selected:I

    if-ltz p1, :cond_2

    const/4 p1, 0x3

    goto :goto_2

    :cond_2
    move p1, v2

    :goto_2
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->mode:I

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->page:I

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->move:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->swapMove:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->switchFrom:I

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->switchSource:Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->targetAction:Ljava/lang/String;

    const-string p1, ""

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->message:Ljava/lang/String;

    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->waiting:Z

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->invalidate()V

    return-void
.end method

.method public waiting()V
    .locals 1

    .line 86
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->party:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;->invalidate()V

    :cond_0
    return-void
.end method
