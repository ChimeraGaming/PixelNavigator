.class final Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;
.super Ljava/lang/Object;
.source "BreathOfFireIVTrackingView.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "RenderState"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000N\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008 \n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0082\u0008\u0018\u00002\u00020\u0001Be\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u0012\u000c\u0010\u0008\u001a\u0008\u0012\u0004\u0012\u00020\n0\t\u0012\u000c\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\u000c0\t\u0012\u0008\u0010\r\u001a\u0004\u0018\u00010\u000e\u0012\u0006\u0010\u000f\u001a\u00020\u0010\u0012\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u0012\u0012\u0006\u0010\u0013\u001a\u00020\u0014\u00a2\u0006\u0004\u0008\u0015\u0010\u0016J\u000b\u0010(\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010)\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J\u000b\u0010*\u001a\u0004\u0018\u00010\u0007H\u00c6\u0003J\u000f\u0010+\u001a\u0008\u0012\u0004\u0012\u00020\n0\tH\u00c6\u0003J\u000f\u0010,\u001a\u0008\u0012\u0004\u0012\u00020\u000c0\tH\u00c6\u0003J\u000b\u0010-\u001a\u0004\u0018\u00010\u000eH\u00c6\u0003J\t\u0010.\u001a\u00020\u0010H\u00c6\u0003J\u000b\u0010/\u001a\u0004\u0018\u00010\u0012H\u00c6\u0003J\t\u00100\u001a\u00020\u0014H\u00c6\u0003Jy\u00101\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00072\u000e\u0008\u0002\u0010\u0008\u001a\u0008\u0012\u0004\u0012\u00020\n0\t2\u000e\u0008\u0002\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\u000c0\t2\n\u0008\u0002\u0010\r\u001a\u0004\u0018\u00010\u000e2\u0008\u0008\u0002\u0010\u000f\u001a\u00020\u00102\n\u0008\u0002\u0010\u0011\u001a\u0004\u0018\u00010\u00122\u0008\u0008\u0002\u0010\u0013\u001a\u00020\u0014H\u00c6\u0001J\u0013\u00102\u001a\u00020\u00102\u0008\u00103\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u00104\u001a\u000205H\u00d6\u0001J\t\u00106\u001a\u00020\u0014H\u00d6\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0017\u0010\u0018R\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0019\u0010\u001aR\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001b\u0010\u001cR\u0017\u0010\u0008\u001a\u0008\u0012\u0004\u0012\u00020\n0\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001d\u0010\u001eR\u0017\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\u000c0\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001f\u0010\u001eR\u0013\u0010\r\u001a\u0004\u0018\u00010\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008 \u0010!R\u0011\u0010\u000f\u001a\u00020\u0010\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\"\u0010#R\u0013\u0010\u0011\u001a\u0004\u0018\u00010\u0012\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008$\u0010%R\u0011\u0010\u0013\u001a\u00020\u0014\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008&\u0010\'\u00a8\u00067"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;",
        "",
        "frame",
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;",
        "asset",
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;",
        "bitmap",
        "Landroid/graphics/Bitmap;",
        "trail",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$TracePoint;",
        "items",
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemDefinition;",
        "battle",
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveBattle;",
        "worldMap",
        "",
        "worldPosition",
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVWorldPosition;",
        "message",
        "",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;Landroid/graphics/Bitmap;Ljava/util/List;Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveBattle;ZLcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVWorldPosition;Ljava/lang/String;)V",
        "getFrame",
        "()Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;",
        "getAsset",
        "()Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;",
        "getBitmap",
        "()Landroid/graphics/Bitmap;",
        "getTrail",
        "()Ljava/util/List;",
        "getItems",
        "getBattle",
        "()Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveBattle;",
        "getWorldMap",
        "()Z",
        "getWorldPosition",
        "()Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVWorldPosition;",
        "getMessage",
        "()Ljava/lang/String;",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "component7",
        "component8",
        "component9",
        "copy",
        "equals",
        "other",
        "hashCode",
        "",
        "toString",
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
.field private final asset:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;

.field private final battle:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveBattle;

.field private final bitmap:Landroid/graphics/Bitmap;

.field private final frame:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;

.field private final items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemDefinition;",
            ">;"
        }
    .end annotation
.end field

.field private final message:Ljava/lang/String;

.field private final trail:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$TracePoint;",
            ">;"
        }
    .end annotation
.end field

.field private final worldMap:Z

.field private final worldPosition:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVWorldPosition;


