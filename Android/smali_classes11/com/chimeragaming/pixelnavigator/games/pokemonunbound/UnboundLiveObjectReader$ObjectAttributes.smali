.class final Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;
.super Ljava/lang/Object;
.source "UnboundLiveObjectReader.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ObjectAttributes"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\n\n\u0002\u0010\u000b\n\u0002\u0008\u0015\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0007\n\u0002\u0008\u0010\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001Bg\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u0012\u0006\u0010\u0008\u001a\u00020\u0003\u0012\u0006\u0010\t\u001a\u00020\u0003\u0012\u0006\u0010\n\u001a\u00020\u0003\u0012\u0006\u0010\u000b\u001a\u00020\u0003\u0012\u0006\u0010\u000c\u001a\u00020\u0003\u0012\u0006\u0010\r\u001a\u00020\u000e\u0012\u0006\u0010\u000f\u001a\u00020\u000e\u00a2\u0006\u0004\u0008\u0010\u0010\u0011J\u000e\u0010 \u001a\u00020\u000e2\u0006\u0010!\u001a\u00020\u0000J\u000e\u0010\"\u001a\u00020\u000e2\u0006\u0010#\u001a\u00020$J\u0016\u0010%\u001a\u00020\u000e2\u0006\u0010!\u001a\u00020\u00002\u0006\u0010&\u001a\u00020\'J\t\u0010(\u001a\u00020\u0003H\u00c6\u0003J\t\u0010)\u001a\u00020\u0003H\u00c6\u0003J\t\u0010*\u001a\u00020\u0003H\u00c6\u0003J\t\u0010+\u001a\u00020\u0003H\u00c6\u0003J\t\u0010,\u001a\u00020\u0003H\u00c6\u0003J\t\u0010-\u001a\u00020\u0003H\u00c6\u0003J\t\u0010.\u001a\u00020\u0003H\u00c6\u0003J\t\u0010/\u001a\u00020\u0003H\u00c6\u0003J\t\u00100\u001a\u00020\u0003H\u00c6\u0003J\t\u00101\u001a\u00020\u0003H\u00c6\u0003J\t\u00102\u001a\u00020\u000eH\u00c6\u0003J\t\u00103\u001a\u00020\u000eH\u00c6\u0003J\u0081\u0001\u00104\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u00032\u0008\u0008\u0002\u0010\t\u001a\u00020\u00032\u0008\u0008\u0002\u0010\n\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u000b\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u000c\u001a\u00020\u00032\u0008\u0008\u0002\u0010\r\u001a\u00020\u000e2\u0008\u0008\u0002\u0010\u000f\u001a\u00020\u000eH\u00c6\u0001J\u0013\u00105\u001a\u00020\u000e2\u0008\u0010!\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u00106\u001a\u00020\u0003H\u00d6\u0001J\t\u00107\u001a\u000208H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013R\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0013R\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\u0013R\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0016\u0010\u0013R\u0011\u0010\u0007\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0017\u0010\u0013R\u0011\u0010\u0008\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0018\u0010\u0013R\u0011\u0010\t\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0019\u0010\u0013R\u0011\u0010\n\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001a\u0010\u0013R\u0011\u0010\u000b\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001b\u0010\u0013R\u0011\u0010\u000c\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001c\u0010\u0013R\u0011\u0010\r\u001a\u00020\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001d\u0010\u001eR\u0011\u0010\u000f\u001a\u00020\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001f\u0010\u001e\u00a8\u00069"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;",
        "",
        "oamSlot",
        "",
        "attribute0",
        "attribute1",
        "attribute2",
        "x",
        "y",
        "width",
        "height",
        "tileIndex",
        "paletteIndex",
        "flipHorizontally",
        "",
        "flipVertically",
        "<init>",
        "(IIIIIIIIIIZZ)V",
        "getOamSlot",
        "()I",
        "getAttribute0",
        "getAttribute1",
        "getAttribute2",
        "getX",
        "getY",
        "getWidth",
        "getHeight",
        "getTileIndex",
        "getPaletteIndex",
        "getFlipHorizontally",
        "()Z",
        "getFlipVertically",
        "hasSameAttributes",
        "other",
        "matches",
        "identity",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundPlayerOamIdentity;",
        "isNear",
        "distance",
        "",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "component7",
        "component8",
        "component9",
        "component10",
        "component11",
        "component12",
        "copy",
        "equals",
        "hashCode",
        "toString",
        "",
        "app_debug"
    }
    k = 0x1
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final attribute0:I

