.class final Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;
.super Ljava/lang/Object;
.source "BuuFuryTrackingView.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "RenderState"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000H\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008 \n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u007f\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0005\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u0012\u0006\u0010\t\u001a\u00020\u0008\u0012\u0006\u0010\n\u001a\u00020\u0008\u0012\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u000c\u0012\u000c\u0010\r\u001a\u0008\u0012\u0004\u0012\u00020\u000f0\u000e\u0012\u000c\u0010\u0010\u001a\u0008\u0012\u0004\u0012\u00020\u000f0\u000e\u0012\u000c\u0010\u0011\u001a\u0008\u0012\u0004\u0012\u00020\u00120\u000e\u0012\u000c\u0010\u0013\u001a\u0008\u0012\u0004\u0012\u00020\u00120\u000e\u00a2\u0006\u0004\u0008\u0014\u0010\u0015J\u000b\u0010&\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\'\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J\u000b\u0010(\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J\t\u0010)\u001a\u00020\u0008H\u00c6\u0003J\t\u0010*\u001a\u00020\u0008H\u00c6\u0003J\t\u0010+\u001a\u00020\u0008H\u00c6\u0003J\u000b\u0010,\u001a\u0004\u0018\u00010\u000cH\u00c6\u0003J\u000f\u0010-\u001a\u0008\u0012\u0004\u0012\u00020\u000f0\u000eH\u00c6\u0003J\u000f\u0010.\u001a\u0008\u0012\u0004\u0012\u00020\u000f0\u000eH\u00c6\u0003J\u000f\u0010/\u001a\u0008\u0012\u0004\u0012\u00020\u00120\u000eH\u00c6\u0003J\u000f\u00100\u001a\u0008\u0012\u0004\u0012\u00020\u00120\u000eH\u00c6\u0003J\u0097\u0001\u00101\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00052\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00082\u0008\u0008\u0002\u0010\t\u001a\u00020\u00082\u0008\u0008\u0002\u0010\n\u001a\u00020\u00082\n\u0008\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u000c2\u000e\u0008\u0002\u0010\r\u001a\u0008\u0012\u0004\u0012\u00020\u000f0\u000e2\u000e\u0008\u0002\u0010\u0010\u001a\u0008\u0012\u0004\u0012\u00020\u000f0\u000e2\u000e\u0008\u0002\u0010\u0011\u001a\u0008\u0012\u0004\u0012\u00020\u00120\u000e2\u000e\u0008\u0002\u0010\u0013\u001a\u0008\u0012\u0004\u0012\u00020\u00120\u000eH\u00c6\u0001J\u0013\u00102\u001a\u0002032\u0008\u00104\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u00105\u001a\u00020\u0008H\u00d6\u0001J\t\u00106\u001a\u000207H\u00d6\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0016\u0010\u0017R\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0018\u0010\u0019R\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001a\u0010\u0019R\u0011\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001b\u0010\u001cR\u0011\u0010\t\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001d\u0010\u001cR\u0011\u0010\n\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001e\u0010\u001cR\u0013\u0010\u000b\u001a\u0004\u0018\u00010\u000c\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001f\u0010 R\u0017\u0010\r\u001a\u0008\u0012\u0004\u0012\u00020\u000f0\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008!\u0010\"R\u0017\u0010\u0010\u001a\u0008\u0012\u0004\u0012\u00020\u000f0\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008#\u0010\"R\u0017\u0010\u0011\u001a\u0008\u0012\u0004\u0012\u00020\u00120\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008$\u0010\"R\u0017\u0010\u0013\u001a\u0008\u0012\u0004\u0012\u00020\u00120\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008%\u0010\"\u00a8\u00068"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;",
        "",
        "state",
        "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;",
        "map",
        "Landroid/graphics/Bitmap;",
        "bg2Map",
        "displayControl",
        "",
        "cameraX",
        "cameraY",
        "asset",
        "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;",
        "mapItems",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;",
        "unclaimedMapItems",
        "sprites",
        "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;",
        "oamSprites",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;IIILcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V",
        "getState",
        "()Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;",
        "getMap",
        "()Landroid/graphics/Bitmap;",
        "getBg2Map",
        "getDisplayControl",
        "()I",
        "getCameraX",
        "getCameraY",
        "getAsset",
        "()Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;",
        "getMapItems",
        "()Ljava/util/List;",
        "getUnclaimedMapItems",
        "getSprites",
        "getOamSprites",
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
        "copy",
        "equals",
        "",
        "other",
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
.field private final asset:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;