# direct methods
.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;Landroid/graphics/Bitmap;Ljava/util/List;Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveBattle;ZLcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVWorldPosition;Ljava/lang/String;)V
    .locals 1
    .param p1, "frame"    # Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;
    .param p2, "asset"    # Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;
    .param p3, "bitmap"    # Landroid/graphics/Bitmap;
    .param p4, "trail"    # Ljava/util/List;
    .param p5, "items"    # Ljava/util/List;
    .param p6, "battle"    # Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveBattle;
    .param p7, "worldMap"    # Z
    .param p8, "worldPosition"    # Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVWorldPosition;
    .param p9, "message"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;",
            "Landroid/graphics/Bitmap;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$TracePoint;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemDefinition;",
            ">;",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveBattle;",
            "Z",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVWorldPosition;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    const-string v0, "trail"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "items"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "message"

    invoke-static {p9, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->frame:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;

    .line 35
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->asset:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;

    .line 36
    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->bitmap:Landroid/graphics/Bitmap;

    .line 37
    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->trail:Ljava/util/List;

    .line 38
    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->items:Ljava/util/List;

    .line 39
    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->battle:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveBattle;

    .line 40
    iput-boolean p7, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->worldMap:Z

    .line 41
    iput-object p8, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->worldPosition:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVWorldPosition;

    .line 42
    iput-object p9, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->message:Ljava/lang/String;

    .line 33
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;Landroid/graphics/Bitmap;Ljava/util/List;Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveBattle;ZLcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVWorldPosition;Ljava/lang/String;ILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;
    .locals 10

    move-object v0, p0

    move/from16 v1, p10

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_0

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->frame:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;

    goto :goto_0

    :cond_0
    move-object v2, p1

    :goto_0
    and-int/lit8 v3, v1, 0x2

    if-eqz v3, :cond_1

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->asset:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;

    goto :goto_1

    :cond_1
    move-object v3, p2

    :goto_1
    and-int/lit8 v4, v1, 0x4

    if-eqz v4, :cond_2

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->bitmap:Landroid/graphics/Bitmap;

    goto :goto_2

    :cond_2
    move-object v4, p3

    :goto_2
    and-int/lit8 v5, v1, 0x8

    if-eqz v5, :cond_3

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->trail:Ljava/util/List;

    goto :goto_3

    :cond_3
    move-object v5, p4

    :goto_3
    and-int/lit8 v6, v1, 0x10

    if-eqz v6, :cond_4

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->items:Ljava/util/List;

    goto :goto_4

    :cond_4
    move-object v6, p5

    :goto_4
    and-int/lit8 v7, v1, 0x20

    if-eqz v7, :cond_5

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->battle:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveBattle;

    goto :goto_5

    :cond_5
    move-object/from16 v7, p6

    :goto_5
    and-int/lit8 v8, v1, 0x40

    if-eqz v8, :cond_6

    iget-boolean v8, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->worldMap:Z

    goto :goto_6

    :cond_6
    move/from16 v8, p7

    :goto_6
    and-int/lit16 v9, v1, 0x80

    if-eqz v9, :cond_7

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->worldPosition:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVWorldPosition;

    goto :goto_7

    :cond_7
    move-object/from16 v9, p8

    :goto_7
    and-int/lit16 v1, v1, 0x100

    if-eqz v1, :cond_8

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->message:Ljava/lang/String;

    goto :goto_8

    :cond_8
    move-object/from16 v1, p9

    :goto_8
    move-object p1, v2

    move-object p2, v3

    move-object p3, v4

    move-object p4, v5

    move-object p5, v6

    move-object/from16 p6, v7

    move/from16 p7, v8

    move-object/from16 p8, v9

    move-object/from16 p9, v1

    invoke-virtual/range {p0 .. p9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->copy(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;Landroid/graphics/Bitmap;Ljava/util/List;Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveBattle;ZLcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVWorldPosition;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->frame:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;

    return-object v0
.end method

.method public final component2()Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->asset:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;

    return-object v0
.end method

.method public final component3()Landroid/graphics/Bitmap;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->bitmap:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public final component4()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$TracePoint;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->trail:Ljava/util/List;

    return-object v0
.end method

.method public final component5()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemDefinition;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->items:Ljava/util/List;

    return-object v0
.end method

.method public final component6()Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveBattle;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->battle:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveBattle;

    return-object v0
.end method

.method public final component7()Z
    .locals 1

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->worldMap:Z

    return v0
.end method

.method public final component8()Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVWorldPosition;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->worldPosition:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVWorldPosition;

    return-object v0
.end method

.method public final component9()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->message:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;Landroid/graphics/Bitmap;Ljava/util/List;Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveBattle;ZLcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVWorldPosition;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;",
            "Landroid/graphics/Bitmap;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$TracePoint;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemDefinition;",
            ">;",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveBattle;",
            "Z",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVWorldPosition;",
            "Ljava/lang/String;",
            ")",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;"
        }
    .end annotation

    const-string v0, "trail"

    move-object/from16 v11, p4

    invoke-static {v11, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "items"

    move-object/from16 v12, p5

    invoke-static {v12, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "message"

    move-object/from16 v13, p9

    invoke-static {v13, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;

    move-object v1, v0

    move-object v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    invoke-direct/range {v1 .. v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;Landroid/graphics/Bitmap;Ljava/util/List;Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveBattle;ZLcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVWorldPosition;Ljava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->frame:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->frame:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    return v2

    :cond_2
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->asset:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->asset:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    return v2

    :cond_3
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->bitmap:Landroid/graphics/Bitmap;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->bitmap:Landroid/graphics/Bitmap;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    return v2

    :cond_4
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->trail:Ljava/util/List;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->trail:Ljava/util/List;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    return v2

    :cond_5
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->items:Ljava/util/List;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->items:Ljava/util/List;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    return v2

    :cond_6
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->battle:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveBattle;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->battle:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveBattle;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    return v2

    :cond_7
    iget-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->worldMap:Z

    iget-boolean v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->worldMap:Z

    if-eq v3, v4, :cond_8

    return v2

    :cond_8
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->worldPosition:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVWorldPosition;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->worldPosition:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVWorldPosition;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_9

    return v2

    :cond_9
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->message:Ljava/lang/String;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->message:Ljava/lang/String;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    return v2

    :cond_a
    return v0
.end method

.method public final getAsset()Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;
    .locals 1

    .line 35
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->asset:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;

    return-object v0
.end method

.method public final getBattle()Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveBattle;
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->battle:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveBattle;

    return-object v0
.end method

.method public final getBitmap()Landroid/graphics/Bitmap;
    .locals 1

    .line 36
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->bitmap:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public final getFrame()Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;
    .locals 1

    .line 34
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->frame:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;

    return-object v0
.end method

.method public final getItems()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemDefinition;",
            ">;"
        }
    .end annotation

    .line 38
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->items:Ljava/util/List;

    return-object v0
.end method

.method public final getMessage()Ljava/lang/String;
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->message:Ljava/lang/String;

    return-object v0
.end method

.method public final getTrail()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$TracePoint;",
            ">;"
        }
    .end annotation

    .line 37
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->trail:Ljava/util/List;

    return-object v0
.end method

.method public final getWorldMap()Z
    .locals 1

    .line 40
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->worldMap:Z

    return v0
.end method

.method public final getWorldPosition()Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVWorldPosition;
    .locals 1

    .line 41
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->worldPosition:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVWorldPosition;

    return-object v0
.end method

.method public hashCode()I
    .locals 4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->frame:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->frame:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;->hashCode()I

    move-result v0

    :goto_0
    mul-int/lit8 v2, v0, 0x1f

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->asset:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;

    if-nez v3, :cond_1

    move v3, v1

    goto :goto_1

    :cond_1
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->asset:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;->hashCode()I

    move-result v3

    :goto_1
    add-int/2addr v2, v3

    mul-int/lit8 v0, v2, 0x1f

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->bitmap:Landroid/graphics/Bitmap;

    if-nez v3, :cond_2

    move v3, v1

    goto :goto_2

    :cond_2
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->hashCode()I

    move-result v3

    :goto_2
    add-int/2addr v0, v3

    mul-int/lit8 v2, v0, 0x1f

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->trail:Ljava/util/List;

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    add-int/2addr v2, v3

    mul-int/lit8 v0, v2, 0x1f

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->items:Ljava/util/List;

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    add-int/2addr v0, v3

    mul-int/lit8 v2, v0, 0x1f

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->battle:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveBattle;

    if-nez v3, :cond_3

    move v3, v1

    goto :goto_3

    :cond_3
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->battle:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveBattle;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveBattle;->hashCode()I

    move-result v3

    :goto_3
    add-int/2addr v2, v3

    mul-int/lit8 v0, v2, 0x1f

    iget-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->worldMap:Z

    invoke-static {v3}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v3

    add-int/2addr v0, v3

    mul-int/lit8 v2, v0, 0x1f

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->worldPosition:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVWorldPosition;

    if-nez v3, :cond_4

    goto :goto_4

    :cond_4
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->worldPosition:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVWorldPosition;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVWorldPosition;->hashCode()I

    move-result v1

    :goto_4
    add-int/2addr v2, v1

    mul-int/lit8 v0, v2, 0x1f

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->message:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 11

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->frame:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->asset:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->bitmap:Landroid/graphics/Bitmap;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->trail:Ljava/util/List;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->items:Ljava/util/List;

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->battle:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveBattle;

    iget-boolean v6, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->worldMap:Z

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->worldPosition:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVWorldPosition;

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->message:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "RenderState(frame="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v9, ", asset="

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", bitmap="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", trail="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", items="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", battle="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", worldMap="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", worldPosition="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", message="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
