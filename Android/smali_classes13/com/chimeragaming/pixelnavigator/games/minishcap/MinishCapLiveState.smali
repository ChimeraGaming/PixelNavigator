.class public final Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
.super Ljava/lang/Object;
.source "MinishCapMemoryReader.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00008\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\n\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008+\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001B\u00a1\u0001\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u0012\u0006\u0010\u0008\u001a\u00020\u0003\u0012\u0006\u0010\t\u001a\u00020\u0003\u0012\u0006\u0010\n\u001a\u00020\u0003\u0012\u0006\u0010\u000b\u001a\u00020\u0003\u0012\u0006\u0010\u000c\u001a\u00020\u0003\u0012\u0006\u0010\r\u001a\u00020\u000e\u0012\u000c\u0010\u000f\u001a\u0008\u0012\u0004\u0012\u00020\u00110\u0010\u0012\u000c\u0010\u0012\u001a\u0008\u0012\u0004\u0012\u00020\u00130\u0010\u0012\u000c\u0010\u0014\u001a\u0008\u0012\u0004\u0012\u00020\u000e0\u0010\u0012\u000c\u0010\u0015\u001a\u0008\u0012\u0004\u0012\u00020\u000e0\u0010\u0012\u0008\u0008\u0002\u0010\u0016\u001a\u00020\u0017\u00a2\u0006\u0004\u0008\u0018\u0010\u0019J\t\u0010.\u001a\u00020\u0003H\u00c6\u0003J\t\u0010/\u001a\u00020\u0003H\u00c6\u0003J\t\u00100\u001a\u00020\u0003H\u00c6\u0003J\t\u00101\u001a\u00020\u0003H\u00c6\u0003J\t\u00102\u001a\u00020\u0003H\u00c6\u0003J\t\u00103\u001a\u00020\u0003H\u00c6\u0003J\t\u00104\u001a\u00020\u0003H\u00c6\u0003J\t\u00105\u001a\u00020\u0003H\u00c6\u0003J\t\u00106\u001a\u00020\u0003H\u00c6\u0003J\t\u00107\u001a\u00020\u0003H\u00c6\u0003J\t\u00108\u001a\u00020\u000eH\u00c6\u0003J\u000f\u00109\u001a\u0008\u0012\u0004\u0012\u00020\u00110\u0010H\u00c6\u0003J\u000f\u0010:\u001a\u0008\u0012\u0004\u0012\u00020\u00130\u0010H\u00c6\u0003J\u000f\u0010;\u001a\u0008\u0012\u0004\u0012\u00020\u000e0\u0010H\u00c6\u0003J\u000f\u0010<\u001a\u0008\u0012\u0004\u0012\u00020\u000e0\u0010H\u00c6\u0003J\t\u0010=\u001a\u00020\u0017H\u00c6\u0003J\u00c1\u0001\u0010>\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u00032\u0008\u0008\u0002\u0010\t\u001a\u00020\u00032\u0008\u0008\u0002\u0010\n\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u000b\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u000c\u001a\u00020\u00032\u0008\u0008\u0002\u0010\r\u001a\u00020\u000e2\u000e\u0008\u0002\u0010\u000f\u001a\u0008\u0012\u0004\u0012\u00020\u00110\u00102\u000e\u0008\u0002\u0010\u0012\u001a\u0008\u0012\u0004\u0012\u00020\u00130\u00102\u000e\u0008\u0002\u0010\u0014\u001a\u0008\u0012\u0004\u0012\u00020\u000e0\u00102\u000e\u0008\u0002\u0010\u0015\u001a\u0008\u0012\u0004\u0012\u00020\u000e0\u00102\u0008\u0008\u0002\u0010\u0016\u001a\u00020\u0017H\u00c6\u0001J\u0013\u0010?\u001a\u00020\u00172\u0008\u0010@\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010A\u001a\u00020\u0003H\u00d6\u0001J\t\u0010B\u001a\u00020CH\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001a\u0010\u001bR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001c\u0010\u001bR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001d\u0010\u001bR\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001e\u0010\u001bR\u0011\u0010\u0007\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001f\u0010\u001bR\u0011\u0010\u0008\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008 \u0010\u001bR\u0011\u0010\t\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008!\u0010\u001bR\u0011\u0010\n\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\"\u0010\u001bR\u0011\u0010\u000b\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008#\u0010\u001bR\u0011\u0010\u000c\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008$\u0010\u001bR\u0011\u0010\r\u001a\u00020\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008%\u0010&R\u0017\u0010\u000f\u001a\u0008\u0012\u0004\u0012\u00020\u00110\u0010\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\'\u0010(R\u0017\u0010\u0012\u001a\u0008\u0012\u0004\u0012\u00020\u00130\u0010\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008)\u0010(R\u0017\u0010\u0014\u001a\u0008\u0012\u0004\u0012\u00020\u000e0\u0010\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008*\u0010(R\u0017\u0010\u0015\u001a\u0008\u0012\u0004\u0012\u00020\u000e0\u0010\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008+\u0010(R\u0011\u0010\u0016\u001a\u00020\u0017\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008,\u0010-\u00a8\u0006D"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;",
        "",
        "area",
        "",
        "room",
        "originX",
        "originY",
        "scrollX",
        "scrollY",
        "width",
        "height",
        "playerX",
        "playerY",
        "playerActor",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;",
        "chests",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapChest;",
        "collectibles",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;",
        "objects",
        "actors",
        "delayedActorsComplete",
        "",
        "<init>",
        "(IIIIIIIIIILcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Z)V",
        "getArea",
        "()I",
        "getRoom",
        "getOriginX",
        "getOriginY",
        "getScrollX",
        "getScrollY",
        "getWidth",
        "getHeight",
        "getPlayerX",
        "getPlayerY",
        "getPlayerActor",
        "()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;",
        "getChests",
        "()Ljava/util/List;",
        "getCollectibles",
        "getObjects",
        "getActors",
        "getDelayedActorsComplete",
        "()Z",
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
        "component13",
        "component14",
        "component15",
        "component16",
        "copy",
        "equals",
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
.field private final actors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;",
            ">;"
        }
    .end annotation