.field private final bg2Map:Landroid/graphics/Bitmap;

.field private final cameraX:I

.field private final cameraY:I

.field private final displayControl:I

.field private final map:Landroid/graphics/Bitmap;

.field private final mapItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;",
            ">;"
        }
    .end annotation
.end field

.field private final oamSprites:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;",
            ">;"
        }
    .end annotation
.end field

.field private final sprites:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;",
            ">;"
        }
    .end annotation
.end field

.field private final state:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;

.field private final unclaimedMapItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;IIILcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V
    .locals 1
    .param p1, "state"    # Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;
    .param p2, "map"    # Landroid/graphics/Bitmap;
    .param p3, "bg2Map"    # Landroid/graphics/Bitmap;
    .param p4, "displayControl"    # I
    .param p5, "cameraX"    # I
    .param p6, "cameraY"    # I
    .param p7, "asset"    # Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;
    .param p8, "mapItems"    # Ljava/util/List;
    .param p9, "unclaimedMapItems"    # Ljava/util/List;
    .param p10, "sprites"    # Ljava/util/List;
    .param p11, "oamSprites"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;",
            "Landroid/graphics/Bitmap;",
            "Landroid/graphics/Bitmap;",
            "III",
            "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;",
            ">;)V"
        }
    .end annotation

    const-string v0, "mapItems"

    invoke-static {p8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "unclaimedMapItems"

    invoke-static {p9, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sprites"

    invoke-static {p10, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "oamSprites"

    invoke-static {p11, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->state:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;

    .line 55
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->map:Landroid/graphics/Bitmap;

    .line 56
    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->bg2Map:Landroid/graphics/Bitmap;

    .line 57
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->displayControl:I

    .line 58
    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->cameraX:I

    .line 59
    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->cameraY:I

    .line 60
    iput-object p7, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->asset:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;

    .line 61
    iput-object p8, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->mapItems:Ljava/util/List;

    .line 62
    iput-object p9, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->unclaimedMapItems:Ljava/util/List;

    .line 63
    iput-object p10, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->sprites:Ljava/util/List;

    .line 64
    iput-object p11, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->oamSprites:Ljava/util/List;

    .line 53
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;IIILcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;ILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;
    .locals 12

    move-object v0, p0

    move/from16 v1, p12

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_0

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->state:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;

    goto :goto_0

    :cond_0
    move-object v2, p1

    :goto_0
    and-int/lit8 v3, v1, 0x2

    if-eqz v3, :cond_1

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->map:Landroid/graphics/Bitmap;

    goto :goto_1

    :cond_1
    move-object v3, p2

    :goto_1
    and-int/lit8 v4, v1, 0x4

    if-eqz v4, :cond_2

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->bg2Map:Landroid/graphics/Bitmap;

    goto :goto_2

    :cond_2
    move-object v4, p3

    :goto_2
    and-int/lit8 v5, v1, 0x8

    if-eqz v5, :cond_3

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->displayControl:I

    goto :goto_3

    :cond_3
    move/from16 v5, p4

    :goto_3
    and-int/lit8 v6, v1, 0x10

    if-eqz v6, :cond_4

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->cameraX:I

    goto :goto_4

    :cond_4
    move/from16 v6, p5

    :goto_4
    and-int/lit8 v7, v1, 0x20

    if-eqz v7, :cond_5

    iget v7, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->cameraY:I

    goto :goto_5

    :cond_5
    move/from16 v7, p6

    :goto_5
    and-int/lit8 v8, v1, 0x40

    if-eqz v8, :cond_6

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->asset:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;

    goto :goto_6

    :cond_6
    move-object/from16 v8, p7

    :goto_6
    and-int/lit16 v9, v1, 0x80

    if-eqz v9, :cond_7

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->mapItems:Ljava/util/List;

    goto :goto_7

    :cond_7
    move-object/from16 v9, p8

    :goto_7
    and-int/lit16 v10, v1, 0x100

    if-eqz v10, :cond_8

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->unclaimedMapItems:Ljava/util/List;

    goto :goto_8

    :cond_8
    move-object/from16 v10, p9

    :goto_8
    and-int/lit16 v11, v1, 0x200

    if-eqz v11, :cond_9

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->sprites:Ljava/util/List;

    goto :goto_9

    :cond_9
    move-object/from16 v11, p10

    :goto_9
    and-int/lit16 v1, v1, 0x400

    if-eqz v1, :cond_a

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->oamSprites:Ljava/util/List;

    goto :goto_a

    :cond_a
    move-object/from16 v1, p11

    :goto_a
    move-object p1, v2

    move-object p2, v3

    move-object p3, v4

    move/from16 p4, v5

    move/from16 p5, v6

    move/from16 p6, v7

    move-object/from16 p7, v8

    move-object/from16 p8, v9

    move-object/from16 p9, v10

    move-object/from16 p10, v11

    move-object/from16 p11, v1

    invoke-virtual/range {p0 .. p11}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->copy(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;IIILcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->state:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;

    return-object v0
.end method

.method public final component10()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->sprites:Ljava/util/List;

    return-object v0
.end method

.method public final component11()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->oamSprites:Ljava/util/List;

    return-object v0
.end method

.method public final component2()Landroid/graphics/Bitmap;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->map:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public final component3()Landroid/graphics/Bitmap;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->bg2Map:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public final component4()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->displayControl:I

    return v0
.end method

.method public final component5()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->cameraX:I

    return v0
.end method

.method public final component6()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->cameraY:I

    return v0
.end method

.method public final component7()Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->asset:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;

    return-object v0
.end method

.method public final component8()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->mapItems:Ljava/util/List;

    return-object v0
.end method

.method public final component9()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->unclaimedMapItems:Ljava/util/List;

    return-object v0
.end method

.method public final copy(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;IIILcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;",
            "Landroid/graphics/Bitmap;",
            "Landroid/graphics/Bitmap;",
            "III",
            "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;",
            ">;)",
            "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;"
        }
    .end annotation

    const-string v0, "mapItems"

    move-object/from16 v13, p8

    invoke-static {v13, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "unclaimedMapItems"

    move-object/from16 v14, p9

    invoke-static {v14, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sprites"

    move-object/from16 v15, p10

    invoke-static {v15, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "oamSprites"

    move-object/from16 v12, p11

    invoke-static {v12, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;

    move-object v1, v0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    move-object/from16 v11, p10

    invoke-direct/range {v1 .. v12}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;-><init>(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;IIILcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->state:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->state:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    return v2

    :cond_2
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->map:Landroid/graphics/Bitmap;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->map:Landroid/graphics/Bitmap;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    return v2

    :cond_3
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->bg2Map:Landroid/graphics/Bitmap;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->bg2Map:Landroid/graphics/Bitmap;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    return v2

    :cond_4
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->displayControl:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->displayControl:I

    if-eq v3, v4, :cond_5

    return v2

    :cond_5
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->cameraX:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->cameraX:I

    if-eq v3, v4, :cond_6

    return v2

    :cond_6
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->cameraY:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->cameraY:I

    if-eq v3, v4, :cond_7

    return v2

    :cond_7
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->asset:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->asset:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8

    return v2

    :cond_8
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->mapItems:Ljava/util/List;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->mapItems:Ljava/util/List;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_9

    return v2

    :cond_9
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->unclaimedMapItems:Ljava/util/List;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->unclaimedMapItems:Ljava/util/List;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_a

    return v2

    :cond_a
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->sprites:Ljava/util/List;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->sprites:Ljava/util/List;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_b

    return v2

    :cond_b
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->oamSprites:Ljava/util/List;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->oamSprites:Ljava/util/List;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c

    return v2

    :cond_c
    return v0
.end method

.method public final getAsset()Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->asset:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;

    return-object v0
.end method

.method public final getBg2Map()Landroid/graphics/Bitmap;
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->bg2Map:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public final getCameraX()I
    .locals 1

    .line 58
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->cameraX:I

    return v0
.end method

.method public final getCameraY()I
    .locals 1

    .line 59
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->cameraY:I

    return v0
.end method

.method public final getDisplayControl()I
    .locals 1

    .line 57
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->displayControl:I

    return v0
.end method

.method public final getMap()Landroid/graphics/Bitmap;
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->map:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public final getMapItems()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;",
            ">;"
        }
    .end annotation

    .line 61
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->mapItems:Ljava/util/List;

    return-object v0
.end method

.method public final getOamSprites()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;",
            ">;"
        }
    .end annotation

    .line 64
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->oamSprites:Ljava/util/List;

    return-object v0
.end method

.method public final getSprites()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;",
            ">;"
        }
    .end annotation

    .line 63
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->sprites:Ljava/util/List;

    return-object v0
.end method

.method public final getState()Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;
    .locals 1

    .line 54
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->state:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;

    return-object v0
.end method

.method public final getUnclaimedMapItems()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;",
            ">;"
        }
    .end annotation

    .line 62
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->unclaimedMapItems:Ljava/util/List;

    return-object v0
.end method

.method public hashCode()I
    .locals 4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->state:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->state:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;->hashCode()I

    move-result v0

    :goto_0
    mul-int/lit8 v2, v0, 0x1f

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->map:Landroid/graphics/Bitmap;

    if-nez v3, :cond_1

    move v3, v1

    goto :goto_1

    :cond_1
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->hashCode()I

    move-result v3

    :goto_1
    add-int/2addr v2, v3

    mul-int/lit8 v0, v2, 0x1f

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->bg2Map:Landroid/graphics/Bitmap;

    if-nez v3, :cond_2

    move v3, v1

    goto :goto_2

    :cond_2
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->bg2Map:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->hashCode()I

    move-result v3

    :goto_2
    add-int/2addr v0, v3

    mul-int/lit8 v2, v0, 0x1f

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->displayControl:I

    invoke-static {v3}, Ljava/lang/Integer;->hashCode(I)I

    move-result v3

    add-int/2addr v2, v3

    mul-int/lit8 v0, v2, 0x1f

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->cameraX:I

    invoke-static {v3}, Ljava/lang/Integer;->hashCode(I)I

    move-result v3

    add-int/2addr v0, v3

    mul-int/lit8 v2, v0, 0x1f

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->cameraY:I

    invoke-static {v3}, Ljava/lang/Integer;->hashCode(I)I

    move-result v3

    add-int/2addr v2, v3

    mul-int/lit8 v0, v2, 0x1f

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->asset:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;

    if-nez v3, :cond_3

    goto :goto_3

    :cond_3
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->asset:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;->hashCode()I

    move-result v1

    :goto_3
    add-int/2addr v0, v1

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->mapItems:Ljava/util/List;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->unclaimedMapItems:Ljava/util/List;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->sprites:Ljava/util/List;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->oamSprites:Ljava/util/List;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 13

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->state:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->map:Landroid/graphics/Bitmap;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->bg2Map:Landroid/graphics/Bitmap;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->displayControl:I

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->cameraX:I

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->cameraY:I

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->asset:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->mapItems:Ljava/util/List;

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->unclaimedMapItems:Ljava/util/List;

    iget-object v9, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->sprites:Ljava/util/List;

    iget-object v10, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->oamSprites:Ljava/util/List;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "RenderState(state="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v11, ", map="

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", bg2Map="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", displayControl="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", cameraX="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", cameraY="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", asset="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mapItems="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", unclaimedMapItems="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", sprites="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", oamSprites="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