.field private final attribute1:I

.field private final attribute2:I

.field private final flipHorizontally:Z

.field private final flipVertically:Z

.field private final height:I

.field private final oamSlot:I

.field private final paletteIndex:I

.field private final tileIndex:I

.field private final width:I

.field private final x:I

.field private final y:I


# direct methods
.method public constructor <init>(IIIIIIIIIIZZ)V
    .locals 0
    .param p1, "oamSlot"    # I
    .param p2, "attribute0"    # I
    .param p3, "attribute1"    # I
    .param p4, "attribute2"    # I
    .param p5, "x"    # I
    .param p6, "y"    # I
    .param p7, "width"    # I
    .param p8, "height"    # I
    .param p9, "tileIndex"    # I
    .param p10, "paletteIndex"    # I
    .param p11, "flipHorizontally"    # Z
    .param p12, "flipVertically"    # Z

    .line 412
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 413
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->oamSlot:I

    .line 414
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->attribute0:I

    .line 415
    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->attribute1:I

    .line 416
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->attribute2:I

    .line 417
    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->x:I

    .line 418
    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->y:I

    .line 419
    iput p7, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->width:I

    .line 420
    iput p8, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->height:I

    .line 421
    iput p9, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->tileIndex:I

    .line 422
    iput p10, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->paletteIndex:I

    .line 423
    iput-boolean p11, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->flipHorizontally:Z

    .line 424
    iput-boolean p12, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->flipVertically:Z

    .line 412
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;IIIIIIIIIIZZILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;
    .locals 13

    move-object v0, p0

    move/from16 v1, p13

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_0

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->oamSlot:I

    goto :goto_0

    :cond_0
    move v2, p1

    :goto_0
    and-int/lit8 v3, v1, 0x2

    if-eqz v3, :cond_1

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->attribute0:I

    goto :goto_1

    :cond_1
    move v3, p2

    :goto_1
    and-int/lit8 v4, v1, 0x4

    if-eqz v4, :cond_2

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->attribute1:I

    goto :goto_2

    :cond_2
    move/from16 v4, p3

    :goto_2
    and-int/lit8 v5, v1, 0x8

    if-eqz v5, :cond_3

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->attribute2:I

    goto :goto_3

    :cond_3
    move/from16 v5, p4

    :goto_3
    and-int/lit8 v6, v1, 0x10

    if-eqz v6, :cond_4

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->x:I

    goto :goto_4

    :cond_4
    move/from16 v6, p5

    :goto_4
    and-int/lit8 v7, v1, 0x20

    if-eqz v7, :cond_5

    iget v7, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->y:I

    goto :goto_5

    :cond_5
    move/from16 v7, p6

    :goto_5
    and-int/lit8 v8, v1, 0x40

    if-eqz v8, :cond_6

    iget v8, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->width:I

    goto :goto_6

    :cond_6
    move/from16 v8, p7

    :goto_6
    and-int/lit16 v9, v1, 0x80

    if-eqz v9, :cond_7

    iget v9, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->height:I

    goto :goto_7

    :cond_7
    move/from16 v9, p8

    :goto_7
    and-int/lit16 v10, v1, 0x100

    if-eqz v10, :cond_8

    iget v10, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->tileIndex:I

    goto :goto_8

    :cond_8
    move/from16 v10, p9

    :goto_8
    and-int/lit16 v11, v1, 0x200

    if-eqz v11, :cond_9

    iget v11, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->paletteIndex:I

    goto :goto_9

    :cond_9
    move/from16 v11, p10

    :goto_9
    and-int/lit16 v12, v1, 0x400

    if-eqz v12, :cond_a

    iget-boolean v12, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->flipHorizontally:Z

    goto :goto_a

    :cond_a
    move/from16 v12, p11

    :goto_a
    and-int/lit16 v1, v1, 0x800

    if-eqz v1, :cond_b

    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->flipVertically:Z

    goto :goto_b

    :cond_b
    move/from16 v1, p12

    :goto_b
    move p1, v2

    move p2, v3

    move/from16 p3, v4

    move/from16 p4, v5

    move/from16 p5, v6

    move/from16 p6, v7

    move/from16 p7, v8

    move/from16 p8, v9

    move/from16 p9, v10

    move/from16 p10, v11

    move/from16 p11, v12

    move/from16 p12, v1

    invoke-virtual/range {p0 .. p12}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->copy(IIIIIIIIIIZZ)Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->oamSlot:I

    return v0
