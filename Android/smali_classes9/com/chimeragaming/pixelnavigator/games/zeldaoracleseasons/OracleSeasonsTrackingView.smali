.class public final Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;
.super Landroid/view/View;
.source "OracleSeasonsTrackingView.java"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;,
        Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;,
        Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonAtlas;,
        Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonFloor;,
        Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$TileChange;,
        Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;,
        Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Chest;,
        Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Heart;,
        Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Portal;,
        Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$EnemyPreview;,
        Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;,
        Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ProjectedActor;,
        Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;,
        Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Placement;,
        Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$SeedTree;
    }
.end annotation


# static fields
.field private static final PACKAGE:Ljava/lang/String; = "games/zelda_oracle_of_seasons/maps/oracle_of_seasons_maps_usa.zip"


# instance fields
.field private volatile active:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;

.field private cameraAnimating:Z

.field private cameraFrameTime:J

.field private current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

.field private detected:Z

.field private dungeonFit:Z

.field private embedded:Z

.field private followAfterMovement:Z

.field private following:Z

.field private final gestures:Landroid/view/GestureDetector;

.field private itemPopupExpires:J

.field private itemPopupIcon:Landroid/graphics/Bitmap;

.field private itemPopupName:Ljava/lang/String;

.field private makuGuardUntil:J

.field private makuPendingGroup:I

.field private makuPendingRoom:I

.field private makuPendingSince:J

.field private makuPendingX:I

.field private makuPendingY:I

.field private manualZoom:Z

.field private mapOnly:Z

.field private message:Ljava/lang/String;

.field private onMapTap:Ljava/lang/Runnable;

.field private final paint:Landroid/graphics/Paint;

.field private panX:F

.field private panY:F

.field private final pinch:Landroid/view/ScaleGestureDetector;

.field private final preferences:Landroid/content/SharedPreferences;

.field private roomZoom:F

.field private targetPanX:F

