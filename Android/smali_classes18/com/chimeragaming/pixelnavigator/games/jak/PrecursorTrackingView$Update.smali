.class final Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;
.super Ljava/lang/Object;
.source "PrecursorTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Update"
.end annotation


# instance fields
.field final actors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;",
            ">;"
        }
    .end annotation
.end field

.field final animation:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Animation;

.field final bitmap:Landroid/graphics/Bitmap;

.field final blueVentStates:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final brokenCrates:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final claimed:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;

.field final frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

.field final inactiveEco:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field rewardPositions:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;",
            ">;"
        }
    .end annotation
.end field

.field final scene:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

.field final sprites:[Landroid/graphics/Bitmap;

.field final ventSprites:[Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;Landroid/graphics/Bitmap;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;[Landroid/graphics/Bitmap;Ljava/util/List;)V
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;",
            "Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;",
            "Landroid/graphics/Bitmap;",
            "Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;",
            "[",
            "Landroid/graphics/Bitmap;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;",
            ">;)V"
        }
    .end annotation

    .line 2207
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v7

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v9

    .line 2208
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v11

    .line 2207
    const/4 v8, 0x0

    const/4 v10, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    invoke-direct/range {v0 .. v11}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;-><init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;Landroid/graphics/Bitmap;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;[Landroid/graphics/Bitmap;Ljava/util/List;Ljava/util/Set;[Landroid/graphics/Bitmap;Ljava/util/Map;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Animation;Ljava/util/Set;)V

    .line 2209
    return-void
.end method

.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;Landroid/graphics/Bitmap;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;[Landroid/graphics/Bitmap;Ljava/util/List;Ljava/util/Set;[Landroid/graphics/Bitmap;Ljava/util/Map;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Animation;Ljava/util/Set;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;",
            "Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;",
            "Landroid/graphics/Bitmap;",
            "Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;",
            "[",
            "Landroid/graphics/Bitmap;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;[",
            "Landroid/graphics/Bitmap;",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Boolean;",
            ">;",
            "Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Animation;",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 2214
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2204
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->rewardPositions:Ljava/util/Map;

    .line 2215
    iput-object p11, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->brokenCrates:Ljava/util/Set;

    .line 2216
    iput-object p10, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->animation:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Animation;

    .line 2217
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

    .line 2218
    iput-object p9, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->blueVentStates:Ljava/util/Map;

    .line 2219
    iput-object p7, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->inactiveEco:Ljava/util/Set;

    .line 2220
    iput-object p8, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->ventSprites:[Landroid/graphics/Bitmap;

    .line 2221
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    .line 2222
    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->bitmap:Landroid/graphics/Bitmap;

    .line 2223
    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->claimed:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;

    .line 2224
    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->sprites:[Landroid/graphics/Bitmap;

    .line 2225
    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->actors:Ljava/util/List;

    .line 2226
    return-void
.end method