.end method

.method public final component10()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->paletteIndex:I

    return v0
.end method

.method public final component11()Z
    .locals 1

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->flipHorizontally:Z

    return v0
.end method

.method public final component12()Z
    .locals 1

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->flipVertically:Z

    return v0
.end method

.method public final component2()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->attribute0:I

    return v0
.end method

.method public final component3()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->attribute1:I

    return v0
.end method

.method public final component4()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->attribute2:I

    return v0
.end method

.method public final component5()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->x:I

    return v0
.end method

.method public final component6()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->y:I

    return v0
.end method

.method public final component7()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->width:I

    return v0
.end method

.method public final component8()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->height:I

    return v0
.end method

.method public final component9()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->tileIndex:I

    return v0
.end method

.method public final copy(IIIIIIIIIIZZ)Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;
    .locals 14

    new-instance v13, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;

    move-object v0, v13

    move v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    move/from16 v11, p11

    move/from16 v12, p12

    invoke-direct/range {v0 .. v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;-><init>(IIIIIIIIIIZZ)V

    return-object v13
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->oamSlot:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->oamSlot:I

    if-eq v3, v4, :cond_2

    return v2

    :cond_2
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->attribute0:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->attribute0:I

    if-eq v3, v4, :cond_3

    return v2

    :cond_3
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->attribute1:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->attribute1:I

    if-eq v3, v4, :cond_4

    return v2

    :cond_4
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->attribute2:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->attribute2:I

    if-eq v3, v4, :cond_5

    return v2

    :cond_5
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->x:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->x:I

    if-eq v3, v4, :cond_6

    return v2

    :cond_6
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->y:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->y:I

    if-eq v3, v4, :cond_7

    return v2

    :cond_7
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->width:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->width:I

    if-eq v3, v4, :cond_8

    return v2

    :cond_8
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->height:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->height:I

    if-eq v3, v4, :cond_9

    return v2

    :cond_9
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->tileIndex:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->tileIndex:I

    if-eq v3, v4, :cond_a

    return v2

    :cond_a
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->paletteIndex:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->paletteIndex:I

    if-eq v3, v4, :cond_b

    return v2

    :cond_b
    iget-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->flipHorizontally:Z

    iget-boolean v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->flipHorizontally:Z

    if-eq v3, v4, :cond_c

    return v2

    :cond_c
    iget-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->flipVertically:Z

    iget-boolean v1, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->flipVertically:Z

    if-eq v3, v1, :cond_d

    return v2

    :cond_d
    return v0
.end method

.method public final getAttribute0()I
    .locals 1

    .line 414
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->attribute0:I

    return v0
.end method

.method public final getAttribute1()I
    .locals 1

    .line 415
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->attribute1:I

    return v0
.end method

.method public final getAttribute2()I
    .locals 1

    .line 416
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->attribute2:I

    return v0
.end method

.method public final getFlipHorizontally()Z
    .locals 1

    .line 423
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->flipHorizontally:Z

    return v0
.end method

.method public final getFlipVertically()Z
    .locals 1

    .line 424
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->flipVertically:Z

    return v0
.end method

.method public final getHeight()I
    .locals 1

    .line 420
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->height:I

    return v0
.end method

.method public final getOamSlot()I
    .locals 1

    .line 413
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->oamSlot:I

    return v0
.end method

.method public final getPaletteIndex()I
    .locals 1

    .line 422
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->paletteIndex:I

    return v0
.end method

.method public final getTileIndex()I
    .locals 1

    .line 421
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->tileIndex:I

    return v0
.end method

.method public final getWidth()I
    .locals 1

    .line 419
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->width:I

    return v0
.end method

.method public final getX()I
    .locals 1

    .line 417
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->x:I

    return v0
.end method

.method public final getY()I
    .locals 1

    .line 418
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->y:I

    return v0
.end method

.method public final hasSameAttributes(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;)Z
    .locals 2
    .param p1, "other"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;

    const-string v0, "other"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 427
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->attribute0:I

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->attribute0:I

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->attribute1:I

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->attribute1:I

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->attribute2:I

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->attribute2:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->oamSlot:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->attribute0:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->attribute1:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->attribute2:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->x:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->y:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->width:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->height:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->tileIndex:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->paletteIndex:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->flipHorizontally:Z

    invoke-static {v2}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->flipVertically:Z

    invoke-static {v2}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v2

    add-int/2addr v1, v2

    return v1
.end method

.method public final isNear(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;F)Z
    .locals 6
    .param p1, "other"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;
    .param p2, "distance"    # F

    const-string v0, "other"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 436
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->access$getCompanion$p()Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$Companion;

    move-result-object v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->x:I

    int-to-float v1, v1

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->width:I

    int-to-float v2, v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    add-float/2addr v1, v2

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->y:I

    int-to-float v2, v2

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->height:I

    int-to-float v4, v4

    add-float/2addr v2, v4

    iget v4, p1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->x:I

    int-to-float v4, v4

    iget v5, p1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->width:I

    int-to-float v5, v5

    div-float/2addr v5, v3

    add-float/2addr v4, v5

    iget v3, p1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->y:I

    int-to-float v3, v3

    iget v5, p1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->height:I

    int-to-float v5, v5

    add-float/2addr v3, v5

    invoke-virtual {v0, v1, v2, v4, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$Companion;->squaredDistance(FFFF)F

    move-result v0

    mul-float v1, p2, p2

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final matches(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundPlayerOamIdentity;)Z
    .locals 2
    .param p1, "identity"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundPlayerOamIdentity;

    const-string v0, "identity"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 430
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->oamSlot:I

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundPlayerOamIdentity;->getOamSlot()I

    move-result v1

    if-ne v0, v1, :cond_0

    .line 431
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->attribute0:I

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundPlayerOamIdentity;->getAttribute0()I

    move-result v1

    if-ne v0, v1, :cond_0

    .line 432
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->attribute1:I

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundPlayerOamIdentity;->getAttribute1()I

    move-result v1

    if-ne v0, v1, :cond_0

    .line 433
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->attribute2:I

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundPlayerOamIdentity;->getAttribute2()I

    move-result v1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 14

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->oamSlot:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->attribute0:I

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->attribute1:I

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->attribute2:I

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->x:I

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->y:I

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->width:I

    iget v7, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->height:I

    iget v8, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->tileIndex:I

    iget v9, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->paletteIndex:I

    iget-boolean v10, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->flipHorizontally:Z

    iget-boolean v11, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->flipVertically:Z

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "ObjectAttributes(oamSlot="

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v12, ", attribute0="

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", attribute1="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", attribute2="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", x="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", y="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", width="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", height="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", tileIndex="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", paletteIndex="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", flipHorizontally="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", flipVertically="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
