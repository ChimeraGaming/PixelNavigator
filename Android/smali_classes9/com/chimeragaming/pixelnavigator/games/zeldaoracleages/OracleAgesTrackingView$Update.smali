.class final Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;
.super Ljava/lang/Object;
.source "OracleAgesTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Update"
.end annotation


# instance fields
.field final actors:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;",
            ">;"
        }
    .end annotation
.end field

.field final animation:I

.field final avatar:Landroid/graphics/Bitmap;

.field final chests:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Chest;",
            ">;"
        }
    .end annotation
.end field

.field final direction:I

.field final dungeonAtlas:Z

.field final flags:[B

.field final group:I

.field final hearts:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Heart;",
            ">;"
        }
    .end annotation
.end field

.field final map:Landroid/graphics/Bitmap;

.field final metatiles:Landroid/graphics/Bitmap;

.field final offscreen:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ProjectedActor;",
            ">;"
        }
    .end annotation
.end field

.field final previews:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$EnemyPreview;",
            ">;"
        }
    .end annotation
.end field

.field final room:I

.field final seedTrees:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$SeedTree;",
            ">;"
        }
    .end annotation
.end field

.field final sprites:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;",
            ">;"
        }
    .end annotation
.end field

.field final swords:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;",
            ">;"
        }
    .end annotation
.end field

.field final tileChanges:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$TileChange;",
            ">;"
        }
    .end annotation
.end field

.field final treeOverlay:Landroid/graphics/Bitmap;

.field worldX:I

.field worldY:I

.field final x:I

.field final y:I


# direct methods
.method constructor <init>(IIIIIILandroid/graphics/Bitmap;Landroid/graphics/Bitmap;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/graphics/Bitmap;Ljava/util/ArrayList;Ljava/util/List;Landroid/graphics/Bitmap;[BIIZ)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIIIII",
            "Landroid/graphics/Bitmap;",
            "Landroid/graphics/Bitmap;",
            "Ljava/util/ArrayList<",
            "Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;",
            ">;",
            "Ljava/util/ArrayList<",
            "Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Chest;",
            ">;",
            "Ljava/util/ArrayList<",
            "Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Heart;",
            ">;",
            "Ljava/util/ArrayList<",
            "Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;",
            ">;",
            "Ljava/util/ArrayList<",
            "Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;",
            ">;",
            "Ljava/util/ArrayList<",
            "Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ProjectedActor;",
            ">;",
            "Ljava/util/ArrayList<",
            "Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$EnemyPreview;",
            ">;",
            "Landroid/graphics/Bitmap;",
            "Ljava/util/ArrayList<",
            "Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$TileChange;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$SeedTree;",
            ">;",
            "Landroid/graphics/Bitmap;",
            "[BIIZ)V"
        }
    .end annotation

    .line 1473
    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1474
    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->group:I

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->room:I

    iput v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->x:I

    iput v4, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->y:I

    move v5, p5

    iput v5, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->direction:I

    move v5, p6

    iput v5, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->animation:I

    .line 1475
    move/from16 v5, p23

    iput-boolean v5, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->dungeonAtlas:Z

    .line 1476
    const/4 v5, 0x2

    if-ge v1, v5, :cond_0

    and-int/lit8 v6, v2, 0xf

    mul-int/lit16 v6, v6, 0xa0

    goto :goto_0

    :cond_0
    move/from16 v6, p21

    :goto_0
    add-int/2addr v6, v3

    iput v6, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->worldX:I

    .line 1477
    if-ge v1, v5, :cond_1

    shr-int/lit8 v1, v2, 0x4

    mul-int/lit16 v1, v1, 0x80

    goto :goto_1

    :cond_1
    move/from16 v1, p22

    :goto_1
    add-int/2addr v1, v4

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->worldY:I

    .line 1478
    move-object v1, p7

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->avatar:Landroid/graphics/Bitmap;

    move-object v1, p8

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->map:Landroid/graphics/Bitmap;

    move-object/from16 v1, p9

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->actors:Ljava/util/ArrayList;

    move-object/from16 v1, p10

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->chests:Ljava/util/ArrayList;

    move-object/from16 v1, p11

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->hearts:Ljava/util/ArrayList;

    move-object/from16 v1, p12

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->sprites:Ljava/util/ArrayList;

    .line 1479
    move-object/from16 v1, p13

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->swords:Ljava/util/ArrayList;

    move-object/from16 v1, p14

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->offscreen:Ljava/util/ArrayList;

    move-object/from16 v1, p15

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->previews:Ljava/util/ArrayList;

    .line 1480
    move-object/from16 v1, p16

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->metatiles:Landroid/graphics/Bitmap;

    move-object/from16 v1, p17

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->tileChanges:Ljava/util/ArrayList;

    move-object/from16 v1, p18

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->seedTrees:Ljava/util/List;

    .line 1481
    move-object/from16 v1, p19

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->treeOverlay:Landroid/graphics/Bitmap;

    move-object/from16 v1, p20

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->flags:[B

    .line 1482
    return-void
.end method


# virtual methods
.method atlas()Z
    .locals 2

    .line 1483
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->group:I

    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
