.class final Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;
.super Ljava/lang/Object;
.source "MarioDeluxeTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Update"
.end annotation


# instance fields
.field final cameraX:I

.field final cameraY:I

.field final entry:Lorg/json/JSONObject;

.field final group:Ljava/lang/String;

.field final liveSprites:Lorg/json/JSONArray;

.field final liveValid:Z

.field final map:Landroid/graphics/Bitmap;

.field final mode:I

.field final overview:Landroid/graphics/Bitmap;

.field final playerSize:I

.field final playerState:I

.field final stage:I

.field final sublevel:I

.field final tileAtlas:Landroid/graphics/Bitmap;

.field final tilePages:[[B

.field final x:I

.field final y:I


# direct methods
.method constructor <init>(Ljava/lang/String;IIIIIIILandroid/graphics/Bitmap;Landroid/graphics/Bitmap;[[BLandroid/graphics/Bitmap;Lorg/json/JSONObject;Lorg/json/JSONArray;ZII)V
    .locals 2

    .line 504
    move-object v0, p0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 505
    move-object v1, p1

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->group:Ljava/lang/String;

    move v1, p2

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->stage:I

    move v1, p3

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->sublevel:I

    move v1, p4

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->x:I

    move v1, p5

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->y:I

    move v1, p6

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->cameraX:I

    move v1, p7

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->cameraY:I

    .line 506
    move v1, p8

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->mode:I

    move-object v1, p9

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->map:Landroid/graphics/Bitmap;

    move-object v1, p10

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->tileAtlas:Landroid/graphics/Bitmap;

    move-object v1, p11

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->tilePages:[[B

    move-object v1, p12

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->overview:Landroid/graphics/Bitmap;

    move-object v1, p13

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->entry:Lorg/json/JSONObject;

    move-object/from16 v1, p14

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->liveSprites:Lorg/json/JSONArray;

    move/from16 v1, p15

    iput-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->liveValid:Z

    move/from16 v1, p16

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->playerSize:I

    move/from16 v1, p17

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/supermariodeluxe/MarioDeluxeTrackingView$Update;->playerState:I

    .line 507
    return-void
.end method