.field private targetPanY:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 4

    .line 45
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 21
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    .line 28
    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->following:Z

    .line 33
    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->makuPendingGroup:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->makuPendingRoom:I

    .line 37
    const-string v0, "Waiting for Oracle of Seasons"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->message:Ljava/lang/String;

    .line 45
    const/4 v0, 0x7

    const/16 v2, 0x11

    const/4 v3, 0x2

    invoke-static {v3, v0, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->setBackgroundColor(I)V

    .line 46
    const-string v0, "pixelnavigator_settings"

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->preferences:Landroid/content/SharedPreferences;

    .line 47
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->preferences:Landroid/content/SharedPreferences;

    const-string v2, "oracle_seasons.map_only"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->mapOnly:Z

    .line 48
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->preferences:Landroid/content/SharedPreferences;

    const-string v1, "oracle_seasons.room_zoom"

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->roomZoom:F

    .line 49
    new-instance v0, Landroid/view/ScaleGestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$1;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    .line 68
    new-instance v0, Landroid/view/GestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$2;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$2;-><init>(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->gestures:Landroid/view/GestureDetector;

    .line 82
    return-void
.end method

.method static synthetic access$000(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;)F
    .locals 0

    .line 19
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->scale()F

    move-result p0

    return p0
.end method

.method static synthetic access$100(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;)Z
    .locals 0

    .line 19
    iget-boolean p0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->dungeonFit:Z

    return p0
.end method

.method static synthetic access$1002(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;Z)Z
    .locals 0

    .line 19
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->followAfterMovement:Z

    return p1
.end method

.method static synthetic access$102(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;Z)Z
    .locals 0

    .line 19
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->dungeonFit:Z

    return p1
.end method

.method static synthetic access$1102(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;Z)Z
    .locals 0

    .line 19
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->cameraAnimating:Z

    return p1
.end method

.method static synthetic access$1200(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;)Z
    .locals 0

    .line 19
    iget-boolean p0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->mapOnly:Z

    return p0
.end method

.method static synthetic access$1300(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;)Ljava/lang/Runnable;
    .locals 0

    .line 19
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->onMapTap:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$1400(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;FF)Z
    .locals 0

    .line 19
    invoke-direct {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->showItemAt(FF)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1500(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;)Landroid/view/ScaleGestureDetector;
    .locals 0

    .line 19
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    return-object p0
.end method

.method static synthetic access$1600(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;)V
    .locals 0

    .line 19
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->center()V

    return-void
.end method

.method static synthetic access$1700(I)Landroid/graphics/Bitmap;
    .locals 0

    .line 19
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->previewMarker(I)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;)F
    .locals 0

    .line 19
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->mapTop()F

    move-result p0

    return p0
.end method

.method static synthetic access$300(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;)F
    .locals 0

    .line 19
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->roomZoom:F

    return p0
.end method

.method static synthetic access$302(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;F)F
    .locals 0

    .line 19
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->roomZoom:F

    return p1
.end method

.method static synthetic access$400(FFF)F
    .locals 0

    .line 19
    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->clamp(FFF)F

    move-result p0

    return p0
.end method

.method static synthetic access$500(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;)Landroid/content/SharedPreferences;
    .locals 0

    .line 19
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->preferences:Landroid/content/SharedPreferences;

    return-object p0
.end method

.method static synthetic access$600(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;)F
    .locals 0

    .line 19
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panX:F

    return p0
.end method

.method static synthetic access$602(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;F)F
    .locals 0

    .line 19
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panX:F

    return p1
.end method

.method static synthetic access$624(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;F)F
    .locals 1

    .line 19
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panX:F

    sub-float/2addr v0, p1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panX:F

    return v0
.end method

.method static synthetic access$700(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;)F
    .locals 0

    .line 19
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panY:F

    return p0
.end method

.method static synthetic access$702(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;F)F
    .locals 0

    .line 19
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panY:F

    return p1
.end method

.method static synthetic access$724(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;F)F
    .locals 1

    .line 19
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panY:F

    sub-float/2addr v0, p1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panY:F

    return v0
.end method

.method static synthetic access$802(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;Z)Z
    .locals 0

    .line 19
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->manualZoom:Z

    return p1
.end method

.method static synthetic access$902(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;Z)Z
    .locals 0

    .line 19
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->following:Z

    return p1
.end method

.method private apply(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;)V
    .locals 18

    .line 1034
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    .line 1035
    nop

    .line 1036
    if-eqz v2, :cond_0

    .line 1037
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->scale()F

    move-result v4

    .line 1038
    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panX:F

    iget v6, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->worldX:I

    int-to-float v6, v6

    mul-float/2addr v6, v4

    add-float/2addr v5, v6

    .line 1039
    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panY:F

    iget v7, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->worldY:I

    int-to-float v7, v7

    mul-float/2addr v7, v4

    add-float/2addr v6, v7

    goto :goto_0

    .line 1036
    :cond_0
    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 1041
    :goto_0
    const/4 v7, 0x1

    if-eqz v2, :cond_2

    iget v8, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->group:I

    iget v9, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->group:I

    if-ne v8, v9, :cond_2

    iget v8, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->room:I

    iget v9, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->room:I

    if-eq v8, v9, :cond_1

    goto :goto_1

    :cond_1
    const/4 v8, 0x0

    goto :goto_2

    :cond_2
    :goto_1
    move v8, v7

    .line 1042
    :goto_2
    if-nez v8, :cond_4

    iget v9, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->x:I

    iget v10, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->x:I

    if-ne v9, v10, :cond_4

    iget v9, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->y:I

    iget v10, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->y:I

    if-eq v9, v10, :cond_3

    goto :goto_3

    :cond_3
    const/4 v9, 0x0

    goto :goto_4

    :cond_4
    :goto_3
    move v9, v7

    .line 1043
    :goto_4
    if-eqz v2, :cond_6

    iget v10, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->x:I

    iget v11, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->x:I

    if-eq v10, v11, :cond_5

    goto :goto_5

    :cond_5
    const/4 v10, 0x0

    goto :goto_6

    :cond_6
    :goto_5
    move v10, v7

    .line 1044
    :goto_6
    if-eqz v2, :cond_8

    iget v11, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->y:I

    iget v12, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->y:I

    if-eq v11, v12, :cond_7

    goto :goto_7

    :cond_7
    const/4 v11, 0x0

    goto :goto_8

    :cond_8
    :goto_7
    move v11, v7

    .line 1045
    :goto_8
    const/4 v12, 0x4

    if-eqz v2, :cond_9

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->atlas()Z

    move-result v13

    if-eqz v13, :cond_9

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->atlas()Z

    move-result v13

    if-eqz v13, :cond_9

    iget v13, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->group:I

    iget v14, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->group:I

    if-ne v13, v14, :cond_9

    iget v13, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->room:I

    and-int/lit8 v13, v13, 0xf

    iget v14, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->room:I

    and-int/lit8 v14, v14, 0xf

    sub-int/2addr v13, v14

    .line 1047
    invoke-static {v13}, Ljava/lang/Math;->abs(I)I

    move-result v13

    iget v14, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->room:I

    shr-int/2addr v14, v12

    iget v15, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->room:I

    shr-int/2addr v15, v12

    sub-int/2addr v14, v15

    .line 1048
    invoke-static {v14}, Ljava/lang/Math;->abs(I)I

    move-result v14

    add-int/2addr v13, v14

    if-ne v13, v7, :cond_9

    move v13, v7

    goto :goto_9

    :cond_9
    const/4 v13, 0x0

    .line 1049
    :goto_9
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v14

    .line 1050
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->atlas()Z

    move-result v16

    const/16 v3, 0xa0

    if-eqz v16, :cond_11

    .line 1051
    iget v7, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->group:I

    const/4 v4, 0x2

    if-ge v7, v4, :cond_a

    iget v7, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->room:I

    and-int/lit8 v7, v7, 0xf

    mul-int/2addr v7, v3

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->x:I

    add-int/2addr v7, v3

    goto :goto_a

    :cond_a
    iget v7, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->worldX:I

    .line 1052
    :goto_a
    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->group:I

    if-ge v3, v4, :cond_b

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->room:I

    shr-int/2addr v3, v12

    const/16 v4, 0x80

    mul-int/2addr v3, v4

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->y:I

    add-int/2addr v3, v4

    goto :goto_b

    :cond_b
    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->worldY:I

    .line 1053
    :goto_b
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->makuAtlas()Z

    move-result v4

    if-nez v4, :cond_d

    if-eqz v2, :cond_d

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->atlas()Z

    move-result v4

    if-eqz v4, :cond_d

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->group:I

    iget v12, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->group:I

    if-ne v4, v12, :cond_d

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->worldX:I

    iget v12, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->room:I

    and-int/lit8 v12, v12, 0xf

    move/from16 v17, v11

    const/16 v11, 0xa0

    mul-int/2addr v12, v11

    iget v11, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->x:I

    add-int/2addr v12, v11

    if-ne v4, v12, :cond_c

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->worldY:I

    iget v11, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->room:I

    const/4 v12, 0x4

    shr-int/2addr v11, v12

    const/16 v12, 0x80

    mul-int/2addr v11, v12

    iget v12, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->y:I

    add-int/2addr v11, v12

    if-eq v4, v11, :cond_e

    :cond_c
    const/4 v4, 0x1

    goto :goto_c

    :cond_d
    move/from16 v17, v11

    :cond_e
    const/4 v4, 0x0

    .line 1056
    :goto_c
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->makuAtlas()Z

    move-result v11

    if-nez v11, :cond_10

    if-nez v13, :cond_f

    if-eqz v4, :cond_10

    .line 1057
    :cond_f
    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->worldX:I

    const/16 v11, 0xa0

    invoke-static {v4, v7, v11}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->continuousPosition(III)I

    move-result v4

    iput v4, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->worldX:I

    .line 1058
    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->worldY:I

    const/16 v7, 0x80

    invoke-static {v4, v3, v7}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->continuousPosition(III)I

    move-result v3

    iput v3, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->worldY:I

    goto :goto_d

    .line 1059
    :cond_10
    iput v7, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->worldX:I

    iput v3, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->worldY:I

    goto :goto_d

    .line 1060
    :cond_11
    move/from16 v17, v11

    const/16 v7, 0x80

    move v11, v3

    iget-boolean v3, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->dungeonAtlas:Z

    if-eqz v3, :cond_14

    if-eqz v2, :cond_14

    iget-boolean v3, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->dungeonAtlas:Z

    if-eqz v3, :cond_14

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->group:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->group:I

    if-ne v3, v4, :cond_14

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->map:Landroid/graphics/Bitmap;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->map:Landroid/graphics/Bitmap;

    if-ne v3, v4, :cond_14

    .line 1062
    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->worldX:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->worldX:I

    .line 1063
    iget v12, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->group:I

    const/4 v13, 0x4

    if-lt v12, v13, :cond_12

    const/16 v11, 0x100

    .line 1062
    :cond_12
    invoke-static {v3, v4, v11}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->continuousPosition(III)I

    move-result v3

    iput v3, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->worldX:I

    .line 1064
    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->worldY:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->worldY:I

    .line 1065
    iget v11, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->group:I

    const/4 v12, 0x4

    if-lt v11, v12, :cond_13

    const/16 v7, 0xb0

    .line 1064
    :cond_13
    invoke-static {v3, v4, v7}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->continuousPosition(III)I

    move-result v3

    iput v3, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->worldY:I

    goto :goto_e

    .line 1060
    :cond_14
    :goto_d
    nop

    .line 1067
    :goto_e
    if-eqz v2, :cond_17

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->group:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->group:I

    if-eq v3, v4, :cond_17

    .line 1068
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->makuAtlas()Z

    move-result v3

    if-eqz v3, :cond_15

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->group:I

    if-eqz v3, :cond_16

    :cond_15
    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->group:I

    if-nez v3, :cond_17

    .line 1069
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->makuAtlas()Z

    move-result v3

    if-eqz v3, :cond_17

    :cond_16
    const/4 v3, 0x1

    goto :goto_f

    :cond_17
    const/4 v3, 0x0

    .line 1070
    :goto_f
    if-eqz v3, :cond_1e

    .line 1071
    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->worldX:I

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->worldX:I

    sub-int/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    .line 1072
    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->worldY:I

    iget v7, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->worldY:I

    sub-int/2addr v4, v7

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    .line 1073
    const/16 v7, 0x48

    if-gt v3, v7, :cond_19

    if-le v4, v7, :cond_18

    goto :goto_10

    :cond_18
    const/4 v3, 0x0

    goto :goto_11

    :cond_19
    :goto_10
    const/4 v3, 0x1

    .line 1074
    :goto_11
    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->makuPendingGroup:I

    iget v7, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->group:I

    if-ne v4, v7, :cond_1d

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->makuPendingRoom:I

    iget v7, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->room:I

    if-ne v4, v7, :cond_1d

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->worldX:I

    iget v7, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->makuPendingX:I

    sub-int/2addr v4, v7

    .line 1075
    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    const/16 v7, 0xc

    if-gt v4, v7, :cond_1d

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->worldY:I

    iget v11, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->makuPendingY:I

    sub-int/2addr v4, v11

    .line 1076
    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    if-le v4, v7, :cond_1a

    goto :goto_13

    .line 1081
    :cond_1a
    iget-wide v11, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->makuPendingSince:J

    sub-long v11, v14, v11

    if-eqz v3, :cond_1b

    const/16 v3, 0x15e

    goto :goto_12

    :cond_1b
    const/16 v3, 0x64

    :goto_12
    int-to-long v3, v3

    cmp-long v3, v11, v3

    if-gez v3, :cond_1c

    return-void

    .line 1082
    :cond_1c
    const/4 v3, -0x1

    iput v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->makuPendingGroup:I

    const-wide/16 v3, 0x15e

    add-long/2addr v3, v14

    iput-wide v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->makuGuardUntil:J

    goto :goto_14

    .line 1077
    :cond_1d
    :goto_13
    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->group:I

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->makuPendingGroup:I

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->room:I

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->makuPendingRoom:I

    .line 1078
    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->worldX:I

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->makuPendingX:I

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->worldY:I

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->makuPendingY:I

    .line 1079
    iput-wide v14, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->makuPendingSince:J

    return-void

    .line 1083
    :cond_1e
    if-eqz v2, :cond_20

    iget-wide v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->makuGuardUntil:J

    cmp-long v3, v14, v3

    if-gez v3, :cond_20

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->group:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->group:I

    if-ne v3, v4, :cond_20

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->room:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->room:I

    if-ne v3, v4, :cond_20

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->worldX:I

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->worldX:I

    sub-int/2addr v3, v4

    .line 1085
    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    const/16 v4, 0x18

    if-gt v3, v4, :cond_1f

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->worldY:I

    iget v7, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->worldY:I

    sub-int/2addr v3, v7

    .line 1086
    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    if-le v3, v4, :cond_21

    :cond_1f
    return-void

    .line 1083
    :cond_20
    :goto_14
    nop

    .line 1087
    :cond_21
    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    const/4 v3, 0x1

    iput-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->detected:Z

    const-string v3, "Live"

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->message:Ljava/lang/String;

    .line 1088
    if-eqz v2, :cond_22

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->map:Landroid/graphics/Bitmap;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->map:Landroid/graphics/Bitmap;

    if-eq v3, v4, :cond_24

    .line 1089
    :cond_22
    iget-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->manualZoom:Z

    if-nez v3, :cond_23

    iget-boolean v3, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->dungeonAtlas:Z

    if-eqz v3, :cond_23

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    const/16 v4, 0x100

    if-le v3, v4, :cond_23

    const/4 v3, 0x1

    goto :goto_15

    :cond_23
    const/4 v3, 0x0

    :goto_15
    iput-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->dungeonFit:Z

    .line 1090
    :cond_24
    if-eqz v8, :cond_28

    if-eqz v2, :cond_28

    .line 1091
    const/4 v3, 0x0

    iput-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->cameraAnimating:Z

    .line 1092
    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->map:Landroid/graphics/Bitmap;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->map:Landroid/graphics/Bitmap;

    if-eq v3, v4, :cond_27

    .line 1093
    const/4 v3, 0x0

    cmpl-float v4, v5, v3

    if-ltz v4, :cond_25

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->getWidth()I

    move-result v3

    int-to-float v3, v3

    cmpg-float v3, v5, v3

    if-gtz v3, :cond_25

    .line 1094
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->mapTop()F

    move-result v3

    cmpl-float v3, v6, v3

    if-ltz v3, :cond_25

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    cmpg-float v3, v6, v3

    if-gtz v3, :cond_25

    .line 1095
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->scale()F

    move-result v3

    .line 1096
    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->worldX:I

    int-to-float v4, v4

    mul-float/2addr v4, v3

    sub-float/2addr v5, v4

    iput v5, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panX:F

    .line 1097
    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->worldY:I

    int-to-float v4, v4

    mul-float/2addr v4, v3

    sub-float/2addr v6, v4

    iput v6, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panY:F

    goto :goto_16

    .line 1098
    :cond_25
    iget-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->following:Z

    if-eqz v3, :cond_26

    .line 1099
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->scale()F

    move-result v3

    .line 1100
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->getWidth()I

    move-result v4

    int-to-float v4, v4

    const/4 v7, 0x0

    invoke-static {v5, v7, v4}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->clamp(FFF)F

    move-result v4

    iget v5, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->worldX:I

    int-to-float v5, v5

    mul-float/2addr v5, v3

    sub-float/2addr v4, v5

    iput v4, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panX:F

    .line 1101
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->mapTop()F

    move-result v4

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->getHeight()I

    move-result v5

    int-to-float v5, v5

    invoke-static {v6, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->clamp(FFF)F

    move-result v4

    iget v5, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->worldY:I

    int-to-float v5, v5

    mul-float/2addr v5, v3

    sub-float/2addr v4, v5

    iput v4, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panY:F

    goto :goto_17

    .line 1098
    :cond_26
    :goto_16
    nop

    .line 1104
    :cond_27
    :goto_17
    iget-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->following:Z

    if-eqz v3, :cond_28

    .line 1105
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->desiredPanX()F

    move-result v3

    iput v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->targetPanX:F

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->desiredPanY()F

    move-result v3

    iput v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->targetPanY:F

    .line 1106
    const/4 v3, 0x1

    iput-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->cameraAnimating:Z

    iput-wide v14, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->cameraFrameTime:J

    .line 1109
    :cond_28
    if-nez v8, :cond_29

    if-eqz v9, :cond_29

    iget-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->followAfterMovement:Z

    if-eqz v3, :cond_29

    const/4 v3, 0x1

    goto :goto_18

    :cond_29
    const/4 v3, 0x0

    .line 1110
    :goto_18
    if-eqz v3, :cond_2a

    const/4 v4, 0x1

    iput-boolean v4, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->following:Z

    const/4 v4, 0x0

    iput-boolean v4, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->followAfterMovement:Z

    .line 1111
    :cond_2a
    iget-boolean v4, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->following:Z

    if-eqz v4, :cond_30

    .line 1112
    if-nez v2, :cond_2b

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->center()V

    goto :goto_19

    .line 1113
    :cond_2b
    if-eqz v3, :cond_2c

    .line 1114
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->desiredPanX()F

    move-result v1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->targetPanX:F

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->desiredPanY()F

    move-result v1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->targetPanY:F

    .line 1115
    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->cameraAnimating:Z

    iput-wide v14, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->cameraFrameTime:J

    goto :goto_19

    .line 1116
    :cond_2c
    iget-boolean v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->cameraAnimating:Z

    if-eqz v2, :cond_2d

    .line 1117
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->desiredPanX()F

    move-result v1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->targetPanX:F

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->desiredPanY()F

    move-result v1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->targetPanY:F

    goto :goto_19

    .line 1118
    :cond_2d
    if-eqz v9, :cond_2e

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->atlas()Z

    move-result v2

    if-nez v2, :cond_2e

    .line 1119
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->desiredPanX()F

    move-result v1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->targetPanX:F

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->desiredPanY()F

    move-result v1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->targetPanY:F

    .line 1120
    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->cameraAnimating:Z

    iput-wide v14, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->cameraFrameTime:J

    goto :goto_19

    .line 1122
    :cond_2e
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->atlas()Z

    move-result v1

    if-eqz v1, :cond_30

    .line 1123
    if-eqz v10, :cond_2f

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->centerX()V

    .line 1124
    :cond_2f
    if-eqz v17, :cond_30

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->centerY()V

    .line 1127
    :cond_30
    :goto_19
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->invalidate()V

    .line 1128
    return-void
.end method

.method private static bitmap([B)Landroid/graphics/Bitmap;
    .locals 2

    .line 248
    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    array-length v1, p0

    invoke-static {p0, v0, v1}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private static buildDungeonMap(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;II)Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonAtlas;
    .locals 20

    .line 932
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 933
    const/4 v4, 0x1

    const/16 v6, 0x100

    if-lt v2, v6, :cond_0

    move v7, v4

    goto :goto_0

    :cond_0
    const/4 v7, 0x0

    .line 934
    :goto_0
    const/4 v8, 0x4

    if-lt v1, v8, :cond_1

    goto :goto_1

    :cond_1
    const/16 v6, 0xa0

    :goto_1
    if-lt v1, v8, :cond_2

    const/16 v8, 0xb0

    goto :goto_2

    :cond_2
    const/16 v8, 0x80

    .line 935
    :goto_2
    if-eqz v7, :cond_3

    const/4 v9, 0x0

    goto :goto_3

    :cond_3
    const/16 v9, 0x30

    :goto_3
    if-eqz v7, :cond_4

    const/4 v10, 0x0

    goto :goto_4

    :cond_4
    const/16 v10, 0x18

    .line 936
    :goto_4
    nop

    .line 937
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->dungeonFloors:Ljava/util/ArrayList;

    invoke-virtual {v11}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v11

    const/16 v13, 0x8

    const/4 v14, 0x0

    :goto_5
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_6

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonFloor;

    .line 938
    iget v12, v15, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonFloor;->group:I

    if-ne v12, v1, :cond_5

    iget v12, v15, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonFloor;->dungeon:I

    if-ne v12, v2, :cond_5

    .line 939
    invoke-virtual {v3, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 940
    iget v12, v15, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonFloor;->minColumn:I

    invoke-static {v13, v12}, Ljava/lang/Math;->min(II)I

    move-result v13

    iget v12, v15, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonFloor;->maxColumn:I

    invoke-static {v14, v12}, Ljava/lang/Math;->max(II)I

    move-result v14

    .line 938
    :cond_5
    goto :goto_5

    .line 942
    :cond_6
    new-instance v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$$ExternalSyntheticLambda0;

    invoke-direct {v11}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v3, v11}, Ljava/util/ArrayList;->sort(Ljava/util/Comparator;)V

    .line 943
    nop

    .line 944
    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v11

    const/4 v12, 0x0

    :goto_6
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_7

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonFloor;

    iget v5, v15, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonFloor;->maxRow:I

    iget v15, v15, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonFloor;->minRow:I

    sub-int/2addr v5, v15

    add-int/2addr v5, v4

    mul-int/2addr v5, v8

    add-int/2addr v5, v10

    add-int/2addr v12, v5

    goto :goto_6

    .line 945
    :cond_7
    sub-int/2addr v14, v13

    add-int/2addr v14, v4

    mul-int/2addr v14, v6

    add-int/2addr v14, v9

    .line 946
    sget-object v5, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    invoke-static {v14, v12, v5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v5

    .line 947
    new-instance v11, Landroid/graphics/Canvas;

    invoke-direct {v11, v5}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 948
    const/4 v12, 0x7

    const/16 v14, 0x11

    const/4 v15, 0x2

    invoke-static {v15, v12, v14}, Landroid/graphics/Color;->rgb(III)I

    move-result v12

    invoke-virtual {v11, v12}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 949
    new-instance v12, Landroid/graphics/Paint;

    invoke-direct {v12}, Landroid/graphics/Paint;-><init>()V

    const/4 v14, 0x0

    invoke-virtual {v12, v14}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 950
    new-instance v14, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonAtlas;

    invoke-direct {v14, v1, v2, v5}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonAtlas;-><init>(IILandroid/graphics/Bitmap;)V

    .line 951
    nop

    .line 952
    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    :goto_7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonFloor;

    .line 953
    if-nez v7, :cond_9

    .line 954
    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5}, Landroid/graphics/Paint;-><init>()V

    const/4 v15, -0x1

    invoke-virtual {v5, v15}, Landroid/graphics/Paint;->setColor(I)V

    .line 955
    const-string v15, "monospace"

    invoke-static {v15, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v15

    invoke-virtual {v5, v15}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 v15, 0x41a00000    # 20.0f

    invoke-virtual {v5, v15}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 956
    iget v15, v3, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonFloor;->baseFloor:I

    iget v4, v3, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonFloor;->floor:I

    add-int/2addr v15, v4

    .line 957
    const/4 v4, 0x3

    if-ge v15, v4, :cond_8

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 p1, v1

    const-string v1, "B"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    rsub-int/lit8 v4, v15, 0x3

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    goto :goto_8

    :cond_8
    move-object/from16 p1, v1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v15, v15, -0x2

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "F"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    :goto_8
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 958
    add-int/lit8 v4, v2, 0x1c

    int-to-float v4, v4

    const/high16 v15, 0x40800000    # 4.0f

    invoke-virtual {v11, v1, v15, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_9

    .line 953
    :cond_9
    move-object/from16 p1, v1

    .line 960
    :goto_9
    iget-object v1, v3, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonFloor;->positions:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 961
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 962
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [I

    .line 963
    const/4 v15, 0x0

    aget v17, v4, v15

    sub-int v17, v17, v13

    mul-int v17, v17, v6

    add-int v15, v9, v17

    const/16 v17, 0x1

    aget v4, v4, v17

    move-object/from16 v17, v1

    iget v1, v3, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonFloor;->minRow:I

    sub-int/2addr v4, v1

    mul-int/2addr v4, v8

    add-int/2addr v4, v2

    .line 964
    iget-object v1, v14, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonAtlas;->positions:Ljava/util/HashMap;

    move/from16 v18, v6

    iget v6, v3, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonFloor;->floor:I

    const/16 v16, 0x8

    shl-int/lit8 v6, v6, 0x8

    or-int/2addr v6, v5

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    move/from16 v19, v7

    filled-new-array {v15, v4}, [I

    move-result-object v7

    invoke-virtual {v1, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 965
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->assets:Ljava/util/HashMap;

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget v7, v3, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonFloor;->group:I

    .line 966
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v7, v5}, [Ljava/lang/Object;

    move-result-object v5

    .line 965
    const-string v7, "maps/rooms/%1x%02x.png"

    invoke-static {v6, v7, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    .line 967
    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->bitmap([B)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 968
    if-nez v1, :cond_a

    move-object/from16 v1, v17

    move/from16 v6, v18

    move/from16 v7, v19

    goto :goto_a

    .line 969
    :cond_a
    int-to-float v5, v15

    int-to-float v4, v4

    invoke-virtual {v11, v1, v5, v4, v12}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 970
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 971
    move-object/from16 v1, v17

    move/from16 v6, v18

    move/from16 v7, v19

    goto/16 :goto_a

    .line 972
    :cond_b
    move/from16 v18, v6

    move/from16 v19, v7

    const/16 v16, 0x8

    iget v1, v3, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonFloor;->maxRow:I

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonFloor;->minRow:I

    sub-int/2addr v1, v3

    const/4 v3, 0x1

    add-int/2addr v1, v3

    mul-int/2addr v1, v8

    add-int/2addr v1, v10

    add-int/2addr v2, v1

    .line 973
    move-object/from16 v1, p1

    move v4, v3

    goto/16 :goto_7

    .line 974
    :cond_c
    return-object v14
.end method

.method private captureMakuTree(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;Landroid/graphics/Bitmap;Ljava/util/ArrayList;)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;",
            "Landroid/graphics/Bitmap;",
            "Ljava/util/ArrayList<",
            "Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;",
            ">;)V"
        }
    .end annotation

    .line 993
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 994
    iget-wide v2, p1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->lastTreeCapture:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x1f4

    cmp-long v2, v2, v4

    if-ltz v2, :cond_8

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    const/16 v3, 0xa0

    if-ne v2, v3, :cond_8

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    const/16 v3, 0x80

    if-eq v2, v3, :cond_0

    goto/16 :goto_4

    .line 995
    :cond_0
    nop

    .line 996
    invoke-virtual {p3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/16 v6, 0x48

    const/16 v7, 0x8c

    const/16 v8, 0x14

    if-eqz v5, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;

    iget v9, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;->x:I

    if-lt v9, v8, :cond_1

    iget v8, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;->x:I

    if-ge v8, v7, :cond_1

    iget v7, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;->y:I

    if-ltz v7, :cond_1

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;->y:I

    if-ge v5, v6, :cond_1

    .line 997
    add-int/lit8 v4, v4, 0x1

    .line 996
    :cond_1
    goto :goto_0

    .line 998
    :cond_2
    const/16 v2, 0x8

    if-ge v4, v2, :cond_3

    return-void

    .line 999
    :cond_3
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v4, 0x1

    invoke-virtual {p2, v2, v4}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object p2

    .line 1000
    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, p2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 1001
    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4}, Landroid/graphics/Paint;-><init>()V

    .line 1002
    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 1003
    invoke-virtual {p3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_1
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;

    iget v9, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;->x:I

    if-lt v9, v8, :cond_4

    iget v9, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;->x:I

    if-ge v9, v7, :cond_4

    iget v9, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;->y:I

    if-ltz v9, :cond_4

    iget v9, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;->y:I

    if-ge v9, v6, :cond_4

    .line 1005
    iget-object v9, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;->image:Landroid/graphics/Bitmap;

    iget v10, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;->x:I

    int-to-float v10, v10

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;->y:I

    int-to-float v5, v5

    invoke-virtual {v2, v9, v10, v5, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 1003
    :cond_4
    goto :goto_1

    .line 1006
    :cond_5
    iput-object p2, p1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->makuTreePreview:Landroid/graphics/Bitmap;

    .line 1007
    iput-wide v0, p1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->lastTreeCapture:J

    .line 1008
    iget-wide v4, p1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->lastTreeSave:J

    sub-long v4, v0, v4

    const-wide/16 v6, 0x7d0

    cmp-long p3, v4, v6

    if-ltz p3, :cond_7

    .line 1009
    :try_start_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->getContext()Landroid/content/Context;

    move-result-object p3

    const-string v2, "oracle_seasons_maku_tree.png"

    invoke-virtual {p3, v2, v3}, Landroid/content/Context;->openFileOutput(Ljava/lang/String;I)Ljava/io/FileOutputStream;

    move-result-object p3
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1011
    :try_start_1
    sget-object v2, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v3, 0x64

    invoke-virtual {p2, v2, v3, p3}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 1012
    iput-wide v0, p1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->lastTreeSave:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1013
    if-eqz p3, :cond_7

    :try_start_2
    invoke-virtual {p3}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_3

    .line 1009
    :catchall_0
    move-exception p1

    if-eqz p3, :cond_6

    :try_start_3
    invoke-virtual {p3}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p2

    :try_start_4
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6
    :goto_2
    throw p1
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    .line 1013
    :catch_0
    move-exception p1

    .line 1015
    :cond_7
    :goto_3
    return-void

    .line 994
    :cond_8
    :goto_4
    return-void
.end method

.method private center()V
    .locals 1

    .line 1155
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    if-nez v0, :cond_0

    return-void

    .line 1156
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->cameraAnimating:Z

    .line 1157
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->centerX()V

    .line 1158
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->centerY()V

    .line 1159
    return-void
.end method

.method private centerX()V
    .locals 1

    .line 1173
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->desiredPanX()F

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panX:F

    .line 1174
    :cond_0
    return-void
.end method

.method private centerY()V
    .locals 1

    .line 1161
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->desiredPanY()F

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panY:F

    .line 1162
    :cond_0
    return-void
.end method

.method private static clamp(FFF)F
    .locals 0

    .line 265
    invoke-static {p2, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method

.method private static continuousPosition(III)I
    .locals 8

    .line 1131
    sub-int v0, p1, p0

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    .line 1132
    const/4 v1, -0x1

    move v3, p1

    move v2, v1

    :goto_0
    const/4 v4, 0x1

    if-gt v2, v4, :cond_2

    .line 1133
    move v5, v1

    :goto_1
    if-gt v5, v4, :cond_1

    .line 1134
    mul-int v6, v2, p2

    add-int/2addr v6, p1

    mul-int/lit16 v7, v5, 0x100

    add-int/2addr v6, v7

    .line 1135
    sub-int v7, v6, p0

    invoke-static {v7}, Ljava/lang/Math;->abs(I)I

    move-result v7

    .line 1136
    if-ge v7, v0, :cond_0

    move v3, v6

    move v0, v7

    .line 1133
    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 1132
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1138
    :cond_2
    const/16 p0, 0x48

    if-gt v0, p0, :cond_3

    move p1, v3

    :cond_3
    return p1
.end method

.method private desiredPanX()F
    .locals 5

    .line 1176
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->scale()F

    move-result v0

    .line 1177
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->worldX:I

    int-to-float v1, v1

    .line 1178
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v0

    .line 1179
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->getWidth()I

    move-result v3

    int-to-float v3, v3

    cmpg-float v3, v2, v3

    const/high16 v4, 0x40000000    # 2.0f

    if-gtz v3, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    sub-float/2addr v0, v2

    div-float/2addr v0, v4

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v4

    mul-float/2addr v1, v0

    sub-float v0, v2, v1

    :goto_0
    return v0
.end method

.method private desiredPanY()F
    .locals 6

    .line 1164
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->scale()F

    move-result v0

    .line 1165
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->worldY:I

    int-to-float v1, v1

    .line 1166
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->map:Landroid/graphics/Bitmap;

    .line 1167
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v0

    .line 1168
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->mapTop()F

    move-result v4

    sub-float/2addr v3, v4

    cmpg-float v3, v2, v3

    const/high16 v4, 0x40000000    # 2.0f

    if-gtz v3, :cond_0

    .line 1169
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->mapTop()F

    move-result v0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->mapTop()F

    move-result v3

    sub-float/2addr v1, v3

    sub-float/2addr v1, v2

    div-float/2addr v1, v4

    add-float/2addr v0, v1

    goto :goto_0

    .line 1170
    :cond_0
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->mapTop()F

    move-result v2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->mapTop()F

    move-result v5

    sub-float/2addr v3, v5

    div-float/2addr v3, v4

    add-float/2addr v2, v3

    mul-float/2addr v1, v0

    sub-float v0, v2, v1

    .line 1168
    :goto_0
    return v0
.end method

.method private dp(F)F
    .locals 1

    .line 1141
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    return p1
.end method

.method private drawChest(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Chest;FFF)V
    .locals 16

    .line 1356
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Chest;->preview:Landroid/graphics/Bitmap;

    const/high16 v4, 0x40000000    # 2.0f

    const/16 v5, 0xff

    const/4 v6, -0x1

    const-wide v7, 0x3f7cac083126e979L    # 0.007

    const v9, 0x3d8f5c29    # 0.07f

    const/high16 v10, 0x3f800000    # 1.0f

    const/high16 v11, 0x41800000    # 16.0f

    if-eqz v3, :cond_0

    .line 1357
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v12

    long-to-double v12, v12

    mul-double/2addr v12, v7

    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v7

    double-to-float v3, v7

    mul-float/2addr v3, v9

    add-float/2addr v3, v10

    .line 1358
    mul-float v7, p6, v11

    invoke-direct {v0, v11}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->dp(F)F

    move-result v8

    invoke-static {v7, v8}, Ljava/lang/Math;->max(FF)F

    move-result v7

    mul-float/2addr v7, v3

    .line 1359
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1360
    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Chest;->preview:Landroid/graphics/Bitmap;

    new-instance v3, Landroid/graphics/RectF;

    div-float/2addr v7, v4

    sub-float v4, p4, v7

    sub-float v5, p5, v7

    add-float v6, p4, v7

    add-float v7, p5, v7

    invoke-direct {v3, v4, v5, v6, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v1, v2, v5, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1362
    return-void

    .line 1364
    :cond_0
    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Chest;->x:I

    add-int/lit8 v3, v3, -0x8

    const/4 v12, 0x0

    invoke-static {v12, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    iget v13, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Chest;->y:I

    add-int/lit8 v13, v13, -0x8

    invoke-static {v12, v13}, Ljava/lang/Math;->max(II)I

    move-result v12

    .line 1365
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v13

    iget v14, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Chest;->x:I

    add-int/lit8 v14, v14, 0x8

    invoke-static {v13, v14}, Ljava/lang/Math;->min(II)I

    move-result v13

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v14

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Chest;->y:I

    add-int/lit8 v2, v2, 0x8

    invoke-static {v14, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 1366
    if-le v13, v3, :cond_2

    if-gt v2, v12, :cond_1

    goto :goto_0

    .line 1367
    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v14

    long-to-double v14, v14

    mul-double/2addr v14, v7

    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v7

    double-to-float v7, v7

    mul-float/2addr v7, v9

    add-float/2addr v7, v10

    .line 1368
    mul-float v8, p6, v11

    invoke-direct {v0, v11}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->dp(F)F

    move-result v9

    invoke-static {v8, v9}, Ljava/lang/Math;->max(FF)F

    move-result v8

    mul-float/2addr v8, v7

    .line 1369
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v6}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v6, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1370
    new-instance v5, Landroid/graphics/Rect;

    invoke-direct {v5, v3, v12, v13, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v2, Landroid/graphics/RectF;

    div-float/2addr v8, v4

    sub-float v3, p4, v8

    sub-float v4, p5, v8

    add-float v6, p4, v8

    add-float v7, p5, v8

    invoke-direct {v2, v3, v4, v6, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v4, p2

    invoke-virtual {v1, v4, v5, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1372
    return-void

    .line 1366
    :cond_2
    :goto_0
    return-void
.end method

.method private drawItem(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFZ)V
    .locals 4

    .line 1375
    const/high16 v0, 0x41800000    # 16.0f

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->dp(F)F

    move-result v0

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-static {p5, v0}, Ljava/lang/Math;->max(FF)F

    move-result p5

    .line 1376
    if-eqz p6, :cond_0

    const p6, 0x3dcccccd    # 0.1f

    goto :goto_0

    :cond_0
    const p6, 0x3d8f5c29    # 0.07f

    :goto_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    long-to-double v0, v0

    const-wide v2, 0x3f80624dd2f1a9fcL    # 0.008

    mul-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float v0, v0

    mul-float/2addr p6, v0

    const/high16 v0, 0x3f800000    # 1.0f

    add-float/2addr p6, v0

    mul-float/2addr p5, p6

    .line 1377
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p6

    int-to-float p6, p6

    mul-float/2addr p6, p5

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, p5

    .line 1378
    new-instance p5, Landroid/graphics/RectF;

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr p6, v1

    sub-float v2, p3, p6

    div-float/2addr v0, v1

    sub-float v1, p4, v0

    add-float/2addr p3, p6

    add-float/2addr p4, v0

    invoke-direct {p5, v2, v1, p3, p4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1379
    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    const/4 p4, -0x1

    invoke-virtual {p3, p4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    const/16 p4, 0xff

    invoke-virtual {p3, p4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1380
    const/4 p3, 0x0

    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p5, p4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1381
    return-void
.end method

.method private drawItemPopup(Landroid/graphics/Canvas;)V
    .locals 16

    .line 1384
    move-object/from16 v0, p0

    move-object/from16 v7, p1

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->itemPopupName:Ljava/lang/String;

    if-eqz v1, :cond_2

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iget-wide v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->itemPopupExpires:J

    cmp-long v1, v1, v3

    if-ltz v1, :cond_0

    goto/16 :goto_0

    .line 1385
    :cond_0
    const/high16 v1, 0x42200000    # 40.0f

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->dp(F)F

    move-result v1

    const/high16 v2, 0x41600000    # 14.0f

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->dp(F)F

    move-result v2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v0, v8}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->dp(F)F

    move-result v3

    const/high16 v4, 0x41a00000    # 20.0f

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->dp(F)F

    move-result v4

    .line 1386
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    const-string v6, "monospace"

    const/4 v9, 0x1

    invoke-static {v6, v9}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1387
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v5, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1388
    const/high16 v9, 0x40000000    # 2.0f

    mul-float v5, v2, v9

    add-float/2addr v5, v1

    add-float/2addr v5, v3

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->itemPopupName:Ljava/lang/String;

    invoke-virtual {v6, v10}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v6

    add-float/2addr v5, v6

    .line 1389
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->getWidth()I

    move-result v6

    int-to-float v6, v6

    const v10, 0x3f6147ae    # 0.88f

    mul-float/2addr v6, v10

    div-float/2addr v6, v5

    const/high16 v5, 0x40200000    # 2.5f

    invoke-static {v5, v6}, Ljava/lang/Math;->min(FF)F

    move-result v5

    .line 1390
    mul-float v10, v1, v5

    mul-float v11, v2, v5

    mul-float/2addr v3, v5

    .line 1391
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    mul-float/2addr v4, v5

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1392
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->itemPopupName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    .line 1393
    add-float v2, v10, v11

    add-float/2addr v2, v3

    add-float/2addr v2, v11

    add-float/2addr v2, v1

    .line 1394
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v1, v2

    div-float/2addr v1, v9

    .line 1395
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->mapTop()F

    move-result v2

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->getHeight()I

    move-result v4

    int-to-float v4, v4

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->mapTop()F

    move-result v5

    sub-float/2addr v4, v5

    sub-float/2addr v4, v10

    div-float/2addr v4, v9

    add-float v12, v2, v4

    .line 1396
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v13, -0x1

    invoke-virtual {v2, v13}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v4, 0xff

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 1397
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->itemPopupIcon:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_1

    .line 1398
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->itemPopupIcon:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float v2, v10, v2

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->itemPopupIcon:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float v4, v10, v4

    invoke-static {v2, v4}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 1399
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->itemPopupIcon:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v2

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->itemPopupIcon:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v5, v2

    .line 1400
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->itemPopupIcon:Landroid/graphics/Bitmap;

    new-instance v6, Landroid/graphics/RectF;

    sub-float v14, v10, v4

    div-float/2addr v14, v9

    add-float/2addr v14, v1

    sub-float v15, v10, v5

    div-float/2addr v15, v9

    add-float/2addr v15, v12

    add-float/2addr v4, v10

    div-float/2addr v4, v9

    add-float/2addr v4, v1

    add-float/2addr v5, v10

    div-float/2addr v5, v9

    add-float/2addr v5, v12

    invoke-direct {v6, v14, v15, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v7, v2, v5, v6, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1403
    :cond_1
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    const v4, -0x888889

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 1404
    add-float/2addr v1, v10

    add-float v2, v1, v11

    add-float v14, v2, v3

    add-float v5, v12, v10

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v3, v12

    move v4, v14

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1405
    add-float/2addr v14, v11

    .line 1406
    div-float/2addr v10, v9

    add-float/2addr v12, v10

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->ascent()F

    move-result v1

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->descent()F

    move-result v2

    add-float/2addr v1, v2

    div-float/2addr v1, v9

    sub-float/2addr v12, v1

    .line 1407
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v2, 0x23

    invoke-static {v2, v2, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->itemPopupName:Ljava/lang/String;

    invoke-direct {v0, v8}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->dp(F)F

    move-result v2

    add-float/2addr v2, v14

    invoke-direct {v0, v8}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->dp(F)F

    move-result v3

    add-float/2addr v3, v12

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1408
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v13}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->itemPopupName:Ljava/lang/String;

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v14, v12, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1409
    return-void

    .line 1384
    :cond_2
    :goto_0
    return-void
.end method

.method private static gbcChannel(D)I
    .locals 2

    .line 1029
    const-wide/16 v0, 0x0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(DD)D

    move-result-wide p0

    const-wide v0, 0x3fdd1745d1745d17L    # 0.45454545454545453

    invoke-static {p0, p1, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide p0

    const-wide/high16 v0, 0x403f000000000000L    # 31.0

    mul-double/2addr p0, v0

    invoke-static {p0, p1}, Ljava/lang/Math;->round(D)J

    move-result-wide p0

    long-to-int p0, p0

    .line 1030
    const/16 p1, 0x1f

    invoke-static {p1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 p1, 0x0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    mul-int/lit8 p1, p0, 0x8

    div-int/lit8 p0, p0, 0x4

    add-int/2addr p1, p0

    return p1
.end method

.method private static gbcColor([BI)I
    .locals 12

    .line 1020
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->u([BI)I

    move-result v0

    add-int/lit8 p1, p1, 0x1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->u([BI)I

    move-result p0

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    .line 1021
    and-int/lit8 p1, p0, 0x1f

    int-to-double v0, p1

    const-wide/high16 v2, 0x403f000000000000L    # 31.0

    div-double/2addr v0, v2

    const-wide v4, 0x3ffb333333333333L    # 1.7

    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    shr-int/lit8 p1, p0, 0x5

    and-int/lit8 p1, p1, 0x1f

    int-to-double v6, p1

    div-double/2addr v6, v2

    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v6

    .line 1022
    shr-int/lit8 p0, p0, 0xa

    and-int/lit8 p0, p0, 0x1f

    int-to-double p0, p0

    div-double/2addr p0, v2

    invoke-static {p0, p1, v4, v5}, Ljava/lang/Math;->pow(DD)D

    move-result-wide p0

    .line 1023
    const-wide v2, 0x3fea3d70a3d70a3dL    # 0.82

    mul-double/2addr v2, v0

    const-wide v4, 0x3fceb851eb851eb8L    # 0.24

    mul-double/2addr v4, v6

    add-double/2addr v2, v4

    const-wide v4, 0x3faeb851eb851eb8L    # 0.06

    mul-double/2addr v4, p0

    sub-double/2addr v2, v4

    const-wide v4, 0x3fee147ae147ae14L    # 0.94

    mul-double/2addr v2, v4

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->gbcChannel(D)I

    move-result v2

    const-wide/high16 v8, 0x3fc0000000000000L    # 0.125

    mul-double/2addr v8, v0

    const-wide v10, 0x3fe547ae147ae148L    # 0.665

    mul-double/2addr v10, v6

    add-double/2addr v8, v10

    const-wide v10, 0x3fcae147ae147ae1L    # 0.21

    mul-double/2addr v10, p0

    add-double/2addr v8, v10

    mul-double/2addr v8, v4

    .line 1024
    invoke-static {v8, v9}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->gbcChannel(D)I

    move-result v3

    const-wide v8, 0x3fc8f5c28f5c28f6L    # 0.195

    mul-double/2addr v0, v8

    const-wide v8, 0x3fb3333333333333L    # 0.075

    mul-double/2addr v6, v8

    add-double/2addr v0, v6

    const-wide v6, 0x3fe75c28f5c28f5cL    # 0.73

    mul-double/2addr p0, v6

    add-double/2addr v0, p0

    mul-double/2addr v0, v4

    .line 1025
    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->gbcChannel(D)I

    move-result p0

    .line 1023
    invoke-static {v2, v3, p0}, Landroid/graphics/Color;->rgb(III)I

    move-result p0

    return p0
.end method

.method private static iconKey(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 257
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x20

    const/16 v1, 0x5f

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static itemIconKey(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 259
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 260
    const-string v1, "rupee"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string p0, "rupees"

    return-object p0

    .line 261
    :cond_0
    const-string v1, "ring"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, " ring l"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 262
    :cond_1
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->iconKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 261
    :cond_2
    :goto_0
    return-object v1
.end method

.method private label(Landroid/graphics/Canvas;Ljava/lang/String;FFIF)V
    .locals 2

    .line 1459
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    const-string v0, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p5, v0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1460
    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    invoke-direct {p0, p6}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->dp(F)F

    move-result p6

    invoke-virtual {p5, p6}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, p5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1461
    return-void
.end method

.method static synthetic lambda$buildDungeonMap$7(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonFloor;Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonFloor;)I
    .locals 0

    .line 942
    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonFloor;->floor:I

    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonFloor;->floor:I

    invoke-static {p1, p0}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$poll$5(IILcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;)Z
    .locals 1

    .line 647
    iget v0, p2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;->x:I

    add-int/lit8 v0, v0, 0x4

    sub-int/2addr v0, p0

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result p0

    const/16 v0, 0xa

    if-gt p0, v0, :cond_0

    iget p0, p2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;->y:I

    add-int/lit8 p0, p0, 0x8

    sub-int/2addr p0, p1

    .line 648
    invoke-static {p0}, Ljava/lang/Math;->abs(I)I

    move-result p0

    const/16 p1, 0xc

    if-gt p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 647
    :goto_0
    return p0
.end method

.method private mapTop()F
    .locals 1

    .line 1142
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->mapOnly:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/high16 v0, 0x42280000    # 42.0f

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->dp(F)F

    move-result v0

    :goto_0
    return v0
.end method

.method private static mobileCharacter(I)Z
    .locals 0

    .line 291
    sparse-switch p0, :sswitch_data_0

    .line 297
    const/4 p0, 0x0

    return p0

    .line 296
    :sswitch_0
    const/4 p0, 0x1

    return p0

    nop

    :sswitch_data_0
    .sparse-switch
        0x29 -> :sswitch_0
        0x31 -> :sswitch_0
        0x36 -> :sswitch_0
        0x37 -> :sswitch_0
        0x4d -> :sswitch_0
        0x4f -> :sswitch_0
        0x53 -> :sswitch_0
        0x54 -> :sswitch_0
        0x59 -> :sswitch_0
        0x5a -> :sswitch_0
        0x5b -> :sswitch_0
        0x5c -> :sswitch_0
        0x5d -> :sswitch_0
        0x5f -> :sswitch_0
        0x6a -> :sswitch_0
        0x89 -> :sswitch_0
        0x8b -> :sswitch_0
        0x9d -> :sswitch_0
        0xad -> :sswitch_0
        0xb8 -> :sswitch_0
        0xba -> :sswitch_0
        0xc8 -> :sswitch_0
        0xcc -> :sswitch_0
        0xcd -> :sswitch_0
    .end sparse-switch
.end method

.method private static npcCharacter(I)Z
    .locals 0

    .line 301
    sparse-switch p0, :sswitch_data_0

    .line 313
    const/4 p0, 0x0

    return p0

    .line 312
    :sswitch_0
    const/4 p0, 0x1

    return p0

    nop

    :sswitch_data_0
    .sparse-switch
        0x10 -> :sswitch_0
        0x28 -> :sswitch_0
        0x29 -> :sswitch_0
        0x2e -> :sswitch_0
        0x31 -> :sswitch_0
        0x36 -> :sswitch_0
        0x37 -> :sswitch_0
        0x38 -> :sswitch_0
        0x39 -> :sswitch_0
        0x3a -> :sswitch_0
        0x3b -> :sswitch_0
        0x3c -> :sswitch_0
        0x3d -> :sswitch_0
        0x3f -> :sswitch_0
        0x40 -> :sswitch_0
        0x41 -> :sswitch_0
        0x42 -> :sswitch_0
        0x43 -> :sswitch_0
        0x44 -> :sswitch_0
        0x45 -> :sswitch_0
        0x46 -> :sswitch_0
        0x48 -> :sswitch_0
        0x49 -> :sswitch_0
        0x4b -> :sswitch_0
        0x4c -> :sswitch_0
        0x4d -> :sswitch_0
        0x4e -> :sswitch_0
        0x4f -> :sswitch_0
        0x51 -> :sswitch_0
        0x52 -> :sswitch_0
        0x53 -> :sswitch_0
        0x54 -> :sswitch_0
        0x55 -> :sswitch_0
        0x57 -> :sswitch_0
        0x58 -> :sswitch_0
        0x59 -> :sswitch_0
        0x5a -> :sswitch_0
        0x5b -> :sswitch_0
        0x5c -> :sswitch_0
        0x5d -> :sswitch_0
        0x5f -> :sswitch_0
        0x65 -> :sswitch_0
        0x66 -> :sswitch_0
        0x68 -> :sswitch_0
        0x69 -> :sswitch_0
        0x6a -> :sswitch_0
        0x6d -> :sswitch_0
        0x72 -> :sswitch_0
        0x73 -> :sswitch_0
        0x83 -> :sswitch_0
        0x88 -> :sswitch_0
        0x89 -> :sswitch_0
        0x8b -> :sswitch_0
        0x94 -> :sswitch_0
        0x9a -> :sswitch_0
        0x9c -> :sswitch_0
        0x9d -> :sswitch_0
        0xab -> :sswitch_0
        0xad -> :sswitch_0
        0xb8 -> :sswitch_0
        0xba -> :sswitch_0
        0xbf -> :sswitch_0
        0xc4 -> :sswitch_0
        0xc8 -> :sswitch_0
        0xc9 -> :sswitch_0
        0xca -> :sswitch_0
        0xcb -> :sswitch_0
        0xcc -> :sswitch_0
        0xcd -> :sswitch_0
        0xd5 -> :sswitch_0
        0xd6 -> :sswitch_0
        0xe3 -> :sswitch_0
    .end sparse-switch
.end method

.method private static paletteOverlay(Landroid/graphics/Bitmap;[B)Landroid/graphics/Bitmap;
    .locals 12

    .line 978
    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 979
    :cond_0
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    .line 980
    mul-int v10, v8, v9

    new-array v11, v10, [I

    .line 981
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x0

    move-object v0, p0

    move-object v1, v11

    move v3, v8

    move v6, v8

    move v7, v9

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 982
    const/4 p0, 0x2

    new-array p0, p0, [I

    const/4 v0, 0x1

    const/4 v1, 0x4

    aput v1, p0, v0

    const/4 v0, 0x0

    const/16 v2, 0x8

    aput v2, p0, v0

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v3, p0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [[I

    .line 983
    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_2

    move v4, v0

    :goto_1
    if-ge v4, v1, :cond_1

    .line 984
    aget-object v5, p0, v3

    mul-int/lit8 v6, v3, 0x8

    mul-int/lit8 v7, v4, 0x2

    add-int/2addr v6, v7

    invoke-static {p1, v6}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->gbcColor([BI)I

    move-result v6

    aput v6, v5, v4

    .line 983
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 985
    :cond_2
    nop

    :goto_2
    if-ge v0, v10, :cond_3

    .line 986
    aget p1, v11, v0

    .line 987
    shr-int/lit8 v1, p1, 0x10

    and-int/lit8 v1, v1, 0x7

    aget-object v1, p0, v1

    shr-int/2addr p1, v2

    and-int/lit8 p1, p1, 0x3

    aget p1, v1, p1

    aput p1, v11, v0

    .line 985
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 989
    :cond_3
    sget-object p0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v11, v8, v9, p0}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method private poll(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;)V
    .locals 70

    .line 323
    move-object/from16 v10, p0

    move-object/from16 v11, p1

    iget-object v1, v10, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;

    if-ne v1, v11, :cond_d8

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->isShown()Z

    move-result v1

    if-nez v1, :cond_0

    move-object v2, v10

    goto/16 :goto_88

    .line 325
    :cond_0
    :try_start_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 326
    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->pair:Ljava/lang/reflect/Constructor;

    const-wide/16 v3, 0x134

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const/16 v4, 0x10

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v3, v5}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 327
    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->pair:Ljava/lang/reflect/Constructor;

    const-wide/32 v5, 0xcc49

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const/16 v7, 0x12

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v3, v7}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 328
    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->pair:Ljava/lang/reflect/Constructor;

    const-wide/32 v7, 0xd000

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const/16 v12, 0x100

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array {v3, v9}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 329
    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->pair:Ljava/lang/reflect/Constructor;

    const-wide/32 v13, 0xcf00

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const/16 v9, 0xb0

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array {v3, v9}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 330
    iget v2, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->lastGroup:I

    const/4 v3, 0x6

    const-wide/32 v17, 0xc800

    const/4 v9, 0x4

    if-ge v2, v9, :cond_2

    .line 331
    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->pair:Ljava/lang/reflect/Constructor;

    iget v13, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->lastGroup:I

    if-nez v13, :cond_1

    const-wide/32 v13, 0xc700

    goto :goto_0

    :cond_1
    move-wide/from16 v13, v17

    :goto_0
    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    filled-new-array {v13, v14}, [Ljava/lang/Object;

    move-result-object v13

    invoke-virtual {v2, v13}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 332
    :cond_2
    iget v2, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->lastGroup:I

    if-lt v2, v9, :cond_5

    .line 333
    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->pair:Ljava/lang/reflect/Constructor;

    iget v13, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->lastGroup:I

    if-eq v13, v9, :cond_4

    iget v13, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->lastGroup:I

    if-ne v13, v3, :cond_3

    goto :goto_1

    .line 334
    :cond_3
    const-wide/32 v13, 0xca00

    goto :goto_2

    :cond_4
    :goto_1
    const-wide/32 v13, 0xc900

    .line 333
    :goto_2
    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    .line 334
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    filled-new-array {v13, v14}, [Ljava/lang/Object;

    move-result-object v13

    .line 333
    invoke-virtual {v2, v13}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 335
    :cond_5
    :goto_3
    iget v2, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->scanSlot:I

    .line 336
    const/4 v13, 0x0

    move v14, v13

    :goto_4
    const-wide/16 v21, 0x100

    const/16 v15, 0xf

    const/4 v9, 0x2

    const/4 v3, 0x1

    if-ge v14, v9, :cond_6

    .line 337
    add-int/lit8 v9, v2, -0x1

    add-int/2addr v9, v14

    rem-int/2addr v9, v15

    add-int/2addr v9, v3

    .line 338
    iget-object v3, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->pair:Ljava/lang/reflect/Constructor;

    int-to-long v4, v9

    mul-long v4, v4, v21

    add-long/2addr v4, v7

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 336
    add-int/lit8 v14, v14, 0x1

    const/4 v3, 0x6

    const/16 v4, 0x10

    const-wide/32 v5, 0xcc49

    const/4 v9, 0x4

    goto :goto_4

    .line 340
    :cond_6
    add-int/lit8 v4, v2, 0x1

    rem-int/2addr v4, v15

    add-int/2addr v4, v3

    iput v4, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->scanSlot:I

    .line 341
    iget-object v4, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->read:Ljava/lang/reflect/Method;

    iget-object v5, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->client:Ljava/lang/Object;

    const-wide/16 v29, 0xfa

    invoke-static/range {v29 .. v30}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    filled-new-array {v1, v6}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v4, v5, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    .line 342
    const-wide/16 v4, 0x134

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    const-wide/32 v5, 0xcc49

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    invoke-interface {v1, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v1, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    .line 343
    if-eqz v4, :cond_d7

    array-length v14, v4

    const/16 v7, 0x10

    if-lt v14, v7, :cond_d7

    aget-byte v7, v4, v13

    const/16 v8, 0x5a

    if-ne v7, v8, :cond_d7

    aget-byte v7, v4, v3

    const/16 v8, 0x45

    if-ne v7, v8, :cond_d7

    aget-byte v7, v4, v9

    const/16 v8, 0x4c

    if-ne v7, v8, :cond_d7

    const/4 v7, 0x3

    aget-byte v8, v4, v7

    const/16 v14, 0x44

    if-ne v8, v14, :cond_d7

    const/4 v8, 0x6

    aget-byte v4, v4, v8

    const/16 v8, 0x44

    if-eq v4, v8, :cond_7

    move-object v2, v10

    goto/16 :goto_86

    .line 347
    :cond_7
    if-eqz v5, :cond_d6

    array-length v4, v5

    const/16 v8, 0x12

    if-lt v4, v8, :cond_d6

    if-eqz v6, :cond_d6

    array-length v4, v6

    const/16 v8, 0x40

    if-ge v4, v8, :cond_8

    move-object v2, v10

    goto/16 :goto_85

    .line 348
    :cond_8
    invoke-static {v5, v13}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->u([BI)I

    move-result v14

    invoke-static {v5, v7}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->u([BI)I

    move-result v8

    const/16 v4, 0xd

    invoke-static {v6, v4}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->u([BI)I

    move-result v4

    const/16 v15, 0xb

    invoke-static {v6, v15}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->u([BI)I

    move-result v3

    const/16 v12, 0x8

    invoke-static {v6, v12}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->u([BI)I

    move-result v34

    and-int/lit8 v37, v34, 0x3

    .line 349
    const/4 v12, 0x5

    invoke-static {v5, v12}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->u([BI)I

    move-result v12

    and-int/2addr v12, v7

    .line 350
    if-ne v14, v9, :cond_9

    if-ne v8, v15, :cond_9

    const/16 v35, 0x1

    goto :goto_5

    :cond_9
    move/from16 v35, v13

    .line 351
    :goto_5
    if-nez v14, :cond_a

    iput v12, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->lastOverworldSeason:I

    .line 352
    :cond_a
    if-eqz v35, :cond_b

    iget v15, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->lastOverworldSeason:I

    if-ltz v15, :cond_b

    iget v12, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->lastOverworldSeason:I

    .line 353
    :cond_b
    const/4 v15, 0x7

    if-gt v14, v15, :cond_d5

    invoke-static {v6, v13}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->u([BI)I

    move-result v15

    if-eqz v15, :cond_d5

    if-lt v14, v9, :cond_c

    const/16 v15, 0xc0

    if-le v3, v15, :cond_c

    move-object v2, v10

    goto/16 :goto_84

    .line 354
    :cond_c
    const/16 v15, 0xa0

    const/16 v13, 0x80

    if-nez v35, :cond_d

    if-nez v14, :cond_e

    const/16 v9, 0xc9

    if-eq v8, v9, :cond_d

    const/16 v9, 0xd9

    if-ne v8, v9, :cond_e

    :cond_d
    if-ge v4, v15, :cond_d4

    if-lt v3, v13, :cond_e

    move-object v2, v10

    goto/16 :goto_83

    .line 356
    :cond_e
    iput v14, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->lastGroup:I

    .line 357
    const/4 v9, 0x4

    if-ge v14, v9, :cond_17

    .line 358
    if-nez v14, :cond_f

    const-wide/32 v39, 0xc700

    goto :goto_6

    :cond_f
    move-wide/from16 v39, v17

    :goto_6
    invoke-static/range {v39 .. v40}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v1, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [B

    .line 359
    if-eqz v9, :cond_16

    array-length v13, v9

    const/16 v15, 0x100

    if-ne v13, v15, :cond_16

    .line 360
    if-nez v14, :cond_10

    const/4 v13, 0x0

    goto :goto_7

    :cond_10
    const/4 v13, 0x1

    .line 361
    :goto_7
    iget-object v15, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->roomFlags:[[B

    aget-object v15, v15, v13

    .line 362
    if-eqz v15, :cond_15

    const/4 v7, 0x0

    :goto_8
    move-object/from16 v42, v6

    const/16 v6, 0x100

    if-ge v7, v6, :cond_14

    .line 363
    aget-byte v6, v15, v7

    aget-byte v43, v9, v7

    xor-int v6, v6, v43

    and-int/lit16 v6, v6, 0xef

    if-eqz v6, :cond_13

    .line 364
    if-nez v13, :cond_11

    iget-object v6, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->remembered:Ljava/util/HashMap;

    move-object/from16 v43, v15

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-virtual {v6, v15}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move/from16 v44, v3

    goto :goto_a

    .line 365
    :cond_11
    move-object/from16 v43, v15

    const/4 v6, 0x1

    :goto_9
    const/4 v15, 0x3

    if-gt v6, v15, :cond_12

    .line 366
    iget-object v15, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->remembered:Ljava/util/HashMap;

    move/from16 v44, v3

    mul-int/lit16 v3, v6, 0x100

    add-int/2addr v3, v7

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v15, v3}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 365
    add-int/lit8 v6, v6, 0x1

    move/from16 v3, v44

    goto :goto_9

    :cond_12
    move/from16 v44, v3

    goto :goto_a

    .line 363
    :cond_13
    move/from16 v44, v3

    move-object/from16 v43, v15

    .line 362
    :goto_a
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v6, v42

    move-object/from16 v15, v43

    move/from16 v3, v44

    goto :goto_8

    :cond_14
    move/from16 v44, v3

    goto :goto_b

    :cond_15
    move/from16 v44, v3

    move-object/from16 v42, v6

    .line 368
    :goto_b
    iget-object v3, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->roomFlags:[[B

    aput-object v9, v3, v13

    goto :goto_c

    .line 359
    :cond_16
    move/from16 v44, v3

    move-object/from16 v42, v6

    goto :goto_c

    .line 357
    :cond_17
    move/from16 v44, v3

    move-object/from16 v42, v6

    .line 371
    :goto_c
    iget v3, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->objectRoom:I

    mul-int/lit16 v6, v14, 0x100

    add-int v7, v6, v8

    if-eq v3, v7, :cond_18

    const/4 v3, 0x1

    goto :goto_d

    :cond_18
    const/4 v3, 0x0

    .line 372
    :goto_d
    if-eqz v3, :cond_19

    iget-object v9, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->objectData:Ljava/util/HashMap;

    invoke-virtual {v9}, Ljava/util/HashMap;->clear()V

    iget-object v9, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->spritePages:Ljava/util/HashMap;

    invoke-virtual {v9}, Ljava/util/HashMap;->clear()V

    iput v7, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->objectRoom:I

    .line 373
    :cond_19
    const/4 v9, 0x0

    :goto_e
    const/4 v13, 0x2

    if-ge v9, v13, :cond_1b

    .line 374
    const/4 v13, 0x1

    add-int/lit8 v15, v2, -0x1

    add-int/2addr v15, v9

    const/16 v31, 0xf

    rem-int/lit8 v15, v15, 0xf

    add-int/2addr v15, v13

    .line 375
    move v13, v6

    move/from16 v43, v7

    int-to-long v6, v15

    mul-long v6, v6, v21

    const-wide/32 v29, 0xd000

    add-long v6, v6, v29

    .line 376
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    invoke-interface {v1, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, [B

    .line 377
    if-eqz v15, :cond_1a

    move/from16 v45, v2

    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->objectData:Ljava/util/HashMap;

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v2, v6, v15}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_5

    goto :goto_f

    :cond_1a
    move/from16 v45, v2

    .line 373
    :goto_f
    add-int/lit8 v9, v9, 0x1

    move v6, v13

    move/from16 v7, v43

    move/from16 v2, v45

    goto :goto_e

    .line 379
    :cond_1b
    move v13, v6

    move/from16 v43, v7

    if-eqz v3, :cond_20

    .line 381
    :try_start_1
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 382
    iget-object v6, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->pair:Ljava/lang/reflect/Constructor;

    const-wide/32 v27, 0xcc49

    invoke-static/range {v27 .. v28}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    const/16 v9, 0x12

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array {v7, v9}, [Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 383
    const/4 v6, 0x1

    :goto_10
    const/16 v7, 0x10

    if-ge v6, v7, :cond_1c

    .line 384
    iget-object v7, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->pair:Ljava/lang/reflect/Constructor;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    move v15, v3

    move v9, v4

    int-to-long v3, v6

    mul-long v3, v3, v21

    const-wide/32 v29, 0xd000

    add-long v3, v3, v29

    :try_start_2
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    move/from16 v45, v9

    const/16 v4, 0x100

    :try_start_3
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array {v3, v9}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v7, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 383
    add-int/lit8 v6, v6, 0x1

    move v3, v15

    move/from16 v4, v45

    goto :goto_10

    .line 396
    :catch_0
    move-exception v0

    move/from16 v45, v9

    goto/16 :goto_13

    .line 385
    :cond_1c
    move v15, v3

    move/from16 v45, v4

    iget-object v3, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->read:Ljava/lang/reflect/Method;

    iget-object v4, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->client:Ljava/lang/Object;

    .line 386
    const-wide/16 v6, 0x190

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    filled-new-array {v2, v6}, [Ljava/lang/Object;

    move-result-object v2

    .line 385
    invoke-virtual {v3, v4, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    .line 387
    const-wide/32 v3, 0xcc49

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    .line 388
    if-eqz v3, :cond_1f

    array-length v4, v3

    const/4 v6, 0x4

    if-lt v4, v6, :cond_1f

    .line 389
    const/4 v4, 0x0

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->u([BI)I

    move-result v6

    if-ne v6, v14, :cond_1f

    const/4 v4, 0x3

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->u([BI)I

    move-result v3

    if-ne v3, v8, :cond_1f

    .line 390
    const/4 v3, 0x1

    :goto_11
    const/16 v4, 0x10

    if-ge v3, v4, :cond_1f

    .line 391
    int-to-long v6, v3

    mul-long v6, v6, v21

    const-wide/32 v27, 0xd000

    add-long v6, v6, v27

    .line 392
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    .line 393
    if-eqz v4, :cond_1d

    array-length v9, v4

    move-object/from16 v27, v2

    const/16 v2, 0x100

    if-ne v9, v2, :cond_1e

    .line 394
    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->objectData:Ljava/util/HashMap;

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v2, v6, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_12

    .line 393
    :cond_1d
    move-object/from16 v27, v2

    .line 390
    :cond_1e
    :goto_12
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v2, v27

    goto :goto_11

    .line 396
    :catch_1
    move-exception v0

    goto :goto_13

    :catch_2
    move-exception v0

    move v15, v3

    move/from16 v45, v4

    :cond_1f
    :goto_13
    goto :goto_14

    .line 379
    :cond_20
    move v15, v3

    move/from16 v45, v4

    .line 398
    :goto_14
    const/4 v2, 0x6

    if-lt v14, v2, :cond_21

    add-int/lit8 v2, v14, -0x2

    move v9, v2

    goto :goto_15

    :cond_21
    move v9, v14

    .line 399
    :goto_15
    :try_start_4
    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->rooms:Ljava/util/HashMap;

    mul-int/lit16 v3, v9, 0x100

    add-int v4, v3, v8

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/json/JSONObject;

    .line 400
    if-nez v2, :cond_22

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$$ExternalSyntheticLambda5;

    invoke-direct {v1, v10, v11}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$$ExternalSyntheticLambda5;-><init>(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;)V

    invoke-virtual {v10, v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 401
    :cond_22
    mul-int/lit16 v6, v9, 0x400

    mul-int/lit8 v7, v8, 0x4

    add-int/2addr v6, v7

    if-nez v14, :cond_23

    move v7, v12

    goto :goto_16

    :cond_23
    const/4 v7, 0x0

    :goto_16
    add-int/2addr v6, v7

    .line 402
    iget-object v7, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->maps:Ljava/util/HashMap;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_5

    :try_start_5
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v7, v10}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/graphics/Bitmap;

    .line 403
    if-nez v7, :cond_27

    .line 404
    const-string v7, "seasonImages"

    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    .line 405
    if-eqz v7, :cond_24

    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v10

    if-le v10, v12, :cond_24

    if-nez v14, :cond_24

    .line 406
    invoke-virtual {v7, v12}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v7

    goto :goto_17

    :cond_24
    const-string v7, "image"

    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 407
    :goto_17
    iget-object v10, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->assets:Ljava/util/HashMap;

    invoke-virtual {v10, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [B

    invoke-static {v7}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->bitmap([B)Landroid/graphics/Bitmap;

    move-result-object v7

    .line 408
    if-nez v7, :cond_25

    return-void

    .line 409
    :cond_25
    iget-object v10, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->maps:Ljava/util/HashMap;

    invoke-virtual {v10}, Ljava/util/HashMap;->size()I

    move-result v10

    move/from16 v27, v4

    const/16 v4, 0x10

    if-le v10, v4, :cond_26

    iget-object v4, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->maps:Ljava/util/HashMap;

    invoke-virtual {v4}, Ljava/util/HashMap;->clear()V

    :cond_26
    iget-object v4, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->maps:Ljava/util/HashMap;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v4, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v10, v7

    goto :goto_18

    .line 403
    :cond_27
    move/from16 v27, v4

    move-object v10, v7

    .line 410
    :goto_18
    nop

    .line 411
    nop

    .line 412
    nop

    .line 413
    const/16 v28, 0x0

    const/4 v4, 0x2

    if-lt v14, v4, :cond_38

    if-eqz v35, :cond_28

    move-object/from16 v46, v10

    goto/16 :goto_21

    .line 420
    :cond_28
    const/4 v4, 0x4

    if-lt v9, v4, :cond_29

    const/16 v4, 0xc

    invoke-static {v5, v4}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->u([BI)I

    move-result v4

    goto :goto_19

    :cond_29
    const/4 v4, -0x1

    .line 421
    :goto_19
    const/4 v6, 0x4

    if-lt v9, v6, :cond_2a

    const/16 v6, 0xe

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->u([BI)I

    move-result v5

    goto :goto_1a

    :cond_2a
    const/4 v5, 0x0

    .line 422
    :goto_1a
    nop

    .line 423
    iget-object v6, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->dungeonAtlas:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonAtlas;

    if-eqz v6, :cond_2e

    iget-object v6, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->dungeonAtlas:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonAtlas;

    iget v6, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonAtlas;->group:I

    if-ne v6, v9, :cond_2e

    .line 424
    iget-object v6, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->dungeonFloors:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_1b
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_2d

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonFloor;

    .line 425
    move-object/from16 v41, v6

    iget v6, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonFloor;->group:I

    if-ne v6, v9, :cond_2b

    iget v6, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonFloor;->dungeon:I

    move-object/from16 v46, v10

    iget-object v10, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->dungeonAtlas:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonAtlas;

    iget v10, v10, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonAtlas;->dungeon:I

    if-ne v6, v10, :cond_2c

    iget-object v6, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonFloor;->positions:Ljava/util/HashMap;

    .line 427
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2c

    goto :goto_1d

    .line 425
    :cond_2b
    move-object/from16 v46, v10

    :cond_2c
    move-object/from16 v6, v41

    move-object/from16 v10, v46

    goto :goto_1b

    .line 424
    :cond_2d
    move-object/from16 v46, v10

    goto :goto_1c

    .line 423
    :cond_2e
    move-object/from16 v46, v10

    .line 428
    :goto_1c
    move-object/from16 v7, v28

    :goto_1d
    iget-object v6, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->dungeonFloors:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_1e
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_32

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonFloor;

    .line 429
    if-nez v7, :cond_30

    move-object/from16 v41, v6

    iget v6, v10, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonFloor;->group:I

    if-ne v6, v9, :cond_2f

    iget v6, v10, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonFloor;->dungeon:I

    if-ne v6, v4, :cond_2f

    iget v6, v10, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonFloor;->floor:I

    if-ne v6, v5, :cond_2f

    iget-object v6, v10, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonFloor;->positions:Ljava/util/HashMap;

    .line 430
    move/from16 v47, v4

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_31

    .line 431
    move-object v7, v10

    goto :goto_20

    .line 429
    :cond_2f
    move/from16 v47, v4

    goto :goto_1f

    :cond_30
    move/from16 v47, v4

    move-object/from16 v41, v6

    :cond_31
    :goto_1f
    move-object/from16 v6, v41

    move/from16 v4, v47

    goto :goto_1e

    .line 433
    :cond_32
    :goto_20
    if-nez v7, :cond_34

    iget-object v4, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->dungeonFloors:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_33
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_34

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonFloor;

    .line 434
    iget v6, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonFloor;->group:I

    if-ne v6, v9, :cond_33

    iget-object v6, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonFloor;->positions:Ljava/util/HashMap;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_33

    .line 435
    move-object v7, v5

    .line 437
    :cond_34
    if-eqz v7, :cond_37

    .line 438
    iget-object v4, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->dungeonAtlas:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonAtlas;

    .line 439
    if-eqz v4, :cond_35

    iget v5, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonAtlas;->group:I

    if-ne v5, v9, :cond_35

    iget v5, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonAtlas;->dungeon:I

    iget v6, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonFloor;->dungeon:I

    if-eq v5, v6, :cond_36

    .line 440
    :cond_35
    iget v4, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonFloor;->dungeon:I

    invoke-static {v11, v9, v4}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->buildDungeonMap(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;II)Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonAtlas;

    move-result-object v4

    .line 441
    iput-object v4, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->dungeonAtlas:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonAtlas;

    .line 443
    :cond_36
    iget-object v5, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonAtlas;->image:Landroid/graphics/Bitmap;

    .line 444
    nop

    .line 445
    iget-object v6, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonAtlas;->positions:Ljava/util/HashMap;

    iget v7, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonFloor;->floor:I

    const/16 v10, 0x8

    shl-int/2addr v7, v10

    or-int/2addr v7, v8

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [I

    .line 446
    const/4 v7, 0x0

    aget v10, v6, v7

    const/4 v7, 0x1

    aget v6, v6, v7

    move-object/from16 v41, v5

    move/from16 v54, v6

    move/from16 v53, v10

    move-object v10, v4

    goto :goto_25

    .line 437
    :cond_37
    move-object/from16 v10, v28

    move-object/from16 v41, v10

    const/16 v53, 0x0

    const/16 v54, 0x0

    goto :goto_25

    .line 413
    :cond_38
    move-object/from16 v46, v10

    :goto_21
    const/4 v4, 0x1

    if-ne v14, v4, :cond_39

    const/4 v4, 0x4

    goto :goto_22

    :cond_39
    move v4, v12

    .line 414
    :goto_22
    iget-object v5, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->worlds:[Landroid/graphics/Bitmap;

    aget-object v5, v5, v4

    .line 415
    if-nez v5, :cond_3b

    iget-object v5, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->assets:Ljava/util/HashMap;

    const/4 v6, 0x1

    if-eq v14, v6, :cond_3a

    .line 416
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "maps/world_0_"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ".png"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_23

    :cond_3a
    const-string v6, "maps/world_1.png"

    .line 415
    :goto_23
    invoke-virtual {v5, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->bitmap([B)Landroid/graphics/Bitmap;

    move-result-object v5

    .line 417
    iget-object v6, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->worlds:[Landroid/graphics/Bitmap;

    aput-object v5, v6, v4

    .line 418
    :cond_3b
    if-eqz v35, :cond_3c

    const/16 v4, 0x5a0

    const/16 v6, 0x600

    goto :goto_24

    :cond_3c
    const/4 v4, 0x0

    const/4 v6, 0x0

    :goto_24
    move/from16 v53, v4

    move-object/from16 v41, v5

    move/from16 v54, v6

    move-object/from16 v10, v28

    .line 449
    :goto_25
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 450
    nop

    .line 451
    const-wide/32 v5, 0xcf00

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v1, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    .line 452
    const-string v6, "layout"

    const-string v7, ""

    invoke-virtual {v2, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 453
    const-string v7, "seasonLayouts"

    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    .line 454
    if-nez v14, :cond_3d

    if-eqz v7, :cond_3d

    move/from16 v47, v3

    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-le v3, v12, :cond_3e

    .line 455
    invoke-virtual {v7, v12, v6}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto :goto_26

    .line 454
    :cond_3d
    move/from16 v47, v3

    .line 456
    :cond_3e
    :goto_26
    const/4 v3, 0x4

    if-lt v14, v3, :cond_3f

    const/16 v7, 0x10

    goto :goto_27

    :cond_3f
    const/16 v7, 0xa

    :goto_27
    if-lt v14, v3, :cond_40

    const/16 v3, 0xb

    goto :goto_28

    :cond_40
    const/16 v3, 0x8

    .line 457
    :goto_28
    if-nez v15, :cond_4e

    if-eqz v5, :cond_4e

    move-object/from16 v48, v1

    array-length v1, v5

    move/from16 v49, v9

    mul-int/lit8 v9, v3, 0x10

    if-lt v1, v9, :cond_4d

    .line 458
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v1

    mul-int v9, v7, v3

    const/16 v38, 0x2

    mul-int/lit8 v9, v9, 0x2

    if-lt v1, v9, :cond_4c

    .line 459
    const/4 v1, 0x0

    :goto_29
    if-ge v1, v3, :cond_45

    const/4 v9, 0x0

    :goto_2a
    if-ge v9, v7, :cond_44

    .line 460
    mul-int v50, v1, v7

    add-int v50, v50, v9

    .line 461
    move/from16 v51, v7

    const/16 v38, 0x2

    mul-int/lit8 v7, v50, 0x2

    move-object/from16 v50, v10

    add-int/lit8 v10, v7, 0x2

    invoke-virtual {v6, v7, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    const/16 v10, 0x10

    invoke-static {v7, v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v7

    .line 462
    mul-int/lit8 v10, v1, 0x10

    move-object/from16 v52, v6

    add-int v6, v10, v9

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->u([BI)I

    move-result v6

    .line 463
    if-eq v6, v7, :cond_43

    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$TileChange;

    .line 464
    move/from16 v55, v13

    const/4 v13, 0x2

    if-ge v14, v13, :cond_41

    and-int/lit8 v13, v8, 0xf

    move/from16 v56, v3

    const/16 v3, 0xa0

    mul-int/2addr v13, v3

    goto :goto_2b

    :cond_41
    move/from16 v56, v3

    move/from16 v13, v53

    :goto_2b
    mul-int/lit8 v3, v9, 0x10

    add-int/2addr v13, v3

    .line 465
    const/4 v3, 0x2

    if-ge v14, v3, :cond_42

    shr-int/lit8 v3, v8, 0x4

    move/from16 v57, v8

    const/16 v8, 0x80

    mul-int/2addr v3, v8

    goto :goto_2c

    :cond_42
    move/from16 v57, v8

    move/from16 v3, v54

    :goto_2c
    add-int/2addr v3, v10

    invoke-direct {v7, v13, v3, v6}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$TileChange;-><init>(III)V

    .line 463
    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2d

    :cond_43
    move/from16 v56, v3

    move/from16 v57, v8

    move/from16 v55, v13

    .line 459
    :goto_2d
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v10, v50

    move/from16 v7, v51

    move-object/from16 v6, v52

    move/from16 v13, v55

    move/from16 v3, v56

    move/from16 v8, v57

    goto :goto_2a

    :cond_44
    move/from16 v56, v3

    move-object/from16 v52, v6

    move/from16 v51, v7

    move/from16 v57, v8

    move-object/from16 v50, v10

    move/from16 v55, v13

    add-int/lit8 v1, v1, 0x1

    goto :goto_29

    .line 467
    :cond_45
    move/from16 v56, v3

    move/from16 v57, v8

    move-object/from16 v50, v10

    move/from16 v55, v13

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v3, 0x4

    if-lt v14, v3, :cond_46

    const/16 v3, 0x60

    goto :goto_2e

    :cond_46
    const/16 v3, 0x18

    :goto_2e
    if-le v1, v3, :cond_47

    invoke-virtual {v4}, Ljava/util/ArrayList;->clear()V

    .line 468
    :cond_47
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4f

    .line 469
    const-string v1, "tileset"

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 470
    mul-int/lit8 v3, v1, 0x4

    const-string v6, "seasonal"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_48

    move v6, v12

    goto :goto_2f

    :cond_48
    const/4 v6, 0x0

    :goto_2f
    add-int/2addr v3, v6

    .line 471
    iget-object v6, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->metatiles:Ljava/util/HashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/graphics/Bitmap;

    .line 472
    if-nez v6, :cond_4b

    iget-object v6, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->assets:Ljava/util/HashMap;

    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 473
    const-string v8, "seasonal"

    invoke-virtual {v2, v8}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_49

    const-string v2, "maps/tilesets/%02x_%d.png"

    goto :goto_30

    :cond_49
    const-string v2, "maps/tilesets/%02x.png"

    .line 474
    :goto_30
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array {v1, v8}, [Ljava/lang/Object;

    move-result-object v1

    .line 472
    invoke-static {v7, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->bitmap([B)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 475
    if-eqz v1, :cond_4a

    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->metatiles:Ljava/util/HashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 478
    :cond_4a
    move-object v10, v1

    goto :goto_33

    .line 472
    :cond_4b
    move-object v10, v6

    goto :goto_33

    .line 458
    :cond_4c
    move/from16 v56, v3

    move/from16 v57, v8

    move-object/from16 v50, v10

    move/from16 v55, v13

    goto :goto_32

    .line 457
    :cond_4d
    move/from16 v56, v3

    move/from16 v57, v8

    goto :goto_31

    :cond_4e
    move-object/from16 v48, v1

    move/from16 v56, v3

    move/from16 v57, v8

    move/from16 v49, v9

    :goto_31
    move-object/from16 v50, v10

    move/from16 v55, v13

    .line 478
    :cond_4f
    :goto_32
    move-object/from16 v10, v28

    :goto_33
    if-nez v15, :cond_51

    if-eqz v5, :cond_51

    array-length v1, v5

    const/16 v2, 0x10

    mul-int/lit8 v3, v56, 0x10

    if-lt v1, v3, :cond_51

    .line 479
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_34
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_50

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$TileChange;

    iput-object v10, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$TileChange;->sheet:Landroid/graphics/Bitmap;

    goto :goto_34

    .line 480
    :cond_50
    iget-object v1, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->tileMemory:Ljava/util/HashMap;

    invoke-static/range {v43 .. v43}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 482
    :cond_51
    const/4 v1, 0x2

    if-lt v14, v1, :cond_53

    if-eqz v41, :cond_52

    goto :goto_35

    :cond_52
    move-object/from16 v2, v48

    move/from16 v9, v49

    move-object/from16 v13, v50

    move-object/from16 v49, v10

    move/from16 v50, v12

    move-object v10, v4

    goto/16 :goto_41

    .line 483
    :cond_53
    :goto_35
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 484
    const/4 v1, 0x2

    if-ge v14, v1, :cond_5a

    .line 485
    const/4 v1, 0x0

    :goto_36
    const/16 v2, 0x100

    if-ge v1, v2, :cond_55

    .line 486
    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->tileMemory:Ljava/util/HashMap;

    add-int v6, v55, v1

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    .line 487
    if-eqz v2, :cond_54

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 485
    :cond_54
    add-int/lit8 v1, v1, 0x1

    goto :goto_36

    .line 489
    :cond_55
    if-nez v14, :cond_59

    iget-object v1, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->roomFlags:[[B

    const/4 v2, 0x0

    aget-object v1, v1, v2

    if-eqz v1, :cond_59

    iget-object v1, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->roomFlags:[[B

    aget-object v1, v1, v2

    .line 490
    const/16 v2, 0xd9

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->u([BI)I

    move-result v1

    const/16 v2, 0x80

    and-int/2addr v1, v2

    if-eqz v1, :cond_58

    .line 491
    iget-object v1, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->rooms:Ljava/util/HashMap;

    const/16 v2, 0xd9

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/json/JSONObject;

    .line 492
    if-eqz v1, :cond_57

    .line 493
    const-string v2, "tileset"

    const/4 v3, -0x1

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    .line 494
    mul-int/lit8 v2, v1, 0x4

    add-int/2addr v2, v12

    .line 495
    iget-object v3, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->metatiles:Ljava/util/HashMap;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/Bitmap;

    .line 496
    if-nez v3, :cond_56

    .line 497
    iget-object v3, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->assets:Ljava/util/HashMap;

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v6, "maps/tilesets/%02x_%d.png"

    .line 498
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v1, v7}, [Ljava/lang/Object;

    move-result-object v1

    .line 497
    invoke-static {v5, v6, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->bitmap([B)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 499
    if-eqz v3, :cond_56

    iget-object v1, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->metatiles:Ljava/util/HashMap;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 501
    :cond_56
    if-eqz v3, :cond_57

    .line 502
    const/16 v1, 0xaa

    const/16 v2, 0xbf

    const/16 v5, 0xbf

    const/16 v6, 0xa9

    filled-new-array {v2, v5, v6, v1}, [I

    move-result-object v1

    .line 503
    const/4 v2, 0x0

    :goto_37
    const/4 v5, 0x4

    if-ge v2, v5, :cond_57

    .line 504
    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$TileChange;

    rem-int/lit8 v7, v2, 0x2

    add-int/2addr v7, v5

    const/16 v5, 0x10

    mul-int/2addr v7, v5

    add-int/lit16 v7, v7, 0x5a0

    div-int/lit8 v8, v2, 0x2

    const/4 v9, 0x1

    add-int/2addr v8, v9

    mul-int/2addr v8, v5

    add-int/lit16 v8, v8, 0x680

    aget v5, v1, v2

    invoke-direct {v6, v7, v8, v5}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$TileChange;-><init>(III)V

    .line 506
    iput-object v3, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$TileChange;->sheet:Landroid/graphics/Bitmap;

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 503
    add-int/lit8 v2, v2, 0x1

    goto :goto_37

    .line 510
    :cond_57
    move-object/from16 v2, v48

    move/from16 v9, v49

    move-object/from16 v13, v50

    move-object/from16 v49, v10

    move/from16 v50, v12

    goto/16 :goto_40

    .line 490
    :cond_58
    move-object/from16 v2, v48

    move/from16 v9, v49

    move-object/from16 v13, v50

    move-object/from16 v49, v10

    move/from16 v50, v12

    goto/16 :goto_40

    .line 489
    :cond_59
    move-object/from16 v2, v48

    move/from16 v9, v49

    move-object/from16 v13, v50

    move-object/from16 v49, v10

    move/from16 v50, v12

    goto/16 :goto_40

    .line 511
    :cond_5a
    if-eqz v50, :cond_69

    .line 512
    move-object/from16 v13, v50

    iget-object v1, v13, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonAtlas;->positions:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_38
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 513
    iget-object v3, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->tileMemory:Ljava/util/HashMap;

    and-int/lit16 v2, v2, 0xff

    add-int v6, v55, v2

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    .line 514
    if-eqz v2, :cond_5b

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 515
    :cond_5b
    goto :goto_38

    .line 516
    :cond_5c
    move/from16 v9, v49

    const/4 v1, 0x4

    if-lt v9, v1, :cond_5e

    .line 517
    if-ne v9, v1, :cond_5d

    const-wide/32 v1, 0xc900

    goto :goto_39

    :cond_5d
    const-wide/32 v1, 0xca00

    :goto_39
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    move-object/from16 v2, v48

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    goto :goto_3a

    :cond_5e
    move-object/from16 v2, v48

    move-object/from16 v1, v28

    .line 518
    :goto_3a
    if-eqz v1, :cond_68

    iget-object v3, v13, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonAtlas;->positions:Ljava/util/HashMap;

    invoke-virtual {v3}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_3b
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_68

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    .line 519
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    and-int/lit16 v6, v6, 0xff

    .line 520
    invoke-static {v1, v6}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->u([BI)I

    move-result v7

    const/16 v8, 0xf

    and-int/2addr v7, v8

    .line 521
    if-nez v7, :cond_5f

    goto :goto_3b

    .line 522
    :cond_5f
    iget-object v8, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->rooms:Ljava/util/HashMap;

    add-int v6, v47, v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v8, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/json/JSONObject;

    .line 523
    if-nez v6, :cond_60

    goto :goto_3b

    .line 524
    :cond_60
    const-string v8, "layout"

    const-string v15, ""

    invoke-virtual {v6, v8, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 525
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v15

    move-object/from16 v43, v1

    const/16 v1, 0x160

    if-ge v15, v1, :cond_61

    move-object/from16 v1, v43

    goto :goto_3b

    .line 526
    :cond_61
    const-string v1, "tileset"

    const/4 v15, -0x1

    invoke-virtual {v6, v1, v15}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    .line 527
    iget-object v6, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->metatiles:Ljava/util/HashMap;

    mul-int/lit8 v15, v1, 0x4

    move-object/from16 v48, v3

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/Bitmap;

    .line 528
    if-nez v3, :cond_62

    .line 529
    iget-object v3, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->assets:Ljava/util/HashMap;

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    move-object/from16 v49, v10

    const-string v10, "maps/tilesets/%02x.png"

    .line 530
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 529
    invoke-static {v6, v10, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->bitmap([B)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 531
    if-eqz v3, :cond_63

    iget-object v1, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->metatiles:Ljava/util/HashMap;

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v1, v6, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3c

    .line 528
    :cond_62
    move-object/from16 v49, v10

    .line 533
    :cond_63
    :goto_3c
    if-nez v3, :cond_64

    move-object/from16 v1, v43

    move-object/from16 v3, v48

    move-object/from16 v10, v49

    goto/16 :goto_3b

    .line 534
    :cond_64
    const/4 v1, 0x0

    :goto_3d
    const/16 v6, 0xb

    if-ge v1, v6, :cond_67

    const/4 v6, 0x0

    :goto_3e
    const/16 v10, 0x10

    if-ge v6, v10, :cond_66

    .line 535
    mul-int/lit8 v10, v1, 0x10

    add-int v15, v10, v6

    .line 536
    const/16 v38, 0x2

    mul-int/lit8 v15, v15, 0x2

    move/from16 v50, v12

    add-int/lit8 v12, v15, 0x2

    invoke-virtual {v8, v15, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v12

    const/16 v15, 0x10

    invoke-static {v12, v15}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v12

    .line 537
    const/16 v15, 0x70

    if-lt v12, v15, :cond_65

    const/16 v15, 0x77

    if-gt v12, v15, :cond_65

    and-int/lit8 v12, v12, 0x3

    const/4 v15, 0x1

    shl-int v12, v15, v12

    and-int/2addr v12, v7

    if-eqz v12, :cond_65

    .line 538
    new-instance v12, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$TileChange;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, [I

    const/16 v51, 0x0

    aget v15, v15, v51

    mul-int/lit8 v51, v6, 0x10

    add-int v15, v15, v51

    .line 539
    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v51

    check-cast v51, [I

    const/16 v32, 0x1

    aget v51, v51, v32

    add-int v10, v51, v10

    move-object/from16 v51, v5

    const/16 v5, 0xa0

    invoke-direct {v12, v15, v10, v5}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$TileChange;-><init>(III)V

    .line 540
    iput-object v3, v12, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$TileChange;->sheet:Landroid/graphics/Bitmap;

    invoke-virtual {v4, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3f

    .line 537
    :cond_65
    move-object/from16 v51, v5

    .line 534
    :goto_3f
    add-int/lit8 v6, v6, 0x1

    move/from16 v12, v50

    move-object/from16 v5, v51

    goto :goto_3e

    :cond_66
    move-object/from16 v51, v5

    move/from16 v50, v12

    add-int/lit8 v1, v1, 0x1

    goto :goto_3d

    .line 543
    :cond_67
    move/from16 v50, v12

    move-object/from16 v1, v43

    move-object/from16 v3, v48

    move-object/from16 v10, v49

    goto/16 :goto_3b

    .line 518
    :cond_68
    move-object/from16 v49, v10

    move/from16 v50, v12

    goto :goto_40

    .line 511
    :cond_69
    move-object/from16 v2, v48

    move/from16 v9, v49

    move-object/from16 v13, v50

    move-object/from16 v49, v10

    move/from16 v50, v12

    .line 545
    :goto_40
    move-object v10, v4

    .line 547
    :goto_41
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 548
    const/4 v1, 0x0

    :goto_42
    const/16 v4, 0x10

    if-ge v1, v4, :cond_81

    .line 549
    if-nez v1, :cond_6a

    move-object/from16 v5, v42

    const-wide/32 v29, 0xd000

    goto :goto_43

    :cond_6a
    iget-object v5, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->objectData:Ljava/util/HashMap;

    int-to-long v6, v1

    mul-long v6, v6, v21

    const-wide/32 v29, 0xd000

    add-long v6, v6, v29

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    .line 550
    :goto_43
    if-eqz v5, :cond_80

    array-length v6, v5

    const/16 v7, 0x100

    if-ge v6, v7, :cond_6b

    move-object/from16 v56, v2

    move/from16 v51, v9

    move-object/from16 v48, v10

    move-object/from16 v52, v13

    goto/16 :goto_4e

    .line 551
    :cond_6b
    const/4 v6, 0x0

    :goto_44
    const/4 v7, 0x4

    if-ge v6, v7, :cond_7f

    .line 552
    mul-int/lit8 v7, v6, 0x40

    .line 553
    if-nez v1, :cond_6c

    if-nez v6, :cond_6c

    move-object/from16 v56, v2

    move/from16 v51, v9

    move-object/from16 v48, v10

    move-object/from16 v52, v13

    goto/16 :goto_4d

    .line 554
    :cond_6c
    invoke-static {v5, v7}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->u([BI)I

    move-result v8

    add-int/lit8 v15, v7, 0x1

    invoke-static {v5, v15}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->u([BI)I

    move-result v15

    add-int/lit8 v4, v7, 0x2

    invoke-static {v5, v4}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->u([BI)I

    move-result v4

    .line 555
    add-int/lit8 v3, v7, 0xd

    invoke-static {v5, v3}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->u([BI)I

    move-result v3

    move-object/from16 v48, v10

    add-int/lit8 v10, v7, 0xb

    invoke-static {v5, v10}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->u([BI)I

    move-result v10

    move/from16 v51, v9

    add-int/lit8 v9, v7, 0x1a

    invoke-static {v5, v9}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->u([BI)I

    move-result v9

    .line 556
    if-eqz v8, :cond_7e

    const/16 v8, 0x80

    and-int/2addr v9, v8

    if-nez v9, :cond_6d

    move-object/from16 v56, v2

    move-object/from16 v52, v13

    goto/16 :goto_4d

    .line 557
    :cond_6d
    invoke-virtual/range {v46 .. v46}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    if-ge v3, v8, :cond_6e

    invoke-virtual/range {v46 .. v46}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    if-lt v10, v8, :cond_6f

    .line 558
    :cond_6e
    const/4 v8, 0x2

    if-ge v14, v8, :cond_7d

    sub-int v8, v3, v45

    invoke-static {v8}, Ljava/lang/Math;->abs(I)I

    move-result v8

    const/16 v9, 0x50

    if-gt v8, v9, :cond_7d

    sub-int v8, v10, v44

    invoke-static {v8}, Ljava/lang/Math;->abs(I)I

    move-result v8

    const/16 v9, 0x48

    if-le v8, v9, :cond_6f

    move-object/from16 v56, v2

    move-object/from16 v52, v13

    goto/16 :goto_4d

    .line 560
    :cond_6f
    if-nez v3, :cond_70

    if-nez v10, :cond_70

    move-object/from16 v56, v2

    move-object/from16 v52, v13

    goto/16 :goto_4d

    .line 561
    :cond_70
    const/4 v8, 0x1

    if-ne v6, v8, :cond_71

    const-string v8, "interaction"

    goto :goto_45

    :cond_71
    const/4 v8, 0x2

    if-ne v6, v8, :cond_72

    const-string v8, "enemy"

    goto :goto_45

    :cond_72
    if-nez v6, :cond_73

    const-string v8, "item"

    goto :goto_45

    :cond_73
    const-string v8, "part"

    .line 562
    :goto_45
    nop

    .line 563
    iget-object v9, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->names:Lorg/json/JSONObject;

    if-nez v9, :cond_74

    move-object/from16 v9, v28

    goto :goto_46

    :cond_74
    iget-object v9, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->names:Lorg/json/JSONObject;

    invoke-virtual {v9, v8}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v9

    .line 564
    :goto_46
    if-eqz v9, :cond_75

    move-object/from16 v52, v13

    invoke-static {v15}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v9, v13, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    goto :goto_47

    :cond_75
    move-object/from16 v52, v13

    .line 565
    :goto_47
    const-string v9, "^(INTERAC|ENEMY|ITEM|TREASURE)_"

    const-string v13, ""

    invoke-virtual {v8, v9, v13}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const/16 v9, 0x5f

    const/16 v13, 0x20

    invoke-virtual {v8, v9, v13}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v8

    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v8, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    .line 566
    const/4 v9, 0x1

    if-ne v6, v9, :cond_76

    const/16 v9, 0x60

    if-ne v15, v9, :cond_76

    add-int/lit8 v8, v7, 0x3

    invoke-static {v5, v8}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->u([BI)I

    move-result v8

    add-int/lit8 v9, v7, 0x30

    .line 567
    invoke-static {v5, v9}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->u([BI)I

    move-result v9

    .line 566
    invoke-static {v8, v9, v11}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->treasureName(IILcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;)Ljava/lang/String;

    move-result-object v8

    move-object/from16 v66, v8

    goto :goto_48

    .line 568
    :cond_76
    move-object/from16 v66, v8

    :goto_48
    if-nez v6, :cond_77

    const/4 v8, 0x6

    if-ge v1, v8, :cond_78

    goto :goto_49

    :cond_77
    const/4 v8, 0x6

    :goto_49
    const/4 v9, 0x1

    if-ne v6, v9, :cond_79

    const/16 v9, 0x60

    if-ne v15, v9, :cond_79

    .line 569
    :cond_78
    const/4 v9, 0x2

    const/16 v61, 0x0

    goto :goto_4a

    :cond_79
    const/4 v9, 0x2

    if-ne v6, v9, :cond_7a

    move/from16 v61, v9

    goto :goto_4a

    :cond_7a
    const/16 v61, 0x1

    .line 570
    :goto_4a
    if-ne v6, v9, :cond_7b

    iget-object v9, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->bossHealth:Lorg/json/JSONObject;

    if-eqz v9, :cond_7b

    .line 571
    iget-object v9, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->bossHealth:Lorg/json/JSONObject;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v8, ":"

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    iget-object v13, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->bossHealth:Lorg/json/JSONObject;

    invoke-static {v15}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v11

    move-object/from16 v56, v2

    const/4 v2, 0x0

    invoke-virtual {v13, v11, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v11

    invoke-virtual {v9, v8, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    move/from16 v68, v2

    goto :goto_4b

    .line 570
    :cond_7b
    move-object/from16 v56, v2

    .line 571
    const/16 v68, 0x0

    .line 572
    :goto_4b
    if-lez v68, :cond_7c

    add-int/lit8 v7, v7, 0x29

    invoke-static {v5, v7}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->u([BI)I

    move-result v2

    move/from16 v67, v2

    goto :goto_4c

    :cond_7c
    const/16 v67, 0x0

    .line 573
    :goto_4c
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;

    move-object/from16 v58, v2

    move/from16 v59, v3

    move/from16 v60, v10

    move/from16 v62, v6

    move/from16 v63, v15

    move/from16 v64, v4

    move/from16 v65, v1

    invoke-direct/range {v58 .. v68}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;-><init>(IIIIIIILjava/lang/String;II)V

    invoke-virtual {v12, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4d

    .line 558
    :cond_7d
    move-object/from16 v56, v2

    move-object/from16 v52, v13

    goto :goto_4d

    .line 556
    :cond_7e
    move-object/from16 v56, v2

    move-object/from16 v52, v13

    .line 551
    :goto_4d
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v11, p1

    move-object/from16 v10, v48

    move/from16 v9, v51

    move-object/from16 v13, v52

    move-object/from16 v2, v56

    const/16 v4, 0x10

    goto/16 :goto_44

    :cond_7f
    move-object/from16 v56, v2

    move/from16 v51, v9

    move-object/from16 v48, v10

    move-object/from16 v52, v13

    goto :goto_4e

    .line 550
    :cond_80
    move-object/from16 v56, v2

    move/from16 v51, v9

    move-object/from16 v48, v10

    move-object/from16 v52, v13

    .line 548
    :goto_4e
    add-int/lit8 v1, v1, 0x1

    move-object/from16 v11, p1

    move-object/from16 v10, v48

    move/from16 v9, v51

    move-object/from16 v13, v52

    move-object/from16 v2, v56

    goto/16 :goto_42

    .line 576
    :cond_81
    move-object/from16 v56, v2

    move/from16 v51, v9

    move-object/from16 v48, v10

    move-object/from16 v52, v13

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 577
    const/4 v1, 0x2

    if-ge v14, v1, :cond_88

    .line 578
    if-nez v14, :cond_82

    const-wide/32 v1, 0xc700

    goto :goto_4f

    :cond_82
    move-wide/from16 v1, v17

    .line 579
    :goto_4f
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    move-object/from16 v4, v56

    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    .line 580
    if-eqz v3, :cond_84

    array-length v5, v3

    const/16 v6, 0x100

    if-ge v5, v6, :cond_83

    goto :goto_50

    :cond_83
    move-object/from16 v11, p1

    goto :goto_51

    .line 581
    :cond_84
    :goto_50
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 582
    move-object/from16 v11, p1

    iget-object v5, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->pair:Ljava/lang/reflect/Constructor;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    const/16 v7, 0x100

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array {v6, v8}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 583
    iget-object v5, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->read:Ljava/lang/reflect/Method;

    iget-object v6, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->client:Ljava/lang/Object;

    const-wide/16 v7, 0x64

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    filled-new-array {v3, v7}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v5, v6, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map;

    .line 584
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, [B

    .line 586
    :goto_51
    const/4 v1, 0x0

    :goto_52
    const/16 v2, 0x100

    if-ge v1, v2, :cond_87

    .line 587
    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->chests:Ljava/util/HashMap;

    add-int v6, v55, v1

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    .line 588
    if-eqz v2, :cond_86

    if-eqz v3, :cond_85

    array-length v5, v3

    if-le v5, v1, :cond_85

    invoke-static {v3, v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->u([BI)I

    move-result v5

    const/16 v6, 0x20

    and-int/2addr v5, v6

    if-eqz v5, :cond_85

    goto :goto_54

    .line 589
    :cond_85
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_53
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_86

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Chest;

    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Chest;

    and-int/lit8 v7, v1, 0xf

    const/16 v8, 0xa0

    mul-int/2addr v7, v8

    iget v8, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Chest;->x:I

    add-int v59, v7, v8

    shr-int/lit8 v7, v1, 0x4

    const/16 v8, 0x80

    mul-int/2addr v7, v8

    iget v8, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Chest;->y:I

    add-int v60, v7, v8

    iget-object v7, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Chest;->item:Ljava/lang/String;

    iget-object v8, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Chest;->name:Ljava/lang/String;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Chest;->preview:Landroid/graphics/Bitmap;

    move-object/from16 v58, v6

    move-object/from16 v61, v7

    move-object/from16 v62, v8

    move-object/from16 v63, v5

    invoke-direct/range {v58 .. v63}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Chest;-><init>(IILjava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    invoke-virtual {v10, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_53

    .line 586
    :cond_86
    :goto_54
    add-int/lit8 v1, v1, 0x1

    goto :goto_52

    .line 592
    :cond_87
    move/from16 v9, v51

    move-object/from16 v13, v52

    move/from16 v8, v57

    goto/16 :goto_5a

    :cond_88
    move-object/from16 v11, p1

    move-object/from16 v4, v56

    if-eqz v52, :cond_8f

    .line 593
    move/from16 v9, v51

    const/4 v1, 0x4

    if-ge v9, v1, :cond_89

    const/16 v2, 0xc8

    goto :goto_55

    :cond_89
    if-ne v9, v1, :cond_8a

    const/16 v2, 0xc9

    goto :goto_55

    :cond_8a
    const/16 v2, 0xca

    .line 594
    :goto_55
    int-to-long v1, v2

    const/16 v3, 0x8

    shl-long/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v4, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    .line 595
    move-object/from16 v13, v52

    iget-object v2, v13, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonAtlas;->positions:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_56
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_8e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 596
    and-int/lit16 v5, v3, 0xff

    .line 597
    if-eqz v1, :cond_8b

    invoke-static {v1, v5}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->u([BI)I

    move-result v6

    const/16 v7, 0x20

    and-int/2addr v6, v7

    if-eqz v6, :cond_8b

    goto :goto_56

    .line 598
    :cond_8b
    iget-object v6, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->chests:Ljava/util/HashMap;

    add-int v5, v47, v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/ArrayList;

    .line 599
    if-nez v5, :cond_8c

    goto :goto_56

    .line 600
    :cond_8c
    iget-object v6, v13, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonAtlas;->positions:Ljava/util/HashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [I

    .line 601
    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_57
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_8d

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Chest;

    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Chest;

    const/4 v8, 0x0

    aget v15, v3, v8

    iget v8, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Chest;->x:I

    add-int v59, v15, v8

    const/4 v8, 0x1

    aget v15, v3, v8

    iget v8, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Chest;->y:I

    add-int v60, v15, v8

    iget-object v8, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Chest;->item:Ljava/lang/String;

    iget-object v15, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Chest;->name:Ljava/lang/String;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Chest;->preview:Landroid/graphics/Bitmap;

    move-object/from16 v58, v7

    move-object/from16 v61, v8

    move-object/from16 v62, v15

    move-object/from16 v63, v6

    invoke-direct/range {v58 .. v63}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Chest;-><init>(IILjava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    invoke-virtual {v10, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_57

    .line 604
    :cond_8d
    goto :goto_56

    .line 605
    :cond_8e
    move/from16 v8, v57

    goto :goto_5a

    .line 606
    :cond_8f
    move/from16 v9, v51

    move-object/from16 v13, v52

    iget-object v1, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->chests:Ljava/util/HashMap;

    invoke-static/range {v27 .. v27}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    .line 607
    if-eqz v1, :cond_92

    .line 608
    const/4 v2, 0x4

    if-ne v9, v2, :cond_90

    const/16 v2, 0xc9

    goto :goto_58

    :cond_90
    const/16 v2, 0xca

    .line 609
    :goto_58
    int-to-long v2, v2

    const/16 v5, 0x8

    shl-long/2addr v2, v5

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v4, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    .line 610
    if-eqz v2, :cond_91

    move/from16 v8, v57

    invoke-static {v2, v8}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->u([BI)I

    move-result v2

    const/16 v3, 0x20

    and-int/2addr v2, v3

    if-nez v2, :cond_93

    goto :goto_59

    :cond_91
    move/from16 v8, v57

    :goto_59
    invoke-virtual {v10, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto :goto_5a

    .line 607
    :cond_92
    move/from16 v8, v57

    .line 613
    :cond_93
    :goto_5a
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    .line 614
    const/4 v7, 0x2

    if-ge v14, v7, :cond_97

    .line 615
    iget-object v1, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->roomFlags:[[B

    aget-object v1, v1, v14

    .line 616
    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->hearts:[Ljava/util/ArrayList;

    aget-object v2, v2, v14

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_94
    :goto_5b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_96

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Heart;

    .line 617
    if-eqz v1, :cond_95

    iget v4, v3, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Heart;->room:I

    invoke-static {v1, v4}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->u([BI)I

    move-result v4

    const/16 v5, 0x20

    and-int/2addr v4, v5

    if-nez v4, :cond_94

    :cond_95
    invoke-virtual {v15, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5b

    .line 618
    :cond_96
    const/16 v18, 0x1

    goto/16 :goto_64

    :cond_97
    if-eqz v13, :cond_9e

    .line 619
    const/4 v1, 0x4

    if-ge v9, v1, :cond_98

    goto :goto_5c

    .line 620
    :cond_98
    if-ne v9, v1, :cond_99

    const-wide/32 v17, 0xc900

    goto :goto_5c

    :cond_99
    const-wide/32 v17, 0xca00

    .line 619
    :goto_5c
    invoke-static/range {v17 .. v18}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v4, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    .line 621
    iget-object v2, v13, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonAtlas;->positions:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_5d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_9d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 622
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    and-int/lit16 v4, v4, 0xff

    .line 623
    if-eqz v1, :cond_9a

    invoke-static {v1, v4}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->u([BI)I

    move-result v5

    const/16 v6, 0x20

    and-int/2addr v5, v6

    if-eqz v5, :cond_9a

    goto :goto_5d

    .line 624
    :cond_9a
    iget-object v5, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->hearts:[Ljava/util/ArrayList;

    aget-object v5, v5, v9

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_5e
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_9c

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Heart;

    iget v7, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Heart;->room:I

    if-ne v7, v4, :cond_9b

    .line 625
    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Heart;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v16

    check-cast v16, [I

    const/16 v17, 0x0

    aget v16, v16, v17

    move-object/from16 v17, v1

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Heart;->x:I

    add-int v1, v16, v1

    .line 626
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v16

    check-cast v16, [I

    const/16 v18, 0x1

    aget v16, v16, v18

    iget v6, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Heart;->y:I

    add-int v6, v16, v6

    invoke-direct {v7, v4, v1, v6}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Heart;-><init>(III)V

    .line 625
    invoke-virtual {v15, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5f

    .line 624
    :cond_9b
    move-object/from16 v17, v1

    const/16 v18, 0x1

    :goto_5f
    move-object/from16 v1, v17

    const/4 v7, 0x2

    goto :goto_5e

    .line 627
    :cond_9c
    move-object/from16 v17, v1

    const/16 v18, 0x1

    const/4 v7, 0x2

    goto :goto_5d

    .line 628
    :cond_9d
    const/16 v18, 0x1

    goto :goto_64

    .line 629
    :cond_9e
    const/16 v18, 0x1

    const/4 v1, 0x4

    if-lt v9, v1, :cond_a0

    if-ne v9, v1, :cond_9f

    const-wide/32 v19, 0xc900

    goto :goto_60

    :cond_9f
    const-wide/32 v19, 0xca00

    :goto_60
    invoke-static/range {v19 .. v20}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v4, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    goto :goto_61

    :cond_a0
    move-object/from16 v1, v28

    .line 630
    :goto_61
    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->hearts:[Ljava/util/ArrayList;

    aget-object v2, v2, v9

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_a1
    :goto_62
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Heart;

    iget v4, v3, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Heart;->room:I

    if-ne v4, v8, :cond_a3

    if-eqz v1, :cond_a2

    .line 631
    invoke-static {v1, v8}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->u([BI)I

    move-result v4

    const/16 v5, 0x20

    and-int/2addr v4, v5

    if-nez v4, :cond_a1

    goto :goto_63

    .line 630
    :cond_a2
    const/16 v5, 0x20

    .line 631
    :goto_63
    invoke-virtual {v15, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_62

    .line 630
    :cond_a3
    const/16 v5, 0x20

    goto :goto_62

    .line 633
    :cond_a4
    :goto_64
    const/16 v1, 0x32

    move-object/from16 v6, v42

    invoke-static {v6, v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->u([BI)I

    move-result v16

    .line 634
    iget-object v1, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->linkFrames:Ljava/util/HashMap;

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    .line 635
    if-nez v1, :cond_a6

    .line 636
    iget-object v1, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->assets:Ljava/util/HashMap;

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v3, "maps/link_frame_%03d.png"

    .line 637
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    .line 636
    invoke-static {v2, v3, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->bitmap([B)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 638
    if-eqz v1, :cond_a5

    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->linkFrames:Ljava/util/HashMap;

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 640
    :cond_a5
    move-object/from16 v17, v1

    goto :goto_65

    .line 635
    :cond_a6
    move-object/from16 v17, v1

    .line 640
    :goto_65
    new-instance v19, Ljava/util/ArrayList;

    invoke-direct/range {v19 .. v19}, Ljava/util/ArrayList;-><init>()V

    .line 641
    nop

    .line 642
    invoke-virtual/range {v46 .. v46}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    invoke-virtual/range {v46 .. v46}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v20

    .line 641
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v5, v18

    move/from16 v18, v44

    move-object v3, v6

    move/from16 v21, v45

    move/from16 v4, v21

    move v6, v5

    move/from16 v5, v18

    move-object/from16 v22, v15

    move v15, v6

    move/from16 v6, v16

    const/16 v23, 0x2

    move v15, v8

    move/from16 v8, v20

    move/from16 v20, v9

    move/from16 v69, v23

    move-object/from16 v23, v10

    move/from16 v10, v69

    move-object/from16 v9, v19

    invoke-direct/range {v1 .. v9}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->spriteSnapshot(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;[BIIIIILjava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object v1
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3

    .line 643
    if-ne v14, v10, :cond_a7

    const/16 v2, 0xb

    if-ne v15, v2, :cond_a7

    .line 644
    move-object/from16 v2, p0

    move-object/from16 v7, v46

    :try_start_6
    invoke-direct {v2, v11, v7, v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->captureMakuTree(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;Landroid/graphics/Bitmap;Ljava/util/ArrayList;)V

    goto :goto_66

    .line 643
    :cond_a7
    move-object/from16 v2, p0

    move-object/from16 v7, v46

    .line 645
    :goto_66
    if-ge v14, v10, :cond_a9

    iget-object v3, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->portals:[Ljava/util/ArrayList;

    aget-object v3, v3, v14

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_a8
    :goto_67
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_a9

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Portal;

    iget v5, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Portal;->room:I

    if-ne v5, v15, :cond_a8

    .line 646
    iget v5, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Portal;->x:I

    and-int/lit8 v6, v15, 0xf

    const/16 v8, 0xa0

    mul-int/2addr v6, v8

    sub-int/2addr v5, v6

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Portal;->y:I

    shr-int/lit8 v6, v15, 0x4

    const/16 v8, 0x80

    mul-int/2addr v6, v8

    sub-int/2addr v4, v6

    .line 647
    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$$ExternalSyntheticLambda6;

    invoke-direct {v6, v5, v4}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$$ExternalSyntheticLambda6;-><init>(II)V

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->removeIf(Ljava/util/function/Predicate;)Z

    goto :goto_67

    .line 650
    :cond_a9
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 651
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 652
    if-lt v14, v10, :cond_ab

    if-eqz v13, :cond_aa

    goto :goto_68

    :cond_aa
    move-object/from16 v46, v7

    goto/16 :goto_76

    .line 653
    :cond_ab
    :goto_68
    if-ge v14, v10, :cond_ac

    move v9, v14

    goto :goto_69

    :cond_ac
    move/from16 v9, v20

    .line 654
    :goto_69
    iget-object v5, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->objectData:Ljava/util/HashMap;

    invoke-virtual {v5}, Ljava/util/HashMap;->size()I

    move-result v5

    const/16 v6, 0xf

    if-ne v5, v6, :cond_ad

    .line 655
    invoke-static {v11, v9, v15, v12, v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->rememberActors(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;IILjava/util/ArrayList;Ljava/util/ArrayList;)V

    .line 656
    :cond_ad
    iget-object v5, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->enemyPreviews:[Ljava/util/ArrayList;

    aget-object v5, v5, v9

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_6a
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_4

    if-eqz v6, :cond_b2

    :try_start_7
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$EnemyPreview;

    .line 657
    iget v8, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$EnemyPreview;->room:I

    if-eq v8, v15, :cond_b1

    iget-object v8, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->remembered:Ljava/util/HashMap;

    mul-int/lit16 v10, v9, 0x100

    move-object/from16 v20, v5

    iget v5, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$EnemyPreview;->room:I

    add-int/2addr v10, v5

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v8, v5}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_ae

    move-object/from16 v5, v20

    const/4 v10, 0x2

    goto :goto_6a

    .line 658
    :cond_ae
    if-eqz v13, :cond_b0

    .line 659
    iget v5, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$EnemyPreview;->room:I

    invoke-virtual {v13, v5}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonAtlas;->roomPosition(I)[I

    move-result-object v5

    .line 660
    if-eqz v5, :cond_af

    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$EnemyPreview;

    iget v10, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$EnemyPreview;->room:I

    const/16 v25, 0x0

    aget v26, v5, v25

    move-object/from16 v46, v7

    iget v7, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$EnemyPreview;->x:I

    add-int v7, v26, v7

    const/16 v24, 0x1

    aget v5, v5, v24

    iget v2, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$EnemyPreview;->y:I

    add-int/2addr v5, v2

    iget-object v2, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$EnemyPreview;->icon:Landroid/graphics/Bitmap;

    invoke-direct {v8, v10, v7, v5, v2}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$EnemyPreview;-><init>(IIILandroid/graphics/Bitmap;)V

    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6b

    :cond_af
    move-object/from16 v46, v7

    goto :goto_6b

    .line 662
    :cond_b0
    move-object/from16 v46, v7

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_6b
    nop

    .line 663
    const/4 v10, 0x2

    move-object/from16 v2, p0

    move-object/from16 v5, v20

    move-object/from16 v7, v46

    goto :goto_6a

    .line 657
    :cond_b1
    move-object/from16 v20, v5

    move-object/from16 v46, v7

    const/4 v10, 0x2

    move-object/from16 v2, p0

    goto :goto_6a

    .line 664
    :cond_b2
    move-object/from16 v46, v7

    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->npcPreviews:[Ljava/util/ArrayList;

    aget-object v2, v2, v9

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_6c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_b7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$EnemyPreview;

    .line 665
    iget v6, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$EnemyPreview;->room:I

    if-eq v6, v15, :cond_b6

    iget-object v6, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->remembered:Ljava/util/HashMap;

    mul-int/lit16 v7, v9, 0x100

    iget v8, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$EnemyPreview;->room:I

    add-int/2addr v7, v8

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_b3

    goto :goto_6c

    .line 666
    :cond_b3
    if-eqz v13, :cond_b5

    .line 667
    iget v6, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$EnemyPreview;->room:I

    invoke-virtual {v13, v6}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonAtlas;->roomPosition(I)[I

    move-result-object v6

    .line 668
    if-eqz v6, :cond_b4

    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$EnemyPreview;

    iget v8, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$EnemyPreview;->room:I

    const/4 v10, 0x0

    aget v20, v6, v10

    iget v10, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$EnemyPreview;->x:I

    add-int v10, v20, v10

    const/16 v20, 0x1

    aget v6, v6, v20

    move-object/from16 v20, v2

    iget v2, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$EnemyPreview;->y:I

    add-int/2addr v6, v2

    iget-object v2, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$EnemyPreview;->icon:Landroid/graphics/Bitmap;

    invoke-direct {v7, v8, v10, v6, v2}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$EnemyPreview;-><init>(IIILandroid/graphics/Bitmap;)V

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6d

    :cond_b4
    move-object/from16 v20, v2

    goto :goto_6d

    .line 670
    :cond_b5
    move-object/from16 v20, v2

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_6d
    nop

    .line 671
    move-object/from16 v2, v20

    goto :goto_6c

    .line 665
    :cond_b6
    move-object/from16 v20, v2

    goto :goto_6c

    .line 672
    :cond_b7
    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->randomEnemyPreviews:[Ljava/util/ArrayList;

    aget-object v2, v2, v9

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_6e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_ba

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$EnemyPreview;

    .line 673
    if-eqz v13, :cond_b9

    .line 674
    iget v6, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$EnemyPreview;->room:I

    invoke-virtual {v13, v6}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonAtlas;->roomPosition(I)[I

    move-result-object v6

    .line 675
    if-eqz v6, :cond_b8

    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$EnemyPreview;

    iget v8, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$EnemyPreview;->room:I

    const/4 v10, 0x0

    aget v20, v6, v10

    iget v10, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$EnemyPreview;->x:I

    add-int v10, v20, v10

    const/16 v20, 0x1

    aget v6, v6, v20

    move-object/from16 v20, v2

    iget v2, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$EnemyPreview;->y:I

    add-int/2addr v6, v2

    iget-object v2, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$EnemyPreview;->icon:Landroid/graphics/Bitmap;

    invoke-direct {v7, v8, v10, v6, v2}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$EnemyPreview;-><init>(IIILandroid/graphics/Bitmap;)V

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6f

    :cond_b8
    move-object/from16 v20, v2

    goto :goto_6f

    .line 677
    :cond_b9
    move-object/from16 v20, v2

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_6f
    nop

    .line 678
    move-object/from16 v2, v20

    goto :goto_6e

    .line 679
    :cond_ba
    const/4 v2, 0x0

    :goto_70
    const/16 v5, 0x100

    if-ge v2, v5, :cond_c2

    .line 680
    if-ne v2, v15, :cond_bb

    move/from16 v25, v9

    goto/16 :goto_75

    .line 681
    :cond_bb
    mul-int/lit16 v6, v9, 0x100

    add-int/2addr v6, v2

    .line 682
    iget-object v7, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->remembered:Ljava/util/HashMap;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/ArrayList;

    .line 683
    if-nez v6, :cond_bc

    move/from16 v25, v9

    goto :goto_75

    .line 684
    :cond_bc
    if-nez v13, :cond_bd

    move-object/from16 v7, v28

    goto :goto_71

    :cond_bd
    invoke-virtual {v13, v2}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonAtlas;->roomPosition(I)[I

    move-result-object v7

    .line 685
    :goto_71
    if-eqz v13, :cond_be

    if-nez v7, :cond_be

    move/from16 v25, v9

    goto :goto_75

    .line 686
    :cond_be
    invoke-virtual {v6}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_72
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_c1

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;

    .line 687
    new-instance v10, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ProjectedActor;

    .line 688
    if-nez v7, :cond_bf

    and-int/lit8 v5, v2, 0xf

    move-object/from16 v20, v6

    const/16 v6, 0xa0

    mul-int/2addr v5, v6

    goto :goto_73

    :cond_bf
    move-object/from16 v20, v6

    const/16 v6, 0xa0

    const/4 v5, 0x0

    aget v25, v7, v5

    move/from16 v5, v25

    :goto_73
    iget v6, v8, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;->x:I

    add-int/2addr v5, v6

    .line 689
    if-nez v7, :cond_c0

    shr-int/lit8 v6, v2, 0x4

    move/from16 v25, v9

    const/16 v9, 0x80

    mul-int/2addr v6, v9

    goto :goto_74

    :cond_c0
    move/from16 v25, v9

    const/4 v6, 0x1

    aget v9, v7, v6

    move v6, v9

    :goto_74
    iget v9, v8, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;->y:I

    add-int/2addr v6, v9

    iget-object v9, v8, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;->frames:Ljava/util/ArrayList;

    iget-object v8, v8, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;->icon:Landroid/graphics/Bitmap;

    invoke-direct {v10, v5, v6, v9, v8}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ProjectedActor;-><init>(IILjava/util/ArrayList;Landroid/graphics/Bitmap;)V

    .line 687
    invoke-virtual {v3, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 691
    move-object/from16 v6, v20

    move/from16 v9, v25

    const/16 v5, 0x100

    goto :goto_72

    .line 686
    :cond_c1
    move/from16 v25, v9

    .line 679
    :goto_75
    add-int/lit8 v2, v2, 0x1

    move/from16 v9, v25

    goto/16 :goto_70

    .line 694
    :cond_c2
    :goto_76
    nop

    .line 695
    if-nez v14, :cond_c8

    if-eqz v41, :cond_c8

    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->roomFlags:[[B

    const/4 v5, 0x0

    aget-object v2, v2, v5

    if-eqz v2, :cond_c4

    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->roomFlags:[[B

    aget-object v2, v2, v5

    .line 696
    const/16 v5, 0x96

    invoke-static {v2, v5}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->u([BI)I

    move-result v2

    const/16 v5, 0x80

    and-int/2addr v2, v5

    if-nez v2, :cond_c3

    goto :goto_77

    :cond_c3
    move/from16 v7, v50

    goto :goto_79

    .line 697
    :cond_c4
    :goto_77
    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->closedEntrance:[Landroid/graphics/Bitmap;

    aget-object v2, v2, v50

    .line 698
    if-nez v2, :cond_c7

    .line 699
    iget-object v5, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->rooms:Ljava/util/HashMap;

    const/16 v6, 0x96

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/json/JSONObject;

    .line 700
    if-nez v5, :cond_c5

    move-object/from16 v5, v28

    goto :goto_78

    :cond_c5
    const-string v6, "closedSeasonImages"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    .line 701
    :goto_78
    if-eqz v5, :cond_c6

    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v6

    move/from16 v7, v50

    if-le v6, v7, :cond_c9

    .line 702
    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->assets:Ljava/util/HashMap;

    invoke-virtual {v5, v7}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->bitmap([B)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 703
    iget-object v5, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->closedEntrance:[Landroid/graphics/Bitmap;

    aput-object v2, v5, v7

    goto :goto_7a

    .line 701
    :cond_c6
    move/from16 v7, v50

    goto :goto_7a

    .line 698
    :cond_c7
    move/from16 v7, v50

    goto :goto_7a

    .line 695
    :cond_c8
    move/from16 v7, v50

    .line 707
    :goto_79
    move-object/from16 v2, v28

    :cond_c9
    :goto_7a
    if-eqz v35, :cond_ca

    iget-object v5, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->lastOverworldUpdate:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    if-eqz v5, :cond_ca

    .line 708
    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->lastOverworldUpdate:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    .line 709
    new-instance v5, Ljava/util/ArrayList;

    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->tileChanges:Ljava/util/ArrayList;

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 710
    move-object/from16 v6, v48

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 711
    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->chests:Ljava/util/ArrayList;

    move-object/from16 v8, v23

    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 712
    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->hearts:Ljava/util/ArrayList;

    move-object/from16 v9, v22

    invoke-virtual {v9, v6}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 713
    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->offscreen:Ljava/util/ArrayList;

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 714
    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->previews:Ljava/util/ArrayList;

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 715
    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->entranceOverlay:Landroid/graphics/Bitmap;

    move-object/from16 v51, v2

    goto :goto_7b

    .line 707
    :cond_ca
    move-object/from16 v9, v22

    move-object/from16 v8, v23

    move-object/from16 v6, v48

    .line 717
    move-object/from16 v51, v2

    move-object v5, v6

    :goto_7b
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    .line 718
    if-eqz v41, :cond_cb

    move-object/from16 v40, v41

    goto :goto_7c

    :cond_cb
    move-object/from16 v40, v46

    .line 719
    :goto_7c
    const/4 v6, 0x2

    if-ge v14, v6, :cond_cc

    iget-object v6, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->seedTrees:[Ljava/util/ArrayList;

    aget-object v6, v6, v14

    move-object/from16 v50, v6

    goto :goto_7e

    .line 720
    :cond_cc
    if-eqz v35, :cond_cd

    iget-object v6, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->seedTrees:[Ljava/util/ArrayList;

    const/4 v10, 0x0

    aget-object v6, v6, v10

    goto :goto_7d

    :cond_cd
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v6

    :goto_7d
    move-object/from16 v50, v6

    .line 721
    :goto_7e
    const/4 v6, 0x2

    if-lt v14, v6, :cond_cf

    if-eqz v35, :cond_ce

    goto :goto_7f

    :cond_ce
    move-object/from16 v52, v28

    goto :goto_81

    :cond_cf
    :goto_7f
    iget-object v6, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->roomFlags:[[B

    const/4 v10, 0x1

    if-ne v14, v10, :cond_d0

    const/4 v10, 0x1

    goto :goto_80

    :cond_d0
    const/4 v10, 0x0

    :goto_80
    aget-object v6, v6, v10

    move-object/from16 v52, v6

    :goto_81
    if-eqz v13, :cond_d1

    const/16 v55, 0x1

    goto :goto_82

    :cond_d1
    const/16 v55, 0x0

    :goto_82
    move-object/from16 v31, v2

    move/from16 v32, v14

    move/from16 v33, v15

    move/from16 v34, v7

    move/from16 v35, v21

    move/from16 v36, v18

    move/from16 v38, v16

    move-object/from16 v39, v17

    move-object/from16 v41, v12

    move-object/from16 v42, v8

    move-object/from16 v43, v9

    move-object/from16 v44, v1

    move-object/from16 v45, v19

    move-object/from16 v46, v3

    move-object/from16 v47, v4

    move-object/from16 v48, v49

    move-object/from16 v49, v5

    invoke-direct/range {v31 .. v55}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;-><init>(IIIIIIILandroid/graphics/Bitmap;Landroid/graphics/Bitmap;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/graphics/Bitmap;Ljava/util/ArrayList;Ljava/util/List;Landroid/graphics/Bitmap;[BIIZ)V

    .line 723
    if-nez v14, :cond_d2

    iput-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->lastOverworldUpdate:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    .line 724
    :cond_d2
    iput-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    .line 725
    iget-object v1, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->queued:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v1

    if-eqz v1, :cond_d3

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$$ExternalSyntheticLambda7;
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_3

    move-object/from16 v2, p0

    :try_start_8
    invoke-direct {v1, v2, v11}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$$ExternalSyntheticLambda7;-><init>(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;)V

    invoke-virtual {v2, v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->postOnAnimation(Ljava/lang/Runnable;)V

    goto :goto_87

    :cond_d3
    move-object/from16 v2, p0

    goto :goto_87

    .line 729
    :catch_3
    move-exception v0

    move-object/from16 v2, p0

    goto :goto_87

    .line 354
    :cond_d4
    move-object v2, v10

    .line 355
    :goto_83
    return-void

    .line 353
    :cond_d5
    move-object v2, v10

    :goto_84
    return-void

    .line 347
    :cond_d6
    move-object v2, v10

    :goto_85
    return-void

    .line 343
    :cond_d7
    move-object v2, v10

    .line 345
    :goto_86
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$$ExternalSyntheticLambda4;

    invoke-direct {v1, v2, v11}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$$ExternalSyntheticLambda4;-><init>(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;)V

    invoke-virtual {v2, v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->post(Ljava/lang/Runnable;)Z
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_4

    return-void

    .line 729
    :catch_4
    move-exception v0

    goto :goto_87

    :catch_5
    move-exception v0

    move-object v2, v10

    :goto_87
    nop

    .line 730
    return-void

    .line 323
    :cond_d8
    move-object v2, v10

    :goto_88
    return-void
.end method

.method private static previewMarker(I)Landroid/graphics/Bitmap;
    .locals 9

    .line 250
    const/16 v0, 0x8

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v0, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 251
    new-instance v7, Landroid/graphics/Canvas;

    invoke-direct {v7, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    new-instance v8, Landroid/graphics/Paint;

    invoke-direct {v8}, Landroid/graphics/Paint;-><init>()V

    .line 252
    const/high16 v1, -0x1000000

    invoke-virtual {v8, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v4, 0x41000000    # 8.0f

    const/high16 v5, 0x41000000    # 8.0f

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, v7

    move-object v6, v8

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 253
    invoke-virtual {v8, p0}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v4, 0x40e00000    # 7.0f

    const/high16 v5, 0x40e00000    # 7.0f

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 254
    const/4 p0, -0x1

    invoke-virtual {v8, p0}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v4, 0x40a00000    # 5.0f

    const/high16 v5, 0x40a00000    # 5.0f

    const/high16 v2, 0x40400000    # 3.0f

    const/high16 v3, 0x40400000    # 3.0f

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 255
    return-object v0
.end method

.method private static rememberActors(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;IILjava/util/ArrayList;Ljava/util/ArrayList;)V
    .locals 28
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;",
            "II",
            "Ljava/util/ArrayList<",
            "Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;",
            ">;",
            "Ljava/util/ArrayList<",
            "Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;",
            ">;)V"
        }
    .end annotation

    .line 848
    move-object/from16 v0, p0

    move/from16 v1, p1

    mul-int/lit16 v2, v1, 0x100

    add-int v2, v2, p2

    .line 849
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->placements:Ljava/util/HashMap;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/ArrayList;

    .line 850
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 851
    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    .line 852
    invoke-virtual/range {p3 .. p3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const/4 v11, 0x2

    const/4 v12, 0x1

    const/4 v13, 0x4

    if-eqz v7, :cond_c

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;

    .line 853
    iget v14, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->sourceKind:I

    const/4 v15, 0x3

    if-ne v14, v15, :cond_0

    goto :goto_0

    .line 854
    :cond_0
    iget v14, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->sourceKind:I

    if-ne v14, v11, :cond_1

    iget v11, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->id:I

    const/16 v14, 0x5a

    if-ne v11, v14, :cond_1

    goto :goto_0

    .line 855
    :cond_1
    iget v11, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->x:I

    if-lt v1, v13, :cond_2

    const/16 v10, 0x100

    goto :goto_1

    :cond_2
    const/16 v10, 0xa0

    :goto_1
    if-ge v11, v10, :cond_b

    iget v10, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->y:I

    if-lt v1, v13, :cond_3

    const/16 v9, 0xb0

    goto :goto_2

    :cond_3
    const/16 v9, 0x80

    :goto_2
    if-lt v10, v9, :cond_4

    goto :goto_0

    .line 856
    :cond_4
    iget v9, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->sourceKind:I

    if-nez v9, :cond_5

    const-string v9, "heart piece"

    iget-object v10, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->name:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_5

    goto :goto_0

    .line 857
    :cond_5
    iget v9, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->sourceKind:I

    if-ne v9, v12, :cond_6

    iget v9, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->id:I

    invoke-static {v9}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->visiblePlacement(I)Z

    move-result v9

    if-nez v9, :cond_6

    goto :goto_0

    .line 858
    :cond_6
    nop

    .line 859
    if-eqz v3, :cond_9

    iget v9, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->id:I

    invoke-static {v9}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->npcCharacter(I)Z

    move-result v9

    if-nez v9, :cond_9

    iget v9, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->id:I

    invoke-static {v9}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->mobileCharacter(I)Z

    move-result v9

    if-nez v9, :cond_9

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_3
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_9

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Placement;

    .line 860
    iget v11, v10, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Placement;->kind:I

    iget v14, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->sourceKind:I

    if-ne v11, v14, :cond_8

    iget v11, v10, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Placement;->id:I

    iget v14, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->id:I

    if-ne v11, v14, :cond_8

    iget v11, v10, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Placement;->subId:I

    iget v14, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->subId:I

    if-ne v11, v14, :cond_8

    iget v11, v10, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Placement;->x:I

    iget v14, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->x:I

    sub-int/2addr v11, v14

    .line 862
    invoke-static {v11}, Ljava/lang/Math;->abs(I)I

    move-result v11

    if-gt v11, v13, :cond_7

    iget v11, v10, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Placement;->y:I

    iget v14, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->y:I

    sub-int/2addr v11, v14

    invoke-static {v11}, Ljava/lang/Math;->abs(I)I

    move-result v11

    if-gt v11, v13, :cond_7

    .line 863
    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;

    iget v15, v10, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Placement;->x:I

    iget v9, v10, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Placement;->y:I

    iget v10, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->kind:I

    iget v11, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->sourceKind:I

    iget v13, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->id:I

    iget v14, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->subId:I

    iget v12, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->slot:I

    move-object/from16 v25, v3

    iget-object v3, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->name:Ljava/lang/String;

    move-object/from16 v26, v6

    iget v6, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->health:I

    iget v1, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->maxHealth:I

    move/from16 v20, v14

    move-object v14, v8

    move/from16 v16, v9

    move/from16 v17, v10

    move/from16 v18, v11

    move/from16 v19, v13

    move/from16 v21, v12

    move-object/from16 v22, v3

    move/from16 v23, v6

    move/from16 v24, v1

    invoke-direct/range {v14 .. v24}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;-><init>(IIIIIIILjava/lang/String;II)V

    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 865
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->slotKey()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    const/4 v8, 0x1

    goto :goto_5

    .line 862
    :cond_7
    move-object/from16 v25, v3

    move-object/from16 v26, v6

    goto :goto_4

    .line 860
    :cond_8
    move-object/from16 v25, v3

    move-object/from16 v26, v6

    :goto_4
    move/from16 v1, p1

    move-object/from16 v3, v25

    move-object/from16 v6, v26

    const/4 v12, 0x1

    goto/16 :goto_3

    .line 859
    :cond_9
    move-object/from16 v25, v3

    move-object/from16 v26, v6

    .line 867
    const/4 v8, 0x0

    :goto_5
    if-nez v8, :cond_a

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 868
    :cond_a
    move/from16 v1, p1

    move-object/from16 v3, v25

    move-object/from16 v6, v26

    goto/16 :goto_0

    .line 855
    :cond_b
    move-object/from16 v25, v3

    move-object/from16 v26, v6

    move/from16 v1, p1

    goto/16 :goto_0

    .line 869
    :cond_c
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->remembered:Ljava/util/HashMap;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    .line 870
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 871
    if-eqz v1, :cond_d

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;->slotKey()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v3, v7, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_6

    .line 872
    :cond_d
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 873
    invoke-virtual/range {p4 .. p4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_7
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_12

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;

    .line 874
    nop

    .line 875
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v12

    const/4 v14, 0x0

    const/16 v15, 0x144

    :goto_8
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_f

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v9, v16

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;

    .line 876
    iget v10, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;->x:I

    add-int/2addr v10, v13

    iget v8, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->x:I

    sub-int/2addr v10, v8

    iget v8, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;->y:I

    add-int/lit8 v8, v8, 0x8

    iget v13, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->y:I

    sub-int/2addr v8, v13

    .line 877
    mul-int/2addr v10, v10

    mul-int/2addr v8, v8

    add-int/2addr v10, v8

    .line 878
    if-ge v10, v15, :cond_e

    move-object v14, v9

    move v15, v10

    .line 879
    :cond_e
    const/4 v13, 0x4

    goto :goto_8

    .line 880
    :cond_f
    if-eqz v14, :cond_11

    .line 881
    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->slotKey()I

    move-result v8

    .line 882
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v1, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/ArrayList;

    .line 883
    if-nez v9, :cond_10

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v1, v8, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 884
    :cond_10
    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;

    iget v10, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;->x:I

    iget v12, v14, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->x:I

    sub-int/2addr v10, v12

    iget v12, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;->y:I

    iget v13, v14, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->y:I

    sub-int/2addr v12, v13

    iget-object v7, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;->image:Landroid/graphics/Bitmap;

    invoke-direct {v8, v10, v12, v7}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;-><init>(IILandroid/graphics/Bitmap;)V

    invoke-virtual {v9, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 886
    :cond_11
    const/4 v13, 0x4

    goto :goto_7

    .line 887
    :cond_12
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 888
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_9
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_24

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;

    .line 889
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->slotKey()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v8

    const/4 v9, 0x1

    .line 890
    xor-int/2addr v8, v9

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->slotKey()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v3, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;

    .line 891
    if-eqz v9, :cond_13

    iget v10, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;->id:I

    iget v12, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->id:I

    if-ne v10, v12, :cond_13

    iget v10, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;->subId:I

    iget v12, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->subId:I

    if-ne v10, v12, :cond_13

    iget-boolean v10, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;->dynamic:Z

    if-eq v10, v8, :cond_14

    .line 893
    :cond_13
    new-instance v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;

    iget v10, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->x:I

    iget v12, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->y:I

    iget v13, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->sourceKind:I

    iget v14, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->id:I

    iget v15, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->subId:I

    iget v11, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->slot:I

    move-object/from16 v20, v9

    move/from16 v21, v10

    move/from16 v22, v12

    move/from16 v23, v13

    move/from16 v24, v14

    move/from16 v25, v15

    move/from16 v26, v11

    move/from16 v27, v8

    invoke-direct/range {v20 .. v27}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;-><init>(IIIIIIZ)V

    .line 895
    :cond_14
    iget v10, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->x:I

    iput v10, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;->x:I

    iget v10, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->y:I

    iput v10, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;->y:I

    .line 896
    iget v10, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->sourceKind:I

    const/4 v11, 0x1

    if-ne v10, v11, :cond_15

    .line 897
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->actorIcons:Ljava/util/HashMap;

    iget v11, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->id:I

    shl-int/lit8 v11, v11, 0x8

    iget v12, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->subId:I

    or-int/2addr v11, v12

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/graphics/Bitmap;

    iput-object v10, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;->icon:Landroid/graphics/Bitmap;

    .line 898
    iget-object v10, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;->icon:Landroid/graphics/Bitmap;

    if-nez v10, :cond_17

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->npcMarker:Landroid/graphics/Bitmap;

    iput-object v10, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;->icon:Landroid/graphics/Bitmap;

    goto :goto_a

    .line 899
    :cond_15
    iget v10, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->sourceKind:I

    if-nez v10, :cond_16

    .line 900
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->itemIcons:Ljava/util/HashMap;

    iget-object v11, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->name:Ljava/lang/String;

    invoke-static {v11}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->itemIconKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/graphics/Bitmap;

    iput-object v10, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;->icon:Landroid/graphics/Bitmap;

    goto :goto_a

    .line 901
    :cond_16
    iget v10, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->sourceKind:I

    const/4 v11, 0x2

    if-ne v10, v11, :cond_17

    .line 902
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->enemyIcons:Ljava/util/HashMap;

    iget v11, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->id:I

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/graphics/Bitmap;

    iput-object v10, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;->icon:Landroid/graphics/Bitmap;

    .line 903
    iget-object v10, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;->icon:Landroid/graphics/Bitmap;

    if-nez v10, :cond_17

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->enemyMarker:Landroid/graphics/Bitmap;

    iput-object v10, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;->icon:Landroid/graphics/Bitmap;

    .line 905
    :cond_17
    :goto_a
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->slotKey()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v1, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/ArrayList;

    .line 906
    if-eqz v7, :cond_19

    invoke-virtual {v7}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_19

    invoke-virtual {v9, v7}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;->hasFrame(Ljava/util/ArrayList;)Z

    move-result v10

    if-nez v10, :cond_19

    .line 907
    iget-object v10, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;->frames:Ljava/util/ArrayList;

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v10

    const/4 v11, 0x4

    if-ne v10, v11, :cond_18

    iget-object v10, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;->frames:Ljava/util/ArrayList;

    const/4 v11, 0x0

    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_b

    :cond_18
    const/4 v11, 0x0

    .line 908
    :goto_b
    iget-object v10, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;->frames:Ljava/util/ArrayList;

    invoke-virtual {v10, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_c

    .line 906
    :cond_19
    const/4 v11, 0x0

    .line 910
    :goto_c
    iget-object v7, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;->frames:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_1b

    iget-object v7, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;->icon:Landroid/graphics/Bitmap;

    if-eqz v7, :cond_1a

    goto :goto_d

    :cond_1a
    move/from16 v7, p1

    move-object/from16 v20, v1

    const/16 v1, 0x80

    const/16 v16, 0x4

    goto/16 :goto_11

    .line 911
    :cond_1b
    :goto_d
    if-eqz v8, :cond_22

    move/from16 v7, p1

    const/4 v8, 0x2

    if-ge v7, v8, :cond_23

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->remembered:Ljava/util/HashMap;

    invoke-virtual {v10}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v10

    invoke-interface {v10}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_e
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_23

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Integer;

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    .line 912
    if-ne v12, v2, :cond_1c

    goto :goto_e

    .line 913
    :cond_1c
    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->remembered:Ljava/util/HashMap;

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/ArrayList;

    .line 914
    if-nez v13, :cond_1d

    goto :goto_e

    .line 915
    :cond_1d
    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    move-result v14

    const/4 v15, 0x1

    sub-int/2addr v14, v15

    :goto_f
    if-ltz v14, :cond_21

    .line 916
    invoke-virtual {v13, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v18

    move-object/from16 v8, v18

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;

    .line 917
    iget-boolean v11, v8, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;->dynamic:Z

    if-eqz v11, :cond_1f

    iget v11, v8, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;->kind:I

    iget v15, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;->kind:I

    if-ne v11, v15, :cond_1f

    iget v11, v8, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;->id:I

    iget v15, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;->id:I

    if-ne v11, v15, :cond_1f

    iget v11, v8, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;->subId:I

    iget v15, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;->subId:I

    if-ne v11, v15, :cond_1f

    iget v11, v8, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;->slot:I

    iget v15, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;->slot:I

    if-ne v11, v15, :cond_1f

    shr-int/lit8 v11, v12, 0x8

    if-ne v11, v7, :cond_1f

    and-int/lit8 v11, v12, 0xf

    const/16 v15, 0xa0

    mul-int/2addr v11, v15

    iget v15, v8, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;->x:I

    add-int/2addr v11, v15

    and-int/lit8 v15, p2, 0xf

    move-object/from16 v20, v1

    const/16 v1, 0xa0

    mul-int/2addr v15, v1

    sub-int/2addr v11, v15

    iget v15, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;->x:I

    sub-int/2addr v11, v15

    .line 920
    invoke-static {v11}, Ljava/lang/Math;->abs(I)I

    move-result v11

    const/16 v15, 0x20

    if-gt v11, v15, :cond_1e

    and-int/lit16 v11, v12, 0xff

    const/16 v16, 0x4

    shr-int/lit8 v11, v11, 0x4

    const/16 v1, 0x80

    mul-int/2addr v11, v1

    iget v8, v8, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;->y:I

    add-int/2addr v11, v8

    shr-int/lit8 v8, p2, 0x4

    mul-int/2addr v8, v1

    sub-int/2addr v11, v8

    iget v8, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ActorMemory;->y:I

    sub-int/2addr v11, v8

    .line 921
    invoke-static {v11}, Ljava/lang/Math;->abs(I)I

    move-result v8

    if-gt v8, v15, :cond_20

    .line 922
    invoke-virtual {v13, v14}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_10

    .line 920
    :cond_1e
    const/16 v1, 0x80

    const/16 v16, 0x4

    goto :goto_10

    .line 917
    :cond_1f
    move-object/from16 v20, v1

    const/16 v1, 0x80

    const/16 v16, 0x4

    .line 915
    :cond_20
    :goto_10
    add-int/lit8 v14, v14, -0x1

    move-object/from16 v1, v20

    const/4 v8, 0x2

    const/4 v11, 0x0

    const/4 v15, 0x1

    goto :goto_f

    .line 924
    :cond_21
    move-object/from16 v20, v1

    const/16 v1, 0x80

    const/16 v16, 0x4

    move-object/from16 v1, v20

    const/4 v8, 0x2

    const/4 v11, 0x0

    goto/16 :goto_e

    .line 911
    :cond_22
    move/from16 v7, p1

    :cond_23
    move-object/from16 v20, v1

    const/16 v1, 0x80

    const/16 v16, 0x4

    .line 925
    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 927
    :goto_11
    move-object/from16 v1, v20

    const/4 v11, 0x2

    goto/16 :goto_9

    .line 928
    :cond_24
    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->remembered:Ljava/util/HashMap;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 929
    return-void
.end method

.method private scale()F
    .locals 4

    .line 1144
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    const/high16 v1, 0x3f800000    # 1.0f

    if-nez v0, :cond_0

    return v1

    .line 1145
    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->mapTop()F

    move-result v2

    sub-float/2addr v0, v2

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 1146
    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->dungeonFit:Z

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->map:Landroid/graphics/Bitmap;

    .line 1147
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v0, v2

    .line 1146
    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const v1, 0x3f6b851f    # 0.92f

    mul-float/2addr v0, v1

    return v0

    .line 1148
    :cond_1
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x43f00000    # 480.0f

    div-float/2addr v1, v2

    const/high16 v2, 0x43c00000    # 384.0f

    div-float v2, v0, v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->roomZoom:F

    mul-float/2addr v1, v2

    .line 1149
    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->manualZoom:Z

    if-nez v2, :cond_2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->getWidth()I

    move-result v3

    int-to-float v3, v3

    cmpg-float v2, v2, v3

    if-gtz v2, :cond_2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->map:Landroid/graphics/Bitmap;

    .line 1150
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v1

    cmpg-float v2, v2, v0

    if-gtz v2, :cond_2

    .line 1151
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v0, v2

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    return v0

    .line 1152
    :cond_2
    return v1
.end method

.method private showItemAt(FF)Z
    .locals 16

    .line 1412
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    const/4 v2, 0x0

    if-eqz v1, :cond_12

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->mapTop()F

    move-result v1

    cmpg-float v1, p2, v1

    if-gez v1, :cond_0

    goto/16 :goto_8

    .line 1413
    :cond_0
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->scale()F

    move-result v1

    const/high16 v3, 0x41e00000    # 28.0f

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->dp(F)F

    move-result v4

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->dp(F)F

    move-result v3

    mul-float/2addr v4, v3

    .line 1414
    nop

    .line 1415
    nop

    .line 1416
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;

    .line 1417
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->chests:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const/4 v6, 0x0

    move-object v7, v6

    move-object v8, v7

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_3

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Chest;

    .line 1418
    iget v10, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panX:F

    iget v11, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Chest;->x:I

    int-to-float v11, v11

    mul-float/2addr v11, v1

    add-float/2addr v10, v11

    iget v11, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panY:F

    iget v12, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Chest;->y:I

    int-to-float v12, v12

    mul-float/2addr v12, v1

    add-float/2addr v11, v12

    .line 1419
    sub-float v10, p1, v10

    mul-float/2addr v10, v10

    sub-float v11, p2, v11

    mul-float/2addr v11, v11

    add-float/2addr v10, v11

    .line 1420
    cmpg-float v11, v10, v4

    if-gez v11, :cond_2

    iget-object v7, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Chest;->name:Ljava/lang/String;

    .line 1421
    if-nez v3, :cond_1

    move-object v8, v6

    goto :goto_1

    :cond_1
    iget-object v4, v3, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->itemIcons:Ljava/util/HashMap;

    iget-object v8, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Chest;->item:Ljava/lang/String;

    invoke-static {v8}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->iconKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/Bitmap;

    move-object v8, v4

    :goto_1
    move v4, v10

    .line 1422
    :cond_2
    goto :goto_0

    .line 1423
    :cond_3
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->worldX:I

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget v9, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->x:I

    sub-int/2addr v5, v9

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget v9, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->worldY:I

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget v10, v10, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->y:I

    sub-int/2addr v9, v10

    .line 1424
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget-object v10, v10, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->actors:Ljava/util/ArrayList;

    invoke-virtual {v10}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_4
    :goto_2
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    const/4 v12, 0x1

    if-eqz v11, :cond_a

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;

    .line 1425
    iget v13, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->kind:I

    if-nez v13, :cond_4

    iget v13, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->sourceKind:I

    if-ne v13, v12, :cond_5

    iget v12, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->id:I

    const/16 v13, 0x60

    if-ne v12, v13, :cond_5

    goto :goto_2

    .line 1426
    :cond_5
    iget v12, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panX:F

    iget v13, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->x:I

    add-int/2addr v13, v5

    int-to-float v13, v13

    mul-float/2addr v13, v1

    add-float/2addr v12, v13

    iget v13, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panY:F

    iget v14, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->y:I

    add-int/2addr v14, v9

    int-to-float v14, v14

    mul-float/2addr v14, v1

    add-float/2addr v13, v14

    .line 1427
    sub-float v12, p1, v12

    mul-float/2addr v12, v12

    sub-float v13, p2, v13

    mul-float/2addr v13, v13

    add-float/2addr v12, v13

    .line 1428
    cmpg-float v13, v12, v4

    if-gez v13, :cond_9

    .line 1429
    iget-object v4, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->name:Ljava/lang/String;

    .line 1430
    if-nez v3, :cond_6

    move-object v7, v6

    goto :goto_3

    :cond_6
    iget-object v7, v3, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->itemIcons:Ljava/util/HashMap;

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->itemIconKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/graphics/Bitmap;

    .line 1431
    :goto_3
    if-nez v7, :cond_8

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget-object v8, v8, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->sprites:Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_7
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_8

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;

    .line 1432
    iget v14, v13, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;->x:I

    add-int/lit8 v14, v14, 0x4

    iget v15, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->x:I

    sub-int/2addr v14, v15

    invoke-static {v14}, Ljava/lang/Math;->abs(I)I

    move-result v14

    const/16 v15, 0xc

    if-ge v14, v15, :cond_7

    iget v14, v13, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;->y:I

    add-int/lit8 v14, v14, 0x8

    iget v15, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->y:I

    sub-int/2addr v14, v15

    invoke-static {v14}, Ljava/lang/Math;->abs(I)I

    move-result v14

    const/16 v15, 0xe

    if-ge v14, v15, :cond_7

    .line 1433
    iget-object v7, v13, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;->image:Landroid/graphics/Bitmap;

    move-object v8, v7

    move-object v7, v4

    move v4, v12

    goto :goto_4

    .line 1436
    :cond_8
    move-object v8, v7

    move-object v7, v4

    move v4, v12

    :cond_9
    :goto_4
    goto/16 :goto_2

    .line 1437
    :cond_a
    if-eqz v3, :cond_c

    .line 1438
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->hearts:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_5
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_c

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Heart;

    .line 1439
    iget v9, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panX:F

    iget v10, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Heart;->x:I

    int-to-float v10, v10

    mul-float/2addr v10, v1

    add-float/2addr v9, v10

    iget v10, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panY:F

    iget v6, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Heart;->y:I

    int-to-float v6, v6

    mul-float/2addr v6, v1

    add-float/2addr v10, v6

    .line 1440
    sub-float v6, p1, v9

    mul-float/2addr v6, v6

    sub-float v9, p2, v10

    mul-float/2addr v9, v9

    add-float/2addr v6, v9

    .line 1441
    cmpg-float v9, v6, v4

    if-gez v9, :cond_b

    .line 1442
    iget-object v4, v3, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->itemIcons:Ljava/util/HashMap;

    const-string v7, "heart_piece"

    invoke-virtual {v4, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/Bitmap;

    const-string v7, "Heart Piece"

    move-object v8, v4

    move v4, v6

    .line 1443
    :cond_b
    goto :goto_5

    .line 1444
    :cond_c
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->seedTrees:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_6
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_f

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$SeedTree;

    .line 1445
    iget v6, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$SeedTree;->season:I

    if-ltz v6, :cond_d

    iget v6, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$SeedTree;->season:I

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget v9, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->season:I

    if-eq v6, v9, :cond_d

    goto :goto_6

    .line 1446
    :cond_d
    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panX:F

    iget v9, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$SeedTree;->x:I

    int-to-float v9, v9

    mul-float/2addr v9, v1

    add-float/2addr v6, v9

    iget v9, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panY:F

    iget v10, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$SeedTree;->y:I

    int-to-float v10, v10

    mul-float/2addr v10, v1

    add-float/2addr v9, v10

    .line 1447
    sub-float v6, p1, v6

    mul-float/2addr v6, v6

    sub-float v9, p2, v9

    mul-float/2addr v9, v9

    add-float/2addr v6, v9

    .line 1448
    cmpg-float v9, v6, v4

    if-gez v9, :cond_e

    iget-object v4, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$SeedTree;->name:Ljava/lang/String;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$SeedTree;->icon:Landroid/graphics/Bitmap;

    move-object v7, v4

    move-object v8, v5

    move v4, v6

    .line 1449
    :cond_e
    goto :goto_6

    .line 1450
    :cond_f
    if-nez v7, :cond_10

    return v2

    .line 1451
    :cond_10
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_11

    const-string v1, "Item"

    goto :goto_7

    :cond_11
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v7, v12}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_7
    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->itemPopupName:Ljava/lang/String;

    .line 1452
    iput-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->itemPopupIcon:Landroid/graphics/Bitmap;

    .line 1453
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    const-wide/16 v3, 0x9c4

    add-long/2addr v1, v3

    iput-wide v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->itemPopupExpires:J

    .line 1454
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->invalidate()V

    invoke-virtual {v0, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->postInvalidateDelayed(J)V

    .line 1455
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->performClick()Z

    return v12

    .line 1412
    :cond_12
    :goto_8
    return v2
.end method

.method private static signed(I)I
    .locals 1

    .line 1017
    const/16 v0, 0x80

    if-ge p0, v0, :cond_0

    goto :goto_0

    :cond_0
    add-int/lit16 p0, p0, -0x100

    :goto_0
    return p0
.end method

.method private spriteSnapshot(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;[BIIIIILjava/util/ArrayList;)Ljava/util/ArrayList;
    .locals 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;",
            "[BIIIII",
            "Ljava/util/ArrayList<",
            "Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;",
            ">;)",
            "Ljava/util/ArrayList<",
            "Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;",
            ">;"
        }
    .end annotation

    .line 735
    move-object/from16 v0, p1

    move/from16 v1, p6

    move/from16 v2, p7

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 737
    :try_start_0
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 738
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->pair:Ljava/lang/reflect/Constructor;

    const-wide/32 v6, 0xfe00

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    const/16 v9, 0xa0

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    filled-new-array {v8, v10}, [Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 739
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->pair:Ljava/lang/reflect/Constructor;

    const-wide/32 v10, 0x10f40

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    const/16 v12, 0x40

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    filled-new-array {v8, v13}, [Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 740
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->read:Ljava/lang/reflect/Method;

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->client:Ljava/lang/Object;

    const-wide/16 v13, 0xb4

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    filled-new-array {v4, v15}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v5, v8, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map;

    .line 741
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    .line 742
    if-eqz v5, :cond_22

    array-length v6, v5

    if-lt v6, v9, :cond_22

    if-eqz v4, :cond_22

    array-length v6, v4

    if-ge v6, v12, :cond_0

    move-object v2, v3

    goto/16 :goto_18

    .line 743
    :cond_0
    nop

    .line 744
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->linkOamAnchors:Lorg/json/JSONArray;

    if-nez v6, :cond_1

    const/4 v6, 0x0

    goto :goto_0

    :cond_1
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->linkOamAnchors:Lorg/json/JSONArray;

    move/from16 v7, p5

    invoke-virtual {v6, v7}, Lorg/json/JSONArray;->optJSONArray(I)Lorg/json/JSONArray;

    move-result-object v6

    .line 745
    :goto_0
    const/16 v7, 0x28

    const/4 v8, 0x3

    const/4 v10, 0x2

    const/16 v12, 0x8

    const/16 v15, 0x10

    const/4 v13, 0x1

    if-eqz v6, :cond_4

    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v14

    if-lt v14, v8, :cond_4

    .line 746
    const/16 v14, 0x1d

    move-object/from16 v8, p2

    invoke-static {v8, v14}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->u([BI)I

    move-result v8

    invoke-virtual {v6, v10}, Lorg/json/JSONArray;->optInt(I)I

    move-result v14

    add-int/2addr v8, v14

    and-int/lit16 v8, v8, 0xff

    .line 747
    const/4 v14, 0x0

    :goto_1
    if-ge v14, v7, :cond_4

    .line 748
    mul-int/lit8 v10, v14, 0x4

    invoke-static {v5, v10}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->u([BI)I

    move-result v7

    add-int/lit8 v11, v10, 0x1

    invoke-static {v5, v11}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->u([BI)I

    move-result v11

    .line 749
    if-lt v7, v15, :cond_3

    if-ge v7, v9, :cond_3

    if-eqz v11, :cond_3

    add-int/lit8 v9, v10, 0x3

    invoke-static {v5, v9}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->u([BI)I

    move-result v9

    and-int/2addr v9, v12

    if-eqz v9, :cond_3

    add-int/lit8 v10, v10, 0x2

    invoke-static {v5, v10}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->u([BI)I

    move-result v9

    if-eq v9, v8, :cond_2

    goto :goto_2

    .line 750
    :cond_2
    sub-int v11, v11, p3

    invoke-virtual {v6, v13}, Lorg/json/JSONArray;->optInt(I)I

    move-result v8

    invoke-static {v8}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->signed(I)I

    move-result v8

    sub-int/2addr v11, v8

    .line 751
    sub-int v7, v7, p4

    const/4 v8, 0x0

    invoke-virtual {v6, v8}, Lorg/json/JSONArray;->optInt(I)I

    move-result v6

    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->signed(I)I

    move-result v6

    sub-int/2addr v7, v6

    .line 752
    goto :goto_3

    .line 747
    :cond_3
    :goto_2
    add-int/lit8 v14, v14, 0x1

    const/16 v7, 0x28

    const/16 v9, 0xa0

    const/4 v10, 0x2

    goto :goto_1

    .line 755
    :cond_4
    move v7, v15

    const/4 v11, 0x0

    :goto_3
    new-instance v6, Ljava/util/TreeSet;

    invoke-direct {v6}, Ljava/util/TreeSet;-><init>()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3

    .line 756
    const/4 v8, 0x0

    :goto_4
    const/16 v9, 0x28

    if-ge v8, v9, :cond_7

    .line 757
    mul-int/lit8 v9, v8, 0x4

    :try_start_1
    invoke-static {v5, v9}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->u([BI)I

    move-result v10

    add-int/lit8 v14, v9, 0x1

    invoke-static {v5, v14}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->u([BI)I

    move-result v14

    add-int/lit8 v12, v9, 0x3

    invoke-static {v5, v12}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->u([BI)I

    move-result v12
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 758
    add-int/lit8 v19, v14, -0x8

    sub-int v13, v19, v11

    add-int/lit8 v19, v10, -0x10

    move-object/from16 v21, v3

    sub-int v3, v19, v7

    .line 759
    if-lt v10, v15, :cond_6

    const/16 v15, 0xa0

    if-ge v10, v15, :cond_6

    if-eqz v14, :cond_6

    and-int/lit16 v10, v12, 0x88

    if-nez v10, :cond_6

    if-ge v13, v1, :cond_6

    add-int/lit8 v13, v13, 0x8

    if-lez v13, :cond_6

    if-ge v3, v2, :cond_6

    add-int/lit8 v3, v3, 0x10

    if-gtz v3, :cond_5

    .line 760
    goto :goto_5

    .line 761
    :cond_5
    add-int/lit8 v9, v9, 0x2

    :try_start_2
    invoke-static {v5, v9}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->u([BI)I

    move-result v3

    and-int/lit16 v3, v3, 0xfe

    const/16 v9, 0x10

    div-int/2addr v3, v9

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    .line 756
    :cond_6
    :goto_5
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v3, v21

    const/16 v12, 0x8

    const/4 v13, 0x1

    const/16 v15, 0x10

    goto :goto_4

    .line 823
    :catch_0
    move-exception v0

    move-object/from16 v21, v3

    goto/16 :goto_17

    .line 763
    :cond_7
    move-object/from16 v21, v3

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 764
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 765
    invoke-virtual {v6}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_8
    :goto_6
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_9

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->spritePages:Ljava/util/HashMap;

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_8

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v12

    const/4 v13, 0x3

    if-ge v12, v13, :cond_8

    .line 766
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 767
    :cond_9
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9, v6}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 768
    invoke-virtual {v9}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_b

    const/4 v6, 0x0

    :goto_7
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v10

    if-ge v6, v10, :cond_b

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v10

    const/4 v12, 0x3

    if-ge v10, v12, :cond_b

    .line 769
    iget v10, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->pageCursor:I

    add-int/2addr v10, v6

    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v13

    rem-int/2addr v10, v13

    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    .line 770
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-virtual {v8, v13}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_a

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 768
    :cond_a
    add-int/lit8 v6, v6, 0x1

    goto :goto_7

    .line 772
    :cond_b
    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->pageCursor:I

    const/4 v9, 0x1

    add-int/2addr v6, v9

    iput v6, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->pageCursor:I

    .line 773
    invoke-virtual {v8}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_8
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    const-wide/16 v12, 0x100

    const-wide/32 v14, 0x8000

    if-eqz v9, :cond_c

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->pair:Ljava/lang/reflect/Constructor;

    int-to-long v1, v9

    mul-long/2addr v1, v12

    add-long/2addr v1, v14

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/16 v2, 0x100

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v10, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move/from16 v1, p6

    move/from16 v2, p7

    goto :goto_8

    .line 774
    :cond_c
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_e

    .line 775
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->read:Ljava/lang/reflect/Method;

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->client:Ljava/lang/Object;

    const-wide/16 v9, 0xb4

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    filled-new-array {v3, v6}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    .line 776
    invoke-virtual {v8}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_d
    :goto_9
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    int-to-long v8, v3

    mul-long/2addr v8, v12

    add-long/2addr v8, v14

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v1, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    .line 777
    if-eqz v6, :cond_d

    array-length v8, v6

    const/16 v9, 0x100

    if-ne v8, v9, :cond_d

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->spritePages:Ljava/util/HashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v8, v3, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_9

    .line 779
    :cond_e
    const/4 v1, 0x2

    new-array v2, v1, [I

    const/4 v1, 0x4

    const/4 v3, 0x1

    aput v1, v2, v3

    const/16 v3, 0x8

    const/4 v8, 0x0

    aput v3, v2, v8

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v3, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[I

    .line 780
    move v3, v8

    :goto_a
    const/16 v6, 0x8

    if-ge v3, v6, :cond_10

    const/4 v9, 0x1

    :goto_b
    if-ge v9, v1, :cond_f

    .line 781
    aget-object v6, v2, v3

    mul-int/lit8 v10, v3, 0x8

    mul-int/lit8 v12, v9, 0x2

    add-int/2addr v10, v12

    invoke-static {v4, v10}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->gbcColor([BI)I

    move-result v10

    aput v10, v6, v9

    .line 780
    add-int/lit8 v9, v9, 0x1

    goto :goto_b

    :cond_f
    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    .line 782
    :cond_10
    move v3, v8

    :goto_c
    const/16 v4, 0x28

    if-ge v3, v4, :cond_21

    .line 783
    mul-int/lit8 v6, v3, 0x4

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->u([BI)I

    move-result v9

    add-int/lit8 v10, v6, 0x1

    invoke-static {v5, v10}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->u([BI)I

    move-result v10

    add-int/lit8 v12, v6, 0x3

    invoke-static {v5, v12}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->u([BI)I

    move-result v12

    .line 784
    add-int/lit8 v13, v10, -0x8

    sub-int/2addr v13, v11

    add-int/lit8 v14, v9, -0x10

    sub-int/2addr v14, v7

    .line 785
    const/16 v15, 0x10

    if-lt v9, v15, :cond_20

    const/16 v15, 0xa0

    if-ge v9, v15, :cond_1f

    if-eqz v10, :cond_1f

    and-int/lit16 v9, v12, 0x80

    if-nez v9, :cond_1f

    move/from16 v9, p6

    if-ge v13, v9, :cond_1f

    add-int/lit8 v10, v13, 0x8

    if-lez v10, :cond_1f

    move/from16 v10, p7

    if-ge v14, v10, :cond_1f

    add-int/lit8 v16, v14, 0x10

    if-gtz v16, :cond_11

    .line 786
    move-object/from16 p4, v2

    move-object/from16 v16, v5

    move-object/from16 v2, v21

    const/16 v6, 0x8

    const/16 v8, 0x10

    const/16 v9, 0x100

    const/16 v18, 0x2

    const/16 v20, 0x1

    goto/16 :goto_16

    .line 787
    :cond_11
    add-int/lit8 v6, v6, 0x2

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->u([BI)I

    move-result v6

    and-int/lit16 v6, v6, 0xfe

    div-int/lit8 v16, v6, 0x10

    .line 788
    and-int/lit8 v17, v12, 0x8

    if-eqz v17, :cond_14

    .line 789
    const/16 v4, 0x52

    if-lt v6, v4, :cond_13

    const/16 v4, 0x68

    if-gt v6, v4, :cond_13

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->swordTiles:Landroid/graphics/Bitmap;

    if-eqz v4, :cond_13

    .line 790
    and-int/lit8 v4, v12, 0x7

    aget-object v4, v2, v4

    invoke-static {v0, v6, v12, v4}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->swordSprite(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;II[I)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 791
    if-eqz v4, :cond_12

    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;

    invoke-direct {v6, v13, v14, v4}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;-><init>(IILandroid/graphics/Bitmap;)V

    move-object/from16 v4, p8

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_12
    move-object/from16 v4, p8

    .line 792
    :goto_d
    move-object/from16 p4, v2

    move-object/from16 v16, v5

    move-object/from16 v2, v21

    const/16 v6, 0x8

    const/16 v8, 0x10

    const/16 v9, 0x100

    const/16 v18, 0x2

    const/16 v20, 0x1

    goto/16 :goto_16

    .line 789
    :cond_13
    move-object/from16 v4, p8

    move-object/from16 p4, v2

    move-object/from16 v16, v5

    move-object/from16 v2, v21

    const/16 v6, 0x8

    const/16 v8, 0x10

    const/16 v9, 0x100

    const/16 v18, 0x2

    const/16 v20, 0x1

    goto/16 :goto_16

    .line 795
    :cond_14
    move-object/from16 v4, p8

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->spritePages:Ljava/util/HashMap;

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-virtual {v8, v15}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [B

    .line 796
    if-nez v8, :cond_15

    move-object/from16 p4, v2

    move-object/from16 v16, v5

    move-object/from16 v2, v21

    const/16 v6, 0x8

    const/16 v8, 0x10

    const/16 v9, 0x100

    const/16 v18, 0x2

    const/16 v20, 0x1

    goto/16 :goto_16

    .line 797
    :cond_15
    move-object/from16 p4, v2

    int-to-long v1, v6

    and-int/lit8 v15, v12, 0x67

    move-object/from16 v16, v5

    int-to-long v4, v15

    const/16 v15, 0x8

    shl-long/2addr v4, v15

    or-long/2addr v1, v4

    .line 798
    const/4 v4, 0x0

    :goto_e
    const-wide v22, 0x100000001b3L

    const/16 v5, 0x10

    if-ge v4, v5, :cond_16

    .line 799
    rem-int/lit8 v15, v6, 0x10

    div-int/lit8 v17, v4, 0x8

    add-int v15, v15, v17

    mul-int/2addr v15, v5

    rem-int/lit8 v5, v4, 0x8

    const/16 v17, 0x2

    mul-int/lit8 v5, v5, 0x2

    add-int/2addr v15, v5

    .line 800
    mul-long v1, v1, v22

    invoke-static {v8, v15}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->u([BI)I

    move-result v5

    int-to-long v9, v5

    xor-long/2addr v1, v9

    .line 801
    mul-long v1, v1, v22

    add-int/lit8 v15, v15, 0x1

    invoke-static {v8, v15}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->u([BI)I

    move-result v5

    int-to-long v9, v5

    xor-long/2addr v1, v9

    .line 798
    add-int/lit8 v4, v4, 0x1

    move/from16 v9, p6

    move/from16 v10, p7

    goto :goto_e

    .line 803
    :cond_16
    const/4 v9, 0x1

    :goto_f
    const/4 v4, 0x4

    if-ge v9, v4, :cond_17

    mul-long v1, v1, v22

    and-int/lit8 v5, v12, 0x7

    aget-object v5, p4, v5

    aget v5, v5, v9

    int-to-long v4, v5

    xor-long/2addr v1, v4

    add-int/lit8 v9, v9, 0x1

    goto :goto_f

    .line 804
    :cond_17
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->spriteImages:Ljava/util/HashMap;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/Bitmap;

    .line 805
    if-nez v4, :cond_1e

    .line 806
    const/16 v4, 0x80

    new-array v4, v4, [I

    .line 807
    const/4 v5, 0x0

    :goto_10
    const/16 v9, 0x10

    if-ge v5, v9, :cond_1c

    .line 808
    and-int/lit8 v9, v12, 0x40

    if-eqz v9, :cond_18

    rsub-int/lit8 v9, v5, 0xf

    goto :goto_11

    :cond_18
    move v9, v5

    .line 809
    :goto_11
    rem-int/lit8 v10, v6, 0x10

    div-int/lit8 v15, v9, 0x8

    add-int/2addr v10, v15

    const/16 v15, 0x10

    mul-int/2addr v10, v15

    rem-int/lit8 v9, v9, 0x8

    const/4 v15, 0x2

    mul-int/2addr v9, v15

    add-int/2addr v10, v9

    .line 810
    invoke-static {v8, v10}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->u([BI)I

    move-result v9

    add-int/lit8 v10, v10, 0x1

    invoke-static {v8, v10}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->u([BI)I

    move-result v10

    .line 811
    const/4 v15, 0x0

    :goto_12
    move/from16 v17, v6

    const/16 v6, 0x8

    if-ge v15, v6, :cond_1b

    .line 812
    and-int/lit8 v6, v12, 0x20

    if-eqz v6, :cond_19

    move v6, v15

    goto :goto_13

    :cond_19
    rsub-int/lit8 v6, v15, 0x7

    .line 813
    :goto_13
    shr-int v22, v10, v6

    const/16 v20, 0x1

    and-int/lit8 v22, v22, 0x1

    const/16 v18, 0x2

    mul-int/lit8 v22, v22, 0x2

    shr-int v6, v9, v6

    and-int/lit8 v6, v6, 0x1

    add-int v22, v22, v6

    .line 814
    if-eqz v22, :cond_1a

    mul-int/lit8 v6, v5, 0x8

    add-int/2addr v6, v15

    and-int/lit8 v23, v12, 0x7

    aget-object v23, p4, v23

    aget v22, v23, v22

    aput v22, v4, v6

    .line 811
    :cond_1a
    add-int/lit8 v15, v15, 0x1

    move/from16 v6, v17

    goto :goto_12

    .line 807
    :cond_1b
    const/16 v18, 0x2

    const/16 v20, 0x1

    add-int/lit8 v5, v5, 0x1

    move/from16 v6, v17

    goto :goto_10

    .line 817
    :cond_1c
    const/16 v18, 0x2

    const/16 v20, 0x1

    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v6, 0x8

    const/16 v8, 0x10

    invoke-static {v4, v6, v8, v5}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 818
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->spriteImages:Ljava/util/HashMap;

    invoke-virtual {v5}, Ljava/util/HashMap;->size()I

    move-result v5

    const/16 v9, 0x100

    if-lt v5, v9, :cond_1d

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->spriteImages:Ljava/util/HashMap;

    invoke-virtual {v5}, Ljava/util/HashMap;->clear()V

    .line 819
    :cond_1d
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->spriteImages:Ljava/util/HashMap;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v5, v1, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_14

    .line 805
    :cond_1e
    const/16 v6, 0x8

    const/16 v8, 0x10

    const/16 v9, 0x100

    const/16 v18, 0x2

    const/16 v20, 0x1

    .line 821
    :goto_14
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;

    invoke-direct {v1, v13, v14, v4}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;-><init>(IILandroid/graphics/Bitmap;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    move-object/from16 v2, v21

    :try_start_3
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_16

    .line 823
    :catch_1
    move-exception v0

    goto :goto_19

    .line 785
    :cond_1f
    move-object/from16 p4, v2

    move-object/from16 v16, v5

    move-object/from16 v2, v21

    const/16 v6, 0x8

    const/16 v8, 0x10

    goto :goto_15

    :cond_20
    move-object/from16 p4, v2

    move-object/from16 v16, v5

    move v8, v15

    move-object/from16 v2, v21

    const/16 v6, 0x8

    :goto_15
    const/16 v9, 0x100

    const/16 v18, 0x2

    const/16 v20, 0x1

    .line 782
    :goto_16
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v21, v2

    move-object/from16 v5, v16

    const/4 v1, 0x4

    const/4 v8, 0x0

    move-object/from16 v2, p4

    goto/16 :goto_c

    .line 823
    :cond_21
    :goto_17
    move-object/from16 v2, v21

    goto :goto_19

    :catch_2
    move-exception v0

    goto :goto_17

    .line 742
    :cond_22
    move-object v2, v3

    :goto_18
    return-object v2

    .line 823
    :catch_3
    move-exception v0

    move-object v2, v3

    .line 824
    :goto_19
    return-object v2
.end method

.method private static swordSprite(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;II[I)Landroid/graphics/Bitmap;
    .locals 10

    .line 828
    const-wide/high16 v0, -0x8000000000000000L

    int-to-long v2, p1

    or-long/2addr v0, v2

    and-int/lit8 v2, p2, 0x67

    int-to-long v2, v2

    const/16 v4, 0x8

    shl-long/2addr v2, v4

    or-long/2addr v0, v2

    .line 829
    const/4 v2, 0x1

    :goto_0
    const/4 v3, 0x4

    if-ge v2, v3, :cond_0

    const-wide v5, 0x100000001b3L

    mul-long/2addr v0, v5

    aget v3, p3, v2

    int-to-long v5, v3

    xor-long/2addr v0, v5

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 830
    :cond_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->spriteImages:Ljava/util/HashMap;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;

    .line 831
    if-eqz v2, :cond_1

    return-object v2

    .line 832
    :cond_1
    const/16 v2, 0x80

    new-array v2, v2, [I

    .line 833
    add-int/lit8 p1, p1, -0x52

    div-int/lit8 p1, p1, 0x2

    mul-int/2addr p1, v4

    .line 834
    const/4 v3, 0x0

    move v5, v3

    :goto_1
    const/16 v6, 0x10

    if-ge v5, v6, :cond_6

    move v6, v3

    :goto_2
    if-ge v6, v4, :cond_5

    .line 835
    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->swordTiles:Landroid/graphics/Bitmap;

    and-int/lit8 v8, p2, 0x20

    if-eqz v8, :cond_2

    rsub-int/lit8 v8, v6, 0x7

    goto :goto_3

    :cond_2
    move v8, v6

    :goto_3
    add-int/2addr v8, p1

    .line 836
    and-int/lit8 v9, p2, 0x40

    if-eqz v9, :cond_3

    rsub-int/lit8 v9, v5, 0xf

    goto :goto_4

    :cond_3
    move v9, v5

    .line 835
    :goto_4
    invoke-virtual {v7, v8, v9}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v7

    .line 837
    invoke-static {v7}, Landroid/graphics/Color;->red(I)I

    move-result v7

    div-int/lit8 v7, v7, 0x55

    .line 838
    mul-int/lit8 v8, v5, 0x8

    add-int/2addr v8, v6

    if-nez v7, :cond_4

    move v7, v3

    goto :goto_5

    :cond_4
    const/4 v9, 0x3

    invoke-static {v9, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    aget v7, p3, v7

    :goto_5
    aput v7, v2, v8

    .line 834
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_5
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 840
    :cond_6
    sget-object p1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v2, v4, v6, p1}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 841
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->spriteImages:Ljava/util/HashMap;

    invoke-virtual {p2}, Ljava/util/HashMap;->size()I

    move-result p2

    const/16 p3, 0x100

    if-lt p2, p3, :cond_7

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->spriteImages:Ljava/util/HashMap;

    invoke-virtual {p2}, Ljava/util/HashMap;->clear()V

    .line 842
    :cond_7
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->spriteImages:Ljava/util/HashMap;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {p0, p2, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 843
    return-object p1
.end method

.method private static treasureName(IILcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;)Ljava/lang/String;
    .locals 3

    .line 267
    iget-object v0, p2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->treasureNames:Lorg/json/JSONObject;

    const-string v1, ""

    if-eqz v0, :cond_0

    .line 268
    iget-object p2, p2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->treasureNames:Lorg/json/JSONObject;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ":"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 269
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_0

    return-object p1

    .line 271
    :cond_0
    sparse-switch p0, :sswitch_data_0

    .line 287
    return-object v1

    .line 286
    :sswitch_0
    const-string p0, "gasha seed"

    return-object p0

    .line 285
    :sswitch_1
    const-string p0, "map"

    return-object p0

    .line 284
    :sswitch_2
    const-string p0, "compass"

    return-object p0

    .line 283
    :sswitch_3
    const-string p0, "boss key"

    return-object p0

    .line 282
    :sswitch_4
    const-string p0, "small key"

    return-object p0

    .line 281
    :sswitch_5
    const-string p0, "ring"

    return-object p0

    .line 280
    :sswitch_6
    const-string p0, "heart piece"

    return-object p0

    .line 279
    :sswitch_7
    const-string p0, "rupees"

    return-object p0

    .line 278
    :sswitch_8
    const-string p0, "feather"

    return-object p0

    .line 277
    :sswitch_9
    const-string p0, "bracelet"

    return-object p0

    .line 276
    :sswitch_a
    const-string p0, "shovel"

    return-object p0

    .line 275
    :sswitch_b
    const-string p0, "slingshot"

    return-object p0

    .line 274
    :sswitch_c
    const-string p0, "magnet gloves"

    return-object p0

    .line 273
    :sswitch_d
    const-string p0, "rod of seasons"

    return-object p0

    .line 272
    :sswitch_e
    const-string p0, "bombs"

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        0x3 -> :sswitch_e
        0x7 -> :sswitch_d
        0x8 -> :sswitch_c
        0x13 -> :sswitch_b
        0x15 -> :sswitch_a
        0x16 -> :sswitch_9
        0x17 -> :sswitch_8
        0x28 -> :sswitch_7
        0x2b -> :sswitch_6
        0x2d -> :sswitch_5
        0x30 -> :sswitch_4
        0x31 -> :sswitch_3
        0x32 -> :sswitch_2
        0x33 -> :sswitch_1
        0x34 -> :sswitch_0
    .end sparse-switch
.end method

.method private static u([BI)I
    .locals 0

    .line 264
    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    return p0
.end method

.method private static visiblePlacement(I)Z
    .locals 1

    .line 319
    const/16 v0, 0x21

    if-eq p0, v0, :cond_0

    const/16 v0, 0x22

    if-eq p0, v0, :cond_0

    const/16 v0, 0x60

    if-eq p0, v0, :cond_0

    const/16 v0, 0xdc

    if-eq p0, v0, :cond_0

    const/16 v0, 0xe1

    if-eq p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method


# virtual methods
.method public hasDetectedGame()Z
    .locals 1

    .line 1465
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->detected:Z

    return v0
.end method

.method public hudTelemetry()Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;
    .locals 11

    .line 1469
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->message:Ljava/lang/String;

    new-array v6, v1, [Z

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v7

    const-string v4, ""

    const-string v5, ""

    move-object v2, v0

    invoke-direct/range {v2 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[ZLjava/util/List;)V

    return-object v0

    .line 1470
    :cond_0
    nop

    .line 1471
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->actors:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v2, v1

    move v3, v2

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;

    .line 1472
    iget v6, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->sourceKind:I

    if-ne v6, v5, :cond_1

    iget v5, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->id:I

    const/16 v6, 0x60

    if-ne v5, v6, :cond_1

    goto :goto_0

    .line 1473
    :cond_1
    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->kind:I

    if-nez v4, :cond_2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    add-int/lit8 v3, v3, 0x1

    .line 1474
    :goto_1
    goto :goto_0

    .line 1475
    :cond_3
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->chests:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/2addr v2, v0

    .line 1476
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->group:I

    if-nez v0, :cond_4

    const-string v0, "Holodrum"

    goto :goto_2

    :cond_4
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->group:I

    if-ne v0, v5, :cond_5

    const-string v0, "Subrosia"

    goto :goto_2

    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Interior "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->group:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1477
    :goto_2
    new-instance v10, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->message:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " Room "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget v6, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->room:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    const-string v7, "%02X"

    invoke-static {v4, v7, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " | Items "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " / NPCs "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "X "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->x:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "  Y "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->y:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    new-array v8, v1, [Z

    .line 1478
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v9

    move-object v4, v10

    invoke-direct/range {v4 .. v9}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[ZLjava/util/List;)V

    .line 1477
    return-object v10
.end method

.method synthetic lambda$onAttachedToWindow$0$com-chimeragaming-pixelnavigator-games-zeldaoracleseasons-OracleSeasonsTrackingView(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;)V
    .locals 0

    .line 243
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->poll(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;)V

    return-void
.end method

.method synthetic lambda$onAttachedToWindow$1$com-chimeragaming-pixelnavigator-games-zeldaoracleseasons-OracleSeasonsTrackingView(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;)V
    .locals 1

    .line 244
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;

    if-ne v0, p1, :cond_0

    const-string p1, "Oracle maps unavailable"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->invalidate()V

    :cond_0
    return-void
.end method

.method synthetic lambda$onAttachedToWindow$2$com-chimeragaming-pixelnavigator-games-zeldaoracleseasons-OracleSeasonsTrackingView(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;)V
    .locals 35

    .line 97
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v0, "subId"

    const-string v3, "item"

    const-string v4, "kind"

    const/16 v5, 0xa

    :try_start_0
    invoke-static {v5}, Landroid/os/Process;->setThreadPriority(I)V

    .line 98
    new-instance v5, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->getContext()Landroid/content/Context;

    move-result-object v6

    const-string v7, "games/zelda_oracle_of_seasons/maps/oracle_of_seasons_maps_usa.zip"

    invoke-direct {v5, v6, v7}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;-><init>(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    .line 99
    const/16 v6, 0x2000

    :try_start_1
    new-array v6, v6, [B

    .line 100
    :goto_0
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v7

    const/4 v8, -0x1

    const/4 v9, 0x0

    if-eqz v7, :cond_2

    .line 101
    invoke-virtual {v7}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v10

    const-string v11, "maps/"

    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_0

    goto :goto_0

    .line 102
    :cond_0
    new-instance v10, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v10}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 103
    :goto_1
    invoke-virtual {v5, v6}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->read([B)I

    move-result v11

    if-eq v11, v8, :cond_1

    invoke-virtual {v10, v6, v9, v11}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_1

    .line 104
    :cond_1
    iget-object v8, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->assets:Ljava/util/HashMap;

    invoke-virtual {v7}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v10}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v9

    invoke-virtual {v8, v7, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 105
    goto :goto_0

    .line 106
    :cond_2
    :try_start_2
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->close()V

    .line 107
    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->assets:Ljava/util/HashMap;

    const-string v6, "maps/catalog.json"

    invoke-virtual {v5, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    .line 108
    if-eqz v5, :cond_2f

    .line 109
    new-instance v6, Lorg/json/JSONObject;

    new-instance v7, Ljava/lang/String;

    const-string v10, "UTF-8"

    invoke-direct {v7, v5, v10}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v6, v7}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 110
    const-string v5, "rooms"

    invoke-virtual {v6, v5}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    .line 111
    move v7, v9

    :goto_2
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v10
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    const-string v11, "room"

    const-string v12, "group"

    if-ge v7, v10, :cond_3

    .line 112
    :try_start_3
    invoke-virtual {v5, v7}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    .line 113
    iget-object v13, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->rooms:Ljava/util/HashMap;

    invoke-virtual {v10, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v12

    mul-int/lit16 v12, v12, 0x100

    invoke-virtual {v10, v11}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v11

    add-int/2addr v12, v11

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v13, v11, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 111
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 115
    :cond_3
    const-string v5, "chests"

    invoke-virtual {v6, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    .line 116
    const-string v7, "name"

    const-string v10, "y"

    const-string v13, "x"

    if-eqz v5, :cond_9

    move v14, v9

    :goto_3
    :try_start_4
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v15

    if-ge v14, v15, :cond_9

    .line 117
    invoke-virtual {v5, v14}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v15

    .line 118
    invoke-virtual {v15, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v8

    mul-int/lit16 v8, v8, 0x100

    invoke-virtual {v15, v11}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v16

    add-int v8, v8, v16

    .line 119
    iget-object v9, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->chests:Ljava/util/HashMap;

    move-object/from16 v17, v5

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v9, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/ArrayList;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    .line 120
    if-nez v5, :cond_4

    :try_start_5
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    iget-object v9, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->chests:Ljava/util/HashMap;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v9, v8, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2

    .line 121
    :cond_4
    :try_start_6
    const-string v8, "hidden"

    const/4 v9, 0x0

    invoke-virtual {v15, v8, v9}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v8

    .line 122
    nop

    .line 123
    if-eqz v8, :cond_8

    .line 124
    const-string v8, "tileset"

    const/4 v9, -0x1

    invoke-virtual {v15, v8, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v8

    .line 125
    iget-object v9, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->chestIcons:Ljava/util/HashMap;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v9, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    .line 126
    if-nez v1, :cond_6

    .line 127
    iget-object v9, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->assets:Ljava/util/HashMap;

    move-object/from16 v18, v1

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    move-object/from16 v19, v0

    const-string v0, "maps/tilesets/%02x.png"

    .line 128
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v20

    move-object/from16 v21, v4

    filled-new-array/range {v20 .. v20}, [Ljava/lang/Object;

    move-result-object v4

    .line 127
    invoke-static {v1, v0, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->bitmap([B)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 129
    if-nez v0, :cond_5

    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->assets:Ljava/util/HashMap;

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v4, "maps/tilesets/%02x_0.png"

    .line 130
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v9

    .line 129
    invoke-static {v1, v4, v9}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->bitmap([B)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 131
    :cond_5
    if-eqz v0, :cond_7

    const/16 v1, 0xf0

    const/16 v4, 0x10

    invoke-static {v0, v4, v1, v4, v4}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 132
    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->chestIcons:Ljava/util/HashMap;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v4, v8, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    move-object/from16 v27, v1

    goto :goto_4

    .line 126
    :cond_6
    move-object/from16 v19, v0

    move-object/from16 v18, v1

    move-object/from16 v21, v4

    .line 135
    :cond_7
    move-object/from16 v27, v18

    goto :goto_4

    .line 123
    :cond_8
    move-object/from16 v19, v0

    move-object/from16 v21, v4

    const/4 v1, 0x0

    move-object/from16 v27, v1

    .line 135
    :goto_4
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Chest;

    invoke-virtual {v15, v13}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v23

    invoke-virtual {v15, v10}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v24

    .line 136
    invoke-virtual {v15, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v25

    invoke-virtual {v15, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v7, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v26

    move-object/from16 v22, v0

    invoke-direct/range {v22 .. v27}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Chest;-><init>(IILjava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    .line 135
    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 116
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v5, v17

    move-object/from16 v0, v19

    move-object/from16 v4, v21

    const/4 v8, -0x1

    const/4 v9, 0x0

    move-object/from16 v1, p0

    goto/16 :goto_3

    :cond_9
    move-object/from16 v19, v0

    move-object/from16 v21, v4

    .line 139
    const-string v0, "placedActors"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1

    .line 140
    const-string v1, "maps/actors/enemy_%02x.png"

    const-string v4, "id"

    if-eqz v0, :cond_19

    const/4 v9, 0x0

    :goto_5
    :try_start_7
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v14

    if-ge v9, v14, :cond_19

    .line 141
    invoke-virtual {v0, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v14

    .line 142
    invoke-virtual {v14, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v15

    mul-int/lit16 v15, v15, 0x100

    invoke-virtual {v14, v11}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v17

    add-int v15, v15, v17

    .line 143
    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->placements:Ljava/util/HashMap;

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/ArrayList;

    .line 144
    if-nez v3, :cond_a

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->placements:Ljava/util/HashMap;

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-virtual {v5, v15, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 145
    :cond_a
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Placement;

    invoke-virtual {v14, v13}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v23

    invoke-virtual {v14, v10}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v24

    .line 146
    move-object/from16 v15, v21

    invoke-virtual {v14, v15}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v25

    invoke-virtual {v14, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v26

    move-object/from16 v8, v19

    invoke-virtual {v14, v8}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v27

    move-object/from16 v22, v5

    invoke-direct/range {v22 .. v27}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Placement;-><init>(IIIII)V

    .line 145
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 147
    invoke-virtual {v14, v15}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    const/4 v5, 0x1

    if-ne v3, v5, :cond_11

    invoke-virtual {v14, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->visiblePlacement(I)Z

    move-result v3

    if-eqz v3, :cond_11

    .line 148
    invoke-virtual {v14, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v14, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    move-object/from16 v21, v0

    invoke-virtual {v14, v11}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    .line 149
    invoke-virtual {v14, v8}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v22

    shl-int/lit8 v23, v3, 0x8

    or-int v23, v23, v22

    .line 150
    move-object/from16 v24, v8

    iget-object v8, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->actorIcons:Ljava/util/HashMap;

    move-object/from16 v25, v7

    invoke-static/range {v23 .. v23}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/graphics/Bitmap;

    .line 151
    if-nez v7, :cond_c

    iget-object v7, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->assets:Ljava/util/HashMap;

    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    move-object/from16 v26, v6

    const-string v6, "maps/actors/interaction_%02x_%02x.png"

    .line 152
    move/from16 v27, v9

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    move-object/from16 v28, v1

    invoke-static/range {v22 .. v22}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v9, v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 151
    invoke-static {v8, v6, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->bitmap([B)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 153
    if-nez v1, :cond_b

    iget-object v1, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->assets:Ljava/util/HashMap;

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v7, "maps/actors/interaction_%02x.png"

    .line 154
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    .line 153
    invoke-static {v6, v7, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->bitmap([B)Landroid/graphics/Bitmap;

    move-result-object v1

    :cond_b
    move-object v7, v1

    .line 155
    if-eqz v7, :cond_d

    iget-object v1, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->actorIcons:Ljava/util/HashMap;

    invoke-static/range {v23 .. v23}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v3, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_6

    .line 151
    :cond_c
    move-object/from16 v28, v1

    move-object/from16 v26, v6

    move/from16 v27, v9

    .line 156
    :cond_d
    :goto_6
    if-nez v7, :cond_e

    iget-object v7, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->npcMarker:Landroid/graphics/Bitmap;

    .line 157
    :cond_e
    iget-object v1, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->npcPreviews:[Ljava/util/ArrayList;

    aget-object v1, v1, v5

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$EnemyPreview;

    .line 158
    const/4 v6, 0x2

    if-ge v5, v6, :cond_f

    and-int/lit8 v6, v0, 0xf

    const/16 v8, 0xa0

    mul-int/lit16 v9, v6, 0xa0

    goto :goto_7

    :cond_f
    const/4 v9, 0x0

    :goto_7
    invoke-virtual {v14, v13}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    add-int/2addr v9, v6

    .line 159
    const/4 v6, 0x2

    if-ge v5, v6, :cond_10

    shr-int/lit8 v5, v0, 0x4

    const/16 v6, 0x80

    mul-int/2addr v5, v6

    goto :goto_8

    :cond_10
    const/4 v5, 0x0

    :goto_8
    invoke-virtual {v14, v10}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    add-int/2addr v5, v6

    invoke-direct {v3, v0, v9, v5, v7}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$EnemyPreview;-><init>(IIILandroid/graphics/Bitmap;)V

    .line 157
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 160
    move-object/from16 v8, v28

    goto/16 :goto_c

    .line 147
    :cond_11
    move-object/from16 v21, v0

    move-object/from16 v28, v1

    move-object/from16 v26, v6

    move-object/from16 v25, v7

    move-object/from16 v24, v8

    move/from16 v27, v9

    .line 160
    invoke-virtual {v14, v15}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_17

    invoke-virtual {v14, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    const/16 v1, 0x5a

    if-eq v0, v1, :cond_17

    .line 161
    invoke-virtual {v14, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v14, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v14, v11}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    .line 162
    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->enemyIcons:Ljava/util/HashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/Bitmap;

    .line 163
    if-nez v5, :cond_12

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->assets:Ljava/util/HashMap;

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 164
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    .line 163
    move-object/from16 v8, v28

    invoke-static {v6, v8, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->bitmap([B)Landroid/graphics/Bitmap;

    move-result-object v5

    .line 165
    if-eqz v5, :cond_13

    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->enemyIcons:Ljava/util/HashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v6, v0, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_9

    .line 163
    :cond_12
    move-object/from16 v8, v28

    .line 166
    :cond_13
    :goto_9
    if-nez v5, :cond_14

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->enemyMarker:Landroid/graphics/Bitmap;

    .line 167
    :cond_14
    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->enemyPreviews:[Ljava/util/ArrayList;

    aget-object v0, v0, v1

    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$EnemyPreview;

    .line 168
    const/4 v7, 0x2

    if-ge v1, v7, :cond_15

    and-int/lit8 v7, v3, 0xf

    const/16 v9, 0xa0

    mul-int/2addr v7, v9

    move v9, v7

    goto :goto_a

    :cond_15
    const/4 v9, 0x0

    :goto_a
    invoke-virtual {v14, v13}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    add-int/2addr v9, v7

    .line 169
    const/4 v7, 0x2

    if-ge v1, v7, :cond_16

    shr-int/lit8 v1, v3, 0x4

    const/16 v7, 0x80

    mul-int/2addr v1, v7

    goto :goto_b

    :cond_16
    const/4 v1, 0x0

    :goto_b
    invoke-virtual {v14, v10}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    add-int/2addr v1, v7

    invoke-direct {v6, v3, v9, v1, v5}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$EnemyPreview;-><init>(IIILandroid/graphics/Bitmap;)V

    .line 167
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_c

    .line 160
    :cond_17
    move-object/from16 v8, v28

    .line 171
    :goto_c
    invoke-virtual {v14, v15}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_18

    invoke-virtual {v14, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    const/16 v1, 0xe1

    if-ne v0, v1, :cond_18

    .line 172
    invoke-virtual {v14, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_18

    .line 173
    invoke-virtual {v14, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v14, v11}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 174
    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->portals:[Ljava/util/ArrayList;

    aget-object v0, v3, v0

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Portal;

    and-int/lit8 v5, v1, 0xf

    const/16 v6, 0xa0

    mul-int/2addr v5, v6

    .line 175
    invoke-virtual {v14, v13}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    add-int/2addr v5, v6

    shr-int/lit8 v6, v1, 0x4

    const/16 v7, 0x80

    mul-int/2addr v6, v7

    .line 176
    invoke-virtual {v14, v10}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    add-int/2addr v6, v7

    const/4 v7, 0x1

    invoke-direct {v3, v1, v5, v6, v7}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Portal;-><init>(IIIZ)V

    .line 174
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 140
    :cond_18
    add-int/lit8 v9, v27, 0x1

    move-object v1, v8

    move-object/from16 v0, v21

    move-object/from16 v19, v24

    move-object/from16 v7, v25

    move-object/from16 v6, v26

    move-object/from16 v21, v15

    goto/16 :goto_5

    :cond_19
    move-object v8, v1

    move-object/from16 v26, v6

    move-object/from16 v25, v7

    .line 179
    const-string v0, "heartPlacements"

    move-object/from16 v1, v26

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 180
    if-eqz v0, :cond_1c

    const/4 v9, 0x0

    :goto_d
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v9, v3, :cond_1c

    .line 181
    invoke-virtual {v0, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 182
    invoke-virtual {v3, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v3, v11}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    .line 183
    iget-object v7, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->hearts:[Ljava/util/ArrayList;

    aget-object v7, v7, v5

    new-instance v14, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Heart;

    .line 184
    const/4 v15, 0x2

    if-ge v5, v15, :cond_1a

    and-int/lit8 v15, v6, 0xf

    move-object/from16 v19, v0

    const/16 v0, 0xa0

    mul-int/2addr v15, v0

    goto :goto_e

    :cond_1a
    move-object/from16 v19, v0

    const/4 v15, 0x0

    :goto_e
    invoke-virtual {v3, v13}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    add-int/2addr v15, v0

    .line 185
    move-object/from16 v28, v8

    const/4 v8, 0x2

    if-ge v5, v8, :cond_1b

    shr-int/lit8 v0, v6, 0x4

    const/16 v5, 0x80

    mul-int/2addr v0, v5

    goto :goto_f

    :cond_1b
    const/4 v0, 0x0

    :goto_f
    invoke-virtual {v3, v10}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    add-int/2addr v0, v3

    invoke-direct {v14, v6, v15, v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Heart;-><init>(III)V

    .line 183
    invoke-virtual {v7, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 180
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v0, v19

    move-object/from16 v8, v28

    goto :goto_d

    :cond_1c
    move-object/from16 v28, v8

    .line 187
    const-string v0, "dungeonFloors"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 188
    if-eqz v0, :cond_1d

    const/4 v9, 0x0

    :goto_10
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v9, v3, :cond_1d

    .line 189
    invoke-virtual {v0, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 190
    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->dungeonFloors:Ljava/util/ArrayList;

    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonFloor;

    invoke-direct {v6, v3}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$DungeonFloor;-><init>(Lorg/json/JSONObject;)V

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 188
    add-int/lit8 v9, v9, 0x1

    goto :goto_10

    .line 192
    :cond_1d
    const-string v0, "seedTrees"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_1

    .line 193
    const-string v3, ".png"

    if-eqz v0, :cond_21

    const/4 v9, 0x0

    :goto_11
    :try_start_8
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v9, v5, :cond_21

    .line 194
    invoke-virtual {v0, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 195
    invoke-virtual {v5, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    const-string v7, "type"

    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    .line 196
    iget-object v8, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->seedIcons:Ljava/util/HashMap;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-virtual {v8, v14}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/graphics/Bitmap;

    .line 197
    if-nez v8, :cond_1f

    iget-object v8, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->assets:Ljava/util/HashMap;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "maps/seeds/"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v8, v14}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [B

    invoke-static {v8}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->bitmap([B)Landroid/graphics/Bitmap;

    move-result-object v8

    .line 198
    if-eqz v8, :cond_1e

    iget-object v14, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->seedIcons:Ljava/util/HashMap;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v14, v7, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 199
    :cond_1e
    move-object/from16 v34, v8

    goto :goto_12

    .line 197
    :cond_1f
    move-object/from16 v34, v8

    .line 199
    :goto_12
    if-eqz v34, :cond_20

    iget-object v7, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->seedTrees:[Ljava/util/ArrayList;

    aget-object v6, v7, v6

    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$SeedTree;

    invoke-virtual {v5, v13}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v30

    .line 200
    invoke-virtual {v5, v10}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v31

    move-object/from16 v8, v25

    invoke-virtual {v5, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v32

    const-string v14, "season"

    const/4 v15, -0x1

    invoke-virtual {v5, v14, v15}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v33

    move-object/from16 v29, v7

    invoke-direct/range {v29 .. v34}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$SeedTree;-><init>(IILjava/lang/String;ILandroid/graphics/Bitmap;)V

    .line 199
    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_13

    :cond_20
    move-object/from16 v8, v25

    const/4 v15, -0x1

    .line 193
    :goto_13
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v25, v8

    goto/16 :goto_11

    .line 202
    :cond_21
    const-string v0, "enemyPreviews"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 203
    if-eqz v0, :cond_27

    const/4 v9, 0x0

    :goto_14
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v9, v5, :cond_27

    .line 204
    invoke-virtual {v0, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 205
    invoke-virtual {v5, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v5, v11}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    .line 206
    invoke-virtual {v5, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    .line 207
    iget-object v8, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->enemyIcons:Ljava/util/HashMap;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/graphics/Bitmap;

    .line 208
    if-nez v8, :cond_22

    iget-object v8, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->assets:Ljava/util/HashMap;

    sget-object v10, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 209
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    filled-new-array {v13}, [Ljava/lang/Object;

    move-result-object v13

    .line 208
    move-object/from16 v14, v28

    invoke-static {v10, v14, v13}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [B

    invoke-static {v8}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->bitmap([B)Landroid/graphics/Bitmap;

    move-result-object v8

    .line 210
    if-eqz v8, :cond_23

    iget-object v10, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->enemyIcons:Ljava/util/HashMap;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v10, v5, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_15

    .line 208
    :cond_22
    move-object/from16 v14, v28

    .line 211
    :cond_23
    :goto_15
    if-nez v8, :cond_24

    iget-object v8, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->enemyMarker:Landroid/graphics/Bitmap;

    .line 212
    :cond_24
    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->randomEnemyPreviews:[Ljava/util/ArrayList;

    aget-object v5, v5, v6

    new-instance v10, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$EnemyPreview;

    .line 213
    const/4 v13, 0x2

    if-ge v6, v13, :cond_25

    and-int/lit8 v15, v7, 0xf

    const/16 v13, 0xa0

    mul-int/2addr v15, v13

    add-int/lit8 v13, v15, 0x50

    goto :goto_16

    :cond_25
    const/16 v13, 0x80

    .line 214
    :goto_16
    const/4 v15, 0x2

    if-ge v6, v15, :cond_26

    shr-int/lit8 v6, v7, 0x4

    const/16 v15, 0x80

    mul-int/2addr v6, v15

    add-int/lit8 v6, v6, 0x40

    goto :goto_17

    :cond_26
    const/16 v6, 0x58

    :goto_17
    invoke-direct {v10, v7, v13, v6, v8}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$EnemyPreview;-><init>(IIILandroid/graphics/Bitmap;)V

    .line 212
    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 203
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v28, v14

    goto :goto_14

    .line 216
    :cond_27
    const-string v0, "objectNames"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->names:Lorg/json/JSONObject;

    .line 217
    const-string v0, "treasureNames"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->treasureNames:Lorg/json/JSONObject;

    .line 218
    const-string v0, "bossHealth"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->bossHealth:Lorg/json/JSONObject;

    .line 219
    const-string v0, "linkOamAnchors"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->linkOamAnchors:Lorg/json/JSONArray;

    .line 220
    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->assets:Ljava/util/HashMap;

    const-string v4, "maps/sword_tiles.png"

    invoke-virtual {v0, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->bitmap([B)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->swordTiles:Landroid/graphics/Bitmap;

    .line 221
    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->assets:Ljava/util/HashMap;

    const-string v4, "maps/portal.png"

    invoke-virtual {v0, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->bitmap([B)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->portalIcon:Landroid/graphics/Bitmap;

    .line 222
    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->assets:Ljava/util/HashMap;

    const-string v4, "maps/maku_tree_atlas.png"

    invoke-virtual {v0, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->bitmap([B)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->makuTreePreview:Landroid/graphics/Bitmap;
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_1

    .line 223
    :try_start_9
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v4, "oracle_seasons_maku_tree.png"

    invoke-virtual {v0, v4}, Landroid/content/Context;->openFileInput(Ljava/lang/String;)Ljava/io/FileInputStream;

    move-result-object v4
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_0
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_1

    .line 224
    :try_start_a
    invoke-static {v4}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 225
    if-eqz v0, :cond_28

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    const/16 v6, 0xa0

    if-ne v5, v6, :cond_28

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    const/16 v6, 0x80

    if-ne v5, v6, :cond_28

    .line 226
    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->makuTreePreview:Landroid/graphics/Bitmap;
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    .line 227
    :cond_28
    if-eqz v4, :cond_2a

    :try_start_b
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_0
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_1

    goto :goto_19

    .line 223
    :catchall_0
    move-exception v0

    move-object v5, v0

    if-eqz v4, :cond_29

    :try_start_c
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_1

    goto :goto_18

    :catchall_1
    move-exception v0

    move-object v4, v0

    :try_start_d
    invoke-virtual {v5, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_29
    :goto_18
    throw v5
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_d} :catch_0
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_1

    .line 227
    :catch_0
    move-exception v0

    .line 228
    :cond_2a
    :goto_19
    :try_start_e
    const-string v0, "itemIcons"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 229
    if-eqz v0, :cond_2c

    const/4 v9, 0x0

    :goto_1a
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v9, v1, :cond_2c

    .line 230
    invoke-virtual {v0, v9}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 231
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "maps/items/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->iconKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 232
    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->assets:Ljava/util/HashMap;

    invoke-virtual {v5, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->bitmap([B)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 233
    if-eqz v4, :cond_2b

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->itemIcons:Ljava/util/HashMap;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->iconKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 229
    :cond_2b
    add-int/lit8 v9, v9, 0x1

    goto :goto_1a

    .line 235
    :cond_2c
    const/4 v9, 0x0

    :goto_1b
    const/4 v0, 0x4

    if-ge v9, v0, :cond_2e

    const/4 v0, 0x0

    :goto_1c
    const/4 v1, 0x2

    if-ge v0, v1, :cond_2d

    .line 236
    const-string v4, "up"

    const-string v5, "right"

    const-string v6, "down"

    const-string v7, "left"

    filled-new-array {v4, v5, v6, v7}, [Ljava/lang/String;

    move-result-object v4

    aget-object v4, v4, v9

    .line 237
    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->link:[[Landroid/graphics/Bitmap;

    aget-object v5, v5, v9

    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->assets:Ljava/util/HashMap;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "maps/link_"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, "_"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->bitmap([B)Landroid/graphics/Bitmap;

    move-result-object v4

    aput-object v4, v5, v0

    .line 235
    add-int/lit8 v0, v0, 0x1

    goto :goto_1c

    :cond_2d
    add-int/lit8 v9, v9, 0x1

    goto :goto_1b

    .line 239
    :cond_2e
    const-string v0, "com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 240
    const/4 v1, 0x0

    new-array v3, v1, [Ljava/lang/Class;

    invoke-virtual {v0, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v3, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->client:Ljava/lang/Object;

    .line 241
    const-string v1, "readBatch"

    const-class v3, Ljava/util/List;

    sget-object v4, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v3, v4}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->read:Ljava/lang/reflect/Method;

    .line 242
    const-string v0, "kotlin.Pair"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/Object;

    const-class v3, Ljava/lang/Object;

    filled-new-array {v1, v3}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->pair:Ljava/lang/reflect/Constructor;

    .line 243
    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$$ExternalSyntheticLambda1;
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_1

    move-object/from16 v1, p0

    :try_start_f
    invoke-direct {v4, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;)V

    sget-object v9, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v5, 0x0

    const-wide/16 v7, 0xc

    invoke-interface/range {v3 .. v9}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    .line 244
    goto :goto_1f

    :catch_1
    move-exception v0

    move-object/from16 v1, p0

    goto :goto_1e

    .line 108
    :cond_2f
    new-instance v0, Ljava/io/IOException;

    const-string v3, "Missing Oracle catalog"

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_2

    .line 98
    :catchall_2
    move-exception v0

    move-object v3, v0

    :try_start_10
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->close()V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_3

    goto :goto_1d

    :catchall_3
    move-exception v0

    move-object v4, v0

    :try_start_11
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1d
    throw v3
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_2

    .line 244
    :catch_2
    move-exception v0

    :goto_1e
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$$ExternalSyntheticLambda2;

    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$$ExternalSyntheticLambda2;-><init>(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;)V

    invoke-virtual {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->post(Ljava/lang/Runnable;)Z

    .line 245
    :goto_1f
    return-void
.end method

.method synthetic lambda$poll$3$com-chimeragaming-pixelnavigator-games-zeldaoracleseasons-OracleSeasonsTrackingView(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;)V
    .locals 1

    .line 345
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;

    if-ne v0, p1, :cond_0

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->detected:Z

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    const-string p1, "Start Oracle of Seasons"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->invalidate()V

    :cond_0
    return-void
.end method

.method synthetic lambda$poll$4$com-chimeragaming-pixelnavigator-games-zeldaoracleseasons-OracleSeasonsTrackingView(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;)V
    .locals 1

    .line 400
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;

    if-ne v0, p1, :cond_0

    const-string p1, "Room map unavailable"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->invalidate()V

    :cond_0
    return-void
.end method

.method synthetic lambda$poll$6$com-chimeragaming-pixelnavigator-games-zeldaoracleseasons-OracleSeasonsTrackingView(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;)V
    .locals 3

    .line 726
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->queued:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 727
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;

    if-ne v1, p1, :cond_0

    if-eqz v0, :cond_0

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->apply(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;)V

    .line 728
    :cond_0
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 3

    .line 94
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;

    .line 95
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$$ExternalSyntheticLambda3;-><init>(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 246
    return-void
.end method

.method public onCompanionSettingsChanged()V
    .locals 0

    .line 1467
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->invalidate()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 1464
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->close()V

    :cond_0
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 24

    .line 1184
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 1185
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    const/high16 v9, 0x40000000    # 2.0f

    if-nez v0, :cond_2

    iget-boolean v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->mapOnly:Z

    if-nez v0, :cond_0

    iget-boolean v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->embedded:Z

    if-nez v0, :cond_1

    .line 1186
    :cond_0
    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->message:Ljava/lang/String;

    const/high16 v0, 0x41a00000    # 20.0f

    invoke-direct {v7, v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->dp(F)F

    move-result v3

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    div-float v4, v0, v9

    const v5, -0x333334

    const/high16 v6, 0x41800000    # 16.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->label(Landroid/graphics/Canvas;Ljava/lang/String;FFIF)V

    :cond_1
    return-void

    .line 1187
    :cond_2
    iget-boolean v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->cameraAnimating:Z

    const/4 v1, 0x0

    const/high16 v10, 0x3f800000    # 1.0f

    if-eqz v0, :cond_4

    .line 1188
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 1189
    iget-wide v4, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->cameraFrameTime:J

    sub-long v4, v2, v4

    const-wide/16 v11, 0x40

    invoke-static {v11, v12, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    const-wide/16 v11, 0x1

    invoke-static {v11, v12, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    long-to-float v0, v4

    .line 1190
    neg-float v0, v0

    const/high16 v4, 0x428c0000    # 70.0f

    div-float/2addr v0, v4

    float-to-double v4, v0

    invoke-static {v4, v5}, Ljava/lang/Math;->exp(D)D

    move-result-wide v4

    double-to-float v0, v4

    sub-float v0, v10, v0

    .line 1191
    iget v4, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panX:F

    iget v5, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->targetPanX:F

    iget v6, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panX:F

    sub-float/2addr v5, v6

    mul-float/2addr v5, v0

    add-float/2addr v4, v5

    iput v4, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panX:F

    iget v4, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panY:F

    iget v5, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->targetPanY:F

    iget v6, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panY:F

    sub-float/2addr v5, v6

    mul-float/2addr v5, v0

    add-float/2addr v4, v5

    iput v4, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panY:F

    .line 1192
    iput-wide v2, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->cameraFrameTime:J

    .line 1193
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->targetPanX:F

    iget v2, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panX:F

    sub-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v2, 0x3f000000    # 0.5f

    cmpg-float v0, v0, v2

    if-gez v0, :cond_3

    iget v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->targetPanY:F

    iget v3, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panY:F

    sub-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v0, v2

    if-gez v0, :cond_3

    .line 1194
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->targetPanX:F

    iput v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panX:F

    iget v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->targetPanY:F

    iput v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panY:F

    iput-boolean v1, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->cameraAnimating:Z

    goto :goto_0

    .line 1195
    :cond_3
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->postInvalidateOnAnimation()V

    .line 1197
    :cond_4
    :goto_0
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->scale()F

    move-result v11

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->map:Landroid/graphics/Bitmap;

    .line 1198
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v13, -0x1

    invoke-virtual {v0, v13}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v14, 0xff

    invoke-virtual {v0, v14}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1199
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->mapTop()F

    move-result v0

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    const/4 v15, 0x0

    invoke-virtual {v8, v15, v0, v2, v3}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 1200
    new-instance v0, Landroid/graphics/RectF;

    iget v2, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panX:F

    iget v3, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panY:F

    iget v4, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panX:F

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v5, v11

    add-float/2addr v4, v5

    iget v5, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panY:F

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, v11

    add-float/2addr v5, v6

    invoke-direct {v0, v2, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v6, 0x0

    invoke-virtual {v8, v12, v6, v0, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1201
    iget-object v5, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;

    .line 1202
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->group:I

    const/high16 v2, 0x43000000    # 128.0f

    const/high16 v3, 0x43200000    # 160.0f

    if-eqz v0, :cond_5

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->makuAtlas()Z

    move-result v0

    if-eqz v0, :cond_6

    :cond_5
    if-eqz v5, :cond_6

    iget-object v0, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->makuTreePreview:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_6

    .line 1203
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panX:F

    const/high16 v4, 0x44b40000    # 1440.0f

    mul-float/2addr v4, v11

    add-float/2addr v0, v4

    iget v4, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panY:F

    const/high16 v16, 0x44c00000    # 1536.0f

    mul-float v16, v16, v11

    add-float v4, v4, v16

    .line 1204
    iget-object v10, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->makuTreePreview:Landroid/graphics/Bitmap;

    new-instance v1, Landroid/graphics/RectF;

    mul-float v18, v11, v3

    add-float v14, v0, v18

    mul-float v18, v11, v2

    add-float v9, v4, v18

    invoke-direct {v1, v0, v4, v14, v9}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v8, v10, v6, v1, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1207
    :cond_6
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->entranceOverlay:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_8

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->group:I

    if-eqz v0, :cond_7

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->makuAtlas()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 1208
    :cond_7
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panX:F

    const/high16 v1, 0x44700000    # 960.0f

    mul-float/2addr v1, v11

    add-float/2addr v0, v1

    iget v1, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panY:F

    const/high16 v4, 0x44900000    # 1152.0f

    mul-float/2addr v4, v11

    add-float/2addr v1, v4

    .line 1209
    iget-object v4, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->entranceOverlay:Landroid/graphics/Bitmap;

    new-instance v9, Landroid/graphics/RectF;

    mul-float/2addr v3, v11

    add-float/2addr v3, v0

    mul-float/2addr v2, v11

    add-float/2addr v2, v1

    invoke-direct {v9, v0, v1, v3, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v8, v4, v6, v9, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1212
    :cond_8
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v13}, Landroid/graphics/Paint;->setColor(I)V

    .line 1213
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->tileChanges:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/high16 v2, 0x41800000    # 16.0f

    if-eqz v1, :cond_d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$TileChange;

    .line 1214
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$TileChange;->sheet:Landroid/graphics/Bitmap;

    if-eqz v3, :cond_9

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$TileChange;->sheet:Landroid/graphics/Bitmap;

    goto :goto_2

    :cond_9
    iget-object v3, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->metatiles:Landroid/graphics/Bitmap;

    .line 1215
    :goto_2
    if-nez v3, :cond_a

    goto :goto_1

    .line 1216
    :cond_a
    iget v4, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panX:F

    iget v9, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$TileChange;->x:I

    int-to-float v9, v9

    mul-float/2addr v9, v11

    add-float/2addr v4, v9

    iget v9, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panY:F

    iget v10, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$TileChange;->y:I

    int-to-float v10, v10

    mul-float/2addr v10, v11

    add-float/2addr v9, v10

    .line 1217
    mul-float/2addr v2, v11

    add-float v10, v4, v2

    cmpg-float v14, v10, v15

    if-ltz v14, :cond_c

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->getWidth()I

    move-result v14

    int-to-float v14, v14

    cmpl-float v14, v4, v14

    if-gtz v14, :cond_c

    add-float/2addr v2, v9

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->mapTop()F

    move-result v14

    cmpg-float v14, v2, v14

    if-ltz v14, :cond_c

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->getHeight()I

    move-result v14

    int-to-float v14, v14

    cmpl-float v14, v9, v14

    if-lez v14, :cond_b

    goto :goto_1

    .line 1218
    :cond_b
    iget v14, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$TileChange;->tile:I

    and-int/lit8 v14, v14, 0xf

    mul-int/lit8 v14, v14, 0x10

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$TileChange;->tile:I

    shr-int/lit8 v1, v1, 0x4

    mul-int/lit8 v1, v1, 0x10

    .line 1219
    new-instance v6, Landroid/graphics/Rect;

    add-int/lit8 v13, v14, 0x10

    add-int/lit8 v15, v1, 0x10

    invoke-direct {v6, v14, v1, v13, v15}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1, v4, v9, v10, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v8, v3, v6, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1222
    const/4 v6, 0x0

    const/4 v13, -0x1

    const/4 v15, 0x0

    goto :goto_1

    .line 1217
    :cond_c
    const/4 v6, 0x0

    const/4 v13, -0x1

    const/4 v15, 0x0

    goto :goto_1

    .line 1223
    :cond_d
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->previews:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_e
    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_10

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$EnemyPreview;

    .line 1224
    iget v3, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panX:F

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$EnemyPreview;->x:I

    int-to-float v4, v4

    mul-float/2addr v4, v11

    add-float/2addr v3, v4

    iget v4, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panY:F

    iget v6, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$EnemyPreview;->y:I

    int-to-float v6, v6

    mul-float/2addr v6, v11

    add-float/2addr v4, v6

    .line 1225
    const/4 v6, 0x0

    cmpg-float v9, v3, v6

    if-ltz v9, :cond_e

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->getWidth()I

    move-result v6

    int-to-float v6, v6

    cmpl-float v6, v3, v6

    if-gtz v6, :cond_e

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->mapTop()F

    move-result v6

    cmpg-float v6, v4, v6

    if-ltz v6, :cond_e

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->getHeight()I

    move-result v6

    int-to-float v6, v6

    cmpl-float v6, v4, v6

    if-lez v6, :cond_f

    goto :goto_3

    .line 1226
    :cond_f
    mul-float v6, v11, v2

    .line 1227
    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$EnemyPreview;->icon:Landroid/graphics/Bitmap;

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    int-to-float v9, v9

    div-float v9, v6, v9

    iget-object v10, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$EnemyPreview;->icon:Landroid/graphics/Bitmap;

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    int-to-float v10, v10

    div-float/2addr v6, v10

    invoke-static {v9, v6}, Ljava/lang/Math;->min(FF)F

    move-result v6

    .line 1228
    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$EnemyPreview;->icon:Landroid/graphics/Bitmap;

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    int-to-float v9, v9

    mul-float/2addr v9, v6

    iget-object v10, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$EnemyPreview;->icon:Landroid/graphics/Bitmap;

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    int-to-float v10, v10

    mul-float/2addr v10, v6

    .line 1229
    iget-object v6, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v13, -0x1

    invoke-virtual {v6, v13}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v6, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v13, 0xa5

    invoke-virtual {v6, v13}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1230
    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$EnemyPreview;->icon:Landroid/graphics/Bitmap;

    new-instance v6, Landroid/graphics/RectF;

    const/high16 v13, 0x40000000    # 2.0f

    div-float/2addr v9, v13

    sub-float v14, v3, v9

    div-float/2addr v10, v13

    sub-float v13, v4, v10

    add-float/2addr v3, v9

    add-float/2addr v4, v10

    invoke-direct {v6, v14, v13, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v3, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v8, v1, v4, v6, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1232
    goto/16 :goto_3

    .line 1233
    :cond_10
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v1, 0xff

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1234
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->offscreen:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_11
    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ProjectedActor;

    .line 1235
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ProjectedActor;->frames:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_12

    .line 1236
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ProjectedActor;->icon:Landroid/graphics/Bitmap;

    if-eqz v3, :cond_11

    .line 1237
    iget v3, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panX:F

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ProjectedActor;->x:I

    int-to-float v4, v4

    mul-float/2addr v4, v11

    add-float/2addr v3, v4

    iget v4, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panY:F

    iget v6, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ProjectedActor;->y:I

    int-to-float v6, v6

    mul-float/2addr v6, v11

    add-float/2addr v4, v6

    .line 1238
    mul-float v6, v11, v2

    .line 1239
    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ProjectedActor;->icon:Landroid/graphics/Bitmap;

    new-instance v9, Landroid/graphics/RectF;

    const/high16 v10, 0x40000000    # 2.0f

    div-float/2addr v6, v10

    sub-float v10, v3, v6

    sub-float v13, v4, v6

    add-float/2addr v3, v6

    add-float/2addr v4, v6

    invoke-direct {v9, v10, v13, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v3, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v8, v1, v4, v9, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1241
    goto :goto_4

    .line 1244
    :cond_12
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ProjectedActor;->frames:Ljava/util/ArrayList;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v9

    const-wide/16 v13, 0xb4

    div-long/2addr v9, v13

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ProjectedActor;->frames:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    int-to-long v13, v4

    rem-long/2addr v9, v13

    long-to-int v4, v9

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/ArrayList;

    .line 1245
    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_13
    :goto_5
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_15

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;

    .line 1246
    iget v6, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panX:F

    iget v9, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ProjectedActor;->x:I

    iget v10, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;->x:I

    add-int/2addr v9, v10

    int-to-float v9, v9

    mul-float/2addr v9, v11

    add-float/2addr v6, v9

    .line 1247
    iget v9, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panY:F

    iget v10, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$ProjectedActor;->y:I

    iget v13, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;->y:I

    add-int/2addr v10, v13

    int-to-float v10, v10

    mul-float/2addr v10, v11

    add-float/2addr v9, v10

    .line 1248
    iget-object v10, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    int-to-float v10, v10

    mul-float/2addr v10, v11

    .line 1249
    iget-object v13, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v13}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v13

    int-to-float v13, v13

    mul-float/2addr v13, v11

    .line 1250
    add-float/2addr v10, v6

    const/4 v14, 0x0

    cmpg-float v15, v10, v14

    if-ltz v15, :cond_13

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->getWidth()I

    move-result v14

    int-to-float v14, v14

    cmpl-float v14, v6, v14

    if-gtz v14, :cond_13

    add-float/2addr v13, v9

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->mapTop()F

    move-result v14

    cmpg-float v14, v13, v14

    if-ltz v14, :cond_13

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->getHeight()I

    move-result v14

    int-to-float v14, v14

    cmpl-float v14, v9, v14

    if-lez v14, :cond_14

    goto :goto_5

    .line 1251
    :cond_14
    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;->image:Landroid/graphics/Bitmap;

    new-instance v14, Landroid/graphics/RectF;

    invoke-direct {v14, v6, v9, v10, v13}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v6, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v9, 0x0

    invoke-virtual {v8, v4, v9, v14, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1252
    goto :goto_5

    .line 1253
    :cond_15
    goto/16 :goto_4

    .line 1254
    :cond_16
    const/4 v9, 0x2

    const/high16 v10, 0x41000000    # 8.0f

    if-eqz v5, :cond_1b

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->group:I

    if-ge v0, v9, :cond_1b

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->flags:[B

    if-eqz v0, :cond_1b

    iget-object v0, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->portalIcon:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1b

    .line 1255
    iget-object v0, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->portals:[Ljava/util/ArrayList;

    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->group:I

    aget-object v0, v0, v1

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_17
    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Portal;

    .line 1256
    iget-object v3, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->flags:[B

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Portal;->room:I

    aget-byte v3, v3, v4

    const/16 v4, 0xff

    and-int/2addr v3, v4

    .line 1257
    and-int/lit8 v3, v3, 0x8

    if-eqz v3, :cond_18

    iget-object v3, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->portalIcon:Landroid/graphics/Bitmap;

    goto :goto_7

    :cond_18
    const/4 v3, 0x0

    .line 1258
    :goto_7
    if-nez v3, :cond_19

    goto :goto_6

    .line 1259
    :cond_19
    iget v4, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panX:F

    iget v6, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Portal;->x:I

    int-to-float v6, v6

    mul-float/2addr v6, v11

    add-float/2addr v4, v6

    iget v6, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panY:F

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Portal;->y:I

    int-to-float v1, v1

    mul-float/2addr v1, v11

    add-float/2addr v6, v1

    .line 1260
    mul-float v1, v11, v10

    add-float v13, v4, v1

    const/4 v14, 0x0

    cmpg-float v15, v13, v14

    if-ltz v15, :cond_17

    sub-float/2addr v4, v1

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->getWidth()I

    move-result v14

    int-to-float v14, v14

    cmpl-float v14, v4, v14

    if-gtz v14, :cond_17

    add-float v14, v6, v1

    .line 1261
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->mapTop()F

    move-result v15

    cmpg-float v15, v14, v15

    if-ltz v15, :cond_17

    sub-float/2addr v6, v1

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    cmpl-float v1, v6, v1

    if-lez v1, :cond_1a

    goto :goto_6

    .line 1262
    :cond_1a
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v15, -0x1

    invoke-virtual {v1, v15}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v15, 0xff

    invoke-virtual {v1, v15}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1263
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1, v4, v6, v13, v14}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v4, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v6, 0x0

    invoke-virtual {v8, v3, v6, v1, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1265
    goto :goto_6

    .line 1266
    :cond_1b
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->worldX:I

    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->x:I

    sub-int v13, v0, v1

    .line 1267
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->worldY:I

    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->y:I

    sub-int v14, v0, v1

    .line 1268
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->swords:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;

    .line 1269
    iget v3, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panX:F

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;->x:I

    add-int/2addr v4, v13

    int-to-float v4, v4

    mul-float/2addr v4, v11

    add-float/2addr v3, v4

    .line 1270
    iget v4, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panY:F

    iget v6, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;->y:I

    add-int/2addr v6, v14

    int-to-float v6, v6

    mul-float/2addr v6, v11

    add-float/2addr v4, v6

    .line 1271
    mul-float v6, v11, v10

    add-float/2addr v6, v3

    const/4 v15, 0x0

    cmpg-float v19, v6, v15

    if-ltz v19, :cond_1d

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->getWidth()I

    move-result v15

    int-to-float v15, v15

    cmpl-float v15, v3, v15

    if-gtz v15, :cond_1d

    mul-float v15, v11, v2

    add-float/2addr v15, v4

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->mapTop()F

    move-result v19

    cmpg-float v19, v15, v19

    if-ltz v19, :cond_1d

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->getHeight()I

    move-result v9

    int-to-float v9, v9

    cmpl-float v9, v4, v9

    if-lez v9, :cond_1c

    goto :goto_9

    .line 1272
    :cond_1c
    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;->image:Landroid/graphics/Bitmap;

    new-instance v9, Landroid/graphics/RectF;

    invoke-direct {v9, v3, v4, v6, v15}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v3, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v8, v1, v4, v9, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1274
    const/4 v9, 0x2

    goto :goto_8

    .line 1271
    :cond_1d
    :goto_9
    const/4 v9, 0x2

    goto :goto_8

    .line 1275
    :cond_1e
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->avatar:Landroid/graphics/Bitmap;

    .line 1276
    iget v1, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panX:F

    iget-object v3, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->worldX:I

    int-to-float v3, v3

    mul-float/2addr v3, v11

    add-float/2addr v1, v3

    iget v3, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panY:F

    iget-object v4, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->worldY:I

    int-to-float v4, v4

    mul-float/2addr v4, v11

    add-float/2addr v3, v4

    .line 1277
    if-eqz v0, :cond_1f

    iget-object v4, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v6, -0x1

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    new-instance v4, Landroid/graphics/RectF;

    const/high16 v6, 0x42000000    # 32.0f

    mul-float/2addr v6, v11

    sub-float v9, v1, v6

    sub-float v15, v3, v6

    add-float/2addr v1, v6

    add-float/2addr v3, v6

    invoke-direct {v4, v9, v15, v1, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v8, v0, v3, v4, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_a

    .line 1279
    :cond_1f
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;

    if-eqz v0, :cond_20

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->link:[[Landroid/graphics/Bitmap;

    iget-object v4, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->direction:I

    aget-object v0, v0, v4

    const/4 v4, 0x0

    aget-object v0, v0, v4

    if-eqz v0, :cond_20

    .line 1280
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v6, -0x1

    invoke-virtual {v0, v6}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->link:[[Landroid/graphics/Bitmap;

    iget-object v6, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget v6, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->direction:I

    aget-object v0, v0, v6

    aget-object v0, v0, v4

    new-instance v4, Landroid/graphics/RectF;

    mul-float v6, v11, v10

    sub-float v9, v1, v6

    sub-float v15, v3, v6

    add-float/2addr v1, v6

    add-float/2addr v3, v6

    invoke-direct {v4, v9, v15, v1, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v8, v0, v3, v4, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_a

    .line 1283
    :cond_20
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v4, 0xbd

    const/16 v6, 0x67

    const/16 v9, 0x48

    invoke-static {v9, v4, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v0, 0x40c00000    # 6.0f

    invoke-direct {v7, v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->dp(F)F

    move-result v0

    const/high16 v4, 0x40a00000    # 5.0f

    mul-float/2addr v4, v11

    invoke-static {v0, v4}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iget-object v4, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v8, v1, v3, v0, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1284
    :goto_a
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1285
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->sprites:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_23

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;

    .line 1286
    iget v3, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panX:F

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;->x:I

    add-int/2addr v4, v13

    int-to-float v4, v4

    mul-float/2addr v4, v11

    add-float/2addr v3, v4

    iget v4, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panY:F

    iget v6, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;->y:I

    add-int/2addr v6, v14

    int-to-float v6, v6

    mul-float/2addr v6, v11

    add-float/2addr v4, v6

    .line 1287
    mul-float v6, v11, v10

    add-float/2addr v6, v3

    const/4 v9, 0x0

    cmpg-float v15, v6, v9

    if-ltz v15, :cond_22

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->getWidth()I

    move-result v9

    int-to-float v9, v9

    cmpl-float v9, v3, v9

    if-gtz v9, :cond_22

    mul-float v9, v11, v2

    add-float/2addr v9, v4

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->mapTop()F

    move-result v15

    cmpg-float v15, v9, v15

    if-ltz v15, :cond_22

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->getHeight()I

    move-result v15

    int-to-float v15, v15

    cmpl-float v15, v4, v15

    if-lez v15, :cond_21

    goto :goto_b

    .line 1288
    :cond_21
    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;->image:Landroid/graphics/Bitmap;

    new-instance v15, Landroid/graphics/RectF;

    invoke-direct {v15, v3, v4, v6, v9}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v3, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v6, 0x0

    invoke-virtual {v8, v1, v6, v15, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1289
    goto :goto_b

    .line 1287
    :cond_22
    const/4 v6, 0x0

    goto :goto_b

    .line 1290
    :cond_23
    const/4 v6, 0x0

    const-string v9, "heart_piece"

    if-eqz v5, :cond_28

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->chests:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_c
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_28

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Chest;

    .line 1291
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panX:F

    iget v1, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Chest;->x:I

    int-to-float v1, v1

    mul-float/2addr v1, v11

    add-float v17, v0, v1

    iget v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panY:F

    iget v1, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Chest;->y:I

    int-to-float v1, v1

    mul-float/2addr v1, v11

    add-float v18, v0, v1

    .line 1292
    const/4 v0, 0x0

    cmpg-float v1, v17, v0

    if-ltz v1, :cond_27

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    cmpl-float v0, v17, v0

    if-gtz v0, :cond_27

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->mapTop()F

    move-result v0

    cmpg-float v0, v18, v0

    if-ltz v0, :cond_27

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    cmpl-float v0, v18, v0

    if-lez v0, :cond_24

    goto :goto_c

    .line 1293
    :cond_24
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v12

    move-object v3, v4

    move-object v10, v4

    move/from16 v4, v17

    move-object/from16 v21, v12

    move-object v12, v5

    move/from16 v5, v18

    move-object/from16 v22, v15

    move-object v15, v6

    move v6, v11

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->drawChest(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Chest;FFF)V

    .line 1294
    const-string v0, "Heart Piece"

    iget-object v1, v10, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Chest;->item:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_26

    .line 1295
    iget-object v0, v12, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->itemIcons:Ljava/util/HashMap;

    invoke-virtual {v0, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Landroid/graphics/Bitmap;

    .line 1296
    if-eqz v2, :cond_25

    const/high16 v10, 0x41000000    # 8.0f

    mul-float v0, v11, v10

    add-float v3, v17, v0

    sub-float v4, v18, v0

    const/4 v6, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v5, v11

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->drawItem(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFZ)V

    goto :goto_d

    :cond_25
    const/high16 v10, 0x41000000    # 8.0f

    goto :goto_d

    .line 1294
    :cond_26
    const/high16 v10, 0x41000000    # 8.0f

    .line 1298
    :goto_d
    move-object v5, v12

    move-object v6, v15

    move-object/from16 v12, v21

    move-object/from16 v15, v22

    goto/16 :goto_c

    .line 1292
    :cond_27
    move-object/from16 v21, v12

    move-object/from16 v22, v15

    move-object v12, v5

    move-object v15, v6

    move-object/from16 v12, v21

    move-object/from16 v15, v22

    goto/16 :goto_c

    .line 1290
    :cond_28
    move-object v12, v5

    move-object v15, v6

    .line 1299
    if-eqz v12, :cond_2b

    .line 1300
    iget-object v0, v12, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->itemIcons:Ljava/util/HashMap;

    invoke-virtual {v0, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Landroid/graphics/Bitmap;

    .line 1301
    if-eqz v9, :cond_2b

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->hearts:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_29
    :goto_e
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2b

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Heart;

    .line 1302
    iget v1, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panX:F

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Heart;->x:I

    int-to-float v2, v2

    mul-float/2addr v2, v11

    add-float v3, v1, v2

    iget v1, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panY:F

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Heart;->y:I

    int-to-float v0, v0

    mul-float/2addr v0, v11

    add-float v4, v1, v0

    .line 1303
    const/4 v0, 0x0

    cmpg-float v1, v3, v0

    if-ltz v1, :cond_29

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    cmpl-float v0, v3, v0

    if-gtz v0, :cond_29

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->mapTop()F

    move-result v0

    cmpg-float v0, v4, v0

    if-ltz v0, :cond_29

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    cmpl-float v0, v4, v0

    if-lez v0, :cond_2a

    goto :goto_e

    .line 1304
    :cond_2a
    const/4 v6, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v9

    move v5, v11

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->drawItem(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFZ)V

    .line 1305
    goto :goto_e

    .line 1307
    :cond_2b
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->actors:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_2c
    :goto_f
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/16 v6, 0x60

    const/4 v10, 0x1

    if-eqz v0, :cond_33

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;

    .line 1308
    iget v0, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->kind:I

    if-nez v0, :cond_2c

    if-eqz v12, :cond_2c

    iget v0, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->sourceKind:I

    if-ne v0, v10, :cond_2d

    iget v0, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->id:I

    if-ne v0, v6, :cond_2d

    .line 1309
    goto :goto_f

    .line 1310
    :cond_2d
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panX:F

    iget v1, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->x:I

    add-int/2addr v1, v13

    int-to-float v1, v1

    mul-float/2addr v1, v11

    add-float v3, v0, v1

    iget v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panY:F

    iget v1, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->y:I

    add-int/2addr v1, v14

    int-to-float v1, v1

    mul-float/2addr v1, v11

    add-float v4, v0, v1

    .line 1311
    const/4 v0, 0x0

    cmpg-float v1, v3, v0

    if-ltz v1, :cond_2c

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    cmpl-float v0, v3, v0

    if-gtz v0, :cond_2c

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->mapTop()F

    move-result v0

    cmpg-float v0, v4, v0

    if-ltz v0, :cond_2c

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    cmpl-float v0, v4, v0

    if-lez v0, :cond_2e

    goto :goto_f

    .line 1312
    :cond_2e
    iget-object v0, v12, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Session;->itemIcons:Ljava/util/HashMap;

    iget-object v1, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->name:Ljava/lang/String;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->itemIconKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Landroid/graphics/Bitmap;

    .line 1313
    if-eqz v2, :cond_2f

    const-string v0, "heart piece"

    iget-object v1, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v5, v11

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->drawItem(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFZ)V

    goto :goto_12

    .line 1314
    :cond_2f
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->sprites:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_10
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_32

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;->x:I

    add-int/lit8 v1, v1, 0x4

    iget v2, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->x:I

    sub-int/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    const/16 v2, 0xc

    if-ge v1, v2, :cond_31

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;->y:I

    add-int/lit8 v1, v1, 0x8

    iget v2, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->y:I

    sub-int/2addr v1, v2

    .line 1315
    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    const/16 v2, 0xe

    if-ge v1, v2, :cond_30

    .line 1316
    iget v1, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panX:F

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;->x:I

    add-int/2addr v2, v13

    add-int/lit8 v2, v2, 0x4

    int-to-float v2, v2

    mul-float/2addr v2, v11

    add-float v3, v1, v2

    .line 1317
    iget v1, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panY:F

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;->y:I

    add-int/2addr v2, v14

    add-int/lit8 v2, v2, 0x8

    int-to-float v2, v2

    mul-float/2addr v2, v11

    add-float v4, v1, v2

    .line 1318
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Sprite;->image:Landroid/graphics/Bitmap;

    const/4 v6, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v17, v5

    move v5, v11

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->drawItem(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFZ)V

    goto :goto_11

    .line 1315
    :cond_30
    move-object/from16 v17, v5

    goto :goto_11

    .line 1314
    :cond_31
    move-object/from16 v17, v5

    :goto_11
    move-object/from16 v5, v17

    goto :goto_10

    .line 1320
    :cond_32
    :goto_12
    goto/16 :goto_f

    .line 1321
    :cond_33
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->actors:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_13
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_38

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;

    .line 1322
    iget v0, v12, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->maxHealth:I

    if-lez v0, :cond_37

    iget v0, v12, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->health:I

    if-lez v0, :cond_37

    iget v0, v12, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->health:I

    iget v1, v12, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->maxHealth:I

    if-le v0, v1, :cond_34

    goto :goto_13

    .line 1323
    :cond_34
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panX:F

    iget v1, v12, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->x:I

    add-int/2addr v1, v13

    int-to-float v1, v1

    mul-float/2addr v1, v11

    add-float/2addr v0, v1

    iget v1, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panY:F

    iget v2, v12, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->y:I

    add-int/2addr v2, v14

    add-int/lit8 v2, v2, -0x14

    int-to-float v2, v2

    mul-float/2addr v2, v11

    add-float v17, v1, v2

    .line 1324
    const/high16 v1, 0x41e00000    # 28.0f

    mul-float v18, v11, v1

    const/high16 v1, 0x40400000    # 3.0f

    mul-float/2addr v1, v11

    .line 1325
    const/high16 v2, 0x40000000    # 2.0f

    div-float v3, v18, v2

    add-float v20, v0, v3

    const/4 v2, 0x0

    cmpg-float v4, v20, v2

    if-ltz v4, :cond_36

    sub-float v21, v0, v3

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    cmpl-float v0, v21, v0

    if-gtz v0, :cond_36

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->mapTop()F

    move-result v0

    cmpg-float v0, v17, v0

    if-ltz v0, :cond_36

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    cmpl-float v0, v17, v0

    if-lez v0, :cond_35

    goto :goto_13

    .line 1326
    :cond_35
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v2, -0x1000000

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1327
    const/high16 v16, 0x3f800000    # 1.0f

    sub-float v2, v21, v16

    sub-float v3, v17, v16

    add-float v4, v20, v16

    add-float v22, v17, v1

    add-float v5, v22, v16

    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move-object/from16 v23, v1

    move v1, v2

    move v2, v3

    move v3, v4

    move v4, v5

    move-object/from16 v5, v23

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1328
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    const v1, -0x98d2d3

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1329
    iget-object v5, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move/from16 v1, v21

    move/from16 v2, v17

    move/from16 v3, v20

    move/from16 v4, v22

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1330
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    const v1, -0x1cb4b0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1331
    iget v0, v12, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->health:I

    int-to-float v0, v0

    mul-float v18, v18, v0

    iget v0, v12, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->maxHealth:I

    int-to-float v0, v0

    div-float v18, v18, v0

    add-float v3, v21, v18

    iget-object v5, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move/from16 v1, v21

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1333
    goto/16 :goto_13

    .line 1325
    :cond_36
    const/high16 v16, 0x3f800000    # 1.0f

    goto/16 :goto_13

    .line 1322
    :cond_37
    const/high16 v16, 0x3f800000    # 1.0f

    goto/16 :goto_13

    .line 1334
    :cond_38
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->seedTrees:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_14
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$SeedTree;

    .line 1335
    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$SeedTree;->season:I

    if-ltz v2, :cond_39

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$SeedTree;->season:I

    iget-object v3, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->season:I

    if-eq v2, v3, :cond_39

    goto :goto_14

    .line 1336
    :cond_39
    iget v2, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panX:F

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$SeedTree;->x:I

    int-to-float v3, v3

    mul-float/2addr v3, v11

    add-float/2addr v2, v3

    iget v3, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->panY:F

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$SeedTree;->y:I

    int-to-float v4, v4

    mul-float/2addr v4, v11

    add-float/2addr v3, v4

    .line 1337
    const/4 v4, 0x0

    cmpg-float v5, v2, v4

    if-ltz v5, :cond_3b

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->getWidth()I

    move-result v5

    int-to-float v5, v5

    cmpl-float v5, v2, v5

    if-gtz v5, :cond_3b

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->mapTop()F

    move-result v5

    cmpg-float v5, v3, v5

    if-ltz v5, :cond_3b

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->getHeight()I

    move-result v5

    int-to-float v5, v5

    cmpl-float v5, v3, v5

    if-lez v5, :cond_3a

    goto :goto_14

    .line 1338
    :cond_3a
    const/high16 v5, 0x41c00000    # 24.0f

    mul-float/2addr v5, v11

    const/high16 v9, 0x42400000    # 48.0f

    invoke-direct {v7, v9}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->dp(F)F

    move-result v9

    invoke-static {v5, v9}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 1339
    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$SeedTree;->icon:Landroid/graphics/Bitmap;

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    int-to-float v9, v9

    mul-float/2addr v9, v5

    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$SeedTree;->icon:Landroid/graphics/Bitmap;

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v12

    int-to-float v12, v12

    div-float/2addr v9, v12

    .line 1340
    iget-object v12, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v13, -0x1

    invoke-virtual {v12, v13}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v12, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v14, 0xff

    invoke-virtual {v12, v14}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1341
    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$SeedTree;->icon:Landroid/graphics/Bitmap;

    new-instance v12, Landroid/graphics/RectF;

    const/high16 v16, 0x40000000    # 2.0f

    div-float v9, v9, v16

    sub-float v4, v2, v9

    div-float v5, v5, v16

    sub-float v13, v3, v5

    add-float/2addr v2, v9

    add-float/2addr v3, v5

    invoke-direct {v12, v4, v13, v2, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v8, v1, v15, v12, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1343
    goto/16 :goto_14

    .line 1337
    :cond_3b
    const/16 v14, 0xff

    const/high16 v16, 0x40000000    # 2.0f

    goto/16 :goto_14

    .line 1344
    :cond_3c
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 1345
    iget-boolean v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->mapOnly:Z

    if-nez v0, :cond_3f

    .line 1346
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x7

    const/16 v2, 0x11

    const/4 v3, 0x2

    invoke-static {v3, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->getWidth()I

    move-result v0

    int-to-float v3, v0

    const/high16 v9, 0x42280000    # 42.0f

    invoke-direct {v7, v9}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->dp(F)F

    move-result v4

    iget-object v5, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1347
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v1, 0x2d

    const/16 v2, 0x8e

    invoke-static {v1, v6, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v0, 0x42240000    # 41.0f

    invoke-direct {v7, v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->dp(F)F

    move-result v2

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->getWidth()I

    move-result v0

    int-to-float v3, v0

    invoke-direct {v7, v9}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->dp(F)F

    move-result v4

    iget-object v5, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1348
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->group:I

    if-nez v0, :cond_3d

    const-string v0, "Holodrum"

    goto :goto_15

    :cond_3d
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->group:I

    if-ne v0, v10, :cond_3e

    const-string v0, "Subrosia"

    goto :goto_15

    :cond_3e
    const-string v0, "Interior"

    .line 1349
    :goto_15
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " Room "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;->room:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "%02X"

    invoke-static {v1, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->message:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1350
    const/high16 v0, 0x41400000    # 12.0f

    invoke-direct {v7, v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->dp(F)F

    move-result v3

    const/high16 v0, 0x41d80000    # 27.0f

    invoke-direct {v7, v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->dp(F)F

    move-result v4

    const/4 v5, -0x1

    const/high16 v6, 0x41600000    # 14.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->label(Landroid/graphics/Canvas;Ljava/lang/String;FFIF)V

    .line 1352
    :cond_3f
    invoke-direct/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->drawItemPopup(Landroid/graphics/Canvas;)V

    .line 1353
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 1181
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->following:Z

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->center()V

    :cond_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 1462
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->gestures:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->performClick()Z

    :cond_0
    return v0
.end method

.method public performClick()Z
    .locals 1

    .line 1463
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    const/4 v0, 0x1

    return v0
.end method

.method public setHudEmbedded(Z)V
    .locals 0

    .line 1466
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->embedded:Z

    return-void
.end method

.method public setMapOnly(Z)V
    .locals 2

    .line 86
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->mapOnly:Z

    if-ne v0, p1, :cond_0

    return-void

    .line 87
    :cond_0
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->mapOnly:Z

    .line 88
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->preferences:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "oracle_seasons.map_only"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 89
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Update;

    if-eqz p1, :cond_1

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->center()V

    .line 90
    :cond_1
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->invalidate()V

    .line 91
    return-void
.end method

.method public setOnMapTapListener(Ljava/lang/Runnable;)V
    .locals 0

    .line 84
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;->onMapTap:Ljava/lang/Runnable;

    return-void
.end method