.end field

.field private final area:I

.field private final chests:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapChest;",
            ">;"
        }
    .end annotation
.end field

.field private final collectibles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;",
            ">;"
        }
    .end annotation
.end field

.field private final delayedActorsComplete:Z

.field private final height:I

.field private final objects:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;",
            ">;"
        }
    .end annotation
.end field

.field private final originX:I

.field private final originY:I

.field private final playerActor:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

.field private final playerX:I

.field private final playerY:I

.field private final room:I

.field private final scrollX:I

.field private final scrollY:I

.field private final width:I


# direct methods
.method public constructor <init>(IIIIIIIIIILcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Z)V
    .locals 16
    .param p1, "area"    # I
    .param p2, "room"    # I
    .param p3, "originX"    # I
    .param p4, "originY"    # I
    .param p5, "scrollX"    # I
    .param p6, "scrollY"    # I
    .param p7, "width"    # I
    .param p8, "height"    # I
    .param p9, "playerX"    # I
    .param p10, "playerY"    # I
    .param p11, "playerActor"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    .param p12, "chests"    # Ljava/util/List;
    .param p13, "collectibles"    # Ljava/util/List;
    .param p14, "objects"    # Ljava/util/List;
    .param p15, "actors"    # Ljava/util/List;
    .param p16, "delayedActorsComplete"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIIIIIIIII",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapChest;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;",
            ">;Z)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p11

    move-object/from16 v2, p12

    move-object/from16 v3, p13

    move-object/from16 v4, p14

    move-object/from16 v5, p15

    const-string v6, "playerActor"

    invoke-static {v1, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v6, "chests"

    invoke-static {v2, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v6, "collectibles"

    invoke-static {v3, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v6, "objects"

    invoke-static {v4, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v6, "actors"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5
    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 6
    move/from16 v6, p1

    iput v6, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->area:I

    .line 7
    move/from16 v7, p2

    iput v7, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->room:I

    .line 8
    move/from16 v8, p3

    iput v8, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->originX:I

    .line 9
    move/from16 v9, p4

    iput v9, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->originY:I

    .line 10
    move/from16 v10, p5

    iput v10, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->scrollX:I

    .line 11
    move/from16 v11, p6

    iput v11, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->scrollY:I

    .line 12
    move/from16 v12, p7

    iput v12, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->width:I

    .line 13
    move/from16 v13, p8

    iput v13, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->height:I

    .line 14
    move/from16 v14, p9

    iput v14, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->playerX:I

    .line 15
    move/from16 v15, p10

    iput v15, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->playerY:I

    .line 16
    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->playerActor:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    .line 17
    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->chests:Ljava/util/List;

    .line 18
    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->collectibles:Ljava/util/List;

    .line 19
    iput-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->objects:Ljava/util/List;

    .line 20
    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->actors:Ljava/util/List;

    .line 22
    move/from16 v1, p16

    iput-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->delayedActorsComplete:Z

    .line 5
    return-void
.end method

.method public synthetic constructor <init>(IIIIIIIIIILcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 18

    .line 5
    const v0, 0x8000

    and-int v0, p17, v0

    if-eqz v0, :cond_0

    .line 22
    const/4 v0, 0x1

    move/from16 v17, v0

    goto :goto_0

    .line 5
    :cond_0
    move/from16 v17, p16

    :goto_0
    move-object/from16 v1, p0

    move/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p9

    move/from16 v11, p10

    move-object/from16 v12, p11

    move-object/from16 v13, p12

    move-object/from16 v14, p13

    move-object/from16 v15, p14

    move-object/from16 v16, p15

    invoke-direct/range {v1 .. v17}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;-><init>(IIIIIIIIIILcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Z)V

    .line 23
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;IIIIIIIIIILcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;ZILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    .locals 17

    move-object/from16 v0, p0

    move/from16 v1, p17

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_0

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->area:I

    goto :goto_0

    :cond_0
    move/from16 v2, p1

    :goto_0
    and-int/lit8 v3, v1, 0x2

    if-eqz v3, :cond_1

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->room:I

    goto :goto_1

    :cond_1
    move/from16 v3, p2

    :goto_1
    and-int/lit8 v4, v1, 0x4

    if-eqz v4, :cond_2

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->originX:I

    goto :goto_2

    :cond_2
    move/from16 v4, p3

    :goto_2
    and-int/lit8 v5, v1, 0x8

    if-eqz v5, :cond_3

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->originY:I

    goto :goto_3

    :cond_3
    move/from16 v5, p4

    :goto_3
    and-int/lit8 v6, v1, 0x10

    if-eqz v6, :cond_4

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->scrollX:I

    goto :goto_4

    :cond_4
    move/from16 v6, p5

    :goto_4
    and-int/lit8 v7, v1, 0x20

    if-eqz v7, :cond_5

    iget v7, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->scrollY:I

    goto :goto_5

    :cond_5
    move/from16 v7, p6

    :goto_5
    and-int/lit8 v8, v1, 0x40

    if-eqz v8, :cond_6

    iget v8, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->width:I

    goto :goto_6

    :cond_6
    move/from16 v8, p7

    :goto_6
    and-int/lit16 v9, v1, 0x80

    if-eqz v9, :cond_7

    iget v9, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->height:I

    goto :goto_7

    :cond_7
    move/from16 v9, p8

    :goto_7
    and-int/lit16 v10, v1, 0x100

    if-eqz v10, :cond_8

    iget v10, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->playerX:I

    goto :goto_8

    :cond_8
    move/from16 v10, p9

    :goto_8
    and-int/lit16 v11, v1, 0x200

    if-eqz v11, :cond_9

    iget v11, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->playerY:I

    goto :goto_9

    :cond_9
    move/from16 v11, p10

    :goto_9
    and-int/lit16 v12, v1, 0x400

    if-eqz v12, :cond_a

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->playerActor:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    goto :goto_a

    :cond_a
    move-object/from16 v12, p11

    :goto_a
    and-int/lit16 v13, v1, 0x800

    if-eqz v13, :cond_b

    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->chests:Ljava/util/List;

    goto :goto_b

    :cond_b
    move-object/from16 v13, p12

    :goto_b
    and-int/lit16 v14, v1, 0x1000

    if-eqz v14, :cond_c

    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->collectibles:Ljava/util/List;

    goto :goto_c

    :cond_c
    move-object/from16 v14, p13

    :goto_c
    and-int/lit16 v15, v1, 0x2000

    if-eqz v15, :cond_d

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->objects:Ljava/util/List;

    goto :goto_d

    :cond_d
    move-object/from16 v15, p14

    :goto_d
    move-object/from16 p14, v15

    and-int/lit16 v15, v1, 0x4000

    if-eqz v15, :cond_e

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->actors:Ljava/util/List;

    goto :goto_e

    :cond_e
    move-object/from16 v15, p15

    :goto_e
    const v16, 0x8000

    and-int v1, v1, v16

    if-eqz v1, :cond_f

    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->delayedActorsComplete:Z

    goto :goto_f

    :cond_f
    move/from16 v1, p16

    :goto_f
    move/from16 p1, v2

    move/from16 p2, v3

    move/from16 p3, v4

    move/from16 p4, v5

    move/from16 p5, v6

    move/from16 p6, v7

    move/from16 p7, v8

    move/from16 p8, v9

    move/from16 p9, v10

    move/from16 p10, v11

    move-object/from16 p11, v12

    move-object/from16 p12, v13

    move-object/from16 p13, v14

    move-object/from16 p15, v15

    move/from16 p16, v1

    invoke-virtual/range {p0 .. p16}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->copy(IIIIIIIIIILcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Z)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->area:I

    return v0
.end method

.method public final component10()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->playerY:I

    return v0
.end method

.method public final component11()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->playerActor:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    return-object v0
.end method

.method public final component12()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapChest;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->chests:Ljava/util/List;

    return-object v0
.end method

.method public final component13()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->collectibles:Ljava/util/List;

    return-object v0
.end method

.method public final component14()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->objects:Ljava/util/List;

    return-object v0
.end method

.method public final component15()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->actors:Ljava/util/List;

    return-object v0
.end method

.method public final component16()Z
    .locals 1

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->delayedActorsComplete:Z

    return v0
.end method

.method public final component2()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->room:I

    return v0
.end method

.method public final component3()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->originX:I

    return v0
.end method

.method public final component4()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->originY:I

    return v0
.end method

.method public final component5()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->scrollX:I

    return v0
.end method

.method public final component6()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->scrollY:I

    return v0
.end method

.method public final component7()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->width:I

    return v0
.end method

.method public final component8()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->height:I

    return v0
.end method

.method public final component9()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->playerX:I

    return v0
.end method

.method public final copy(IIIIIIIIIILcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Z)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIIIIIIIII",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapChest;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;",
            ">;Z)",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;"
        }
    .end annotation

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    move-object/from16 v11, p11

    move-object/from16 v12, p12

    move-object/from16 v13, p13

    move-object/from16 v14, p14

    move-object/from16 v15, p15

    move/from16 v16, p16

    const-string v0, "playerActor"

    move/from16 v17, v1

    move-object/from16 v1, p11

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "chests"

    move-object/from16 v1, p12

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "collectibles"

    move-object/from16 v1, p13

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "objects"

    move-object/from16 v1, p14

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "actors"

    move-object/from16 v1, p15

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v18, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    move-object/from16 v0, v18

    move/from16 v1, v17

    invoke-direct/range {v0 .. v16}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;-><init>(IIIIIIIIIILcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Z)V

    return-object v18
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->area:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->area:I

    if-eq v3, v4, :cond_2

    return v2

    :cond_2
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->room:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->room:I

    if-eq v3, v4, :cond_3

    return v2

    :cond_3
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->originX:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->originX:I

    if-eq v3, v4, :cond_4

    return v2

    :cond_4
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->originY:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->originY:I

    if-eq v3, v4, :cond_5

    return v2

    :cond_5
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->scrollX:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->scrollX:I

    if-eq v3, v4, :cond_6

    return v2

    :cond_6
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->scrollY:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->scrollY:I

    if-eq v3, v4, :cond_7

    return v2

    :cond_7
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->width:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->width:I

    if-eq v3, v4, :cond_8

    return v2

    :cond_8
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->height:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->height:I

    if-eq v3, v4, :cond_9

    return v2

    :cond_9
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->playerX:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->playerX:I

    if-eq v3, v4, :cond_a

    return v2

    :cond_a
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->playerY:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->playerY:I

    if-eq v3, v4, :cond_b

    return v2

    :cond_b
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->playerActor:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->playerActor:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c

    return v2

    :cond_c
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->chests:Ljava/util/List;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->chests:Ljava/util/List;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_d

    return v2

    :cond_d
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->collectibles:Ljava/util/List;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->collectibles:Ljava/util/List;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_e

    return v2

    :cond_e
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->objects:Ljava/util/List;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->objects:Ljava/util/List;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_f

    return v2

    :cond_f
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->actors:Ljava/util/List;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->actors:Ljava/util/List;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_10

    return v2

    :cond_10
    iget-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->delayedActorsComplete:Z

    iget-boolean v1, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->delayedActorsComplete:Z

    if-eq v3, v1, :cond_11

    return v2

    :cond_11
    return v0
.end method

.method public final getActors()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;",
            ">;"
        }
    .end annotation

    .line 20
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->actors:Ljava/util/List;

    return-object v0
.end method

.method public final getArea()I
    .locals 1

    .line 6
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->area:I

    return v0
.end method

.method public final getChests()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapChest;",
            ">;"
        }
    .end annotation

    .line 17
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->chests:Ljava/util/List;

    return-object v0
.end method

.method public final getCollectibles()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;",
            ">;"
        }
    .end annotation

    .line 18
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->collectibles:Ljava/util/List;

    return-object v0
.end method

.method public final getDelayedActorsComplete()Z
    .locals 1

    .line 22
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->delayedActorsComplete:Z

    return v0
.end method

.method public final getHeight()I
    .locals 1

    .line 13
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->height:I

    return v0
.end method

.method public final getObjects()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;",
            ">;"
        }
    .end annotation

    .line 19
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->objects:Ljava/util/List;

    return-object v0
.end method

.method public final getOriginX()I
    .locals 1

    .line 8
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->originX:I

    return v0
.end method

.method public final getOriginY()I
    .locals 1

    .line 9
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->originY:I

    return v0
.end method

.method public final getPlayerActor()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    .locals 1

    .line 16
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->playerActor:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    return-object v0
.end method

.method public final getPlayerX()I
    .locals 1

    .line 14
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->playerX:I

    return v0
.end method

.method public final getPlayerY()I
    .locals 1

    .line 15
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->playerY:I

    return v0
.end method

.method public final getRoom()I
    .locals 1

    .line 7
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->room:I

    return v0
.end method

.method public final getScrollX()I
    .locals 1

    .line 10
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->scrollX:I

    return v0
.end method

.method public final getScrollY()I
    .locals 1

    .line 11
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->scrollY:I

    return v0
.end method

.method public final getWidth()I
    .locals 1

    .line 12
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->width:I

    return v0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->area:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->room:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->originX:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->originY:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->scrollX:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->scrollY:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->width:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->height:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->playerX:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->playerY:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->playerActor:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->chests:Ljava/util/List;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->collectibles:Ljava/util/List;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->objects:Ljava/util/List;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->actors:Ljava/util/List;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->delayedActorsComplete:Z

    invoke-static {v2}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v2

    add-int/2addr v1, v2

    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 18

    move-object/from16 v0, p0

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->area:I

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->room:I

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->originX:I

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->originY:I

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->scrollX:I

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->scrollY:I

    iget v7, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->width:I

    iget v8, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->height:I

    iget v9, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->playerX:I

    iget v10, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->playerY:I

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->playerActor:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->chests:Ljava/util/List;

    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->collectibles:Ljava/util/List;

    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->objects:Ljava/util/List;

    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->actors:Ljava/util/List;

    move-object/from16 v16, v15

    iget-boolean v15, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->delayedActorsComplete:Z

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v17, v15

    const-string v15, "MinishCapLiveState(area="

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", room="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", originX="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", originY="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", scrollX="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", scrollY="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", width="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", height="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", playerX="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", playerY="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", playerActor="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", chests="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", collectibles="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", objects="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", actors="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, v16

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", delayedActorsComplete="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, v17

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
